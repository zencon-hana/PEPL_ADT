@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view for create sales order app'
@Metadata.ignorePropagatedAnnotations: true
define root view entity zcpr_r_sales_order as select from ZCPR_BILLING_VIEW
{
  key amdid,
  key amdno,
      lifnr,
      bstnk,
      posex,
      kdmat,
      txz01,
      aubel,
      aupos,
      matnr,
      ablad,
      pcond,
      oldfr,
      @Semantics.amount.currencyCode: 'waers'
      oldpr,
      newfr,
      @Semantics.amount.currencyCode: 'waers'
      newpr,
      @Semantics.amount.currencyCode: 'waers'
      netpr,
      waers,
      meins,
      kunwe,
      ntrac,
      kunnr,
      lgort,
      spart,
      sdate,
      werks,
      vkorg,
      vtweg,
      fking,
      rmein,
      @Semantics.quantity.unitOfMeasure: 'rmein'
      rfimg,
      case when aubel is initial and aupos is initial then '2'  else '3' end       as ccriticlty,
       cast(' ' as abap.char( 1 ) )                           as Status
}
