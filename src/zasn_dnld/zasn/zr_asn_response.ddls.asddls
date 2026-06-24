@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
@ObjectModel.sapObjectNodeType.name: 'ZASN_RESPONSE'
@EndUserText.label: '###GENERATED Core Data Service Entity'
define root view entity ZR_ASN_RESPONSE
  as select from zasn_response
{
  key vbeln as Vbeln,
  key asnno as Asnno,
  ponum as Ponum,
  poitem as Poitem,
  menge as Menge,
  digis as Digis,
  error as Error,
  status as Status,
  @Semantics.user.createdBy: true
  creteduser as Creteduser,
  @Semantics.user.lastChangedBy: true
  last_changed_by as LastChangedBy,
  @Semantics.systemDateTime.lastChangedAt: true
  last_changed_at as LastChangedAt,
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  local_last_changed_at as LocalLastChangedAt
}
