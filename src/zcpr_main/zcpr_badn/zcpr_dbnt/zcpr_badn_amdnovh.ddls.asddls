@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Value Help for POAM no'
@Metadata.ignorePropagatedAnnotations: true
define view entity zcpr_badn_amdnovh
  as select distinct from zcpr_badn
{
  key amdno as Amdno

}
