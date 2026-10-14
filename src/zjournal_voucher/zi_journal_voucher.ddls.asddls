@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view for Journal Voucher'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_JOURNAL_VOUCHER
  as select from    I_AccountingDocumentJournal ( P_Language : $session.system_language ) as _head

    left outer join I_JournalEntry                                                        as _jhead  on  _head.AccountingDocument = _jhead.AccountingDocument
                                                                                                     and _head.CompanyCode        = _jhead.CompanyCode
                                                                                                     and _head.FiscalYear         = _jhead.FiscalYear
    left outer join I_BusinessUser                                                        as _usenme on _jhead.AccountingDocCreatedByUser = _usenme.UserID
  association [0..1] to I_CompanyCode      as _comp  on  $projection.CompanyCode = _comp.CompanyCode

  association [0..1] to I_JournalEntryItem as _jitem on  $projection.FiscalYear         = _jitem.FiscalYear
                                                     and $projection.AccountingDocument = _jitem.AccountingDocument
                                                     and $projection.CompanyCode        = _jitem.CompanyCode
                                                     and $projection.Ledger             = _jitem.Ledger
                                                     and $projection.LedgerGLLineItem   = _jitem.LedgerGLLineItem

   association [0..1] to I_OperationalAcctgDocItem as _iopacc on  $projection.AccountingDocument     = _iopacc.AccountingDocument
                                                             and $projection.CompanyCode            = _iopacc.CompanyCode
                                                             and $projection.FiscalYear             = _iopacc.FiscalYear
                                                             and $projection.AccountingDocumentItem = _iopacc.AccountingDocumentItem
{
  key _head.CompanyCode,
  key _head.FiscalYear,
  key _head.AccountingDocument,
      _head.Ledger,
      _head.LedgerGLLineItem,
      _head.AccountingDocumentItem,
      _head.DocumentDate,
      _head.PostingDate,
      _iopacc.BusinessPlace as Plant,
      _comp.CompanyCodeName,
      _jitem.ReferenceDocument,
      _usenme.PersonFullName                as createdby,
      _jhead.AccountingDocCreatedByUser     as approveby,
      _jhead.AccountingDocumentCreationDate as approvedt,
      _jhead.AccountingDocumentCreationDate as createdt,
      _jhead.DocumentReferenceID,
      _jhead.AccountingDocumentHeaderText,
      _jitem.NetDueDate,
      case _jhead.TransactionCurrency
        when 'INR'
          then 'Domestic Currency'
        else 'Export Currency'
      end                                   as Trasctype,
      _jhead.TransactionCurrency,
      cast( '' as abap.char(3) )            as priview,
      cast( '' as abap.char(3) )            as ZIP,
      abap.string' '                        as pdf_url,
      abap.string' '                        as status,
      abap.string' '                        as message
}
where
      _head.Ledger           = '0L'
  and _head.LedgerGLLineItem = '000001'
//  and(
//       _head.AccountingDocumentType = 'KG'
//    or _head.AccountingDocumentType = 'KR'
//    or _head.AccountingDocumentType = 'RK'
//    or _head.AccountingDocumentType = 'RE'
//  )
