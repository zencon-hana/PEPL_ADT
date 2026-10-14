@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - Supp Pay - Supp Add XML'
@Metadata.ignorePropagatedAnnotations: true
/*+[hideWarning] { "IDS" : [ "CARDINALITY_CHECK" ]  } */
define root view entity ZI_SUPP_XML as select from I_Supplier as Supplier
  
  // Link Central Address Engine
  association [0..1] to I_Address_2 as _Address on _Address.AddressID = Supplier.AddressID
{
  key Supplier.Supplier,
      Supplier.SupplierName,
      Supplier.AddressID,
      
      Supplier.StreetName,
      Supplier.PostalCode,
      Supplier.CityName,
      cast( Supplier.Region as regio preserving type ) as Region,
      cast( Supplier.Country as land1 preserving type ) as Country,
      
      /* Central Address Engine Properties
      _Address.StreetName,
      _Address.PostalCode,
      _Address.CityName,
      _Address.Region,
      _Address.Country,*/
      
      /* Association */
      _Address
      
}
