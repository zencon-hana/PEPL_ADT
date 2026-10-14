CLASS zcl_job_po_sa_sync DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    types : ty_severity type c length 1.

    types : begin of ty_input_data,
                ponum type ebeln,
                poitm type ebelp,
            end of ty_input_data,
            tt_input_data type standard table of ty_input_data with empty key.

    TYPES : BEGIN OF ty_resp,
              status               TYPE string,
              add_po_items         TYPE string_table, "gt_add,
              update_user_po_items TYPE string_table, "gt_add,
            END OF ty_resp.

    TYPES : BEGIN OF ty_schl_resp,
              status         TYPE string,
              add_del_sch    TYPE string_table, "gt_add,
              update_del_sch TYPE string_table, "gt_add,
            END OF ty_schl_resp.

    types: tt_eror type string_table,
           tt_resp type standard table of ty_resp with default key.

    CONSTANTS : wait_time_in_seconds          TYPE i      VALUE 5,
*                date_range                    TYPE string  VALUE 'BUDAT',
                application_log_object_name   TYPE if_bali_object_handler=>ty_object VALUE 'ZALO_POSA_SYNC',
                application_log_sub_obj1_name TYPE if_bali_object_handler=>ty_object VALUE 'ZALO_POSA_SYNC_SO'.

    class-data : lt_eror_po type tt_eror,
                 ls_resp_po type ty_resp,
                 lt_resp_po type tt_resp,
                 ls_data_po type ty_input_data,
                 lt_data_po type tt_input_data,
                 lt_eror_sa type tt_eror,
                 ls_resp_sa type ty_resp,
                 lt_resp_sa type tt_resp,
                 ls_data_sa type ty_input_data,
                 lt_data_sa type tt_input_data,
                 ls_schl_resp_sa type ty_schl_resp,
                 ls_schl_resp_po type ty_schl_resp.

    INTERFACES : if_apj_dt_exec_object, if_apj_rt_exec_object, if_oo_adt_classrun .

    METHODS:    constructor,
                posa_sync    "IMPORTING it_parameters TYPE if_apj_rt_exec_object=>tt_templ_val
                            RAISING   cx_apj_rt_content.

  PROTECTED SECTION.
  PRIVATE SECTION.
    METHODS add_text_to_app_log_or_console
      IMPORTING
        i_text TYPE cl_bali_free_text_setter=>ty_text
        severity type ty_severity
      RAISING
        cx_bali_runtime.
    DATA : out TYPE REF TO if_oo_adt_classrun_out,
           application_log TYPE REF TO if_bali_log,
           budat TYPE if_apj_dt_exec_object=>tt_templ_def.

    CLASS-METHODS : json_data   IMPORTING ip_json TYPE string
                                 CHANGING ep_data TYPE any.
ENDCLASS.



CLASS ZCL_JOB_PO_SA_SYNC IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    me->out = out.
    "test run of application job
    "since application job cannot be debugged we test it via F9

    DATA  et_parameters TYPE if_apj_rt_exec_object=>tt_templ_val  .

    TRY.
        if_apj_rt_exec_object~execute( it_parameters = et_parameters ).
        out->write( |Finished| ) ##NO_TEXT.

      CATCH cx_root INTO DATA(job_scheduling_exception).
        out->write( |Exception has occured: { job_scheduling_exception->get_text(  ) }| ) ##NO_TEXT.
    ENDTRY.
  ENDMETHOD.


  METHOD constructor.
    DATA: exc TYPE REF TO cx_bali_runtime.
    TRY.
        application_log = cl_bali_log=>create_with_header(
                               header = cl_bali_header_setter=>create( object = 'ZALO_POSA_SYNC'
                                                                       subobject = 'ZALO_POSA_SYNC_SO'
                                                                       external_id = 'External ID' ) ) ##NO_TEXT.
      CATCH cx_bali_runtime into exc.
         DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( exc )->if_message~get_longtext( ).
        ##NO_HANDLER
    ENDTRY.
  ENDMETHOD.


  METHOD if_apj_rt_exec_object~execute.
    DATA: exc TYPE REF TO cx_apj_rt_content.
    TRY.
      posa_sync(  ).
      CATCH cx_apj_rt_content into exc.
         DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( exc )->if_message~get_longtext( ).
        ##NO_HANDLER
    ENDTRY.
  ENDMETHOD.


  METHOD if_apj_dt_exec_object~get_parameters.

  ENDMETHOD.


  METHOD posa_sync.
    TRY.
        add_text_to_app_log_or_console( i_text =  |Job Started on Date - { cl_abap_context_info=>get_system_date( ) }| severity = 'S' ) ##NO_TEXT.
      CATCH cx_bali_runtime into data(lx_brun).
         DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( lx_brun )->if_message~get_longtext( ).
    ENDTRY.

    data(lv_cdate) = cl_abap_context_info=>get_system_date( ).

    " Build start and end boundary strings matching the full timestamp format
    DATA(lv_ts_start) = |{ lv_cdate }000000.0000000|.
    DATA(lv_ts_end)   = |{ lv_cdate }235959.9999999|.

*****************************************************************************************
*Code for Scheduling Agreement Sync
*****************************************************************************************
    SELECT SchedulingAgreement
      FROM i_schedgagrmthdrapi01
     WHERE LastChangeDateTime BETWEEN @lv_ts_start AND @lv_ts_end
       and PurchasingDocumentType not in ( 'ZSER' , 'ZDSR' , 'ZRET', 'ZAMO', 'ZCAP' )
      INTO TABLE @DATA(lt_schd_head).

    if lt_schd_head is not initial.
        SELECT SchedulingAgreement,
               SchedulingAgreementItem
          FROM I_SchedgAgrmtItmApi01
           for all entries in @lt_schd_head
         WHERE SchedulingAgreement eq @lt_schd_head-SchedulingAgreement
           and Material is not initial
          INTO TABLE @DATA(lt_schd_item).

        if lt_schd_item is not initial.
            loop at lt_schd_item into data(ls_schd_item).
                ls_data_sa-ponum = ls_schd_item-SchedulingAgreement.
                ls_data_sa-poitm = ls_schd_item-SchedulingAgreementItem.

                append : ls_data_sa to lt_data_sa.
                 clear : ls_data_sa, ls_schd_item.
            endloop.

            if lt_data_sa is not initial.
                call method zcl_po_sa_data_sync=>sa_sync
                  EXPORTING
                    ip_data      = lt_data_sa
                  IMPORTING
                    ep_resp      = data(lv_resp_sa)
                    ep_schl_resp = data(lv_schl_resp_sa)
                    ep_error     = data(lt_error).

                if lt_error is not initial.
                    loop at lt_error into data(ls_error).
                        TRY.
                            add_text_to_app_log_or_console( i_text =  |Error -  { ls_error }| severity = 'E' ) ##NO_TEXT.
                          CATCH cx_bali_runtime into lx_brun.
                             exception_message = cl_message_helper=>get_latest_t100_exception( lx_brun )->if_message~get_longtext( ).
                        ENDTRY.
                        clear : ls_error.
                    endloop.
                endif.

                if lv_resp_sa is not initial.
                    call method zcl_job_po_sa_sync=>json_data
                      EXPORTING
                        ip_json = lv_resp_sa
                      CHANGING
                        ep_data = ls_resp_sa.
                endif.

                if lv_schl_resp_sa is not initial.
                    call method zcl_job_po_sa_sync=>json_data
                      EXPORTING
                        ip_json = lv_schl_resp_sa
                      CHANGING
                        ep_data = ls_schl_resp_sa.
                endif.

                if ls_resp_sa is not initial.
                    if ls_resp_sa-status eq '200'.
                        TRY.
                            add_text_to_app_log_or_console( i_text =  |Data Synced to Portal Successfully| severity = 'S' ) ##NO_TEXT.
                          CATCH cx_bali_runtime into lx_brun.
                             exception_message = cl_message_helper=>get_latest_t100_exception( lx_brun )->if_message~get_longtext( ).
                        ENDTRY.

                        if ls_resp_sa-add_po_items is not initial.
                            loop at ls_resp_sa-add_po_items into data(ls_add).
                                TRY.
                                    add_text_to_app_log_or_console( i_text =  |Data of Schd. Agmt - { ls_add } is added to Portal| severity = 'S' ) ##NO_TEXT.
                                  CATCH cx_bali_runtime into lx_brun.
                                     exception_message = cl_message_helper=>get_latest_t100_exception( lx_brun )->if_message~get_longtext( ).
                                ENDTRY.
                                clear : ls_add.
                            endloop.
                        endif.

                        if ls_resp_sa-update_user_po_items is not initial.
                            loop at ls_resp_sa-update_user_po_items into data(ls_updt).
                                TRY.
                                    add_text_to_app_log_or_console( i_text =  |Data of Schd. Agmt - { ls_updt } is Updated to Portal| severity = 'S' ) ##NO_TEXT.
                                  CATCH cx_bali_runtime into lx_brun.
                                     exception_message = cl_message_helper=>get_latest_t100_exception( lx_brun )->if_message~get_longtext( ).
                                ENDTRY.
                                clear : ls_updt.
                            endloop.
                        endif.
                    else.
                        TRY.
                            add_text_to_app_log_or_console( i_text =  |Error in Data Sync with Status { ls_resp_sa-status }| severity = 'E' ) ##NO_TEXT.
                          CATCH cx_bali_runtime into lx_brun.
                             exception_message = cl_message_helper=>get_latest_t100_exception( lx_brun )->if_message~get_longtext( ).
                        ENDTRY.
                    endif.
                    clear : ls_resp_sa.
                endif.

                if ls_schl_resp_sa is not initial.
                    if ls_schl_resp_sa-status eq '200'.
                        TRY.
                            add_text_to_app_log_or_console( i_text =  |Data Synced to Portal Successfully| severity = 'S' ) ##NO_TEXT.
                          CATCH cx_bali_runtime into lx_brun.
                             exception_message = cl_message_helper=>get_latest_t100_exception( lx_brun )->if_message~get_longtext( ).
                        ENDTRY.

                        if ls_schl_resp_sa-add_del_sch is not initial.
                            loop at ls_schl_resp_sa-add_del_sch into data(ls_schl_add).
                                TRY.
                                    add_text_to_app_log_or_console( i_text =  |Data of Schd. Agmt - { ls_schl_add } is added to Portal| severity = 'S' ) ##NO_TEXT.
                                  CATCH cx_bali_runtime into lx_brun.
                                     exception_message = cl_message_helper=>get_latest_t100_exception( lx_brun )->if_message~get_longtext( ).
                                ENDTRY.
                                clear : ls_schl_add.
                            endloop.
                        endif.

                        if ls_schl_resp_sa-update_del_sch is not initial.
                            loop at ls_schl_resp_sa-update_del_sch into data(ls_schl_updt).
                                TRY.
                                    add_text_to_app_log_or_console( i_text =  |Data of Schd. Agmt - { ls_schl_updt } is Updated to Portal| severity = 'S' ) ##NO_TEXT.
                                  CATCH cx_bali_runtime into lx_brun.
                                     exception_message = cl_message_helper=>get_latest_t100_exception( lx_brun )->if_message~get_longtext( ).
                                ENDTRY.
                                clear : ls_schl_updt.
                            endloop.
                        endif.
                    else.
                        TRY.
                            add_text_to_app_log_or_console( i_text =  |Error in Data Sync with Status { ls_resp_sa-status }| severity = 'E' ) ##NO_TEXT.
                          CATCH cx_bali_runtime into lx_brun.
                             exception_message = cl_message_helper=>get_latest_t100_exception( lx_brun )->if_message~get_longtext( ).
                        ENDTRY.
                    endif.
                    clear : ls_resp_sa.
                endif.
            endif.
        endif.
    endif.

    free : lt_schd_head, lt_schd_item, lt_data_sa, lv_resp_sa, lv_schl_resp_sa, lt_error, ls_resp_sa,
           lv_schl_resp_sa, ls_schl_resp_sa.

*****************************************************************************************
*Code for Purchase Order Sync
*****************************************************************************************
    select PurchaseOrder
      from I_PurchaseOrderAPI01
     where LastChangeDateTime BETWEEN @lv_ts_start AND @lv_ts_end
       and PurchaseOrderType not in ( 'ZSER' , 'ZDSR' , 'ZRET', 'ZAMO', 'ZCAP' )
      into table @data(lt_po_head).

    if lt_po_head is not initial.
      SELECT PurchaseOrder,
             PurchaseOrderItem
        FROM I_PurchaseOrderItemAPI01              "#EC CI_NO_TRANSFORM
         FOR ALL ENTRIES IN @lt_po_head
       WHERE PurchaseOrder EQ @lt_po_head-PurchaseOrder
         and Material is not initial
        INTO TABLE @DATA(lt_po_item).

        if lt_po_item is not initial.
            loop at lt_po_item into data(ls_po_item).
                ls_data_po-ponum = ls_po_item-PurchaseOrder.
                ls_data_po-poitm = ls_po_item-PurchaseOrderItem.

                append : ls_data_po to lt_data_po.
                 clear : ls_data_po, ls_po_item.
            endloop.

            if lt_data_po is not initial.
                call method zcl_po_sa_data_sync=>po_sync
                  EXPORTING
                    ip_data      = lt_data_po
                  IMPORTING
                    ep_resp      = data(lv_resp_po)
                    ep_schl_resp = data(lv_schl_resp_po)
                    ep_error     = lt_error.

                if lt_error is not initial.
                    loop at lt_error into ls_error.
                        TRY.
                            add_text_to_app_log_or_console( i_text =  |Error - { ls_error }| severity = 'E' ) ##NO_TEXT.
                          CATCH cx_bali_runtime into lx_brun.
                             exception_message = cl_message_helper=>get_latest_t100_exception( lx_brun )->if_message~get_longtext( ).
                        ENDTRY.
                        clear : ls_error.
                    endloop.
                endif.

                if lv_resp_po is not initial.
                    call method zcl_job_po_sa_sync=>json_data
                      EXPORTING
                        ip_json = lv_resp_po
                      CHANGING
                        ep_data = ls_resp_po.
                endif.

                if lv_schl_resp_sa is not initial.
                    call method zcl_job_po_sa_sync=>json_data
                      EXPORTING
                        ip_json = lv_schl_resp_sa
                      CHANGING
                        ep_data = ls_schl_resp_po.
                endif.

                if ls_resp_po is not initial.
                    if ls_resp_po-status eq '200'.
                        TRY.
                            add_text_to_app_log_or_console( i_text =  |Data Synced to Portal Successfully| severity = 'S' ) ##NO_TEXT.
                          CATCH cx_bali_runtime into lx_brun.
                             exception_message = cl_message_helper=>get_latest_t100_exception( lx_brun )->if_message~get_longtext( ).
                        ENDTRY.

                        if ls_resp_po-add_po_items is not initial.
                            loop at ls_resp_po-add_po_items into ls_add.
                                TRY.
                                    add_text_to_app_log_or_console( i_text =  |Data of Purchase Order - { ls_add } is added to Portal| severity = 'S' ) ##NO_TEXT.
                                  CATCH cx_bali_runtime into lx_brun.
                                     exception_message = cl_message_helper=>get_latest_t100_exception( lx_brun )->if_message~get_longtext( ).
                                ENDTRY.
                                clear : ls_add.
                            endloop.
                        endif.

                        if ls_resp_po-update_user_po_items is not initial.
                            loop at ls_resp_po-update_user_po_items into ls_updt.
                                TRY.
                                    add_text_to_app_log_or_console( i_text =  |Data of Purchase Order - { ls_updt } is Updated to Portal| severity = 'S' ) ##NO_TEXT.
                                  CATCH cx_bali_runtime into lx_brun.
                                     exception_message = cl_message_helper=>get_latest_t100_exception( lx_brun )->if_message~get_longtext( ).
                                ENDTRY.
                                clear : ls_updt.
                            endloop.
                        endif.
                    else.
                        TRY.
                            add_text_to_app_log_or_console( i_text =  |Error Status of Portal - { ls_resp_po-status }| severity = 'E' ) ##NO_TEXT.
                          CATCH cx_bali_runtime into lx_brun.
                             exception_message = cl_message_helper=>get_latest_t100_exception( lx_brun )->if_message~get_longtext( ).
                        ENDTRY.
                    endif.
                    clear : ls_resp_po.
                endif.

                if ls_schl_resp_po is not initial.
                    if ls_schl_resp_po-status eq '200'.
                        TRY.
                            add_text_to_app_log_or_console( i_text =  |Data Synced to Portal Successfully| severity = 'S' ) ##NO_TEXT.
                          CATCH cx_bali_runtime into lx_brun.
                             exception_message = cl_message_helper=>get_latest_t100_exception( lx_brun )->if_message~get_longtext( ).
                        ENDTRY.

                        if ls_schl_resp_po-add_del_sch is not initial.
                            loop at ls_schl_resp_po-add_del_sch into ls_schl_add.
                                TRY.
                                    add_text_to_app_log_or_console( i_text =  |Data of Purchase Order - { ls_schl_add } is added to Portal| severity = 'S' ) ##NO_TEXT.
                                  CATCH cx_bali_runtime into lx_brun.
                                     exception_message = cl_message_helper=>get_latest_t100_exception( lx_brun )->if_message~get_longtext( ).
                                ENDTRY.
                                clear : ls_schl_add.
                            endloop.
                        endif.

                        if ls_schl_resp_po-update_del_sch is not initial.
                            loop at ls_schl_resp_po-update_del_sch into ls_schl_updt.
                                TRY.
                                    add_text_to_app_log_or_console( i_text =  |Data of Purchase Order - { ls_schl_updt } is Updated to Portal| severity = 'S' ) ##NO_TEXT.
                                  CATCH cx_bali_runtime into lx_brun.
                                     exception_message = cl_message_helper=>get_latest_t100_exception( lx_brun )->if_message~get_longtext( ).
                                ENDTRY.
                                clear : ls_schl_updt.
                            endloop.
                        endif.
                    else.
                        TRY.
                            add_text_to_app_log_or_console( i_text =  |Error in Data Sync with Status { ls_resp_po-status }| severity = 'E' ) ##NO_TEXT.
                          CATCH cx_bali_runtime into lx_brun.
                             exception_message = cl_message_helper=>get_latest_t100_exception( lx_brun )->if_message~get_longtext( ).
                        ENDTRY.
                    endif.
                    clear : ls_resp_po.
                endif.

            endif.
        endif.
    endif.

    free :  lt_po_head, lt_po_item, lt_data_po, lv_resp_po, lv_schl_resp_po, lt_error, ls_resp_po,
            lv_schl_resp_po, ls_schl_resp_po.
  ENDMETHOD.


  METHOD add_text_to_app_log_or_console.
    data : lv_severity type TY_SEVERITY.

    IF sy-batch = abap_true.
      lv_severity = severity.

      case lv_severity.
        when 'S'.
          DATA(application_log_free_text) = cl_bali_free_text_setter=>create( severity = if_bali_constants=>c_severity_status
                                                                                  text = i_text ).
        when 'E'.
          application_log_free_text = cl_bali_free_text_setter=>create( severity = if_bali_constants=>c_severity_error
                                                                            text = i_text ).
        when 'W'.
          application_log_free_text = cl_bali_free_text_setter=>create( severity = if_bali_constants=>c_severity_warning
                                                                            text = i_text ).
      endcase.

      application_log_free_text->set_detail_level( detail_level = '1' ).
      application_log->add_item( item = application_log_free_text ).
      cl_bali_log_db=>get_instance( )->save_log(
                                                 log = application_log
                                                 assign_to_current_appl_job = abap_true
                                                 ).
    ELSE.
      "out->write( |sy-batch = abap_false | ).
      "out->write( i_text ).
    ENDIF.

    clear : lv_severity.
  ENDMETHOD.


  METHOD json_data.
    /ui2/cl_json=>deserialize(  EXPORTING   json        = ip_json
                                            pretty_name = /ui2/cl_json=>pretty_mode-user_low_case
                                CHANGING    data        = ep_data ).
  ENDMETHOD.
ENDCLASS.
