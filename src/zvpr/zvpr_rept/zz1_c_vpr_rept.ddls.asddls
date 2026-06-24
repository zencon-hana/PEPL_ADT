@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Amendment Creation Status Report'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define root view entity ZZ1_C_VPR_REPT
  as select from ZZ1_R_VPR_REPT
{
  key zprid,
  key ebeln,
  key ebelp,
  key newfr,
      amndt,
      schdt,
      oldfr,
      waers,
      @Semantics.amount.currencyCode: 'waers'
      oldpr,
      @Semantics.amount.currencyCode: 'waers'
      newpr,
      lifnr,
      name1,
      aprdt,
      matnr,
      maktx,
      xupdt
}
