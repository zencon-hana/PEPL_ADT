@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view of Attended by F4'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_PORD_ATTENBY_F4 as select from zdt_attend
{
    key attnby as Attnby,
    key attnpr as Attnpr,
    key plant as Plant,
    description as Description
}
