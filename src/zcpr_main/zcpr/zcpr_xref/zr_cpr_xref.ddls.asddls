@AccessControl.authorizationCheck: #CHECK
@Metadata.allowExtensions: true
@EndUserText.label: '###GENERATED Core Data Service Entity'
define root view entity ZR_CPR_XREF
  as select from zcpr_xref
{
  key amdno as amdno,
  key amdid as Amdid,
  key vgbel as Vgbel,
  vgpos as Vgpos,
  aubel as Aubel,
  aupos as Aupos,
  vbeln as Vbeln,
  posnr as Posnr,
  xblnr as Xblnr,
  fkdat as Fkdat,
  fkimg as Fkimg,
  zflag as Zflag,
  mwskz as Mwskz,
  @Semantics.user.createdBy: true
  creteduser as Creteduser,
  @Semantics.user.lastChangedBy: true
  last_changed_by as LastChangedBy,
  @Semantics.systemDateTime.lastChangedAt: true
  last_changed_at as LastChangedAt,
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  local_last_changed_at as LocalLastChangedAt
  
}
