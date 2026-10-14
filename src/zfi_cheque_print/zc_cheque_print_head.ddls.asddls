@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view for cheque Print Head'
@Metadata: {
    allowExtensions: true,
    ignorePropagatedAnnotations: true
}
define root view entity ZC_CHEQUE_PRINT_HEAD as projection on ZI_CHEQUE_PRINT
{
    key CompanyCode,
    key AccountingDocument,
    key FiscalYear,
    SupplierName,
    @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
    Amount,
    PostingDate,
    CompanyCodeCurrency,
    priview,
    zip,
    pdf_url,
    status,
    message
}
