@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'view for sub con component stock'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_PP_SUB_CON_STOCK
  as select from I_StockQuantityValueByType as main
//    inner join   zsubcon_lgort on  zsubcon_lgort.werks = main.Plant
//                               and zsubcon_lgort.lgort = main.StorageLocation
//    inner join zjobstock_vend  on      zjobstock_vend.werks = main.Plant
//                               and     zjobstock_vend.lgort = main.StorageLocation   
                                                          
                           
{
  key main.Material,
  key main.Plant,
  key main.StorageLocation,
  key main.InventoryStockType,
  key main.InventorySpecialStockType,
  key main.MaterialBaseUnit,
  key main.Currency,
  key main.ValuationAreaType,
      @Semantics.quantity.unitOfMeasure: 'MaterialBaseUnit'
      @DefaultAggregation : #SUM
      main.MatlWrhsStkQtyInMatlBaseUnit as MaxQty
      //      max( main.MatlWrhsStkQtyInMatlBaseUnit ) as MaxQty

}
where
      main.InventoryStockType           =  '01'
  and main.InventorySpecialStockType    =  ' '
  and main.ValuationAreaType            =  '1'
  and main.MatlWrhsStkQtyInMatlBaseUnit <> 0

//group by
//  main.Material,
//  main.Plant,
//  main.InventoryStockType,
//  main.InventorySpecialStockType,
//  main.MaterialBaseUnit,
//  main.Currency,
//  main.ValuationAreaType
