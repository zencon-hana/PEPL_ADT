@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
@ObjectModel.sapObjectNodeType.name: 'ZMATDOC_RET_NRET'
@EndUserText.label: '###GENERATED Core Data Service Entity'
define root view entity ZR_MATDOC_RET_NRET
  as select from zmatdoc_ret_nret
{
  key uuid as UUID,
  key matdoc as Matdoc,
  key mjahr as Mjahr,
  mtype as Mtype,
  ref_matdoc as RefMatdoc,
  employee as Employee,
  lifnr as Lifnr,
  werks as Werks,
  lgort as Lgort,
  kostl as Kostl,
  vehno as Vehno,
  remrk as Remrk,
  @Semantics.amount.currencyCode: 'Currency'
  amount as Amount,
  @Consumption.valueHelpDefinition: [ {
    entity.name: 'I_CurrencyStdVH', 
    entity.element: 'Currency', 
    useForValidation: true
  } ]
  currency as Currency,
  @Semantics.user.createdBy: true
  created_by as CreatedBy,
  @Semantics.systemDateTime.createdAt: true
  created_at as CreatedAt,
  @Semantics.user.localInstanceLastChangedBy: true
  local_last_changed_by as LocalLastChangedBy,
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  local_last_changed_at as LocalLastChangedAt
}
