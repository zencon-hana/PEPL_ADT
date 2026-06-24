@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Value Help for Domestic Sales Order'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZVH_DOMESTIC_SO as select from I_SalesOrder
{
        @EndUserText.label: 'SO No.'
    key SalesOrder
   
   
}
