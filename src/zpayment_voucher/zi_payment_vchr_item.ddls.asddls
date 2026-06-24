@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for Payment Voucher Item'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_PAYMENT_VCHR_ITEM
  as select from    I_AccountingDocumentJournal ( P_Language :$session.system_language ) as _item
    left outer join I_JournalEntry                                                       as _jent   on  _item.CompanyCode        = _jent.CompanyCode
                                                                                                    and _item.FiscalYear         = _jent.FiscalYear
                                                                                                    and _item.AccountingDocument = _jent.AccountingDocument
                                                                                                    and _item.Ledger             = _jent.Ledger
    left outer join I_JournalEntryItem                                                   as _jrnlt1 on  _item.AccountingDocument     = _jrnlt1.AccountingDocument
                                                                                                    and _item.CompanyCode            = _jrnlt1.CompanyCode
                                                                                                    and _item.FiscalYear             = _jrnlt1.FiscalYear
                                                                                                    and _item.Ledger                 = _jrnlt1.Ledger
                                                                                                    and _item.LedgerGLLineItem       = _jrnlt1.LedgerGLLineItem
                                                                                                    and _jrnlt1.FinancialAccountType = 'S'

  //  association [0..1] to I_JournalEntryItem as _jrnlt on  _item.AccountingDocument = _jrnlt1.AccountingDocument
  //                                                     and _item.CompanyCode        = _jrnlt1.CompanyCode
  //                                                     and _item.FiscalYear         = _jrnlt1.FiscalYear
  //                                                     and _item.Ledger             = _jrnlt1.Ledger
  //                                                     and _item.LedgerGLLineItem   = _jrnlt1.LedgerGLLineItem


{
  key _item.AccountingDocument,
  key _item.CompanyCode,
  key _item.FiscalYear,
  key _item.Ledger,
  key _item.LedgerGLLineItem,
      _item.DocumentReferenceID       as suppdoc,
      _jrnlt1.AssignmentReference     as suppinv,
      _jrnlt1.NetDueDate,
      _jrnlt1.CostCenter,
      _jrnlt1.CompanyCodeCurrency,
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      _jrnlt1.DebitAmountInCoCodeCrcy as orginvch,
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      case
      when _jrnlt1.TransactionTypeDetermination = 'WIT'
      then
      case
      when cast( _jrnlt1.CreditAmountInCoCodeCrcy as abap.dec(23,2) ) < 0
      then - cast( _jrnlt1.CreditAmountInCoCodeCrcy as abap.dec(23,2) )
      else   cast( _jrnlt1.CreditAmountInCoCodeCrcy as abap.dec(23,2) )
      end
      else 0
      end                             as tdsde,

      _jent.OriginalReferenceDocument,
      _jent.DocumentDate              as AccountingDocumentDate
}
where
      _item.LedgerGLLineItem <> '000001'
  and _item.Ledger           =  '0L'
