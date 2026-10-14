@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view for Contra Voucher Item'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_CONTRA_VOUCHER_ITEM
  as select from I_AccountingDocumentJournal( P_Language: $session.system_language ) as _head
  association [0..1] to I_HouseBankAccountLinkage as _bank  on  $projection.HouseBank        = _bank.HouseBank
                                                            and $projection.HouseBankAccount = _bank.HouseBankAccount
  association [0..1] to I_GLAccountText           as _Acc   on  $projection.ledgr = _Acc.GLAccount
  association [0..1] to I_JournalEntry            as _ijrnl on  $projection.FiscalYear         = _ijrnl.FiscalYear
                                                            and $projection.AccountingDocument = _ijrnl.AccountingDocument
                                                            and $projection.CompanyCode        = _ijrnl.CompanyCode

{
  key AccountingDocument,
  key CompanyCode,
  key FiscalYear,
  key Ledger,
  key LedgerGLLineItem,
      HouseBank,
      HouseBankAccount,
      GLAccount                      as ledgr,
      _Acc.GLAccountName             as ledgedes,
      _ijrnl.DocumentReferenceID     as refdoc,
      CompanyCodeCurrency,
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      DebitAmountInBalanceTransCrcy  as amount,
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      CreditAmountInBalanceTransCrcy as credit,
      _bank.BankAccount              as accountno
}
