@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for Invoice'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZZ1_i_INVOICE_LIST2
  as select from zz1_i_vpr_item_inv // as _vpritem

{
  key Zprid,
  key ebeln,
  key ebelp,
  key belnr,
  key buzei,
  key gjahr,
      tbtkz,
      xrech,
      mwskz,
      xblnr,
      bldat,
      shkzg,
      matnr,
      lfbnr,
      lfpos,
      lfgja,
      plant,
      quan,
      budat,
      Name1,
      @Semantics.quantity.unitOfMeasure: 'quan'
      menge,
      refno,
      refdt,
      @Semantics.amount.currencyCode: 'Currency'
      oldpr,
      @Semantics.amount.currencyCode: 'Currency'
      newpr,
      Currency,
      netpr,
      newfr,
      @Semantics.amount.currencyCode: 'Currency'
      netwr,
      blnre,
      rfyr1,
      lifnr,
      maktx,
      supiv,
      supyr,
      peinh,
      bukrs,
      erdat,
      @Semantics.amount.currencyCode: 'Currency'
      ZZ1_TAX_AMOUNT( amount => netwr , tax_per => Cgst )  as cgst,
      @Semantics.amount.currencyCode: 'Currency'
      ZZ1_TAX_AMOUNT( amount => netwr , tax_per => Sgst  ) as sgst,
      @Semantics.amount.currencyCode: 'Currency'
      ZZ1_TAX_AMOUNT( amount => netwr , tax_per => Igst  ) as igst


}
