@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption View for Scheduling Agreement Item'
@Metadata: {ignorePropagatedAnnotations: true,
            allowExtensions: true
}
@ObjectModel.supportedCapabilities: [ #OUTPUT_FORM_DATA_PROVIDER ]
define root view entity ZC_SALES_SCHED_AGR_ITEM
  provider contract transactional_query
  as projection on ZI_SALES_SCHED_AGR_ITEM
{
  key SalesSchedulingAgreement,
  key SalesSchedulingAgreementItem,
      Material,
      MaterialByCustomer,
      ProductName,
      RequestedQuantityUnit,
      Plant,
      HsnCode,
      UOM,
      @Semantics.quantity.unitOfMeasure: 'UOM'
      OrderQuantity,
      Discount,
      Total_Discount,
      Total_charage,
      ConditionCurrency,
      @Semantics.amount.currencyCode: 'ConditionCurrency'
      PriceDetnExchangeRate,
      @Semantics.amount.currencyCode: 'ConditionCurrency'
      CGSTAMT,
      @Semantics.amount.currencyCode: 'ConditionCurrency'
      IGSTAMT,
      @Semantics.amount.currencyCode: 'ConditionCurrency'
      SGSTAMT,
      @Semantics.quantity.unitOfMeasure: 'UOM'
      CGSTRATE,
      @Semantics.quantity.unitOfMeasure: 'UOM'
      IGSTRATE,
      @Semantics.quantity.unitOfMeasure: 'UOM'
      SGSTRATE, 
      Rate,
      currency

}
