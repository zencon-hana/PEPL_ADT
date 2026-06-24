@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'VIEW FOR INVOICE LIST'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZZ1_R_XREF_LIST
  as select from ZZ1_I_XREF_LIST1

  //composition of target_data_source_name as _association_name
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
      @Semantics.amount.currencyCode: 'waers'      
      get_numeric_value(dmbtr) + get_numeric_value(cgst) + get_numeric_value(sgst) + get_numeric_value(igst) as total,
      pstyp,
      @Semantics.amount.currencyCode: 'waers'
      wtamt,
      cast(' ' as abap.char(1) ) as status ,
      case when supiv is initial then '2' else '3' end as CrictPost,
      akont,
      hkont
      
}
