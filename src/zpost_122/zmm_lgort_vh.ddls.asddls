@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Value help for storage location'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZMM_LGORT_VH as select from zsubcon_lgort as strl
association [1..*] to ZMM_MaterialDocumentItem as item on item.Plant = strl.werks
{
    key strl.werks as Werks,
    key strl.lgort as Lgort
}
