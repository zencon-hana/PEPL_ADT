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
 suppdoc,
 PostingDate,
 suppinv,
 NetDueDate,
 CostCenter,
 CompanyCodeCurrency,
 @Semantics.amount.currencyCode: 'TransactionCurrency'
 orginvch,
 tdsde,
 OriginalReferenceDocument,
 AccountingDocumentDate,
 duedate,
 TransactionCurrency,
 @Semantics.amount.currencyCode: 'TransactionCurrency'
 voucheramt,
 @Semantics.amount.currencyCode: 'TransactionCurrency'
 advanceamt,
 @Semantics.amount.currencyCode: 'TransactionCurrency'
 total,
 ClearingAccountingDocument,
 supportingdocument,
 ClearingDocFiscalYear,
 GLAccount,
 GLAccountName,
 refdoc,
 Supplier,
 SupplierName,
 StreetName,
 CityName,
 PostalCode,
 Region,
 RegionCodeDesc,
 TaxNumber3,
 BankName,
 BankNumber
      
      
}
