@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Bin Tracking Report'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZBIN_TRACK_REP02 as select from ztb_bin_matdoc
{
  referencmatdoc,
  cast(sum(matdocquan) as abap.dec(16,3)) as total_ref_qty
}
where referencmatdoc is not initial
group by referencmatdoc
