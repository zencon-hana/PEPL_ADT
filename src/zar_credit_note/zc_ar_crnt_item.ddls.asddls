@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view for AR Credit Note Item'
@Metadata: {
    allowExtensions: true,
    ignorePropagatedAnnotations: true
}
define root view entity ZC_AR_CRNT_ITEM as select from ZI_AR_CRNT_ITEM

{
    key AccountingDocument,
    key CompanyCode,
    key FiscalYear,
    key Ledger,
    key LedgerGLLineItem,
    TaxCode,
    ProductName,
    CompanyCodeCurrency,
    @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
    amount,
    BaseUnit,
    GLAccount,
    GLAccountName,
    ConsumptionTaxCtrlCode,
    IN_HSNOrSACCode,
    DocumentItemText,
    @Semantics.quantity.unitOfMeasure: 'BaseUnit'
    Quantity,
    Cgst_per,
    Sgst_per,
    Igst_per
}
