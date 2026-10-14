@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - Customer - F4'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_CUST_F4
  as select from I_Customer
{
  key cast( Customer as kunnr preserving type ) as Customer,
      CustomerName
}
