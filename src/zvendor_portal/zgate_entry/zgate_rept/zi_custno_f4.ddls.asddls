@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - Cust F4 Gate Entry Rep'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_CUSTNO_F4
  as select distinct from zdt_gate_entry
{
  key cust_no as Customer,
      cust_name
}
