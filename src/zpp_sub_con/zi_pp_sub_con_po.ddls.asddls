@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Base view for sub contract PO'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_PP_SUB_CON_PO
  as select from ZI_PP_SUB_CON_PO_base

  association [0..1] to C_BOMMaterialVH          as _Material on  _Material.Product = $projection.Material

  association [0..1] to I_Supplier               as _Supplier on  _Supplier.Supplier = $projection.Supplier

  association [0..1] to I_StockQuantityValueByType as _Stock    on  _Stock.Material                  = $projection.Material
                                                              and _Stock.Plant                     = $projection.Plant
                                                              and _Stock.StorageLocation           = $projection.StorageLocation
                                                              and _Stock.InventoryStockType        = '01'
                                                              and _Stock.InventorySpecialStockType = ' '
                                                              and _Stock.MaterialBaseUnit          = $projection.PurchaseOrderQuantityUnit
                                                              and _Stock.Currency                  = $projection.DocumentCurrency
                                                              and _Stock.ValuationAreaType         = '1'
{
  key PurchaseOrder,
  key PurchaseOrderItem,
      Plant,
      StorageLocation,
      Material,
      _Material.MaterialDescription,
      MaterialGroup,
      MaterialType,
      PurchaseOrderItemCategory,
      TaxCode,
      PurchaseOrderQuantityUnit,
      @Semantics.quantity.unitOfMeasure: 'PurchaseOrderQuantityUnit'
      OrderQuantity,
      @Semantics.quantity.unitOfMeasure: 'PurchaseOrderQuantityUnit'
      _Stock.MatlWrhsStkQtyInMatlBaseUnit as MaterialCurrentStock,
      DocumentCurrency,
      @Semantics.amount.currencyCode: 'DocumentCurrency'
      NetAmount,
      @Semantics.amount.currencyCode: 'DocumentCurrency'
      GrossAmount,
      Supplier,
      _Supplier.SupplierName,
      CreationDate,
      cgst_rate,
      @Semantics.amount.currencyCode: 'DocumentCurrency'
      cgst_value,
      sgst_rate,
      @Semantics.amount.currencyCode: 'DocumentCurrency'
      sgst_value,
      igst_rate,
      @Semantics.amount.currencyCode: 'DocumentCurrency'
      igst_value
      
}
