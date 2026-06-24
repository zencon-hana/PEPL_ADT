@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'View for CPR Summary Report'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZCPR_I_SUMM1
  as select from ZCPR_I_SUMM
{
  amdno,
  lifnr,
  bstnk,
  posex,
  mwskz,
  xblnr,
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
  @Semantics.amount.currencyCode: 'waers'
  rcgst,
  @Semantics.amount.currencyCode: 'waers'
  rsgst,
  @Semantics.amount.currencyCode: 'waers'
  rigst,
  @Semantics.amount.currencyCode: 'waers'
  netwr,
  @Semantics.amount.currencyCode: 'waers'
  get_numeric_value( acgst_p ) * get_numeric_value( netwr )                                                                                                                               as acgst,
  get_numeric_value( asgst_p ) * get_numeric_value( netwr )                                                                                                                               as asgst,
  get_numeric_value( aigst_p ) * get_numeric_value( netwr )                                                                                                                               as aigst,
  @Semantics.amount.currencyCode: 'Waers'
  cast( get_numeric_value( total ) + ( get_numeric_value( acgst_p ) * get_numeric_value( netwr ) + ( get_numeric_value( asgst_p ) * get_numeric_value( netwr ) ) ) as abap.curr( 13,2 ) ) as total
}
