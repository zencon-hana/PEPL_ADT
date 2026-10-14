@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view for Subcon chln sync'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZC_CHLN_SYNC  
provider contract transactional_query
  as projection on ZI_CHLN_SYNC
{
  key MaterialDocument,
  key MaterialDocumentYear,
  key MaterialDocumentItem,
 // key   sap_uuid,
      GoodsMovementType,
      Material,
      ProductName,
      //MaterialDocumentItemText,
      Plant,
      StorageLocation,
      BillingDocument,
      BillingDocumentItem,
      InventorySpecialStockType,
      Supplier,
      MaterialBaseUnit,
      @Semantics.quantity.unitOfMeasure: 'MaterialBaseUnit'
      QuantityInBaseUnit,
      PurchaseOrder,
      PurchaseOrderItem,
      ReferenceDocument,
      DocumentDate,
      PostingDate,
      DebitCreditCode,
      CreatedByUser,
      CreationDate,
      CreationTime,
      status,
      message,
      xicon,
      criticality,
      action,
      /* Associations */
      mHead
}
