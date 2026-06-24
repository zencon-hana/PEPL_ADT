@AccessControl.authorizationCheck: #CHECK
@Metadata.allowExtensions: true
@EndUserText.label: '###GENERATED Core Data Service Entity'
//@ObjectModel.dataCategory: #VALUE_HELP
//@Search.searchable: true
define root view entity ZR_EMP_MASTER
  as select from zemp_master
{
  key empid as Empid,
  empnm as Empnm,
  waers as Waers,
  @Semantics.amount.currencyCode: 'Waers'
  vlimit as Vlimit,
  deptid as Deptid,
  werks as Werks,
  @Semantics.user.createdBy: true
  local_created_by as LocalCreatedBy,
  @Semantics.systemDateTime.createdAt: true
  local_created_at as LocalCreatedAt,
  @Semantics.user.localInstanceLastChangedBy: true
  local_last_changed_by as LocalLastChangedBy,
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  local_last_changed_at as LocalLastChangedAt
  
}
