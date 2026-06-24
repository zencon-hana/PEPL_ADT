@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'INVOICE POST'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZZ1_C_XREF_LIST
  provider contract transactional_query
  as projection on ZZ1_R_XREF_LIST
{
  key zprid,
  key belnr,
  key gjahr,
  key buzei,
  key refno,
  key zline,
      supiv,
      supyr,
      supdt,
      refdt,
      @Semantics.amount.currencyCode: 'waers'
      oldpr,
      oldfr,
      @Semantics.amount.currencyCode: 'waers'
      newpr,
      newfr,
      @Semantics.amount.currencyCode: 'waers'
      netpr,
      waers,
      werks,
      bukrs,
      xblnr,
      bldat,
      PostingDate,
      ReferenceDocument,
      ReferenceDocumentFiscalYear,
      ReferenceDocumentItem,
      knttp,
      ebeln,
      ebelp,
      lifnr,
      name1,
      @Semantics.quantity.unitOfMeasure: 'meins'
      menge,
      matnr,
      meins,
      mwskz,
      txtyp,
      txcode,
      @Semantics.amount.currencyCode: 'waers'
      oldwr,
      @Semantics.amount.currencyCode: 'waers'
      newwr,
      @Semantics.amount.currencyCode: 'waers'
      dmbtr,
      shkzg,
      seccode,
      bupla,
      wthsubject,
      wtxcode,
      wtxtyp,
      txper,
      @Semantics.amount.currencyCode: 'waers'
      cgst,
      @Semantics.amount.currencyCode: 'waers'
      sgst,
      @Semantics.amount.currencyCode: 'waers'
      igst,
      total,
      pstyp,
      wtamt,
      status,
      @UI.hidden: true
      CrictPost,
      akont,
      hkont
}
