@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view of Scrap F4'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_PORD_SCRAP_F4 as select from zdt_scrap
{
    key scrapreason as Scrapreason,
    key workcenter as Workcenter,
    key plant as Plant,
    description as Description
}
