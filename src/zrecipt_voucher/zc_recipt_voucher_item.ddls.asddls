@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view for Recipt Voucher Item'
@Metadata: {
    allowExtensions: true,
    ignorePropagatedAnnotations: true
}
define root view entity ZC_RECIPT_VOUCHER_ITEM
  as select from ZI_RECIPT_VOUCHER_ITEM

{
  key AccountingDocument,
  key CompanyCode,
  key FiscalYear,
  ClearingJournalEntry,
             refdoc,
       refdte,
       currency,
      @Semantics.amount.currencyCode: 'currency'
      vochamt,
      @Semantics.amount.currencyCode: 'currency'
      AMONTINUSD,
       @Semantics.amount.currencyCode: 'currency'
      
       advrecipt,
       @Semantics.amount.currencyCode: 'currency'
       amountinInr,
       invoice,
       invdate,
       duedate

}
