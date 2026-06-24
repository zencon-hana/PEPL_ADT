@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Value Help for Packing List No.'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZVH_PACKING_LIST_NO as select from zpacking_list
{
  @EndUserText.label: 'Packing List No'    
   key packinglistno,
   @EndUserText.label: 'Delivery Doucment'
   key deliverydoc
}
