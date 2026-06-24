CLASS lhc_zi_sales_sched_agr_head DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zi_sales_sched_agr_head RESULT result.

    METHODS read FOR READ
      IMPORTING keys FOR READ zi_sales_sched_agr_head RESULT result.

    METHODS lock FOR LOCK
      IMPORTING keys FOR LOCK zi_sales_sched_agr_head.

    METHODS priview FOR MODIFY
      IMPORTING keys FOR ACTION zi_sales_sched_agr_head~priview RESULT result.

    METHODS zip FOR MODIFY
      IMPORTING keys FOR ACTION zi_sales_sched_agr_head~zip RESULT result.

ENDCLASS.

CLASS lhc_zi_sales_sched_agr_head IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD read.
  data(lo_read) = NEW ZCL_SALES_SCHED_AGR(  ).
  CALL METHOD lo_read->read
    EXPORTING
      keys     = keys
    CHANGING
      result   = result
      failed   = failed
      reported = reported
    .
  ENDMETHOD.

  METHOD lock.
  ENDMETHOD.

  METHOD priview.
    dATA(lo_priview) = new ZCL_SALES_SCHED_AGR(  ).
  call method lo_priview->priview
    EXPORTING
      keys     = keys
    CHANGING
      result   = result
      mapped   = mapped
      failed   = failed
      reported = reported
    .
  ENDMETHOD.

  METHOD zip.
    data(print_doc) = new  ZCL_SALES_SCHED_AGR(  ).
  call method print_doc->zip
    EXPORTING
      keys     = keys
    CHANGING
      result   = result
      mapped   = mapped
      failed   = failed
      reported = reported
    .
  ENDMETHOD.

ENDCLASS.

CLASS lsc_zi_sales_sched_agr_head DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS finalize REDEFINITION.

    METHODS check_before_save REDEFINITION.

    METHODS save REDEFINITION.

    METHODS cleanup REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_zi_sales_sched_agr_head IMPLEMENTATION.

  METHOD finalize.
  ENDMETHOD.

  METHOD check_before_save.
  ENDMETHOD.

  METHOD save.
  ENDMETHOD.

  METHOD cleanup.
  ENDMETHOD.

  METHOD cleanup_finalize.
  ENDMETHOD.

ENDCLASS.
