@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption View for AR Debit Note Item'
@Metadata : {
        allowExtensions: true,
        ignorePropagatedAnnotations: true
 }
define root view entity ZC_AR_DBNT_ITEM
   as projection on ZI_AR_DBNT_ITEM
{
   key AccountingDocument,
    key CompanyCode,
    key FiscalYear,
    key Ledger,
    key LedgerGLLineItem,
    TaxCode,
    ProductName,
    GLAccount,
    GLAccountName,
    CompanyCodeCurrency,
    IN_HSNOrSACCode,
    @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
    amount,
    BaseUnit,
    ConsumptionTaxCtrlCode,
    DocumentItemText,
    @Semantics.quantity.unitOfMeasure: 'BaseUnit'
    Quantity,
    Cgst_per,
    Sgst_per,
    Igst_per
}
