@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'LIST OF BILLING DOCUMENTS FOR VPR'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZZ1_C_INVOICE_LIST
  as projection on zz1_r_invoice_list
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
      total
}
