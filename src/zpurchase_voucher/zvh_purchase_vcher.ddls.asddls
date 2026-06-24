@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Value Help for Purchase Voucher'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZVH_Purchase_Vcher as select from I_AccountingDocumentJournal (P_Language : $session.system_language)
{
       @EndUserText.label: 'Accounting Document'
    key AccountingDocument,
    @EndUserText.label: 'Company Code'
    key CompanyCode,
    @EndUserText.label: 'Fiscal Year'
    key FiscalYear
}
where
      Ledger           = '0L'
  and LedgerGLLineItem = '000001'
