@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CPR Summary Annexure'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZCPR_C_SUMM
  as projection on zcpr_r_summ
{
  key amdno,
  key xblnr,
      lifnr,
      budat,
      bstnk,
      posex,
      mwskz,
      fkdat,
      meins,
      @Semantics.quantity.unitOfMeasure: 'meins'
      fkimg,
      steuc,
      @Semantics.amount.currencyCode: 'waers'
      netpr,
      waers,
      frominv,
      toinv,
      fromdt,
      todate,
      fgrdt,
      tgrdt,
      rcgst,
      rsgst,
      rigst,
      @Semantics.amount.currencyCode: 'waers'
      netwr,
      acgst,
      asgst,
      aigst,
      @Semantics.amount.currencyCode: 'waers'
      total
}
