@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Value help for batch'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZZ1_BATCH_VH as select from I_MaterialStock_2
{
    key Material,
    key Plant,
    key StorageLocation,
    key Batch as Charg,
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
} where InventorySpecialStockType = ' ' and Supplier is initial and Batch is not initial
  group by Material, Plant, StorageLocation,  Batch, Supplier, InventorySpecialStockType, MaterialBaseUnit, CompanyCode
