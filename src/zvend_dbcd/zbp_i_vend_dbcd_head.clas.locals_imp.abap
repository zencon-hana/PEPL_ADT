CLASS lhc_zi_vend_dbcd_head DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zi_vend_dbcd_head RESULT result.

    METHODS read FOR READ
      IMPORTING keys FOR READ zi_vend_dbcd_head RESULT result.

    METHODS lock FOR LOCK
      IMPORTING keys FOR LOCK zi_vend_dbcd_head.

    METHODS priview FOR MODIFY
      IMPORTING keys FOR ACTION zi_vend_dbcd_head~priview RESULT result.

    METHODS zip FOR MODIFY
      IMPORTING keys FOR ACTION zi_vend_dbcd_head~zip RESULT result.

ENDCLASS.

CLASS lhc_zi_vend_dbcd_head IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD read.
    DATA(lo_read) =  NEW zcl_vend_debit_credit( ).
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

    DATA lt_invoices TYPE TABLE FOR READ RESULT zi_vend_dbcd_head.


*    DATA lt_invoices TYPE TABLE FOR READ RESULT zi_vend_dbcd_head.
    IF lt_invoices IS INITIAL.

    ENDIF.
 DATA: lv_var TYPE i.
 data : lv_materialdoc type I_MaterialDocumentHeader_2-MaterialDocument,
        lv_supplier type I_SupplierInvoiceAPI01-SupplierInvoice,
        lv_fisc     type I_SupplierInvoiceAPI01-FiscalYear,
        lv_dte      type I_SupplierInvoiceAPI01-PostingDate.

  loop at keys into data(lw_keys)      .
     lv_materialdoc = lw_keys-MaterialDocument.
     lv_supplier = lw_keys-SupplierInvoice.
     lv_fisc = lw_keys-FiscalYear.
     lv_dte = lw_keys-PostingDate.
    clear : lw_keys.
  endloop.


*READ ENTITIES OF zi_vend_dbcd_head
*  IN LOCAL MODE
*  ENTITY zi_vend_dbcd_head
*  ALL FIELDS
*  WITH CORRESPONDING #( keys )
*  RESULT lt_invoices.

if lv_materialdoc is initial.
   READ ENTITIES OF zi_vend_dbcd_head
    IN LOCAL MODE
    ENTITY zi_vend_dbcd_head
    ALL FIELDS
    WITH VALUE #(
      (
        SupplierInvoice = lv_supplier
        FiscalYear      = lv_fisc
        PostingDate     = lv_dte

      )
    )
    RESULT lt_invoices.

 else.

     READ ENTITIES OF zi_vend_dbcd_head
    IN LOCAL MODE
    ENTITY zi_vend_dbcd_head
    ALL FIELDS
    WITH VALUE #(
      (
        SupplierInvoice = lv_supplier
        FiscalYear      = lv_fisc
        PostingDate     = lv_dte
        MaterialDocument = lv_materialdoc
      )
    )
    RESULT lt_invoices.

 endif.
LOOP AT lt_invoices INTO DATA(ls_inv).

  IF ls_inv-materialdocument IS INITIAL and ( ls_inv-GoodsMovementType NE '161' OR ls_inv-PurchaseOrderType ne 'ZRET ').

    lv_var = 1.

    APPEND VALUE #(
      %tky = ls_inv-%tky
      %msg = new_message_with_text(
                severity = if_abap_behv_message=>severity-error
                text     = 'Material Document is not created for this invoice'
             )
    ) TO reported-zi_vend_dbcd_head.


    APPEND VALUE #(
      %tky = ls_inv-%tky
    ) TO failed-zi_vend_dbcd_head.

    RETURN.

  ENDIF.

ENDLOOP.

DATA(lo_priview) = NEW zcl_vend_debit_credit( ).

IF lv_var NE 1.

  TRY.
      CALL METHOD lo_priview->priview
        EXPORTING
          keys     = keys
        CHANGING
          result   = result
          mapped   = mapped
          failed   = failed
          reported = reported.

    CATCH cx_fp_form_reader INTO DATA(lx_read).
  ENDTRY.

ENDIF.
  ENDMETHOD.

  METHOD zip.
    DATA(lo_zip) = NEW zcl_vend_debit_credit( ).
    CALL METHOD lo_zip->zip
      EXPORTING
        keys     = keys
      CHANGING
        result   = result
        mapped   = mapped
        failed   = failed
        reported = reported.
  ENDMETHOD.

ENDCLASS.

CLASS lsc_zi_vend_dbcd_head DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS finalize REDEFINITION.

    METHODS check_before_save REDEFINITION.

    METHODS save REDEFINITION.

    METHODS cleanup REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_zi_vend_dbcd_head IMPLEMENTATION.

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
