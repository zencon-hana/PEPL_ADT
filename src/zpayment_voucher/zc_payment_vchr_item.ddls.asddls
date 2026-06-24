@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption View Payment Voucher Item'
@Metadata: {
    allowExtensions: true,
    ignorePropagatedAnnotations: true
}
define root view entity ZC_PAYMENT_VCHR_ITEM 
provider contract transactional_query 
as projection on ZI_PAYMENT_VCHR_ITEM

{
    key AccountingDocument,
    key CompanyCode,
    key FiscalYear,
    key Ledger,
    key LedgerGLLineItem,
    suppdoc,
    suppinv,
    NetDueDate,
    CostCenter,
    CompanyCodeCurrency,
    @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
    orginvch,
    @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
    tdsde,
    OriginalReferenceDocument,
    AccountingDocumentDate
}
