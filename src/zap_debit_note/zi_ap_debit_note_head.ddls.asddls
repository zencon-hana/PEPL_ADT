@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for Debit Note Head'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_AP_DEBIT_NOTE_HEAD
  as select from    I_AccountingDocumentJournal ( P_Language : $session.system_language ) as _head
    left outer join I_Businesspartnertaxnumber                                            as _tax    on _head.Supplier = _tax.BusinessPartner
    left outer join I_JournalEntry                                                        as _jhead  on  _head.AccountingDocument = _jhead.AccountingDocument
                                                                                                     and _head.CompanyCode        = _jhead.CompanyCode
                                                                                                     and _head.FiscalYear         = _jhead.FiscalYear
    left outer join I_BusinessUser                                                        as _usenme on _jhead.AccountingDocCreatedByUser = _usenme.UserID
     left outer join zvendor_db_note                        as _note   on  _head.AccountingDocument = _note.accountingdocument
                                                                      and _head.CompanyCode        = _note.companycode
                                                                      and _head.FiscalYear         = _note.fiscalyear
  association [0..1] to I_CompanyCode      as _comp  on  $projection.CompanyCode = _comp.CompanyCode
  association [0..1] to I_Supplier         as _supp  on  $projection.Supplier = _supp.Supplier
  association [0..1] to I_JournalEntryItem as _jitem on  $projection.FiscalYear         = _jitem.FiscalYear
                                                     and $projection.AccountingDocument = _jitem.AccountingDocument
                                                     and $projection.CompanyCode        = _jitem.CompanyCode
                                                     and $projection.Ledger             = _jitem.Ledger
                                                     and $projection.LedgerGLLineItem   = _jitem.LedgerGLLineItem


{
  key _head.CompanyCode,
  key _head.FiscalYear,
  key _head.AccountingDocument,
      _head.Ledger,
      _head.LedgerGLLineItem,
      _head.GLAccountName,
      _head.DocumentDate,
      _head.Supplier,
      _head.Plant,
      _supp.AuthorizationGroup,
      _supp.BusinessPartnerFormOfAddress,
      _head.CompanyCodeCurrency,
      _comp.CompanyCodeName,
      _supp.SupplierName,
      _supp.Region,
      _supp.CityName,
      _supp.StreetName,
      _supp.PostalCode,
      _supp.PhoneNumber1,
      _supp.TaxNumber3,
      _tax.BPTaxNumber,
      _jitem.GLAccount,
      _jitem.ReferenceDocument,
      _jhead.AbsoluteExchangeRate,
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
      _note.note as Remarks,
      abap.string' '                        as pdf_url,
      abap.string' '                        as status,
      abap.string''                         as Remark,
      abap.string' '                        as message
}
where
       _head.Ledger                 = '0L'
  and  _head.LedgerGLLineItem       = '000001'
  and(
       _head.AccountingDocumentType = 'KG'
    or _head.AccountingDocumentType = 'KR'
    or _head.AccountingDocumentType = 'RK'
    or _head.AccountingDocumentType = 'RE'
  )
//  and _head.DebitCreditCode = 'S'
