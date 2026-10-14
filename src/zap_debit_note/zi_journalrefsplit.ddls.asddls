@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Suppliernoandfisc'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_JournalRefSplit   as select from I_JournalEntry
{
  key AccountingDocument,
  key CompanyCode,
  key FiscalYear,

  OriginalReferenceDocument,

  substring( OriginalReferenceDocument, 1, 10 ) as SupplierInvoice,
  substring( OriginalReferenceDocument, 11, 4 ) as SupplierInvoiceFiscalYear
}
