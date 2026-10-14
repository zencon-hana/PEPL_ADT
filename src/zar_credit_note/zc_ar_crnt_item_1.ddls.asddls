@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view for AR Credit Note Item'
@Metadata: {
    allowExtensions: true,
    ignorePropagatedAnnotations: true
}
define root view entity ZC_AR_CRNT_ITEM_1 as select from zi_ar_crnt_item_1

{
 key AccountingDocument,
 key CompanyCode,
 key FiscalYear,
 key Ledger,
 key LedgerGLLineItem,
 AccountingDocumentItem,
 TaxCode,
 CompanyCodeCurrency,
  @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
// AmountInTransactionCurrency,
 
 amount,

  
 Cgst_per,
 Sgst_per,
 Igst_per
    
}
