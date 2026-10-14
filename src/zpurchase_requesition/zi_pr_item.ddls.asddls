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
      when _item.PurchaseRequisitionItemText  is null
       or _item.PurchaseRequisitionItemText = ''
      then _desc.ProductDescription 
      else _item.PurchaseRequisitionItemText
      end                           as Description,
      
     _item.YY1_Item_Text_PRI as ITEMTEXT,
      _item.DeliveryDate            as RequirementDate,
      _item.BaseUnit                as UOM,
      @Semantics.quantity.unitOfMeasure: 'UOM'
       _item.RequestedQuantity    as RequirementQuantity,
      _item.PurchaseRequisition     as RequisitionNumber,
      _item.PurchaseRequisitionType as RequisitionType
}
