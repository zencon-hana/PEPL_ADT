@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - Supp Pay - Debtor XML'
@Metadata.ignorePropagatedAnnotations: true
/*+[hideWarning] { "IDS" : [ "CARDINALITY_CHECK" ]  } */
define root view entity ZI_DBTR_XML
as select from I_Housebank as HouseBank

  // 1. Link House Bank Account properties to fetch routing codes
  association [0..1] to I_HouseBankAccountLinkage as _BankAccount on  _BankAccount.CompanyCode = HouseBank.CompanyCode
                                                                 and _BankAccount.HouseBank   = HouseBank.HouseBank

  // 2. Link our new custom Business Place Address resolver view
  association [0..1] to ZI_BPLA_XML           as _BusPlaceObj on  _BusPlaceObj.CompanyCode = HouseBank.CompanyCode
  
  // 3. Link our new company code Address resolver view
  association [0..1] to ZI_COCD_CML           as _compcode on  _compcode.CompanyCode = HouseBank.CompanyCode
{
  key cast( HouseBank.CompanyCode as bukrs preserving type ) as CompanyCode,
  key HouseBank.HouseBank as HouseBank,
      
      // House Banking Parameters
      CustomerByHouseBank as CustomerbyHB,
      _BankAccount.HouseBankAccount as HouseBankAccount,
      _BankAccount.BankAccount as BankAccount,
      cast( _BankAccount.BankInternalID as bankk preserving type ) as BankKey,
      _BankAccount.SWIFTCode as SwiftCode,
      
      // Central Address Engine Properties
//      _BusPlaceObj.Name,
      _BusPlaceObj.BusinessPlace,
//      _BusPlaceObj.StreetName,
//      _BusPlaceObj.PostalCode,
//      _BusPlaceObj.CityName,
//      _BusPlaceObj.Region,
//      _BusPlaceObj.Country,

       _compcode.CompanyCodeName as Name,
       _compcode.StreetName as StreetName,
       _compcode.PostalCode as PostalCode,
       _compcode.CityName as CityName,
       _compcode.Region as Region,
       _compcode.Country as Country, 
      
      // Local Tax ID
      _BusPlaceObj.GSTIN as GSTIN,

      // Exposed Association Paths
      _BankAccount,
      _BusPlaceObj,
      _compcode
}
