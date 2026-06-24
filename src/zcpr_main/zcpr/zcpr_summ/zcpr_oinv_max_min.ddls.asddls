@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CPR Original invoice data'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZCPR_OINV_MAX_MIN
  as select from zcpr_xref
{
  key amdid      as amdid,
  key vbeln      as supinv,
  key posnr      as supitm,
      max(xblnr) as orinv_to,
      min(xblnr) as orinv_from
}
group by
  amdid,
  vbeln,
  posnr
