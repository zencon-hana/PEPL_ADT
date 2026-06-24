@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for Domestic SO Item'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_DOMESTIC_SO_ITEM
  as select from    I_SalesOrderItem             as _item
    left outer join I_SalesDocItemPricingElement as _Pricing on  _item.SalesOrder       = _Pricing.SalesDocument
                                                             and _item.SalesOrderItem   = _Pricing.SalesDocumentItem
                                                             and _Pricing.ConditionType = 'ZR00'
  association [0..1] to I_SalesOrderScheduleLine as _disp  on  $projection.SalesOrder = _disp.SalesOrder
                                                             and $projection.SalesOrderItem = _disp.SalesOrderItem
  association [0..1] to ZI_TAX_SO                as _disca on  $projection.SalesOrder     = _disca.SalesOrder
                                                           and $projection.SalesOrderItem = _disca.SalesOrderItem
{

  key _item.SalesOrder,
  key _item.SalesOrderItem,
      _item.Material,
      _item.SalesOrderItemText,
      @Semantics.quantity.unitOfMeasure: 'RequestedQuantityUnit'
      _item.RequestedQuantity,
      @Semantics.baseUnitOfMeasure: true
      _item.RequestedQuantityUnit,
      _item.RequestedDeliveryDate as Expected_delivery,
      _item.TransactionCurrency,
      @Semantics.amount.currencyCode: 'TransactionCurrency'
      _item.NetAmount,
      _disp.DeliveryDate          as dispatch_date,
      _disca.Discount,
      _disca.Total_Discount,
      _disca.Total_charge,
      _Pricing.ConditionRateAmount
}
