@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Cheque Amount'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_CHEQUE_SUM as    select from I_AccountingDocumentJournal(
       P_Language : $session.system_language )
{
  key CompanyCode,
  key AccountingDocument,
  key FiscalYear,
  Supplier,
  PostingDate,
  @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
  sum(
    case
      when CreditAmountInCoCodeCrcy > 0
        then CreditAmountInCoCodeCrcy
      else DebitAmountInCoCodeCrcy
    end
  ) as Amount,

  CompanyCodeCurrency
}
where Ledger = '0L'
and ClearingAccountingDocument <> ''
and AccountingDocumentType = 'KZ'
group by
    CompanyCode,
    AccountingDocument,
    FiscalYear,
    Supplier,
    PostingDate,
    CompanyCodeCurrency;
    
