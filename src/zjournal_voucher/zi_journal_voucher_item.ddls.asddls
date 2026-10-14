@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view for Journal Voucher ITEM'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_JOURNAL_VOUCHER_ITEM
  as select from I_AccountingDocumentJournal( P_Language : $session.system_language ) as _head
  association [0..1] to I_GLAccountText as _Acc on $projection.GLAccount = _Acc.GLAccount

{

  key _head.AccountingDocument,
  key _head.CompanyCode,
  key _head.FiscalYear,
  key _head.Ledger,
  key _head.LedgerGLLineItem,
      _head.GLAccount,
      _head.PostingDate,
      _head.TransactionCurrency,
      @Semantics.amount.currencyCode: 'TransactionCurrency'
      case
      when  _head.CreditAmountInCoCodeCrcy < 0
      then - _head.CreditAmountInCoCodeCrcy
      else  _head.CreditAmountInCoCodeCrcy
      end as amount,
      @Semantics.amount.currencyCode: 'TransactionCurrency'
      case
      when  _head.DebitAmountInCoCodeCrcy < 0
      then - _head.DebitAmountInCoCodeCrcy
      else  _head.DebitAmountInCoCodeCrcy
      end as debitamount,
      _Acc.GLAccountName
}
