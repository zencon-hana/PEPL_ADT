@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view for Vendor Master report'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_VEND_MAST
  as select from    I_Supplier                     as a
    left outer join I_AddressDefaultRepresentation as b on a.AddressID = b.AddressID

    left outer join I_SupplierCompany              as c on a.Supplier = c.Supplier

    left outer join I_SupplierWithHoldingTax       as d on a.Supplier = d.Supplier

    left outer join I_BusinessPartnerBank          as e on a.Supplier = e.BusinessPartner

    left outer join I_BuPaIdentification           as f on a.Supplier = f.BusinessPartner

    left outer join I_AddressEmailAddress_2        as g on a.AddressID = g.AddressID

{
  key a.Supplier                 as Supplier,
  key d.WithholdingTaxCode       as WithholdingTaxCode,
      a.Country                  as Country,
      a.SupplierName             as SupplierName,
      a.BusinessPartnerName2     as Name2,
      a.BusinessPartnerName3     as Name3,
      a.BusinessPartnerName4     as Name4,
      a.CityName                 as CityName,
      a.DistrictName             as DistrictName,
      a.PostalCode               as PostalCode,
      a.StreetName               as Street,
      a.AddressID                as Address,
      a.SupplierAccountGroup     as SupplierAccountGroup,
      a.Customer                 as Customer,
      a.PhoneNumber1             as Telephone1,
      a.PhoneNumber2             as Telephone2,
      a.FaxNumber                as FaxNumber,
      b.POBox                    as POBox,
      c.CompanyCode              as CompanyCode,
      c.ReconciliationAccount    as ReconciliationAccount,
      c.PaymentTerms             as PaymentTerms,
      c.WithholdingTaxCountry    as WithholdingTaxCountry,
      a.BusinessPartnerPanNumber as PAN,
      a.VATRegistration          as VATRegistration,
      e.BankIdentification       as BankDetailsID,
      e.BankName                 as BankName,
      e.BankNumber               as BankNumber,
      e.BankControlKey           as BankControlKey,
      e.BankAccountHolderName    as BankAccountHolderName,
      e.BankAccountName          as AccountName,
      e.BankAccountReferenceText as BankReferenceDetails,
      a.TaxNumber3               as GSTIN,
      f.BPIdentificationNumber   as MSMENo,
      f.BPIdentificationType     as MSMEType,
      g.EmailAddress
}
