CLASS zcl_excel_process DEFINITION
  PUBLIC

  CREATE PUBLIC .

  PUBLIC SECTION.
** Types Declaration
    TYPES: ltt_logs TYPE TABLE OF zexcel_child.

** call method
    METHODS: start_process
      IMPORTING iv_excel_structure TYPE zi_excel_config-processedtypeexcelstructure
                is_excel_header    TYPE zi_excel_header
      EXPORTING et_logs            TYPE ltt_logs.

** Updates Logs
    METHODS: update_logs.

  PROTECTED SECTION.
** Get Data
    METHODS: get_data
      IMPORTING iv_file       TYPE zexcel_config-default_template
      CHANGING  ct_excel_data TYPE table.

** Add Message to show in Fiori App
    METHODS: add_message
      IMPORTING iv_type    type zexcel_child-type
                iv_rows    TYPE zi_excel_child-rowno
                iv_message TYPE string.
** Start Process
    METHODS: perform
      EXPORTING et_logs       TYPE ltt_logs
      CHANGING  ct_excel_data TYPE table.
  PRIVATE SECTION.

** Data Declaration
    DATA: gs_excel_data   TYPE zi_excel_header.
    CLASS-DATA: gt_logs      TYPE STANDARD TABLE OF zexcel_child.

ENDCLASS.



CLASS ZCL_EXCEL_PROCESS IMPLEMENTATION.


  METHOD get_data.
    IF iv_file IS NOT INITIAL.
      TRY.
** Read the Work-sheet
          DATA(lo_worksheet) = xco_cp_xlsx=>document->for_file_content( iv_file
                               )->read_access( )->get_workbook( )->worksheet->at_position( 1 ).

** Get the Pattern
          DATA(lo_selection) = xco_cp_xlsx_selection=>pattern_builder->simple_from_to(
                                )->from_row( xco_cp_xlsx=>coordinate->for_numeric_value( 2 )
                                )->get_pattern( ).

** Get the excel data in the
          lo_worksheet->select( lo_selection )->row_stream( )->operation->write_to( REF #( ct_excel_data ) )->execute( ).
        CATCH cx_root INTO DATA(lx_obj).

** if any error report it
          add_message( iv_type   = 'E'
                       iv_rows    = 'HDR'
                       iv_message = lx_obj->get_text(  ) ).

      ENDTRY.
    ENDIF.
  ENDMETHOD.


  METHOD perform.
** Start the process

  ENDMETHOD.


  METHOD add_message.
** Add message
    TRY.
        APPEND VALUE #( id      = gs_excel_data-id
                        child_id = cl_uuid_factory=>create_system_uuid(  )->create_uuid_x16(  )
                        type     = iv_type
                        row_no   = iv_rows
                        message = CONV #( iv_message ) ) TO gt_logs.
      CATCH cx_uuid_error.
        "handle exception
    ENDTRY.
  ENDMETHOD.


  METHOD update_logs.

    TRY.
** Get an instance of your lock object
        DATA(lo_lock) = cl_abap_lock_object_factory=>get_instance( iv_name = 'EZ_EXCEL_PROCESS' ).

** Set the lock (Enqueue)
        lo_lock->enqueue( _wait = abap_true
                          it_parameter = VALUE #(  ( name = 'ID' value = REF #( gt_logs[ 1 ]-id )  ) ) ).

** Update the logs
        MODIFY zexcel_child FROM TABLE @gt_logs.

** Release the Lock
        lo_lock->dequeue( ) .
      CATCH cx_abap_lock_failure cx_abap_foreign_lock INTO DATA(lx_lock).
        DATA(lv_message) = lx_lock->get_text( ).
** if any error report it
        add_message( iv_type   = 'E'
                     iv_rows    = 'HDR'
                     iv_message = lv_message ).

    ENDTRY.
  ENDMETHOD.


  METHOD start_process.
** Prepare Internal table
    DATA: lr_table_ref  TYPE REF TO data.
**Move Excel Header
    gs_excel_data = is_excel_header.
    TRY.
** Create the dynamic data object
        CREATE DATA lr_table_ref TYPE TABLE OF (iv_excel_structure).

** Assign the reference to a field symbol to use it
        ASSIGN lr_table_ref->* TO FIELD-SYMBOL(<lt_itab>).

** Get Data
        get_data( EXPORTING iv_file      = is_excel_header-excelupload
                  CHANGING ct_excel_data = <lt_itab>  ).

** Perform
        perform( IMPORTING et_logs = et_logs
                 CHANGING ct_excel_data = <lt_itab>
                   ).

      CATCH cx_sy_create_data_error cx_root INTO DATA(lx_obj).

** if any error report it
        add_message( iv_type   = 'E'
                     iv_rows    = 'HDR'
                     iv_message = lx_obj->get_text(  ) ).
    ENDTRY.
  ENDMETHOD.
ENDCLASS.
