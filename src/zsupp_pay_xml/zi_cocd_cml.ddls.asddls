@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - Supp Pay - Cocd XML'
@Metadata.ignorePropagatedAnnotations: true
/*+[hideWarning] { "IDS" : [ "CARDINALITY_CHECK" ]  } */
define root view entity ZI_COCD_CML as select from I_CompanyCode
association [1..1] to I_Address_2 as _Add on _Add.AddressID = I_CompanyCode.AddressID 
{
    key I_CompanyCode.CompanyCode as CompanyCode,
    I_CompanyCode.CompanyCodeName as CompanyCodeName,
    I_CompanyCode.CityName as CityName,
    cast( I_CompanyCode.Country as land1 preserving type ) as Country,
    cast( I_CompanyCode.Language as spras preserving type ) as Language,
    I_CompanyCode.AddressID as AddressID,
    _Add.StreetName as StreetName,
    _Add.PostalCode as PostalCode,
    _Add.Region,
    /* Associations */
    I_CompanyCode._Address,
    I_CompanyCode._CompanyCodeHierNode,
    I_CompanyCode._Country,
    I_CompanyCode._Language,
    I_CompanyCode._OrgAddressDefaultRprstn,
    _Add // Make association public
}
