CLASS lhc_ZI_PURCHASE_VCHR_HEAD DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zi_purchase_vchr_head RESULT result.

    METHODS read FOR READ
      IMPORTING keys FOR READ zi_purchase_vchr_head RESULT result.

    METHODS lock FOR LOCK
      IMPORTING keys FOR LOCK zi_purchase_vchr_head.

    METHODS priview FOR MODIFY
      IMPORTING keys FOR ACTION zi_purchase_vchr_head~priview RESULT result.

    METHODS zip FOR MODIFY
      IMPORTING keys FOR ACTION zi_purchase_vchr_head~zip RESULT result.

ENDCLASS.

CLASS lhc_ZI_PURCHASE_VCHR_HEAD IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD read.
  DATA(lo_read) = NEW zcl_purchase_voucher(  ).

    CALL METHOD lo_read->read
      EXPORTING
        keys     = keys
      CHANGING
        result   = result
        failed   = failed
        reported = reported.
  ENDMETHOD.

  METHOD lock.
  ENDMETHOD.

  METHOD priview.
    DATA(lo_priview) = NEW zcl_purchase_voucher(  ).

    CALL METHOD lo_priview->priview1
      EXPORTING
        keys     =  keys
      CHANGING
        result   = result
        mapped   = mapped
        failed   = failed
        reported = reported.
  ENDMETHOD.

  METHOD zip.
   DATA(lo_print) = NEW zcl_purchase_voucher(  ).

    CALL METHOD lo_print->print_doc
      EXPORTING
        keys     =   keys
      CHANGING
        result   = result
        mapped   = mapped
        failed   = failed
        reported = reported.
      .

  ENDMETHOD.

ENDCLASS.

CLASS lsc_ZI_PURCHASE_VCHR_HEAD DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS finalize REDEFINITION.

    METHODS check_before_save REDEFINITION.

    METHODS save REDEFINITION.

    METHODS cleanup REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_ZI_PURCHASE_VCHR_HEAD IMPLEMENTATION.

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
