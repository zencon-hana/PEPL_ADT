@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for Payment Voucher Item'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_PAYMENT_VCHR_ITEM
  as select from    I_OperationalAcctgDocItem  as _item
    left outer join I_JournalEntry                                                       as _jent   on  _item.CompanyCode                = _jent.CompanyCode
                                                                                                    and _item.FiscalYear      = _jent.FiscalYear
                                                                                                    and _item.AccountingDocument = _jent.AccountingDocument
  

    left outer join I_JournalEntryItem                                                   as _jrnlt1 on  _item.ClearingAccountingDocument = _jrnlt1.AccountingDocument
                                                                                                    and _item.CompanyCode                = _jrnlt1.CompanyCode
                                                                                                    and _item.FiscalYear      = _jrnlt1.FiscalYear
                                                                                                    and _jrnlt1.Ledger                   = '0L'
                                                                                                    and _item.LedgerGLLineItem           = _jrnlt1.LedgerGLLineItem
                                                                                                    and _jrnlt1.FinancialAccountType     = 'S'
    
//    left outer join ZI_KZ_DOCS as kz
//  on  _item.ClearingAccountingDocument = kz.ClearingAccountingDocument
//  and _item.CompanyCode = kz.CompanyCode
//  and _item.ClearingDocFiscalYear = kz.ClearingDocFiscalYear
    
//    left outer join I_AccountingDocumentJournal ( P_Language :$session.system_language ) as _acc2   on  _item.ClearingAccountingDocument = _acc2.AccountingDocument
//                                                                                                    and _item.CompanyCode                = _acc2.CompanyCode
//                                                                                                    and _item.FiscalYear      = _acc2.FiscalYear
//                                                                                                    and _acc2.Ledger                     = '0L'
//   
//                                                                                                   // and _acc2.FinancialAccountType       = 'K'
//                                                                                                    and _acc2.SpecialGLCode              = 'A'

    left outer join I_Supplier                                                           as _sup    on _item.Supplier = _sup.Supplier
    left outer join I_BusinessPartnerBank                                                as _bnk    on _item.Supplier = _bnk.BusinessPartner
  
   association [1..1] to I_GLAccountText as _gl on $projection.GLAccount = _gl.GLAccount
//  association [0..1] to I_OperationalAcctgDocItem as _due on  _item.ClearingAccountingDocument = _due.ClearingAccountingDocument
//                                                          and _item.AccountingDocument         = _due.AccountingDocument
//                                                          and _item.AccountingDocumentItem     = _due.AccountingDocumentItem
//                                                          and _item.CompanyCode                = _due.CompanyCode
//                                                          and _item.ClearingAccountingDocument = _due.ClearingJournalEntry
//                                                          and _item.ClearingDocFiscalYear      = _due.ClearingDocFiscalYear
  association [0..1] to I_OperationalAcctgDocItem as _adv on  _item.ClearingAccountingDocument = _adv.ClearingAccountingDocument
                                                          and _item.AccountingDocument         = _adv.AccountingDocument
                                                          and _item.AccountingDocumentItem     = _adv.AccountingDocumentItem
                                                          and _item.CompanyCode                = _adv.CompanyCode
                                                          and _adv.SpecialGLTransactionType = 'A'
                                                          //and _item.ClearingDocFiscalYear      = _due.ClearingDocFiscalYear
  association [0..1] to ZI_TOTAL_PAYMENT as _total on  _item.ClearingAccountingDocument = _total.ClearingJournalEntry
                                                  and  _item.FiscalYear = _total.FiscalYear
    
{
  key _item.AccountingDocument,
  key _item.CompanyCode,
  key _item.FiscalYear,
  //key _item.Ledger,
  //key _item.LedgerGLLineItem,
      _jent.DocumentReferenceID       as suppdoc,
      //    _item1.DocumentReferenceID       as suppdoc1,
      _item.PostingDate,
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
      _jent.DocumentDate              as AccountingDocumentDate,
      _item.NetDueDate                 as duedate,
      _item.TransactionCurrency,
      @Semantics.amount.currencyCode: 'TransactionCurrency'
//      case
//      when _item.CreditAmountInCoCodeCrcy  is null
//      or   _item.CreditAmountInCoCodeCrcy = 0
//      then  _item.DebitAmountInCoCodeCrcy
//      else - _item.CreditAmountInCoCodeCrcy
     case
       when _item.AccountingDocumentType = 'KR'
      then
       _item.AbsoluteAmountInCoCodeCrcy * -1             
      else _item.AbsoluteAmountInCoCodeCrcy end as voucheramt,
      @Semantics.amount.currencyCode: 'TransactionCurrency'
//      case
//      when _acc2.CreditAmountInTransCrcy  is null
//        or _acc2.CreditAmountInTransCrcy = 0
//      then _acc2.DebitAmountInTransCrcy
//      else - _acc2.CreditAmountInTransCrcy
      _adv.AbsoluteAmountInCoCodeCrcy    as advanceamt,
       @Semantics.amount.currencyCode: 'TransactionCurrency'
      _total.TotalPaymentAmount as total,
   //   @Semantics.amount.currencyCode: 'TransactionCurrency'
   //   _item.DebitAmountInTransCrcy    as amtINR,
      //      case
      //      when _jent1.AccountingDocument = ' '
      //      then  _item.ClearingAccountingDocument
      //      else _jent1.AccountingDocument end as ClearingAccountingDocument,
     _item.ClearingAccountingDocument,
      _item.AccountingDocument as supportingdocument,
      _item.ClearingDocFiscalYear,
      _item.GLAccount,
      _gl.GLAccountName,
      _jent.DocumentReferenceID       as refdoc,
      _item.Supplier,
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
      end                             as RegionCodeDesc,
      _sup.TaxNumber3,
      _bnk.BankName,
      _bnk.BankNumber

}
where
      
//         kz.ClearingAccountingDocument is null
      _item.AccountingDocumentType =  'KR'
       or  _item.AccountingDocumentType = 'UE' 
       or _item.AccountingDocumentType = 'RE'
      
   and  _item.ClearingAccountingDocument <> ''
