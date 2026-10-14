CLASS zcl_excel_schedule_upld DEFINITION
  PUBLIC
  INHERITING FROM zcl_excel_process
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
  PROTECTED SECTION.
  METHODS: perform REDEFINITION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_EXCEL_SCHEDULE_UPLD IMPLEMENTATION.


  METHOD perform.

  DATA : lt_UPLD TYPE TABLE OF zst_schd_upld.
  lt_upld = CORRESPONDING #( ct_excel_data ).


loop at lt_upld into data(ls_upld).
*    -- Read existing Schedule Line data
    READ ENTITY I_SchedgLineTP_2
      ALL FIELDS WITH VALUE #(
                        ( %key-SchedulingAgreement        = ls_upld-ponum
                          %key-SchedulingAgreementItem    = ls_upld-poitm
                          %key-ScheduleLine               = '0001' ) )
      RESULT DATA(lt_schd_line).

*    -- Update ScheduleLineOrderQuantity field, for example
    DATA: lt_schedline_update TYPE TABLE FOR UPDATE I_SchedgLineTP_2.

    APPEND INITIAL LINE TO lt_schedline_update ASSIGNING FIELD-SYMBOL(<ls_schedline_upd>).
    <ls_schedline_upd>                                    = CORRESPONDING #(  lt_schd_line[ 1 ] ).
    <ls_schedline_upd>-ScheduleLineOrderQuantity          = ls_upld-schqty.
*    <ls_schedline_upd>-ScheduleLineDeliveryDate           = ls_upld-deldate.
*

    <ls_schedline_upd>-%control-ScheduleLineOrderQuantity = if_abap_behv=>mk-on.
*      <ls_schedline_upd>-%control-ScheduleLineOrderQuantity = if_abap_behv=>mk-on.

    MODIFY ENTITIES OF I_SchedgAgrmtHdrTP_2
      ENTITY PurSchedgAgrmtItmScheduleLine
        UPDATE FROM lt_schedline_update
      FAILED DATA(ls_failed)
      REPORTED DATA(ls_reported).

    COMMIT ENTITIES
      RESPONSE OF I_SchedgAgrmtHdrTP_2
        FAILED DATA(ls_failed_late)
        REPORTED DATA(ls_reported_late).
        endloop.
  ENDMETHOD.
ENDCLASS.
