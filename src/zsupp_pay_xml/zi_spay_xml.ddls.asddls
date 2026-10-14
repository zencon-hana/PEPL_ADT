@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - Supp Pay XML'
@Metadata.ignorePropagatedAnnotations: true
/*+[hideWarning] { "IDS" : [ "CARDINALITY_CHECK" ]  } */
define root view entity ZI_SPAY_XML
  as select from I_OperationalAcctgDocItem as JournalEntry

  association [0..1] to ZI_DBTR_XML  as _Debtor   on  _Debtor.CompanyCode      = JournalEntry.CompanyCode
                                                  and _Debtor.HouseBank        = 'CITI1' //JournalEntry.HouseBank
                                                  and _Debtor.BusinessPlace    = JournalEntry.BusinessPlace
                                                  and _Debtor.HouseBankAccount = '6124' //JournalEntry.HouseBankAccount


  association [0..1] to ZI_CDTR_XML  as _Creditor on  _Creditor.BusinessPartner = JournalEntry.Supplier

  association [0..1] to zdt_spay_xml as _dbdat    on  _dbdat.compcode  = JournalEntry.CompanyCode
                                                  and _dbdat.accdoc    = JournalEntry.AccountingDocument
                                                  and _dbdat.fiscyr    = JournalEntry.FiscalYear
                                                  and _dbdat.accdocitm = JournalEntry.AccountingDocumentItem
                                                  and _dbdat.supplier  = JournalEntry.Supplier
{
  key JournalEntry.CompanyCode                                            as CompanyCode,
  key JournalEntry.AccountingDocument                                     as AccountingDocument,
  key JournalEntry.FiscalYear                                             as FiscalYear,
  key JournalEntry.AccountingDocumentItem                                 as AccountingDocumentItem,
  key JournalEntry.Supplier                                               as Supplier,
      $session.user                                                       as SystemUser,
      JournalEntry.PostingDate                                            as PostingDate,
      cast( JournalEntry.NetPaymentAbsoluteAmount as abap.dec( 23, 2 ) )  as NetAmountInTransCurrency,
      JournalEntry.TransactionCurrency                                    as Currency,
      JournalEntry.WithholdingTaxCode                                     as WTHTaxCode,
      cast( JournalEntry.WithholdingTaxAmount as abap.dec( 23, 2 ) )      as TotalWithholdingTaxAmount,
      cast( JournalEntry.WithholdingTaxBaseAmount  as abap.dec( 23, 2 ) ) as TotalWithholdingBaseAmount,
      JournalEntry.BusinessPlace                                          as BusinessPlace,
      _Debtor.Name                                                        as d_Name,
      //JournalEntry.HouseBank                                              as d_HouseBank,
      _Debtor.HouseBank                                                   as d_HouseBank,
      //JournalEntry.HouseBankAccount                                       as d_HouseBankAccount,
      _Debtor.HouseBankAccount                                            as d_HouseBankAccount,
      _Debtor.CustomerbyHB                                                as d_CustomerbyHB,
      _Debtor.BankAccount                                                 as d_BankAccount,
      _Debtor.BankKey                                                     as d_BankKey,
      _Debtor.SwiftCode                                                   as d_SwiftCode,
      _Debtor.StreetName                                                  as d_StreetName,
      _Debtor.PostalCode                                                  as d_PostalCode,
      _Debtor.CityName                                                    as d_CityName,
      _Debtor.Region                                                      as d_Region,
      _Debtor.Country                                                     as d_Country,
      _Debtor.GSTIN                                                       as d_GSTIN,
      _Creditor.SupplierName                                              as c_SupplierName,
      _Creditor.StreetName                                                as c_StreetName,
      _Creditor.PostalCode                                                as c_PostalCode,
      _Creditor.SupplierCityName                                          as c_CityName,
      _Creditor.Region                                                    as c_Region,
      _Creditor.SupplierCountry                                           as c_Country,
      _Creditor.BPTaxNumber                                               as c_GSTIN,
      _Creditor.BankName                                                  as c_BankName,
      //_Creditor.SWIFTCode                                                 as c_SWIFTCode,
      _Creditor.Bank                                                      as c_SWIFTCode,
      _Creditor.BankCityName                                              as c_BankCityName,
      _Creditor.BankAccount                                               as c_BankAccount,
      _Creditor.BankAccountType                                           as c_BankAccountType,
      _dbdat.downurl                                                      as DownloadUrl,
      _dbdat.urlicon                                                      as UrlText,
      _dbdat.downurlcsv                                                   as DownloadUrlCsv,
      _dbdat.urliconcsv                                                   as UrlTextCsv,
      cast('' as abap.char(3))                                            as action,

      /* Associations */
      _Debtor,
      _Creditor,
      _dbdat
}
where
  (
    (
         JournalEntry.AccountingDocumentType   =  'KZ'
      or JournalEntry.AccountingDocumentType   =  'ZP'
      or JournalEntry.AccountingDocumentType   =  'ZO'
    )
//    and  JournalEntry.ClearingJournalEntry     != ''
//    and  JournalEntry.ClearingJournalEntry     =  JournalEntry.AccountingDocument
    and  JournalEntry.FinancialAccountType     =  'K'
    and  JournalEntry.NetPaymentAbsoluteAmount >  0
  )
//  and(
//         JournalEntry.AccountingDocumentType   =  'ZO'
//    and  JournalEntry.ClearingJournalEntry     =  ''
//  )
