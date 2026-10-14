@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'For kz Filter'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_KZ_DOCS   as select distinct from I_OperationalAcctgDocItem
{
    key ClearingAccountingDocument,
    key CompanyCode,
    key ClearingDocFiscalYear
}
where AccountingDocumentType = 'KZ'
