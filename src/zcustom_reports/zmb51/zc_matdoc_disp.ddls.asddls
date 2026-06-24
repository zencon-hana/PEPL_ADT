@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view for Purchase Order - F4'
@Metadata: { allowExtensions: true, ignorePropagatedAnnotations: true }
define root view entity ZC_MATDOC_DISP
  provider contract transactional_query
  as projection on ZI_MATDOC_DISP
{
  key MaterialDocument,
  key DocItemNo,
      Material,
      ProductDescription,
      Supplier,
      SupplierName,
      DocumentDate,
      PostingDate,
      GoodsMovementType,
      Quantity,
      Amount,
      StorageLocation,
      InventorySpecialStockType,
      Customer,
      CustomerName,
      SalesOrder,
      SalesOrderItem,
      AccountingDocumentType,
      ReferenceDocument,
      CreatedByUser,
      CreationDate,
      ProductType,
      MaterialTypeName,
      ProductGroup,
      ProductGroupName,
      ExternalProductGroup,
      ExternalProductGroupName,
      ProductionOrder,
      ProductionOrderitem,
      PurchaseOrder,
      PurchaseOrderitem
}
