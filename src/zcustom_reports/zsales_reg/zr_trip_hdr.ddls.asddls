@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
@ObjectModel.sapObjectNodeType.name: 'ZTRIP_HDR'
@EndUserText.label: '###GENERATED Core Data Service Entity'
define root view entity ZR_TRIP_HDR
  as select from ZTRIP_HDR
{
  key dbkey as Dbkey,
  vbeln as Vbeln,
  reference as Reference,
  tknum as Tknum,
  acknumber as Acknumber,
  vehno as Vehno,
  dname as Dname,
  tnam as Tnam,
  kunnr as Kunnr,
  cname as Cname,
  unlod as Unlod,
  comp as Comp,
  lrnum as Lrnum,
  fileupload as Fileupload,
  created_at as CreatedAt,
  @Semantics.user.createdBy: true
  creteduser as Creteduser,
  @Semantics.user.lastChangedBy: true
  last_changed_by as LastChangedBy,
  @Semantics.systemDateTime.lastChangedAt: true
  last_changed_at as LastChangedAt,
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  local_last_changed_at as LocalLastChangedAt,
  deleted as Deleted
}
