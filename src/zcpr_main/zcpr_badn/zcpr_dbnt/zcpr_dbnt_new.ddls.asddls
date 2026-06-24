@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Bajaj Credit Note Summary'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZCPR_DBNT_NEW
  as select distinct from zcpr_badn as a
{

  key a.belnr as belnr,
  key a.amdno as amdno

}
