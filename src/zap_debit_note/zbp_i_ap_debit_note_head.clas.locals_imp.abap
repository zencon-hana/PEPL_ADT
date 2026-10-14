CLASS lhc_zi_ap_debit_note_head DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PUBLIC SECTION.
    CLASS-DATA gt_pending TYPE TABLE OF zvendor_db_note.
    CLASS-DATA gt_pending_update TYPE TABLE OF zvendor_db_note.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zi_ap_debit_note_head RESULT result.

    METHODS read FOR READ
      IMPORTING keys FOR READ zi_ap_debit_note_head RESULT result.

    METHODS lock FOR LOCK
      IMPORTING keys FOR LOCK zi_ap_debit_note_head.

    METHODS priview FOR MODIFY
      IMPORTING keys FOR ACTION zi_ap_debit_note_head~priview RESULT result.

    METHODS zip FOR MODIFY
      IMPORTING keys FOR ACTION zi_ap_debit_note_head~zip RESULT result.
    METHODS remark FOR MODIFY
      IMPORTING keys FOR ACTION zi_ap_debit_note_head~remark.

ENDCLASS.

CLASS lhc_zi_ap_debit_note_head IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD read.
    DATA(lo_read) = NEW zcl_ap_dbnt_note( ).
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
    DATA(lo_priview) = NEW zcl_ap_dbnt_note(  ).
    CALL METHOD lo_priview->priview1
      EXPORTING
        keys     = keys
      CHANGING
        result   = result
        mapped   = mapped
        failed   = failed
        reported = reported.
  ENDMETHOD.

  METHOD zip.
    DATA(lo_print) = NEW zcl_ap_dbnt_note(  ).
    CALL METHOD lo_print->print_doc
      EXPORTING
        keys     = keys
      CHANGING
        result   = result
        mapped   = mapped
        failed   = failed
        reported = reported.
  ENDMETHOD.

  METHOD remark.
    LOOP AT keys INTO DATA(ls_key).
      DATA(ls_param) = ls_key-%param.

      APPEND VALUE zvendor_db_note(
        accountingdocument  = ls_key-accountingdocument
        fiscalyear          = ls_key-fiscalyear
        companycode         = ls_key-companycode
        note =  ls_param-remark


        last_changed_by = sy-uname
      ) TO lhc_zi_ap_debit_note_head=>gt_pending_update.

      APPEND VALUE #( %key = ls_key-%key ) TO mapped-zi_ap_debit_note_head.
    ENDLOOP.
  ENDMETHOD.

ENDCLASS.

CLASS lsc_zi_ap_debit_note_head DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS finalize REDEFINITION.

    METHODS check_before_save REDEFINITION.

    METHODS save REDEFINITION.

    METHODS cleanup REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_zi_ap_debit_note_head IMPLEMENTATION.

  METHOD finalize.
  ENDMETHOD.

  METHOD check_before_save.
  ENDMETHOD.

  METHOD save.
   IF  lhc_zi_ap_debit_note_head=>gt_pending_update IS NOT INITIAL.
      DATA ls_note TYPE zvendor_db_note.

      LOOP AT lhc_zi_ap_debit_note_head=>gt_pending_update INTO DATA(ls_upd).

        GET TIME STAMP FIELD DATA(lv_ts).

        CLEAR ls_note.

        ls_note-accountingdocument = ls_upd-accountingdocument.
        ls_note-fiscalyear         = ls_upd-fiscalyear.
        ls_note-companycode        = ls_upd-companycode.
        ls_note-note               = ls_upd-note.
        ls_note-last_changed_by    = ls_upd-last_changed_by.
        ls_note-last_changed_at    = lv_ts.


        SELECT SINGLE
          FROM zvendor_db_note
          FIELDS accountingdocument
          WHERE accountingdocument = @ls_upd-accountingdocument
            AND fiscalyear         = @ls_upd-fiscalyear
            AND companycode        = @ls_upd-companycode
          INTO @DATA(lv_accountingdocument).

        IF sy-subrc = 0.


          UPDATE zvendor_db_note
             SET note            = @ls_note-note,
                 last_changed_by = @ls_note-last_changed_by,
                 last_changed_at = @ls_note-last_changed_at
           WHERE accountingdocument = @ls_note-accountingdocument
             AND fiscalyear         = @ls_note-fiscalyear
             AND companycode        = @ls_note-companycode.

        ELSE.
          INSERT zvendor_db_note FROM @ls_note.
        ENDIF.
      ENDLOOP.

      CLEAR lhc_zi_ap_debit_note_head=>gt_pending_update.
    ENDIF.
  ENDMETHOD.

  METHOD cleanup.
  ENDMETHOD.

  METHOD cleanup_finalize.
  ENDMETHOD.

ENDCLASS.
