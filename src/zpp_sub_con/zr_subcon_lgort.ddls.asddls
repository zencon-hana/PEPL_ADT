@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
@ObjectModel.sapObjectNodeType.name: 'ZSUBCON_LGORT'
@EndUserText.label: '###GENERATED Core Data Service Entity'
define root view entity ZR_SUBCON_LGORT
  as select from ZSUBCON_LGORT
{
  key werks as Werks,
  key lgort as Lgort,
  @Semantics.user.createdBy: true
  creteduser as Creteduser,
  @Semantics.user.lastChangedBy: true
  last_changed_by as LastChangedBy,
  @Semantics.systemDateTime.lastChangedAt: true
  last_changed_at as LastChangedAt,
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  local_last_changed_at as LocalLastChangedAt
}
