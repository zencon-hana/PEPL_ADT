@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view of Cost Center F4'
@Metadata: { allowExtensions: true, ignorePropagatedAnnotations: true }
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_PORD_COSTC_F4 as select from I_CostCenterText
{
    key cast ( CostCenter as kostl preserving type )  as CostCenter,
    key cast ( ControllingArea as kokrs preserving type ) as ControllingArea,
    key cast ( Language as spras preserving type ) as Language,
    key ValidityEndDate,
    ValidityStartDate,
    CostCenterName,
    CostCenterDescription,
    /* Associations */
    _ControllingArea,
    _ControllingAreaText,
    _Language
}
