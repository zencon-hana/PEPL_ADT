@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
@ObjectModel.sapObjectNodeType.name: 'ZCPR_BADN'
@EndUserText.label: '###GENERATED Core Data Service Entity'
define root view entity ZR_CPR_BADN
  as select from ZCPR_BADN
{
  key amdno as Amdno,
  key xblnr as Xblnr,
  lifnr as Lifnr,
  ebeln as Ebeln,
  ebelp as Ebelp,
  kdmat as Kdmat,
  txz01 as Txz01,
  werks as Werks,
  refno as Refno,
  belnr as Belnr,
  budat as Budat,
  @Consumption.valueHelpDefinition: [ {
    entity.name: 'I_CurrencyStdVH', 
    entity.element: 'Currency', 
    useForValidation: true
  } ]
  cuky_field as CukyField,
  @Semantics.amount.currencyCode: 'CukyField'
  oldpr as Oldpr,
  @Semantics.amount.currencyCode: 'CukyField'
  newpr as Newpr,
  @Semantics.amount.currencyCode: 'CukyField'
  netpr as Netpr,
  @Consumption.valueHelpDefinition: [ {
    entity.name: 'I_UnitOfMeasureStdVH', 
    entity.element: 'UnitOfMeasure', 
    useForValidation: true
  } ]
  unit_field as UnitField,
  @Semantics.quantity.unitOfMeasure: 'UnitField'
  menge as Menge,
  @Semantics.amount.currencyCode: 'CukyField'
  netwr as Netwr,
  mblnr as Mblnr,
  grdat as Grdat,
  fkdat as Fkdat,
  cgstn as Cgstn,
  sgstn as Sgstn,
  @Semantics.user.createdBy: true
  cpudt as Cpudt,
  @Semantics.user.lastChangedBy: true
  last_changed_by as LastChangedBy,
  @Semantics.systemDateTime.lastChangedAt: true
  last_changed_at as LastChangedAt,
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  local_last_changed_at as LocalLastChangedAt,
  status as Status
}
