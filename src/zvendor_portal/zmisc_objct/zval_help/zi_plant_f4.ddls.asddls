@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - Plant - F4'
@Metadata: {    allowExtensions: true, ignorePropagatedAnnotations: true    }
define view entity ZI_PLANT_F4 as select from I_PlantStdVH
{
    @EndUserText: { label: 'Plant', quickInfo: 'Plant' }
    key Plant,
    @EndUserText: { label: 'Name', quickInfo: 'Name' }
    PlantName
}
