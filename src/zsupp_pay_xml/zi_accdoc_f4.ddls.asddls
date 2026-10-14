@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - Acc Doc - F4'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_ACCDOC_F4
  as select from I_OperationalAcctgDocItem
{
  key CompanyCode,
  key AccountingDocument,
  key FiscalYear,
  key AccountingDocumentItem,
      AccountingDocumentType,
      ClearingJournalEntry,
      Supplier
}
where
  (
    (
         AccountingDocumentType =  'KZ'
      or AccountingDocumentType =  'ZP'
      or AccountingDocumentType =  'ZO'
    )
//    and  ClearingJournalEntry   != ''
    and  FinancialAccountType   =  'K'
  )
//  and(
//         AccountingDocumentType =  'ZO'   
//    and  ClearingJournalEntry   =  ''
//  )
