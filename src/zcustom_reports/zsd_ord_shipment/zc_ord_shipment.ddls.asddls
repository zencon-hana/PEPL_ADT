@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption View for Order to Shipment'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZC_ORD_SHIPMENT provider contract transactional_query as projection on ZI_ORD_SHIPMENT
{
    key SalesOrder,
    key SalesOrderItem,
    Plant,
    salesorderdate,
    partycode,
    Material,
    salesorder_desc,
    party_desc,
    @Semantics.quantity.unitOfMeasure: 'uom'
    item_qty,
    uom,
    @Semantics.quantity.unitOfMeasure: 'uom'
    shipped_qty,
    @Semantics.quantity.unitOfMeasure: 'uom'
    sales_qty,
    itemrate,
    TransactionCurrency,
    @Semantics.amount.currencyCode: 'TransactionCurrency'
    itemamount
}
