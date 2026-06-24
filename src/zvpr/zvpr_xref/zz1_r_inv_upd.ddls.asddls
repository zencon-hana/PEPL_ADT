@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Invoice Upload'
@Metadata.ignorePropagatedAnnotations: true
define root view entity zz1_r_inv_upd
  as select distinct from zvpr_xref
  composition [0..*] of ZZ1_R_VPR_XREF as _child
{
  key cast(' ' as abap.char(1) ) as singleton,
      _child // Make association public
}
