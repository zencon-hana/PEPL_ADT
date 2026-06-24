@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view for Vendor Master report'
@Metadata:{allowExtensions : true, ignorePropagatedAnnotations: true }
define root view entity ZC_VEND_MAST
  provider contract transactional_query
  as projection on ZI_VEND_MAST
{
  key Supplier,
  key WithholdingTaxCode,
      Country,
      SupplierName,
      Name2,
      Name3,
      Name4,
      CityName,
      DistrictName,
      PostalCode,
      Street,
      Address,
      SupplierAccountGroup,
      Customer,
      Telephone1,
      Telephone2,
      FaxNumber,
      POBox,
      CompanyCode,
      ReconciliationAccount,
      PaymentTerms,
      WithholdingTaxCountry,
      PAN,
      VATRegistration,
      BankDetailsID,
      BankName,
      BankNumber,
      BankControlKey,
      BankAccountHolderName,
      AccountName,
      BankReferenceDetails,
      GSTIN,
      MSMENo,
      MSMEType,
      EmailAddress
}
