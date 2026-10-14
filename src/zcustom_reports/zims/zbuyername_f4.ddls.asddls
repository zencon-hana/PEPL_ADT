@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'F4 for Buyer Name'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZBUYERNAME_F4
  as select distinct from I_Product
{
  key IndustryStandardName as BuyerName
}
