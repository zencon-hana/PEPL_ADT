@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - Supp Sync'
/*+[hideWarning] { "IDS" : [ "CARDINALITY_CHECK" ]  } */
define root view entity ZI_SUPP_SYNC
  as select from I_Supplier
  association [1..1] to zdt_vend_sync as _supp on $projection.Supplier = _supp.supplier
                                          and _supp.userid = $session.user
                                               
{
  key Supplier,
  //key _supp.sap_uuid,
      SupplierName,
      cast ( SupplierAccountGroup as ktokk preserving type ) as SupplierAccountGroup,
      cast ( Customer as kunnr preserving type )             as Customer,
      cast ( Region as regio preserving type )               as Region,
      CityName,
      PostalCode,
      StreetName,
      cast ( Country as land1 preserving type )              as Country,
      cast ( SupplierLanguage as spras preserving type )     as SupplierLanguage,

      _supp.status,
      cast ( '' as abap.char(3) )                            as xicon,
      cast ( '' as abap.char(3) )                            as action,
      case when _supp.status = '200' then 3
           when _supp.status = '400' then 1
           when _supp.status = '' then 0
           else 2
      end                                                    as criticality,
      case when _supp.message is initial then 'Ready to Sync'
           when _supp.message is not initial then _supp.message
           else 'Ready to Sync'
      end                                                    as message,
      /* Association */
      _supp
}
