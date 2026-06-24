@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
@ObjectModel.sapObjectNodeType.name: 'ZSLS_EXP'
@EndUserText.label: '###GENERATED Core Data Service Entity'
define root view entity ZR_SLS_EXP
  as select from ZSLS_EXP
{
  key belnr as Belnr,
  portcd as Portcd,
  shippingbillno as Shippingbillno,
  shippingbilldate as Shippingbilldate,
  @Consumption.valueHelpDefinition: [ {
    entity.name: 'I_CurrencyStdVH', 
    entity.element: 'Currency', 
    useForValidation: true
  } ]
  currency as Currency,
  @Semantics.amount.currencyCode: 'Currency'
  fobvalueofgoods as Fobvalueofgoods,
  bankrealisatiocertificate as Bankrealisatiocertificate,
  billofladding as Billofladding,
  @Semantics.user.createdBy: true
  creteduser as Creteduser,
  @Semantics.user.lastChangedBy: true
  last_changed_by as LastChangedBy,
  @Semantics.systemDateTime.lastChangedAt: true
  last_changed_at as LastChangedAt,
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  local_last_changed_at as LocalLastChangedAt
}
