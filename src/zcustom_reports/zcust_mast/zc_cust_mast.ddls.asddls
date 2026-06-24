@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view for Customer Master rep'
@Metadata:{allowExtensions: true, ignorePropagatedAnnotations: true}
define root view entity ZC_CUST_MAST
  provider contract transactional_query
  as projection on ZI_CUST_MAST
{
  key Customer,
  key Division,
  key DistributionChannel,
      CustomerName,
      Country,
      CityName,
      PostalCode,
      SearchTerm,
      Region,
      StreetName,
      TelephoneNumber1,
      AddressID,
      AccountGroup,
      DistrictName,
      POBox,
      POBoxPostalCode,
      POBoxCity,
      CityCode,
      POBoxCtryRegion,
      ReconciliationAccount,
      CompanyCode,
      PaymentTermsKey,
      GSTIN,
      PAN,
      AccountAssignmentGroup,
      PricingProcedure,
      ExternalBPNumber,
      BankDetailsID,
      BankName,
      BankNumber,
      BankControlKey,
      BankAccountHolderName,
      AccountName,
      BankReferenceDetails
}
