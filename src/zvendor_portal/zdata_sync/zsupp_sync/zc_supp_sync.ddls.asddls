@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption View - Supp Sync'
@Metadata: { allowExtensions: true, ignorePropagatedAnnotations: true }
define root view entity ZC_SUPP_SYNC
  provider contract transactional_query
  as projection on ZI_SUPP_SYNC
{
  key Supplier,
 //key sap_uuid,
      SupplierName,
      SupplierAccountGroup,
      Customer,
      Region,
      CityName,
      PostalCode,
      StreetName,
      Country,
      SupplierLanguage,
      status,
      xicon,
      action,
      criticality,
      message,
      /* Associations */
      _supp
}
