@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for Invoice'
@Metadata.ignorePropagatedAnnotations: true
define root view entity zz1_r_invoice_list as select from ZZ1_i_INVOICE_LIST2 // as _vpritem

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
      cgst,
      @Semantics.amount.currencyCode: 'Currency'
      sgst,
      @Semantics.amount.currencyCode: 'Currency'
      igst,
      @Semantics.amount.currencyCode: 'Currency'
      cgst + sgst + igst + netwr as total
      

}

