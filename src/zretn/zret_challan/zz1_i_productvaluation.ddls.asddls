@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Product Valuaion'
@Metadata.ignorePropagatedAnnotations: true
define view entity zz1_i_productvaluation
  as select from I_ProductValuationBasic
{
  key Product,
  key ValuationArea,
      @Semantics.amount.currencyCode: 'Currency'
      case when InventoryValuationProcedure = 'S' then StandardPrice
      else MovingAveragePrice end as Price,
      Currency
}
