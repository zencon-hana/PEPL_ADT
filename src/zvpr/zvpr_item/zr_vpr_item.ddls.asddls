@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
@ObjectModel.sapObjectNodeType.name: 'ZVPR_ITEM'
@EndUserText.label: '###GENERATED Core Data Service Entity'
define root view entity ZR_VPR_ITEM
  as select from zvpr_item_new
{
  key zprid as Zprid,
  key ebeln as Ebeln,
  key ebelp as Ebelp,
  key kschl as Kschl,
  key newfr as Newfr,
  oldfr as Oldfr,
  @Semantics.amount.currencyCode: 'Curr'
  oldpr as Oldpr,
  @Semantics.amount.currencyCode: 'Curr'
  newpr as Newpr,
  @Consumption.valueHelpDefinition: [ {
    entity.name: 'I_CurrencyStdVH', 
    entity.element: 'Currency', 
    useForValidation: true
  } ]
  curr as Curr,
  sdate as Sdate,
  newto as Newto,
  aprcd as Aprcd,
  aprdt as Aprdt,
  schdt as Schdt,
  oldcd as Oldcd,
  newcd as Newcd,
  lifnr as Lifnr,
  plant as Plant,
  del_flg as DelFlg,
  @Semantics.user.createdBy: true
  local_created_by as LocalCreatedBy,
  created_at as createdat,
  @Semantics.systemDateTime.createdAt: true
  local_created_at as LocalCreatedAt,
  @Semantics.user.localInstanceLastChangedBy: true
  local_last_changed_by as LocalLastChangedBy,
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  local_last_changed_at as LocalLastChangedAt
}
