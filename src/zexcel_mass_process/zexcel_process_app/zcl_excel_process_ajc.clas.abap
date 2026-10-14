CLASS zcl_excel_process_ajc DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
*    INTERFACES if_apj_dt_exec_object.
*    INTERFACES if_apj_rt_exec_object.
    INTERFACES if_apj_rt_run.

    DATA md_hdr_uuid TYPE sysuuid_x16.
    DATA md_chd_uuid TYPE RANGE OF sysuuid_x16.
    DATA md_archieve TYPE abap_boolean.

    " Add this for ADT Testing (F9)
    INTERFACES if_oo_adt_classrun.


    CLASS-DATA go_log TYPE REF TO if_bali_log.

    " Start Process
    METHODS start_process
      IMPORTING iv_uuid TYPE sysuuid_x16
      EXPORTING eo_obj  TYPE REF TO zcl_excel_process.

    CLASS-METHODS: class_constructor.
  PROTECTED SECTION.
  PRIVATE SECTION.

    METHODS add_message
      IMPORTING
        iv_severity TYPE if_bali_constants=>ty_severity
        iv_msgid    TYPE symsgid
        iv_msgno    TYPE symsgno
        iv_var1     TYPE symsgv OPTIONAL
        iv_var2     TYPE symsgv OPTIONAL
        iv_var3     TYPE symsgv OPTIONAL
        iv_var4     TYPE symsgv OPTIONAL
      RAISING
        cx_bali_runtime.

    METHODS add_free_text
      IMPORTING
        iv_severity TYPE if_bali_constants=>ty_severity
        iv_text     TYPE string
      RAISING
        cx_bali_runtime.

    METHODS save_log
      RAISING
        cx_bali_runtime.
ENDCLASS.



CLASS ZCL_EXCEL_PROCESS_AJC IMPLEMENTATION.


  METHOD add_free_text.
** Add Free Text message to BALI
    CHECK go_log IS BOUND.
    go_log->add_item(
      item = cl_bali_free_text_setter=>create(
               severity = iv_severity
               text     = CONV #( iv_text ) ) ).
  ENDMETHOD.


  METHOD add_message.
** Add Message From Message Class
    CHECK go_log IS BOUND.
    go_log->add_item(
      item = cl_bali_message_setter=>create(
               severity  = iv_severity
               id        = iv_msgid
               number    = iv_msgno
               variable_1 = iv_var1
               variable_2 = iv_var2
               variable_3 = iv_var3
               variable_4 = iv_var4 ) ).
  ENDMETHOD.


  METHOD save_log.
** Save All the Message
    CHECK go_log IS BOUND.
    cl_bali_log_db=>get_instance( )->save_log( log                        = go_log
                                               assign_to_current_appl_job = abap_true ).
  ENDMETHOD.


  METHOD class_constructor.
** Initiate the BALI message Class
    TRY.
        go_log = cl_bali_log=>create_with_header(
                     header = cl_bali_header_setter=>create(
                                object    = 'ZEXCEL_UPLOAD'
                                subobject = 'ZEXCEL_SUB_OBJECT' ) ).
      CATCH cx_bali_runtime.
        "handle exception
    ENDTRY.
  ENDMETHOD.


  METHOD if_apj_rt_run~execute.
*
** Data Declaration
    DATA: lv_header_id TYPE sysuuid_x16,
          lv_timestamp TYPE timestampl,
          lv_seconds   TYPE i.

** Process Started
    TRY.
        add_free_text( iv_severity = 'S' iv_text = 'Process Started' ).
      CATCH cx_bali_runtime.
    ENDTRY.

    IF md_hdr_uuid IS NOT INITIAL.
** Get the Parameter Value
      start_process( EXPORTING iv_uuid = md_hdr_uuid
                     IMPORTING eo_obj  = DATA(lo_obj) ).

** Update the Logs
      IF lo_obj IS BOUND.
        lo_obj->update_logs(  ).
      ENDIF.
    ELSE.
** UUID not found
      TRY.
          add_free_text( iv_severity = 'E' iv_text = 'UUID Not Found' ).
        CATCH cx_bali_runtime.
          "handle exception
      ENDTRY.
    ENDIF.

** Delete the OLD data
    IF md_archieve = abap_true.

** Get the Retention Days
      SELECT * FROM zi_excel_config
        WHERE retention_days IS NOT INITIAL
       INTO TABLE @DATA(lt_config).

      IF sy-subrc = 0.

** Loop in each process to get the retention days
        LOOP AT lt_config INTO DATA(ls_config).

** Get current time stamp
          TRY.
              CONVERT DATE cl_abap_context_info=>get_system_date(  )
                      INTO TIME STAMP lv_timestamp
                      TIME ZONE cl_abap_context_info=>get_user_time_zone(  ).

** Convert days to seconds
              lv_seconds = ls_config-retention_days * 86400.

** Subtract seconds from the time stamp
              DATA(lv_timestamp_fetch) = cl_abap_tstmp=>subtractsecs( tstmp   = lv_timestamp
                                                                      secs    = lv_seconds ).

** Get UUIDs to delete
              SELECT FROM zi_excel_header
               FIELDS id
               WHERE processedtype = @ls_config-processedtype
               AND   localcreatedat <= @lv_timestamp_fetch
               INTO TABLE @DATA(lt_id).

** Delete FIle
              IF sy-subrc = 0.

** Call the BO to delete the Records
                MODIFY ENTITIES OF zi_excel_header
                  ENTITY header
                  DELETE FROM CORRESPONDING #( lt_id )
                  ENTITY item
                  DELETE FROM CORRESPONDING #( lt_id ).

** Commit the Table
                COMMIT ENTITIES.

** Clear Variable
                CLEAR: lt_id, lv_seconds, lv_timestamp_fetch, lv_timestamp.

              ENDIF.

            CATCH cx_abap_context_info_error.
              "handle exception
          ENDTRY.
        ENDLOOP.
      ENDIF.
    ENDIF.
** Process Completed
    TRY.
        add_free_text( iv_severity = 'S' iv_text = 'Process Completed' ).
        save_log(  ).
      CATCH cx_bali_runtime.
    ENDTRY.
  ENDMETHOD.


  METHOD if_oo_adt_classrun~main.
    " Use the explicit Hex 16 type for the test variable
    DATA lv_uuid TYPE sysuuid_x16.

** Start the Process
    start_process( EXPORTING iv_uuid = lv_uuid
                   IMPORTING eo_obj  = DATA(lo_obj) ).

** Update Logs
    IF lo_obj IS BOUND.
      lo_obj->update_logs(  ).
    ENDIF.

  ENDMETHOD.


  METHOD start_process.

** Data declaration.
*    DATA lo_excel TYPE REF TO object .
    DATA lo_excel TYPE REF TO zcl_excel_process.
    DATA lt_logs TYPE STANDARD TABLE OF zexcel_child.
    CONSTANTS lc_method_name TYPE char13 VALUE 'START_PROCESS'.

** Update the File Status

    MODIFY ENTITIES OF zi_excel_header
    ENTITY header
    UPDATE FIELDS ( status )
    WITH VALUE #( ( %key      = VALUE #( id = iv_uuid )
                    %is_draft = '00'
                    status    = 'I'
                    %control-status = if_abap_behv=>mk-on ) ).

    COMMIT ENTITIES.

** Get Process Type
    SELECT SINGLE * FROM zi_excel_header
      WHERE id = @iv_uuid
      INTO @DATA(ls_excel_hdr).

** If no records found
    IF sy-subrc = 0.
      SELECT SINGLE * FROM zi_excel_config
       WHERE processedtype = @ls_excel_hdr-processedtype
       INTO @DATA(ls_excel_config).

      IF sy-subrc = 0.
        ls_excel_hdr-status = 'I'.

        TRY.
** Class object
            CREATE OBJECT lo_excel TYPE (ls_excel_config-processedclass).
** Call method
            CALL METHOD lo_excel->(lc_method_name)
              EXPORTING
                iv_excel_structure = ls_excel_config-processedtypeexcelstructure "'ZST_BOM_MASS_CREATION'
                is_excel_header    = ls_excel_hdr
              IMPORTING
                et_logs            = lt_logs.

          CATCH cx_sy_create_object_error cx_root INTO DATA(lx_create_error).
            DATA(lv_message) = lx_create_error->get_longtext(  ).
            TRY.
                add_free_text( iv_severity = 'E'
                               iv_text     = lv_message ).
              CATCH cx_bali_runtime.
                "handle exception
            ENDTRY.

        ENDTRY.
      ELSE.
** No Config Found for Process Type
        TRY.
            add_free_text( iv_severity = 'E'
                           iv_text     = |No Record Found for { ls_excel_hdr-processedtype }| ).
          CATCH cx_bali_runtime.
            "handle exception
        ENDTRY.
      ENDIF.
    ELSE.
** No Record Found against UUID
      TRY.
          add_free_text( iv_severity = 'E'
                         iv_text     = |No Record Found for { iv_uuid }| ).
        CATCH cx_bali_runtime.
          "handle exception
      ENDTRY.
    ENDIF.

** Return Object
    eo_obj = CAST #( lo_excel ).


** Update Completion Of Process

    MODIFY ENTITIES OF zi_excel_header
    ENTITY header
    UPDATE FIELDS ( status )
    WITH VALUE #( ( %key      = VALUE #( id = iv_uuid )
                    %is_draft = '00'
                    status    = 'C'
                    %control-status = if_abap_behv=>mk-on ) ).

    COMMIT ENTITIES.
  ENDMETHOD.
ENDCLASS.
