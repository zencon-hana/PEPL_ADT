@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Value Help for Packing List APP'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZVH_PCKING_LIST_APP as select from I_SalesDocument
{
    @EndUserText.label: 'Sales Document'
    key SalesDocument
    
    
    
}
