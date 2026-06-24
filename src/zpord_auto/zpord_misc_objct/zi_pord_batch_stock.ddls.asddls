@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view for current stock'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_PORD_BATCH_STOCK as select from I_MaterialStock_2
{
    key Material,
    key Plant,
    key StorageLocation,
    key Batch,
    key Supplier,
    key InventoryStockType,
    key InventorySpecialStockType,
    key MaterialBaseUnit,
    @Semantics.quantity.unitOfMeasure: 'MaterialBaseUnit'
    sum ( MatlWrhsStkQtyInMatlBaseUnit ) as TotalStock,
    /* Associations */
    _InventorySpecialStockType,
    _Material,
    _Plant,
    _StorageLocation,
    _Supplier,
    _UnitOfMeasure
} where Supplier is initial and  InventoryStockType = '01' and InventorySpecialStockType = '' 
  group by Material, Plant, StorageLocation,  Batch, Supplier, InventorySpecialStockType, MaterialBaseUnit, InventoryStockType
