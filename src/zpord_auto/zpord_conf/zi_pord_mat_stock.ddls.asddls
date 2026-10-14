@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - Prod Conf- Mat Stk Data'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_PORD_MAT_STOCK
  as select from I_MaterialStock_2
{
  key Material,
  key Plant,
  key StorageLocation,
  key MaterialBaseUnit,
  key Supplier,
  key InventoryStockType,
  key InventorySpecialStockType,
      cast ( sum ( MatlWrhsStkQtyInMatlBaseUnit ) as abap.dec( 13, 3 ) ) as TotalStock
}
where
      Supplier                  is initial
  and InventoryStockType        = '01'
  and InventorySpecialStockType = ''
group by
  Material,
  Plant,
  StorageLocation,
  MaterialBaseUnit,
  Supplier,
  InventoryStockType,
  InventorySpecialStockType
