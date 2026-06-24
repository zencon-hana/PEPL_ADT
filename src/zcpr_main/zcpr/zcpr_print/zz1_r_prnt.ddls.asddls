@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Print Supplementary Detail Sheet'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZZ1_R_PRNT
  as select from ZZ1_R_CPR_PRNT
  //composition of target_data_source_name as _association_name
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
      basicamt + cgst + Sgst + Igst as total,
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

      //    _association_name // Make association public
}
