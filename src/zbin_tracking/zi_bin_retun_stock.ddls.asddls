@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Stock Bin Quant'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_BIN_RETUN_STOCK as select from I_StockQuantityCurrentValue_2(P_DisplayCurrency : 'INR')
{
  key Product,
  key Plant,
  key StorageLocation,
  key Batch,
  key Supplier,
  key SDDocument,
  key SDDocumentItem,
  key WBSElementInternalID,
  key Customer,
  key SpecialStockIdfgStockOwner,
  key InventoryStockType,
  key InventorySpecialStockType,
  key MaterialBaseUnit,
  key Currency,
      DisplayCurrency,
      ValuationAreaType,
      @Semantics.quantity.unitOfMeasure: 'MaterialBaseUnit'
      MatlWrhsStkQtyInMatlBaseUnit
}
where InventoryStockType = '01'
and   Currency = 'INR'
and ValuationAreaType = '1'
