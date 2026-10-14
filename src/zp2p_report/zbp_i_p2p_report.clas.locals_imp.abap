CLASS lhc_zi_p2p_report DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      keys REQUEST requested_authorizations FOR zi_p2p_report RESULT result.

    METHODS read FOR READ
       keys FOR READ zi_p2p_report RESULT result.

    METHODS lock FOR LOCK
       keys FOR LOCK zi_p2p_report.

ENDCLASS.

CLASS lhc_zi_p2p_report IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD read.

  ENDMETHOD.

  METHOD lock.
  ENDMETHOD.

ENDCLASS.

CLASS lsc_zi_p2p_report DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS finalize REDEFINITION.

    METHODS check_before_save REDEFINITION.

    METHODS save REDEFINITION.

    METHODS cleanup REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_zi_p2p_report IMPLEMENTATION.

  METHOD finalize.
  ENDMETHOD.

  METHOD check_before_save.
  ENDMETHOD.

  METHOD save.
*    MODIFY ENTITIES OF zi_p2p_report
*    IN LOCAL MODE
*    ENTITY zi_p2p_report
*    UPDATE FIELDS ( Status )
*    WITH VALUE #(
*        FOR ls_data IN lt_data
*        (
*            %key = ls_data-%key
*
*            Status = COND #(
*                WHEN ls_data-grnacttime IS NOT INITIAL
*                     AND ls_data-grnacttime <= ls_data-grnplannedtime
*                  THEN 'Completed'
*
*                WHEN ls_data-grnacttime IS NOT INITIAL
*                     AND ls_data-grnacttime > ls_data-grnplannedtime
*                  THEN 'Complete with Delay'
*
*                WHEN ls_data-grnacttime IS INITIAL
*                     AND lv_now < ls_data-grnplannedtime
*                  THEN 'Pending'
*
*                WHEN ls_data-grnacttime IS INITIAL
*                     AND lv_now >= ls_data-grnplannedtime
*                  THEN 'Due'
*
*                ELSE ''
*            )
*        )
*    )
*    REPORTED DATA(lt_reported)
*    FAILED   DATA(lt_failed).
  ENDMETHOD.

  METHOD cleanup.
  ENDMETHOD.

  METHOD cleanup_finalize.
  ENDMETHOD.

ENDCLASS.
