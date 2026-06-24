@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view for Customer Master rep'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_CUST_MAST as select from I_Customer                     as a
    left outer join I_AddressDefaultRepresentation as b on a.AddressID = b.AddressID

    left outer join I_CustomerCompany              as c on a.Customer = c.Customer

    left outer join I_Businesspartnertaxnumber     as d on d.BusinessPartner = a.Customer

    left outer join I_CustomerSalesArea            as e on a.Customer = e.Customer

    left outer join I_BusinessPartner              as f on a.Customer = f.BusinessPartner

    left outer join I_BusinessPartnerBank          as g on a.Customer = g.BusinessPartner
{
  key a.Customer                       as Customer,
  key e.Division                       as Division,
  key e.DistributionChannel            as DistributionChannel,
      a.CustomerName                   as CustomerName,
      a.Country                        as Country,
      a.CityName                       as CityName,
      a.PostalCode                     as PostalCode,
      a.SortField                      as SearchTerm,
      a.Region                         as Region,
      a.StreetName                     as StreetName,
      a.TelephoneNumber1               as TelephoneNumber1,
      a.AddressID                      as AddressID,
      a.CustomerAccountGroup           as AccountGroup,
      a.DistrictName                   as DistrictName,
      b.POBox                          as POBox,
      b.POBoxPostalCode                as POBoxPostalCode,
      b.POBoxDeviatingCityName         as POBoxCity,
      b.POBoxDeviatingCityCode         as CityCode,
      b.POBoxDeviatingCountry          as POBoxCtryRegion,
      c.ReconciliationAccount          as ReconciliationAccount,
      c.CompanyCode                    as CompanyCode,
      c.PaymentTerms                   as PaymentTermsKey,
      d.BPTaxNumber                    as GSTIN,
      d.BPTaxNumber                    as PAN,
      e.CustomerAccountAssignmentGroup as AccountAssignmentGroup,
      e.CustomerPricingProcedure       as PricingProcedure,
      f.BusinessPartnerIDByExtSystem   as ExternalBPNumber,
      g.BankIdentification             as BankDetailsID,
      g.BankName                       as BankName,
      g.BankNumber                     as BankNumber,
      g.BankControlKey                 as BankControlKey,
      g.BankAccountHolderName          as BankAccountHolderName,
      g.BankAccountName                as AccountName,
      g.BankAccountReferenceText       as BankReferenceDetails
}
