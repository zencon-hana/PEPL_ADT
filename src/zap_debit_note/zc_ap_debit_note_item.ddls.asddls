@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption View for Debit Note Item'
@Metadata: {
    allowExtensions: true,
    ignorePropagatedAnnotations: true
}
define root view entity ZC_AP_DEBIT_NOTE_ITEM
  provider contract transactional_query
  as projection on ZI_AP_DEBIT_NOTE_ITEM

{
  key AccountingDocument,
  key CompanyCode,
  key FiscalYear,
  key Ledger,
  key LedgerGLLineItem,
      GLAccount,
      @Semantics.quantity.unitOfMeasure: 'BaseUnit'
      Quantity,
      ReferenceQuantityUnit,
      @Semantics.amount.currencyCode: 'TransactionCurrency'
      rate,
      TransactionCurrency,
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      DebitAmountInCoCodeCrcy,
      CompanyCodeCurrency,
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      amount,
      BaseUnit,
      GLAccountName,
      Cgst_per,
      Sgst_per,
      Igst_per
   
}
