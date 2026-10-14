@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption View - Supp Pay - XML'
@Metadata: {    allowExtensions: true,  ignorePropagatedAnnotations: true   }
define root view entity ZC_SPAY_XML
  provider contract transactional_query
  as projection on ZI_SPAY_XML
{
  key CompanyCode,
  key AccountingDocument,
  key FiscalYear,
  key AccountingDocumentItem,
  key Supplier,
      SystemUser,
      PostingDate,
      NetAmountInTransCurrency,
      Currency,
      WTHTaxCode,
      TotalWithholdingTaxAmount,
      TotalWithholdingBaseAmount,
      BusinessPlace,
      d_Name,
      d_HouseBank,
      d_HouseBankAccount,
      d_CustomerbyHB,
      d_BankAccount,
      d_BankKey,
      d_SwiftCode,
      d_StreetName,
      d_PostalCode,
      d_CityName,
      d_Region,
      d_Country,
      d_GSTIN,
      c_SupplierName,
      c_StreetName,
      c_PostalCode,
      c_CityName,
      c_Region,
      c_Country,
      c_GSTIN,
      c_BankName,
      c_SWIFTCode,
      c_BankCityName,
      c_BankAccount,
      c_BankAccountType,
      DownloadUrl,
      @Semantics.imageUrl: true
      UrlText,
      DownloadUrlCsv,
      @Semantics.imageUrl: true
      UrlTextCsv,
      action,
      /* Associations */
      _Creditor,
      _Debtor
}
where
  SystemUser = $session.user
