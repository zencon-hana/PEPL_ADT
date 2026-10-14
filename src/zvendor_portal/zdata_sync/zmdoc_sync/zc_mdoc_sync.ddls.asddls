@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'consumption view for Goods Recpt sync'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZC_MDOC_SYNC provider contract transactional_query
  as projection on ZI_MDOC_SYNC
{
    key MaterialDocument,
    key MaterialDocumentYear,
    key MaterialDocumentItem,
 //   key sap_uuid,
    InventoryTransactionType,
    GoodsMovementType,
    Material,
    MaterialDocumentItemText,
    MaterialDocumentHeaderText,
    Plant,
    StorageLocation,
    Supplier,
    CompanyCodeCurrency,
    @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
    TotalGoodsMvtAmtInCCCrcy,
    MaterialBaseUnit,
    QuantityInBaseUnit,
    EntryUnit,
    QuantityInEntryUnit,
    PurchaseOrder,
    PurchaseOrderItem,
    ReferenceDocument,
    CompanyCode,
    DocumentDate,
    PostingDate,
    CreatedByUser,
    CreationDate,
    CreationTime,
    status,
    message,
    xicon,
    criticality,
    action,
    /* Associations */
    grHead
    
}where InventoryTransactionType = 'WE'
  and (  GoodsMovementType        = '101'
  or  GoodsMovementType        = '102'
  or  GoodsMovementType        = '122'
  or  GoodsMovementType        = '123'
  or  GoodsMovementType        = '161'
  or  GoodsMovementType        = '162' )
