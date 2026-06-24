@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view for XREF Data'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZZ1_R_CPR_XREF
  as select from zcpr_xref
{
  key amdno           as amdno,
  key amdid           as AmdID,
  key vgbel           as Vgbel,
      vgpos           as Vgpos,
      aubel           as Aubel,
      aupos           as Aupos,
      vbeln           as Vbeln,
      posnr           as Posnr,
      xblnr           as xblnr,
      fkdat           as fkdat,
      fkimg           as Fkimg,
      zflag           as Zflag,
      mwskz           as Mwskz,
      @Semantics.user.lastChangedBy: true
      last_changed_by as LastChangedBy,
      @Semantics.systemDateTime.lastChangedAt: true
      last_changed_at as LastChangedAt
}
