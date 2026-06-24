@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - GR - Batch Stock'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_MDOC_BATCH_STOCK as select from I_MaterialStock_2
{
    key Material,
    key Plant,
    key StorageLocation,
    key Batch,
    key Supplier,
    key InventorySpecialStockType,
    key MaterialBaseUnit,
    CompanyCode,
    @Semantics.quantity.unitOfMeasure: 'MaterialBaseUnit'
    sum ( MatlWrhsStkQtyInMatlBaseUnit ) as TotalStock,
    /* Associations */
    _CompanyCode,
    _InventorySpecialStockType,
    _Material,
    _Plant,
    _StorageLocation,
    _Supplier,
    _UnitOfMeasure
} where InventorySpecialStockType = 'O' and Supplier is not initial
  group by Material, Plant, StorageLocation,  Batch, Supplier, InventorySpecialStockType, MaterialBaseUnit, CompanyCode
