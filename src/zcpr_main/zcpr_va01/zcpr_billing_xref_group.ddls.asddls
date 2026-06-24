@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'View with Group by Amendment ID'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity zcpr_billing_xref_group
  as select from zcpr_xref
{
  key amdid        as Amdid,
      sum( fkimg ) as Fkimg
}
group by
  amdid
