@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view of Downtime F4'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_PORD_DOWNTIME_F4 as select from zdt_downtime
{
    key downtimecode as Downtimecode,
    key plant as Plant,
    description as Description
}
