@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Total Payment Voucher'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_TOTAL_PAYMENT as select from I_OperationalAcctgDocItem
{
  key ClearingJournalEntry,
  key FiscalYear,
    //  ClearingJournalEntry,
      TransactionCurrency,
      @Semantics.amount.currencyCode: 'TransactionCurrency'
  sum( NetPaymentAbsoluteAmount ) as TotalPaymentAmount
}
group by
ClearingJournalEntry,
  //ClearingJournalEntry,
  TransactionCurrency,
  FiscalYear;
