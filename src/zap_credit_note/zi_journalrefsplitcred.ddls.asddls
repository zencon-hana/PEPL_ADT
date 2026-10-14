@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'split supp'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_JournalRefSplitcred as select from I_JournalEntry
{
  key AccountingDocument,
  key CompanyCode,
  key FiscalYear,

  OriginalReferenceDocument,

  substring( OriginalReferenceDocument, 1, 10 ) as SupplierInvoice,
  substring( OriginalReferenceDocument, 11, 4 ) as SupplierInvoiceFiscalYear
}
