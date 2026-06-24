@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'XREF LIST'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZZ1_I_XREF_LIST1
  as select from ZZ1_I_XREF_LIST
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
      zz1_tax_amount( amount => dmbtr , tax_per => Cgst  )        as cgst,
      @Semantics.amount.currencyCode: 'waers'
      zz1_tax_amount( amount => dmbtr , tax_per => Sgst  )        as sgst,
      @Semantics.amount.currencyCode: 'waers'
      zz1_tax_amount( amount => dmbtr , tax_per => Igst  )        as igst, 
      pstyp,
      @Semantics.amount.currencyCode: 'waers'
      case when shkzg = 'S' and wtxcode = '4Q' and wtxtyp = '4Q' then get_numeric_value(dmbtr) * txper / 100
                else  get_numeric_value(dmbtr) * txper1 / 100 end as wtamt,
      akont,
      hkont

      //    _association_name // Make association public
}
