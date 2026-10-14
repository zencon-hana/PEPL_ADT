@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - Supp Pay - BuPla XML'
@Metadata.ignorePropagatedAnnotations: true
/*+[hideWarning] { "IDS" : [ "CARDINALITY_CHECK" ]  } */
define root view entity ZI_BPLA_XML as select from I_BusinessPlace as BusPlace
  association [0..1] to I_CompanyCode as _cocd on BusPlace.CompanyCode = _cocd.CompanyCode
  association [0..1] to I_Address_2 as _Address on BusPlace.AddressID = _Address.AddressID 
{
  key cast( BusPlace.CompanyCode as bukrs preserving type ) as CompanyCode,
  key BusPlace.BusinessPlace as BusinessPlace,
      BusPlace.IN_GSTIdentificationNumber as GSTIN,
      BusPlace.AddressID,
      // Pulling direct fields out of the address engine
      _Address.StreetName as StreetName,
      _Address.PostalCode as PostalCode,
      _Address.CityName as CityName,
      _Address.Region as Region,
      _Address.Country as Country,
      
      _cocd.CompanyCodeName as Name,
      
      /*Association */
      _Address,
      _cocd
}
