@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view of Prod Version F4'
@Metadata: { allowExtensions: true, ignorePropagatedAnnotations: true }
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_PORD_PVER_F4 as select from I_ProductionVersionBasicStdVH
association [0..1] to I_ProductionVersion as _pver on I_ProductionVersionBasicStdVH.Product = _pver.Material
                                                   and I_ProductionVersionBasicStdVH.Plant = _pver.Plant
                                                   and I_ProductionVersionBasicStdVH.ProductionVersion = _pver.ProductionVersion
                                                   and _pver.ProductionVersionStatus = '1'
//                                                   and _pver.ValidityStartDate <= $session.system_date
//                                                   and _pver.ValidityEndDate >= $session.system_date                                            
association [1..1] to I_ProductDescription as _desc on I_ProductionVersionBasicStdVH.Product = _desc.Product
                                                    and _desc.Language = $session.system_language
association [1..1] to I_Product as _prod on I_ProductionVersionBasicStdVH.Product = _prod.Product 
{
    @EndUserText: { label: 'Material' }
    key cast ( Product as matnr preserving type) as Product,
    @EndUserText: { label: 'Plant' }
    key cast ( Plant as werks_d preserving type ) as Plant,
    @UI.hidden: true
    @EndUserText: { label: 'Production Version' }
    key cast ( ProductionVersion as verid preserving type ) as ProductionVersionVH,
    @EndUserText: { label: 'Production Version' }
    _pver.ProductionVersion as ProductionVersion,
    @EndUserText: { label: 'Description' }
    ProductionVersionText,
    @EndUserText: { label: 'Material Description' }
    _desc.ProductDescription,
    @EndUserText: { label: 'UoM' }
    cast ( _prod.BaseUnit as meins preserving type ) as UoM,
    @EndUserText: { label: 'Language' }
    cast ( _desc.Language as spras preserving type ) as Language,
    @EndUserText: { label: 'Routing' }
    _pver.BillOfOperationsGroup as Routing,
    @EndUserText: { label: 'Routing Variant' }
    _pver.BillOfOperationsVariant as RoutingVariant,
    @EndUserText: { label: 'Validity End Date' }
    ValidityEndDate,
    @EndUserText: { label: 'Validity Start Date' }
    ValidityStartDate,
    
    /* Associations */
    _Plant,
    _Product,
    _desc,
    _prod,
    _pver
} where _pver.BillOfOperationsGroup is not initial
    and _pver.ProductionVersionStatus != ''
    and _pver.BOMCheckStatus != ''
    and ( _pver.ValidityStartDate <= $session.system_date and _pver.ValidityEndDate >= $session.system_date )
