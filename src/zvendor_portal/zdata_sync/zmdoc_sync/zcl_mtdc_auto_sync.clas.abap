CLASS zcl_mtdc_auto_sync DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    TYPES : ty_severity TYPE c LENGTH 1.

    TYPES : BEGIN OF ty_resp,
              status            TYPE string,
              add_mdoc_items    TYPE string_table,
              update_mdoc_items TYPE string_table,
            END OF ty_resp.
    TYPES: tt_eror TYPE string_table,
           tt_resp TYPE STANDARD TABLE OF ty_resp WITH DEFAULT KEY.

    CONSTANTS : wait_time_in_seconds          TYPE i      VALUE 5,
                date_range                    TYPE string  VALUE 'BUDAT',
                application_log_object_name   TYPE if_bali_object_handler=>ty_object VALUE 'ZGR_DATA_SYNC_LOG',
                application_log_sub_obj1_name TYPE if_bali_object_handler=>ty_object VALUE 'ZGR_DATA_SYNC_LOG'.


    CLASS-DATA : it_eror TYPE tt_eror,
                 wa_resp TYPE ty_resp,
                 it_resp TYPE tt_resp.

    INTERFACES if_apj_dt_exec_object .
    INTERFACES if_apj_rt_exec_object .
    INTERFACES if_oo_adt_classrun .

    METHODS constructor.
    METHODS: mdoc_sync
      IMPORTING it_parameters TYPE if_apj_rt_exec_object=>tt_templ_val
      RAISING   cx_apj_rt_content.
*INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
    METHODS add_text_to_app_log_or_console
      IMPORTING
        i_text   TYPE cl_bali_free_text_setter=>ty_text
        severity TYPE ty_severity
      RAISING
        cx_bali_runtime.
    DATA out TYPE REF TO if_oo_adt_classrun_out.
    DATA application_log TYPE REF TO if_bali_log .
    DATA budat TYPE if_apj_dt_exec_object=>tt_templ_def.

    CLASS-METHODS : json_data   IMPORTING ip_json TYPE string
                                CHANGING  ep_data TYPE ty_resp.
ENDCLASS.



CLASS ZCL_MTDC_AUTO_SYNC IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    me->out = out.
    "test run of application job
    "since application job cannot be debugged we test it via F9

    DATA  et_parameters TYPE if_apj_rt_exec_object=>tt_templ_val  .
    DATA : sdate TYPE budat,
           edate TYPE budat.

*    edate = cl_abap_context_info=>get_system_date( ).
*    sdate = edate - 1.
*
*    et_parameters = VALUE #(
*        (
*          selname = date_range
*          kind = if_apj_dt_exec_object=>select_option
*          sign = 'I'
*          option = 'BT'
*          low = sdate
*          high = edate
*         )
*          ).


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
                               header = cl_bali_header_setter=>create( object = 'ZGR_DATA_SYNC_LOG'
                                                                       subobject = 'ZGR_DATA_SYNC_LOG'
                                                                       external_id = 'External ID' ) ) ##NO_TEXT.
      CATCH cx_bali_runtime INTO exc.
        DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( exc )->if_message~get_longtext( ).
        ##NO_HANDLER
    ENDTRY.
  ENDMETHOD.


  METHOD if_apj_rt_exec_object~execute.
    DATA: exc TYPE REF TO cx_apj_rt_content.
    TRY.
        mdoc_sync( it_parameters = it_parameters ).
      CATCH cx_apj_rt_content INTO exc.
        DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( exc )->if_message~get_longtext( ).
        ##NO_HANDLER
    ENDTRY.
  ENDMETHOD.


  METHOD if_apj_dt_exec_object~get_parameters.
    et_parameter_def = VALUE #(
     (
         selname = date_range
         kind = if_apj_dt_exec_object=>select_option
         datatype = 'D'
         length  = 8
         param_text = date_range
         changeable_ind = abap_true


        )
      ).

  ENDMETHOD.


  METHOD mdoc_sync.
    DATA : lv_sdate TYPE budat,
           lv_edate TYPE budat,
           lv_resp  TYPE string,
           exc      TYPE REF TO cx_bali_runtime,
           exc_1    TYPE REF TO cx_bali_runtime,
           exc_2    TYPE REF TO cx_bali_runtime,
           exc_3    TYPE REF TO cx_bali_runtime,
           exc_4    TYPE REF TO cx_bali_runtime.

*    READ TABLE it_parameters INTO DATA(wa_param) INDEX 1.
*    IF wa_param IS NOT INITIAL.
    lv_sdate = cl_abap_context_info=>get_system_date( ) - 31."wa_param-low.
    lv_edate = cl_abap_context_info=>get_system_date( ).

    TRY.
        add_text_to_app_log_or_console( i_text =  |Date Range from - { lv_sdate } to { lv_edate } |
                                        severity = 'S' ) ##NO_TEXT.
      CATCH cx_bali_runtime INTO exc_1.
        DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( exc_1 )->if_message~get_longtext( ).
    ENDTRY.

    CALL METHOD zcl_data_sync=>mdoc_cncl_sync
      EXPORTING
        ip_sdat = lv_sdate
        ip_edat = lv_edate
      IMPORTING
        ep_resp = lv_resp
        ep_eror = it_eror
        ep_cngr = DATA(it_cngr).

    IF it_eror IS NOT INITIAL.
      LOOP AT it_eror INTO DATA(wa_eror).
        TRY.
            add_text_to_app_log_or_console( i_text = |{ wa_eror }|
                                            severity = 'E' ).
          CATCH cx_bali_runtime INTO exc .
            exception_message = cl_message_helper=>get_latest_t100_exception( exc )->if_message~get_longtext( ).
            ##NO_HANDLER
        ENDTRY.
        CLEAR : wa_eror.
      ENDLOOP.
    ENDIF.

    IF it_cngr IS NOT INITIAL.
      LOOP AT it_cngr INTO DATA(wa_cngr).
        TRY.
            add_text_to_app_log_or_console( i_text = |GR - { wa_cngr-mblnr } cannot be synced as GE { wa_cngr-zrgno } is Active. |
                                            severity = 'E' ) ##NO_TEXT.
          CATCH cx_bali_runtime INTO exc .
            exception_message = cl_message_helper=>get_latest_t100_exception( exc )->if_message~get_longtext( ).
            ##NO_HANDLER
        ENDTRY.
        CLEAR : wa_cngr.
      ENDLOOP.
    ENDIF.

    IF lv_resp IS NOT INITIAL.
      CALL METHOD zcl_mtdc_auto_sync=>json_data
        EXPORTING
          ip_json = lv_resp
        CHANGING
          ep_data = wa_resp.

      IF wa_resp IS NOT INITIAL.
        TRY.
            IF wa_resp-status EQ '200'.
              add_text_to_app_log_or_console( i_text = |Status - { wa_resp-status } |
                                              severity = 'S' ) ##NO_TEXT.
            ELSEIF wa_resp-status NE '200'.
              add_text_to_app_log_or_console( i_text = |Status - { wa_resp-status } |
                                              severity = 'E' ) ##NO_TEXT.
            ENDIF.
          CATCH cx_bali_runtime INTO exc_1.
            exception_message = cl_message_helper=>get_latest_t100_exception( exc_1 )->if_message~get_longtext( ).
            ##NO_HANDLER
        ENDTRY.

        IF wa_resp-add_mdoc_items IS NOT INITIAL.
          LOOP AT wa_resp-add_mdoc_items INTO DATA(ls_add).
            TRY.
                add_text_to_app_log_or_console( i_text = |GR Sync Data Added - { ls_add } |
                                                severity = 'S' ) ##NO_TEXT.
              CATCH cx_bali_runtime INTO exc_2.
                exception_message = cl_message_helper=>get_latest_t100_exception( exc_2 )->if_message~get_longtext( ).
                ##NO_HANDLER
            ENDTRY.
            CLEAR : ls_add.
          ENDLOOP.
        ENDIF.

        IF wa_resp-update_mdoc_items IS NOT INITIAL.
          LOOP AT wa_resp-update_mdoc_items INTO DATA(ls_updt).
            TRY.
                add_text_to_app_log_or_console( i_text = |GR Sync Data Updated - { ls_updt } |
                                                severity = 'S' ) ##NO_TEXT.
              CATCH cx_bali_runtime INTO exc_3.
                exception_message = cl_message_helper=>get_latest_t100_exception( exc_3 )->if_message~get_longtext( ).
                ##NO_HANDLER
            ENDTRY.
            CLEAR : ls_updt.
          ENDLOOP.
        ENDIF.
      ENDIF.
    ENDIF.
*    ENDIF.
    CLEAR : lv_sdate, lv_edate, lv_resp, wa_resp.
    FREE : it_eror, it_cngr.
  ENDMETHOD.


  METHOD add_text_to_app_log_or_console.
    DATA : lv_severity TYPE ty_severity.

    IF sy-batch = abap_true.
      lv_severity = severity.

      CASE lv_severity.
        WHEN 'S'.
          DATA(application_log_free_text) = cl_bali_free_text_setter=>create( severity = if_bali_constants=>c_severity_status
                                                                                  text = i_text ).
        WHEN 'E'.
          application_log_free_text = cl_bali_free_text_setter=>create( severity = if_bali_constants=>c_severity_error
                                                                            text = i_text ).
        WHEN 'W'.
          application_log_free_text = cl_bali_free_text_setter=>create( severity = if_bali_constants=>c_severity_warning
                                                                            text = i_text ).
      ENDCASE.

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

    CLEAR : lv_severity.
  ENDMETHOD.


  METHOD json_data.
    /ui2/cl_json=>deserialize(  EXPORTING   json = ip_json
                                            pretty_name = /ui2/cl_json=>pretty_mode-user_low_case
                                CHANGING    data = ep_data ).
  ENDMETHOD.
ENDCLASS.
