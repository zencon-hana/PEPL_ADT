CLASS zcl_job_mat_sync DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    types : ty_severity type c length 1.

    types : begin of ty_mat_sync,
                material type matnr,
                plant type werks_d,
            end of ty_mat_sync,
            tt_mat_sync type standard table of ty_mat_sync with default key.

    TYPES : BEGIN OF ty_resp,
              status       TYPE string,
              add_items    TYPE string_table,
              update_items TYPE string_table,
            END OF ty_resp.

    types: tt_eror type string_table,
           tt_resp type standard table of ty_resp with default key.

    CONSTANTS : wait_time_in_seconds          TYPE i      VALUE 5,
*                date_range                    TYPE string  VALUE 'BUDAT',
                application_log_object_name   TYPE if_bali_object_handler=>ty_object VALUE 'ZALO_MAT_SYNC',
                application_log_sub_obj1_name TYPE if_bali_object_handler=>ty_object VALUE 'ZALO_MAT_SYNC_SO'.

    class-data : lt_eror type tt_eror,
                 ls_resp type ty_resp,
                 lt_resp type tt_resp,
                 ls_data type ty_mat_sync,
                 lt_data type tt_mat_sync.

    INTERFACES : if_apj_dt_exec_object, if_apj_rt_exec_object, if_oo_adt_classrun .

    METHODS:    constructor,
                mat_sync    "IMPORTING it_parameters TYPE if_apj_rt_exec_object=>tt_templ_val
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
                                 CHANGING ep_data TYPE ty_resp.
ENDCLASS.



CLASS ZCL_JOB_MAT_SYNC IMPLEMENTATION.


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
                               header = cl_bali_header_setter=>create( object = 'ZALO_MAT_SYNC'
                                                                       subobject = 'ZALO_MAT_SYNC_SO'
                                                                       external_id = 'External ID' ) ) ##NO_TEXT.
      CATCH cx_bali_runtime into exc.
         DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( exc )->if_message~get_longtext( ).
        ##NO_HANDLER
    ENDTRY.
  ENDMETHOD.


  METHOD if_apj_rt_exec_object~execute.

    DATA: exc TYPE REF TO cx_apj_rt_content.
    TRY.
      mat_sync(  ).
      CATCH cx_apj_rt_content into exc.
         DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( exc )->if_message~get_longtext( ).
        ##NO_HANDLER
    ENDTRY.

  ENDMETHOD.


  METHOD if_apj_dt_exec_object~get_parameters.

  ENDMETHOD.


  METHOD mat_sync.
    TRY.
        add_text_to_app_log_or_console( i_text =  |Job Started on Date - { cl_abap_context_info=>get_system_date( ) }| severity = 'S' ) ##NO_TEXT.
      CATCH cx_bali_runtime into data(lx_brun).
         DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( lx_brun )->if_message~get_longtext( ).
    ENDTRY.

    SELECT a~SchedulingAgreement,
           b~SchedulingAgreementItem,
           b~Material
      FROM i_schedgagrmthdrapi01 as a
     inner join I_SchedgAgrmtItmApi01 as b
        on b~SchedulingAgreement eq a~SchedulingAgreement
     WHERE b~Material is not initial
      INTO TABLE @DATA(lt_schd_item).

    if lt_schd_item is not initial.
        select Product,
               Plant
          from I_ProductPlantBasic "#EC CI_NOWHERE
           for all entries in @lt_schd_item
         where Product eq @lt_schd_item-Material
          into table @data(lt_marc).
    endif.

    SELECT a~PurchaseOrder,
           a~PurchaseOrderItem,
           a~Material,
           a~Plant
      FROM I_PurchaseOrderItemAPI01 as a
     inner join I_PurchaseOrderAPI01 as b
        on b~PurchaseOrder eq a~PurchaseOrder
     WHERE b~PurchaseOrderType not in ( 'ZSER' , 'ZDSR' , 'ZRET', 'ZAMO', 'ZCAP' )
       and Material is not initial
       and a~IsCompletelyDelivered eq ''
      INTO TABLE @DATA(lt_po_item).

    if lt_po_item is not initial.
        select Product,
               Plant
          from I_ProductPlantBasic "#EC CI_NOWHERE
           for all entries in @lt_po_item
         where Product eq @lt_po_item-Material
           and Plant eq @lt_po_item-Plant
        appending table @lt_marc.
    endif.

    lt_data = VALUE tt_mat_sync( for ls_marc in lt_marc ( material = ls_marc-Product
                                                          plant = ls_marc-Plant ) ).

    if lt_marc is not initial.
        data(lv_resp) = zcl_data_sync=>mat_sync( ip_table = lt_data ).

        if lv_resp is not initial.
            call method zcl_job_mat_sync=>json_data
              EXPORTING
                ip_json = lv_resp
              CHANGING
                ep_data = ls_resp.

            if ls_resp is not initial.
                if ls_resp-status eq '200'.
                    TRY.
                        add_text_to_app_log_or_console( i_text =  |Data Synced to Portal Successfully| severity = 'S' ) ##NO_TEXT.
                      CATCH cx_bali_runtime into lx_brun.
                         exception_message = cl_message_helper=>get_latest_t100_exception( lx_brun )->if_message~get_longtext( ).
                    ENDTRY.

                    if ls_resp-add_items is not initial.
                        loop at ls_resp-add_items into data(ls_add).
                            TRY.
                                add_text_to_app_log_or_console( i_text =  |Data of Material - { ls_add } is added to Portal| severity = 'S' ) ##NO_TEXT.
                              CATCH cx_bali_runtime into lx_brun.
                                 exception_message = cl_message_helper=>get_latest_t100_exception( lx_brun )->if_message~get_longtext( ).
                            ENDTRY.
                            clear : ls_add.
                        endloop.
                    endif.

                    if ls_resp-update_items is not initial.
                        loop at ls_resp-update_items into data(ls_updt).
                            TRY.
                                add_text_to_app_log_or_console( i_text =  |Data of Material - { ls_updt } is Updated to Portal| severity = 'S' ) ##NO_TEXT.
                              CATCH cx_bali_runtime into lx_brun.
                                 exception_message = cl_message_helper=>get_latest_t100_exception( lx_brun )->if_message~get_longtext( ).
                            ENDTRY.
                            clear : ls_updt.
                        endloop.
                    endif.
                else.
                    TRY.
                        add_text_to_app_log_or_console( i_text =  |Error in Data Sync with Status { ls_resp-status }| severity = 'E' ) ##NO_TEXT.
                      CATCH cx_bali_runtime into lx_brun.
                         exception_message = cl_message_helper=>get_latest_t100_exception( lx_brun )->if_message~get_longtext( ).
                    ENDTRY.
                endif.
            endif.
        endif.
    endif.
    free : ls_resp, lt_data, lt_marc, lt_schd_item, lt_po_item.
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
