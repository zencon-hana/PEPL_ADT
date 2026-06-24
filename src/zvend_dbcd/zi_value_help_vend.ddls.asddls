@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Value Help for Vendor Print'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_VALUE_HELP_VEND as select from I_SupplierInvoiceAPI01 as _supp
association[1..*] to I_MaterialDocumentHeader_2 as _mate  
                          on _supp.SupplierInvoiceWthnFiscalYear = _mate.MaterialDocumentHeaderText
{
  @EndUserText.label: 'Invoice No'
  @UI.lineItem: [{ position: 10 }]
  key SupplierInvoice,
  
  @EndUserText.label: 'Company Code'
  @UI.lineItem: [{ position: 20 }]
  key CompanyCode,
  
  @EndUserText.label: 'Fiscal Year'
  @UI.lineItem: [{ position: 30 }]
  key FiscalYear,
  
  @EndUserText.label: 'Posting Date'
  @UI.lineItem: [{ position: 40 }]
  key PostingDate,
  
  @EndUserText.label: 'Material Document'
  @UI.lineItem: [{ position: 50 }]
  key _mate.MaterialDocument
}
