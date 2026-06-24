@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Payment Voucher Head'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_PAYMENT_VCHR_HEAD
  as select from    I_AccountingDocumentJournal( P_Language: $session.system_language ) as _head
    left outer join I_JournalEntryItem                                                  as _jrnlt1 on  _head.AccountingDocument     = _jrnlt1.AccountingDocument
                                                                                                   and _head.CompanyCode            = _jrnlt1.CompanyCode
                                                                                                   and _head.FiscalYear             = _jrnlt1.FiscalYear
                                                                                                   and _jrnlt1.Ledger               = '0L'
                                                                                                   and _jrnlt1.LedgerGLLineItem     = '000002'
                                                                                                   and _jrnlt1.FinancialAccountType = 'K'
    left outer join I_Supplier                                                          as _sup    on _jrnlt1.Supplier = _sup.Supplier
    left outer join I_BusinessPartnerBank                                               as _bnk    on _jrnlt1.Supplier = _bnk.BusinessPartner
    left outer join I_Businesspartnertaxnumber                                          as _bntx   on _sup.Supplier = _bntx.BusinessPartner
    left outer join I_SupplierCompany                                                   as _scomp  on _sup.Supplier = _scomp.Supplier
    left outer join I_GLAccountText                                                     as _GLText on  _head.GLAccount  = _GLText.GLAccount
                                                                                                   and _GLText.Language = $session.system_language
    left outer join I_Housebank                                                         as _ihbnk  on _jrnlt1.HouseBank = _ihbnk.HouseBank
    left outer join I_Bank_2                                                            as _ibk    on _ihbnk.BankInternalID = _ibk.BankInternalID

    left outer join I_JournalEntry                                                      as _jrnl   on  _head.AccountingDocument = _jrnl.AccountingDocument
                                                                                                   and _head.CompanyCode        = _jrnl.CompanyCode
                                                                                                   and _head.FiscalYear         = _jrnl.FiscalYear
    left outer join I_BusinessUser                                                      as _usenme on _jrnl.AccountingDocCreatedByUser = _usenme.UserID
  association [0..1] to I_CompanyCode      as _comp  on  $projection.CompanyCode = _comp.CompanyCode
  association [0..1] to I_JournalEntryItem as _jrnlt on  $projection.AccountingDocument = _jrnlt.AccountingDocument
                                                     and $projection.CompanyCode        = _jrnlt.CompanyCode
                                                     and $projection.FiscalYear         = _jrnlt.FiscalYear
                                                     and $projection.Ledger             = _jrnlt.Ledger
                                                     and $projection.LedgerGLLineItem   = _jrnlt.LedgerGLLineItem

{
  key _head.AccountingDocument,
  key _head.CompanyCode,
  key _head.FiscalYear,
      _head.Ledger,
      _head.LedgerGLLineItem,
      _head.DocumentDate,
      _head.GLAccount,
      _GLText.GLAccountName,
      _jrnlt.Plant,
      _ihbnk.BankInternalID,
      _ihbnk.HouseBankChargeAccount        as cobnknme,
      _head.TransactionCurrency,
      _jrnl.AccountingDocumentType,
      _jrnlt1.HouseBank,
      _ibk.BankName                        as combnknum,
      case _head.TransactionCurrency
        when 'INR'
          then 'Domestic Currency'
        else 'Export Currency'
      end                                  as Trasctype,
      _head.FiscalPeriod                   as period,
      _jrnl.AbsoluteExchangeRate,
      _comp.CompanyCodeName,
      _jrnlt1.Supplier,
      _sup.SupplierName,
      _sup.StreetName,
      _sup.CityName,
      _sup.PostalCode,
      _sup.Region,
      case _sup.Region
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
      end                                  as RegionCodeDesc,
      _sup.TaxNumber3,
      _bnk.BankAccount,
      _bnk.BankName,
      _bntx.BPTaxNumber,
      _usenme.PersonFullName               as cretedby,
      _jrnl.AccountingDocumentCreationDate as creatdte,
      cast( '' as abap.char(3) )           as priview,
      cast( '' as abap.char(3) )           as zip,
      abap.string' '                       as pdf_url,
      abap.string' '                       as status,
      abap.string' '                       as message

}
where
      _head.Ledger                 = '0L'
  and _head.LedgerGLLineItem       = '000001'
  and _head.AccountingDocumentType = 'KZ'
