@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for Recipt Voucher'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_RECIPT_VOUCHER_HEAD
  as select from    I_AccountingDocumentJournal( P_Language : $session.system_language ) as _head
    left outer join I_JournalEntryItem                                                   as _ijritem  on  _head.FiscalYear         = _ijritem.FiscalYear
                                                                                                      and _head.AccountingDocument = _ijritem.AccountingDocument
                                                                                                      and _head.CompanyCode        = _ijritem.CompanyCode
                                                                                                      and _head.Ledger             = _ijritem.Ledger
                                                                                                      and _head.LedgerGLLineItem   = _ijritem.LedgerGLLineItem
    left outer join I_JournalEntryItem                                                   as _ijritem1 on  _head.FiscalYear           = _ijritem1.FiscalYear
                                                                                                      and _head.AccountingDocument   = _ijritem1.AccountingDocument
                                                                                                      and _head.CompanyCode          = _ijritem1.CompanyCode
                                                                                                      and _ijritem1.Ledger           = '0L'
                                                                                                      and _ijritem1.LedgerGLLineItem = '000002'
    left outer join I_AccountingDocumentJournal( P_Language : $session.system_language ) as _head2    on  _head.AccountingDocument = _head2.AccountingDocument
                                                                                                      and _head.CompanyCode        = _head2.CompanyCode
                                                                                                      and _head.FiscalYear         = _head2.FiscalYear
                                                                                                      and _head2.Ledger            = '0L'
                                                                                                      and _head2.LedgerGLLineItem  = '000002'
    left outer join I_JournalEntry                                                       as _ijrnl    on  _head.AccountingDocument = _ijrnl.AccountingDocument
                                                                                                      and _head.CompanyCode        = _ijrnl.CompanyCode
                                                                                                      and _head.FiscalYear         = _ijrnl.FiscalYear
    left outer join I_BusinessUserBasic                                                  as _usenme   on _ijrnl.AccountingDocCreatedByUser = _usenme.UserID
    left outer join I_OperationalAcctgDocItem                                            as _iopacc1  on  _head.AccountingDocument            =  _iopacc1.AccountingDocument
                                                                                                      and _head.CompanyCode                   =  _iopacc1.CompanyCode
                                                                                                      and _head.FiscalYear                    =  _iopacc1.FiscalYear
                                                                                                      and _iopacc1.AccountingDocumentItem        =  '002'
                                                                                                      //and _iopacc1.ClearingAccountingDocument <> ''
    left outer join I_Customer                                                           as _isupp    on _iopacc1.Customer = _isupp.Customer



  association [0..1] to I_PurchaseOrderAPI01      as _po     on  $projection.PONO = _po.PurchaseOrder




  association [0..1] to I_CompanyCode             as _icmcde on  $projection.CompanyCode = _icmcde.CompanyCode


  association [0..1] to I_OperationalAcctgDocItem as _iopacc on  $projection.AccountingDocument     = _iopacc.AccountingDocument
                                                             and $projection.CompanyCode            = _iopacc.CompanyCode
                                                             and $projection.FiscalYear             = _iopacc.FiscalYear
                                                             and $projection.AccountingDocumentItem = _iopacc.AccountingDocumentItem


  association [0..1] to I_GLAccountText           as _igltxt on  $projection.cusacccde = _igltxt.GLAccount
                                                             and _igltxt.Language      = $session.system_language
    association [0..1] to I_GLAccountText           as _igltxt1 on  $projection.legacccde = _igltxt1.GLAccount
                                                             and _igltxt1.Language      = $session.system_language                                                           
  association [0..1] to I_HouseBankAccountLinkage as _ihouse on  $projection.HouseBank        = _ihouse.HouseBank
                                                             and $projection.HouseBankAccount = _ihouse.HouseBankAccount
{
  key _head.AccountingDocument,
  key _head.CompanyCode,
  key _head.FiscalYear,

      _head.Ledger,
      _head.LedgerGLLineItem,
      _head.AccountingDocumentItem,
      _head.HouseBank,
      _head.HouseBankAccount,
      _ihouse.BankAccount,
      _ihouse.BankName,
      _iopacc.BusinessPlace                              as Plant,
      _iopacc.PaymentReference                           as instru,
      _head.InvoiceReference,
      _head.InvoiceReferenceFiscalYear,

      _iopacc1.Customer,

      _isupp.CustomerName,

      _isupp.StreetName,
      _isupp.CityName,


      cast( _isupp.Country as land1_gp preserving type ) as Country,
      _isupp.PostalCode,
      cast( _isupp.Region as regio preserving type )     as Region,
      case _isupp.Region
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
      end                                                as RegionCodeDesc,
      _isupp.TelephoneNumber1,
      _isupp.TaxNumber3,

      cast( _icmcde.Company as rcomp_d preserving type ) as Trnsactionsite,
      cast( _icmcde.Company as rcomp_d preserving type ) as ACCsite,

      _ijrnl.AccountingDocument                          as VocheNumber,
      _ijrnl.PostingDate                                 as Vohcerdate,
      _ijrnl.TransactionCurrency                         as Currency,
      _ijrnl.AbsoluteExchangeRate,
      _ijrnl.DocumentDate                                as instdte,
      _head2.PurchasingDocument                          as PONO,
      _po.PurchaseOrderDate                              as Pdte,
      _po.PurchaseOrderType                              as potype,
      case
        when instr( _head.DocumentReferenceID, ' ' ) > 0
        then substring( _head.DocumentReferenceID, 1,
                        instr( _head.DocumentReferenceID, ' ' ) - 1 )
        else _head.DocumentReferenceID
      end                                                as SupInvRef,

      case
        when instr( _head.DocumentReferenceID, ' ' ) > 0
        then substring( _head.DocumentReferenceID,
                        instr( _head.DocumentReferenceID, ' ' ) + 1,
                        10 )
        else ''
      end                                                as SupInvDate,
      _ijritem.NetDueDate                                as duedte,

      _ijritem.GLAccount                                 as cusacccde,
      _igltxt.GLAccountName                              as cusaccdes,
      _iopacc1.GLAccount                                   as legacccde,
      _igltxt1.GLAccountName                               as legaccdes,
      _ijritem.DocumentItemText                          as Headnarr,

      _usenme.PersonFullName                             as cretedby,
      _ijrnl.AccountingDocumentCreationDate              as creatdte,

      case _ijrnl.TransactionCurrency
        when 'INR'
          then 'Domestic Currency'
        else 'Export Currency'
      end                                                as Trasctype,

      cast( '' as abap.char(3) )                         as priview,
      cast( '' as abap.char(3) )                         as zip,

      abap.string' '                                     as pdf_url,
      abap.string' '                                     as status,
      abap.string' '                                     as message
}

where
      _head.Ledger           = '0L'
  and _head.LedgerGLLineItem = '000001'
