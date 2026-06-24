@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Value Help for Sales Sch Agreement'
@Metadata.ignorePropagatedAnnotations: false
define view entity ZVH_SALES_SCHED_AGR as select from I_SalesDocument
{
    @EndUserText.label: 'Sales Document'
   key cast( SalesDocument as vbeln_va preserving type  ) as SalesDocument
}
