@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view for Journal Voucher Item'
@Metadata: {
    allowExtensions: true,
    ignorePropagatedAnnotations: true
}
define root view entity ZC_JOURNAL_VOUCHER_ITEM as projection on ZI_JOURNAL_VOUCHER_ITEM
{
    key AccountingDocument,
    key CompanyCode,
    key FiscalYear,
    key Ledger,
    key LedgerGLLineItem,
    GLAccount,
    PostingDate,
    TransactionCurrency,
    @Semantics.amount.currencyCode: 'TransactionCurrency'
    amount,
    @Semantics.amount.currencyCode: 'TransactionCurrency'
    
    debitamount,
    GLAccountName
}
