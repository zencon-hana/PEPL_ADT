@Metadata.allowExtensions: true
@EndUserText.label: '###GENERATED Core Data Service Entity'
@AccessControl.authorizationCheck: #CHECK
define root view entity ZC_CPR_XREF
  provider contract transactional_query
  as projection on ZR_CPR_XREF
{
  key Amdno,
  key Amdid,
  key Vgbel,
  Vgpos,
  Aubel,
  Aupos,
  Vbeln,
  Posnr,
  Xblnr,
  Fkdat,
  Fkimg,
  Zflag,
  Mwskz,
  Creteduser,
  LastChangedBy,
  LastChangedAt,
  LocalLastChangedAt
  
}
