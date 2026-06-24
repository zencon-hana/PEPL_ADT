@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for purchase req item'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_PR_ITEM
  as select from I_PurchaseRequisitionItemAPI01 as _item

  association [0..1] to I_ProductDescription_2 as _desc on  $projection.MaterialCode = _desc.Product
                                                        and _desc.Language           = 'E'
{
  key _item.PurchaseRequisition,
  key _item.PurchaseRequisitionItem,
      _item.Material                as MaterialCode,
      case
      when _desc.ProductDescription is null
       or _desc.ProductDescription = ''
      then _item.PurchaseRequisitionItemText
      else _desc.ProductDescription
      end                           as Description,
      
     
      _item.DeliveryDate            as RequirementDate,
      _item.BaseUnit                as UOM,
      @Semantics.quantity.unitOfMeasure: 'UOM'
       _item.RequestedQuantity    as RequirementQuantity,
      _item.PurchaseRequisition     as RequisitionNumber,
      _item.PurchaseRequisitionType as RequisitionType
}
