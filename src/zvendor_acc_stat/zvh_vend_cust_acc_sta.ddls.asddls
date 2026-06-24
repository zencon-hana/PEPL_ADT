@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Value Help For Vendor Customer Acct'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZVH_VEND_CUST_ACC_STA as select from I_AccountingDocumentJournal ( P_Language : $session.system_language )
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
