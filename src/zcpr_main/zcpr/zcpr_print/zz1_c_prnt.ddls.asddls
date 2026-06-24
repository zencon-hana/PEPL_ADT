@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Print Supplementary Detail Sheet'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZZ1_C_PRNT
  provider contract transactional_query
  as projection on ZZ1_R_PRNT
{
  key amdno,
  key amdid,
  key vgbel,
      vbeln,
      fkdat,
      //    vgbel,
      bill_fkdat,
      grnno,
      @Semantics.quantity.unitOfMeasure: 'meins'
      acqty,
      meins,
      waers,
      @Semantics.amount.currencyCode: 'waers'
      ratediff,
      @Semantics.amount.currencyCode: 'waers'
      basicamt,
      @Semantics.amount.currencyCode: 'waers'
      cgst,
      @Semantics.amount.currencyCode: 'waers'
      Sgst,
      @Semantics.amount.currencyCode: 'waers'
      Igst,
      @Semantics.amount.currencyCode: 'waers'
      total,
      ucname,
      uaddress,
      upincode,
      ucity,
      ustreet,
      ugstn,
      cname,
      cstreet,
      city,
      pincode,
      cgstn,
      bstnk,
      posex,
      HSNCODE,
      kunnr,
      matnr,
      txz01

}
