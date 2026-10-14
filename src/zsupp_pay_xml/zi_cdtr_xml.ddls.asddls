@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - Supp Pay - Creditor XML'
@Metadata.ignorePropagatedAnnotations: true
/*+[hideWarning] { "IDS" : [ "CARDINALITY_CHECK" ]  } */
define root view entity ZI_CDTR_XML as select from I_BusinessPartner as BusinessPartner

  // 1. Link Business Partner Bank records to fetch routing and account keys
  association [0..1] to I_BusinessPartnerBank      as _BPBank      on _BPBank.BusinessPartner = BusinessPartner.BusinessPartner
  
  association [0..1] to I_SuplrBankDetailsByIntId  as _subnk on _subnk.Supplier = BusinessPartner.BusinessPartner

  // 2. Link our Step 1 Supplier Address helper view
  association [0..1] to ZI_SUPP_XML            as _SupplierObj on _SupplierObj.Supplier   = BusinessPartner.BusinessPartner
  
  // 3. Link Business Partner Tax entries directly for GSTIN
  association [0..1] to I_Businesspartnertaxnumber as _BPTax       on _BPTax.BusinessPartner  = BusinessPartner.BusinessPartner
{
  key BusinessPartner.BusinessPartner,
      

      _BPBank.BankName,
      _subnk.Bank,//_BPBank.SWIFTCode,
      _BPBank.CityName             as BankCityName,
      _BPBank.BankAccount,
      case when _BPBank.BankAccountReferenceText = 'Current' then 1
           when _BPBank.BankAccountReferenceText = 'CURRENT' then 1
           else 2
      end as BankAccountType,
      _SupplierObj.Supplier,
      _SupplierObj.SupplierName,
      _SupplierObj.StreetName,
      _SupplierObj.PostalCode,
      _SupplierObj.CityName        as SupplierCityName,
      _SupplierObj.Region,
      _SupplierObj.Country         as SupplierCountry,
      _BPTax.BPTaxNumber,

      /* Associations */
      _BPBank,
      _subnk,
      _SupplierObj,
      _BPTax
}
