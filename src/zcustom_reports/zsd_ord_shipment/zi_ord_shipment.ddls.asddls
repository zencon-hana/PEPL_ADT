@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for Order to Shipment'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_ORD_SHIPMENT
  as select from    I_SalesOrderItem               as _item
    left outer join I_Customer                     as _customer on _item.SoldToParty = _customer.Customer
    left outer join I_SalesOrderScheduleLine       as _schedule on  _item.SalesOrder     = _schedule.SalesOrder
                                                                and _item.SalesOrderItem = _schedule.SalesOrderItem
    left outer join I_SalesOrderItemPricingElement as _pricing  on  _item.SalesOrder       = _pricing.SalesOrder
                                                                and _item.SalesOrderItem   = _pricing.SalesOrderItem
                                                                and _pricing.ConditionType = 'PR00'
{
  key _item.SalesOrder,
  key _item.SalesOrderItem,
      _item.Plant,
      _item.CreationDate                    as salesorderdate,
      _item.SoldToParty                     as partycode,
      _item.Material,
      _item.SalesOrderItemText              as salesorder_desc,
      _customer.CustomerName                as party_desc,
      @Semantics.quantity.unitOfMeasure: 'uom'
      _schedule.RequestedRqmtQtyInBaseUnit  as item_qty,
      _schedule.BaseUnit                    as uom,
      @Semantics.quantity.unitOfMeasure: 'uom'
      _schedule.DeliveredQtyInOrderQtyUnit  as shipped_qty,
      @Semantics.quantity.unitOfMeasure: 'uom'
      _schedule.OpenReqdDelivQtyInOrdQtyUnit as sales_qty,
      _pricing.ConditionBaseValue           as itemrate,
      _item.TransactionCurrency,
      @Semantics.amount.currencyCode: 'TransactionCurrency'
      _pricing.ConditionAmount              as itemamount

}
