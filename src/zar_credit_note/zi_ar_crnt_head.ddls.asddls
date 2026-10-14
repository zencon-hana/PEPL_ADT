@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view for AR Credit Note Head'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_AR_CRNT_HEAD
  as select from I_AccountingDocumentJournal ( P_Language : $session.system_language ) as _head
  left outer join I_AccountingDocumentJournal( P_Language : $session.system_language ) as _head2   on  _head.AccountingDocument = _head2.AccountingDocument
                                                                                                     and _head.CompanyCode        = _head2.CompanyCode
                                                                                                     and _head.FiscalYear         = _head2.FiscalYear
                                                                                                     and _head2.Ledger            = '0L'
                                                                                                     and _head2.LedgerGLLineItem  = '000002'
  association [0..1] to I_JournalEntry            as _jrhed   on  $projection.FiscalYear         = _jrhed.FiscalYear
                                                              and $projection.AccountingDocument = _jrhed.AccountingDocument
                                                              and $projection.CompanyCode        = _jrhed.CompanyCode

  association [0..1] to I_JournalEntryItem        as _jritem  on  $projection.FiscalYear         = _jritem.FiscalYear
                                                              and $projection.AccountingDocument = _jritem.AccountingDocument
                                                              and $projection.CompanyCode        = _jritem.CompanyCode
                                                              and $projection.Ledger             = _jritem.Ledger
                                                              and $projection.LedgerGLLineItem   = _jritem.LedgerGLLineItem
  association [0..1] to I_CompanyCode             as _comp    on  $projection.CompanyCode = _comp.CompanyCode
  association [0..1] to I_Customer                as _custmer on  $projection.Customer = _custmer.Customer
  association [0..1] to I_IN_ElectronicDocInvoice as _einv    on  $projection.AccountingDocument = _einv.IN_EDocEInvcExtNmbr
                                                              and $projection.CompanyCode        = _einv.ElectronicDocCompanyCode
  association [0..1] to I_OperationalAcctgDocItem as _iopacc on  $projection.AccountingDocument     = _iopacc.AccountingDocument
                                                             and $projection.CompanyCode            = _iopacc.CompanyCode
                                                             and $projection.FiscalYear             = _iopacc.FiscalYear
                                                             and $projection.AccountingDocumentItem = _iopacc.AccountingDocumentItem
  association [0..1] to zzeinv_cockpit          as _zeinv   on  $projection.AccountingDocument = _zeinv.docno
{
  key _head.AccountingDocument,
  key _head.CompanyCode,
  key _head.FiscalYear,
      _head.Ledger,
      _head.LedgerGLLineItem,
      _head.AccountingDocumentItem,
      _head.CreationDate,
      _head.AccountingDocumentType as doctype,
      _iopacc.BusinessPlace as Plant,
      _einv.IN_ElectronicDocInvcRefNmbr,
      _einv.IN_ElectronicDocAcknNmbr,
      _einv.IN_ElectronicDocAcknDate,
      _head.Customer,
      _custmer.CustomerName,
      _custmer.Region,
      case _custmer.Region
      when 'AN' then 'ANDAMAN AND NICOBAR ISLANDS'
      when 'AP' then 'ANDHRA PRADESH'
      when 'AR' then 'ARUNACHAL PRADESH'
      when 'AS' then 'ASSAM'
      when 'BR' then 'BIHAR'
      when 'CG' then 'CHATTISGARH'
      when 'CH' then 'CHANDIGARH'
      when 'DH' then 'DADRA AND NAGAR HAVELI AND DAMAN AND DIU'
      when 'DL' then 'DELHI'
      when 'GA' then 'GOA'
      when 'GJ' then 'GUJRAT'
      when 'HP' then 'HIMACHAL PRADESH'
      when 'HR' then 'HARYANA'
      when 'JH' then 'JHARKHAND'
      when 'JK' then 'JAMMU AND KASHMIR'
      when 'KA' then 'KARNATAKA'
      when 'KL' then 'KERALA'
      when 'LA' then 'LADAKH'
      when 'LD' then 'LAKSHADWEEP'
      when 'MH' then 'MAHARASHTRA'
      when 'ML' then 'MEGHALAYA'
      when 'MN' then 'MANIPUR'
      when 'MP' then 'MADHYA PRADESH'
      when 'MZ' then 'MIZORAM'
      when 'NL' then 'NAGALAND'
      when 'OD' then 'ODISHA'
      when 'PB' then 'PUNJAB'
      when 'PY' then 'PUDUCHERRY'
      when 'RJ' then 'RAJASTHAN'
      when 'SK' then 'SIKKIM'
      when 'TN' then 'TAMIL NADU'
      when 'TR' then 'TRIPURA'
      when 'TS' then 'TELANGANA'
      when 'UK' then 'UTTARAKHAND'
      when 'UP' then 'UTTAR PRADESH'
      when 'WB' then 'WEST BENGAL'
      else ''
      end                        as RegionCodeDesc,
      _custmer.TaxNumber3        as CustGSTIN,
      _custmer.StreetName,
      _custmer.CityName,
      _custmer.Country,
      _custmer.PostalCode,
      case _jrhed.TransactionCurrency
       when 'INR'
         then 'Domestic Currency'
       else 'Export Currency'
      end                        as Trasctype,
      _head.CompanyCodeCurrency        as currency,
      _head.AccountingDocument         as vochrnu,
      _comp.CompanyCodeName,
      _jrhed.PostingDate         as vochdte,
      _jrhed.AbsoluteExchangeRate,
      _jritem.ReferenceDocument  as aginvno,
      _jrhed.AccountingDocumentHeaderText   as narration,
      _jrhed.DocumentReferenceID,
      _zeinv.ack_date as AckDate,
      _zeinv.ack_no as AckNo,
      _zeinv.irn,
      _zeinv.signed_qrcode as SignedQrcode,
      cast( '' as abap.char(3) ) as priview,
      cast( '' as abap.char(3) ) as ZIP,
      abap.string' '             as pdf_url,
      abap.string' '             as status,
      abap.string' '             as message

}
where
      _head.Ledger           = '0L'
  and _head.LedgerGLLineItem = '000001'
   and ( _head.AccountingDocumentType = 'DG'
    or _head.AccountingDocumentType = 'ZC' )
