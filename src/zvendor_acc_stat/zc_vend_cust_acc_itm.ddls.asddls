@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumtion view for Acc Item'
@Metadata: {
    allowExtensions: true,
    ignorePropagatedAnnotations: true
}
define root view entity ZC_VEND_CUST_ACC_ITM as projection on ZI_VEND_CUST_ACC_ITEM
{
    key SUPPLIER,
    key CompanyCode,
    key FiscalYear,
    key Ledger,
    key LedgerGLLineItem,
    refnumber,
    DocumentDate,
    AccountingDocumentType,
    AccountingDocumentHeaderText,
    NetAmountIsPosted
}
