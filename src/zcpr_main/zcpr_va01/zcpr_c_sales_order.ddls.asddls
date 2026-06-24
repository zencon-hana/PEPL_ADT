@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view for sales order create app'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity zcpr_c_sales_order
  provider contract transactional_query
  as projection on zcpr_r_sales_order
{
  key amdid,
  key amdno,
      lifnr,
      bstnk,
      posex,
      kdmat,
      txz01,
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
      aubel,
      aupos,
      Status,
      ccriticlty
}
