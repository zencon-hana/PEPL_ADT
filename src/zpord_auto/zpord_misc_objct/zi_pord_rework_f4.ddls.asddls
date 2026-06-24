@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view of Rework F4'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_PORD_REWORK_F4 as select from zdt_rework 
                                                
{
    key reworkreason as Reworkreason,
    key workcenter as Workcenter,
    key plant as Plant,
    description as Description
}
