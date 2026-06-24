@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Root view for CPR Summary Annexure'
@Metadata.ignorePropagatedAnnotations: true
define root view entity zcpr_r_summ
  as select from ZCPR_I_SUMM1
{
  key amdno,
  key xblnr,
      lifnr,
      cast('' as abap.char(8) ) as budat,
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
      //    _association_name // Make association public
}
