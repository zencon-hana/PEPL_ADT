@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view of Prod Plant F4'
@Metadata: {    allowExtensions: true, ignorePropagatedAnnotations: true    }
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_PORD_PPLNT_F4 as select from I_ProductionVersionBasicStdVH
{
    @UI.hidden: true
    key cast ( Product as matnr preserving type ) as Product,
    @UI.hidden: true
    key cast ( ProductionVersion as verid preserving type ) as ProductionVersion,
    key cast ( Plant as werks_d preserving type ) as Plant,
    _Plant.PlantName,
    /* Associations */
    _Plant,
    _Product
}
