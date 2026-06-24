@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view for Purchase Order - F4'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_MIRO_F4
  as select distinct from I_PurchaseOrderAPI01
{
  key PurchaseOrder
}
union all

select distinct from I_SchedgAgrmtItmApi01
{
  key SchedulingAgreement as PurchaseOrder
}
