@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'F4 for Inspector Name'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_INSPECTORNAME_F4
  as select distinct from I_InspectionLot
{
  key YY1_Inspector_ILH as InspectorName
}
