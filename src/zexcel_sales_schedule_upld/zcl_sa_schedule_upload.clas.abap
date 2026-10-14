
CLASS zcl_sa_schedule_upload DEFINITION
  PUBLIC
  INHERITING FROM zcl_excel_process
  FINAL
  CREATE PUBLIC.

  PROTECTED SECTION.
    METHODS perform REDEFINITION.

  PRIVATE SECTION.
    METHODS validate_row
      CHANGING
        cs_schedule TYPE zst_sales_schedule.

ENDCLASS.


CLASS zcl_sa_schedule_upload IMPLEMENTATION.

  METHOD perform.

    DATA:
      lt_schedule TYPE STANDARD TABLE OF zst_sales_schedule,
      ls_schedule TYPE zst_sales_schedule.

    FIELD-SYMBOLS:
      <ls_schedule> TYPE zst_sales_schedule.

    lt_schedule = CORRESPONDING #( ct_excel_data ).

    LOOP AT lt_schedule ASSIGNING <ls_schedule>.

      CLEAR <ls_schedule>-message.

      validate_row(
        CHANGING
          cs_schedule = <ls_schedule> ).

      IF <ls_schedule>-message IS NOT INITIAL.
        CONTINUE.
      ENDIF.

      "Do not set success until SAP confirms processing.
      "The SOAP request must be built using the actual WSDL
      "and its required message-header and business-data nodes.

      <ls_schedule>-message =
        'Validated; SOAP creation pending'.

    ENDLOOP.

    ct_excel_data = CORRESPONDING #( lt_schedule ).

    me->update_logs( ).

  ENDMETHOD.


  METHOD validate_row.

    IF cs_schedule-scheduling_agreement IS INITIAL.
      cs_schedule-message =
        'Scheduling Agreement is required'.
      RETURN.
    ENDIF.

*    IF cs_schedule-scheduling_agreement CN '0123456789'.
*      cs_schedule-message =
*        'Scheduling Agreement must contain digits only'.
*      RETURN.
*    ENDIF.

    IF cs_schedule-scheduling_agreement_item IS INITIAL.
      cs_schedule-message =
        'Scheduling Agreement Item is required'.
      RETURN.
    ENDIF.

    IF cs_schedule-scheduling_date IS INITIAL
       OR cs_schedule-scheduling_date = '00000000'.
      cs_schedule-message =
        'Scheduling Date is required'.
      RETURN.
    ENDIF.

    IF cs_schedule-scheduled_quantity <= 0.
      cs_schedule-message =
        'Scheduled Quantity must be greater than zero'.
      RETURN.
    ENDIF.

    "Actual quantity is an output field in this template.
    "Do not treat it as proof that SAP created the schedule line.

  ENDMETHOD.

ENDCLASS.

