@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'view for sub con component stock sloc'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity zi_pp_sub_con_stock_sloc
  as select from ZI_PP_SUB_CON_STOCK as main
  inner join zjobstock_vend as _sub on _sub.matnr  = main.Material
                                   and _sub.werks  = main.Plant
                                   and _sub.lgort  = main.StorageLocation
  //  association [0..1] to I_StockQuantityValueByType as _Stock on  _Stock.Material                  = $projection.Material
  //                                                             and _Stock.Plant                     = $projection.Plant
  //                                                             and _Stock.StorageLocation           = $projection.storagelocation
  //                                                             and _Stock.InventoryStockType        = '01'
  //                                                             and _Stock.InventorySpecialStockType = ' '
  //                                                             and _Stock.MaterialBaseUnit          = $projection.MaterialBaseUnit
  //                                                             and _Stock.Currency                  = $projection.Currency
  //                                                             and _Stock.ValuationAreaType         = '1'
  //                                                             and _Stock.MatlWrhsStkQtyInMatlBaseUnit <> 0

{
  key main.Material,
  key main.Plant,
  key main.InventoryStockType,
  key main.StorageLocation,
  key main.InventorySpecialStockType,
  key main.MaterialBaseUnit,
  key main.Currency,
  key main.ValuationAreaType,
      @Semantics.quantity.unitOfMeasure: 'MaterialBaseUnit'
      @DefaultAggregation : #SUM
      main.MaxQty
      //      _Stock.StorageLocation
}
