CLASS lhc_zi_po_amedement DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zi_po_amedement RESULT result.

    METHODS read FOR READ
      IMPORTING keys FOR READ zi_po_amedement RESULT result.

    METHODS lock FOR LOCK
      IMPORTING keys FOR LOCK zi_po_amedement.

    METHODS priview FOR MODIFY
      IMPORTING keys FOR ACTION zi_po_amedement~priview RESULT result.

    METHODS zip FOR MODIFY
      IMPORTING keys FOR ACTION zi_po_amedement~zip RESULT result.

ENDCLASS.

CLASS lhc_zi_po_amedement IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD read.
     data(lo_read) =  new zcl_po_amdement( ).
  call METHOD lo_read->read
    EXPORTING
      keys     = keys
    CHANGING
      result   = result
      failed   = failed
      reported =  reported.
  ENDMETHOD.

  METHOD lock.
  ENDMETHOD.

  METHOD priview.
       DATA(lo_priview) = NEW zcl_po_amdement( ).
   call METHOD lo_priview->priview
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
        data(lo_zip) = new zcl_po_amdement( ).
    call METHOD lo_Zip->zip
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

CLASS lsc_zi_po_amedement DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS finalize REDEFINITION.

    METHODS check_before_save REDEFINITION.

    METHODS save REDEFINITION.

    METHODS cleanup REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_zi_po_amedement IMPLEMENTATION.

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
