@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption View for Domestic Sales Order Item'
@Metadata: {
    allowExtensions: true,
    ignorePropagatedAnnotations: true
}
define root view entity ZC_DOMESTIC_SO_ITEM_1
  provider contract transactional_query
  as projection on ZI_DOMESTIC_SO_ITEM
{
  key SalesOrder,
  key SalesOrderItem,
      Material,
      SalesOrderItemText,
      @Semantics.quantity.unitOfMeasure: 'RequestedQuantityUnit'
      RequestedQuantity,
      RequestedQuantityUnit,
      Expected_delivery,
      TransactionCurrency,
      @Semantics.amount.currencyCode: 'TransactionCurrency'
      NetAmount,
      dispatch_date,
      Discount,
      Total_Discount,
      Total_charge,
      ConditionRateAmount 
}
