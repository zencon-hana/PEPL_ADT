@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
@ObjectModel.sapObjectNodeType.name: 'ZEDI_UPLD'
@EndUserText.label: '###GENERATED Core Data Service Entity'
define root view entity ZR_EDI_UPLD
  as select from ZEDI_UPLD
{
  key edino as Edino,
  odnno as Odnno,
  @Semantics.user.createdBy: true
  createdbyuser as Createdbyuser,
  @Semantics.user.lastChangedBy: true
  last_changed_by as LastChangedBy,
  @Semantics.systemDateTime.lastChangedAt: true
  last_changed_at as LastChangedAt,
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  local_last_changed_at as LocalLastChangedAt
}
