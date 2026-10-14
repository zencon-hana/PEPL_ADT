@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface for Delivery Quantity Total'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_DELIVERY_QTY_TOTAL
  as select from I_DeliveryDocumentItem
{
  key DeliveryDocument,
     // DeliveryDocumentItem,
      
      Material,
      ItemWeightUnit          as UOM,

      @Semantics.quantity.unitOfMeasure: 'UOM'
      sum( ActualDeliveryQuantity ) as TotalDeliveryQty,
      @Semantics.quantity.unitOfMeasure: 'UOM'
      sum( ItemNetWeight ) as netweight,
      @Semantics.quantity.unitOfMeasure: 'UOM'
      sum( ItemGrossWeight ) as grossweight
}
group by
  DeliveryDocument,
 // DeliveryDocumentItem,
  Material,
  ItemWeightUnit 
  
