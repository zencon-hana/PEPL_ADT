@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view for stock'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_MDOC_STOCK as select from I_MaterialStock_2
{
    key Material,
    key Plant,
    key StorageLocation,
    key Supplier,
    cast( sum ( MatlWrhsStkQtyInMatlBaseUnit )  as abap.dec(13,3)) as TotalStock
  
} where InventorySpecialStockType = 'O' and Supplier is not initial
  group by Material, Plant, StorageLocation, Supplier
