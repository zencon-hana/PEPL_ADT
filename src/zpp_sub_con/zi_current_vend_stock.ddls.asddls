@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'view for current stock at vendor'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_CURRENT_VEND_STOCK 
    as select from I_MaterialStock_2 as main                
     
{
    key Material,
    key Plant,
    key StorageLocation,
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
} where main.InventoryStockType =  '01'
   and InventorySpecialStockType = 'O' 
   and Supplier is not initial 
   and Batch is not initial
  group by Material, 
           Plant, 
           StorageLocation, 
           Supplier,
           InventorySpecialStockType, 
           MaterialBaseUnit, 
           CompanyCode
                           
//{
//  key main.Material,
//  key main.Plant,
//  key main.StorageLocation,
//  key main.InventoryStockType,
//  key main.InventorySpecialStockType,
//  key main.MaterialBaseUnit,
//  key main.Currency,
//  key main.ValuationAreaType,
//      @Semantics.quantity.unitOfMeasure: 'MaterialBaseUnit'
//      @DefaultAggregation : #SUM
//      main.MatlWrhsStkQtyInMatlBaseUnit as MaxQty
//      //      max( main.MatlWrhsStkQtyInMatlBaseUnit ) as MaxQty
//
//}
//where
//      main.InventoryStockType           =  '01'
//  and main.InventorySpecialStockType    =  'O'
//  and main.ValuationAreaType            =  '1'
//  and main.MatlWrhsStkQtyInMatlBaseUnit <> 0
//    
