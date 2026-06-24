@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Singleton CDS for Item'
@Metadata.ignorePropagatedAnnotations: true
define root view entity zz1_R_vpr_item_singleton
  as select distinct from zvpr_item_new
  composition [0..*] of ZZ1_R_VPR_ITEM_SIG as _child
{

  key cast( ' ' as abap.char(1) ) as singleton,
      _child
}
