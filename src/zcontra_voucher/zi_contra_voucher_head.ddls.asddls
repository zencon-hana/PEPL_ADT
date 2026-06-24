@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view for Contra Voucher head'
@Metadata: {
    allowExtensions: true,
    ignorePropagatedAnnotations: true
}
define root view entity ZI_CONTRA_VOUCHER_HEAD
  as select from    I_AccountingDocumentJournal( P_Language: $session.system_language ) as _head
    left outer join I_Supplier                                                          as _sup    on _head.Supplier = _sup.Supplier
    left outer join I_BusinessPartnerBank                                               as _bnk    on _sup.Supplier = _bnk.BusinessPartner
    left outer join I_Businesspartnertaxnumber                                          as _bntx   on _sup.Supplier = _bntx.BusinessPartner
    left outer join I_GLAccountText                                                     as _GLText on  _head.GLAccount  = _GLText.GLAccount
                                                                                                   and _GLText.Language = $session.system_language
    left outer join I_JournalEntry                                                      as _jrnl   on  _head.AccountingDocument = _jrnl.AccountingDocument
                                                                                                   and _head.CompanyCode        = _jrnl.CompanyCode
                                                                                                   and _head.FiscalYear         = _jrnl.FiscalYear
    left outer join I_BusinessUser                                                      as _usenme on _jrnl.AccountingDocCreatedByUser = _usenme.UserID
  association [0..1] to I_CompanyCode             as _comp   on  $projection.CompanyCode = _comp.CompanyCode
  association [0..1] to I_JournalEntryItem        as _jrnlt  on  $projection.AccountingDocument = _jrnlt.AccountingDocument
                                                             and $projection.CompanyCode        = _jrnlt.CompanyCode
                                                             and $projection.FiscalYear         = _jrnlt.FiscalYear
                                                             and $projection.Ledger             = _jrnlt.Ledger
                                                             and $projection.LedgerGLLineItem   = _jrnlt.LedgerGLLineItem
  association [0..1] to I_OperationalAcctgDocItem as _iopacc on  $projection.AccountingDocument     = _iopacc.AccountingDocument
                                                             and $projection.CompanyCode            = _iopacc.CompanyCode
                                                             and $projection.FiscalYear             = _iopacc.FiscalYear
                                                             and $projection.AccountingDocumentItem = _iopacc.AccountingDocumentItem
  //                                                             and $projection.LedgerGLLineItem   = _iopacc.LedgerGLLineItem

{
  key _head.AccountingDocument,
  key _head.CompanyCode,
  key _head.FiscalYear,
      _head.Ledger,
      _head.LedgerGLLineItem,
      _head.AccountingDocumentItem,
      _jrnl.AccountingDocument                    as vouchenum,
      _head.PostingDate                           as Vouchedte,
      _iopacc.BusinessPlace                       as Plant,
      _iopacc.PaymentReference                    as instr,
      _head.DocumentDate,
      _head.TransactionCurrency                   as Currency,
      case _head.TransactionCurrency
      when 'INR'
        then 'Domestic Currency'
      else 'Export Currency'
      end                                         as Trasctype,
      _head.FiscalPeriod                          as period,
      _jrnl.AbsoluteExchangeRate                  as ExchangeRate,
      _comp.CompanyCodeName,
      _head.GLAccount,
      _GLText.GLAccountName,
      _jrnlt.Supplier,
      _sup.SupplierName,
      _sup.StreetName,
      _sup.CityName,
      _sup.PostalCode,

      cast(_sup.Region as regio preserving type ) as Region,
      _sup.TaxNumber3,
      _bnk.BankAccount,
      _bnk.BankName,
      _bntx.BPTaxNumber,
      _jrnl.AccountingDocCreatedByUser,
      _usenme.PersonFullName                      as cretedby,
      _jrnl.AccountingDocumentCreationDate        as creatdte,
      cast('' as abap.char( 3 ))                  as priview,
      cast('' as abap.char( 3 ))                  as ZIP,
      abap.string' '                              as pdf_url,
      abap.string' '                              as status,
      abap.string' '                              as message
}
where
      _head.Ledger           = '0L'
  and _head.LedgerGLLineItem = '000001'
