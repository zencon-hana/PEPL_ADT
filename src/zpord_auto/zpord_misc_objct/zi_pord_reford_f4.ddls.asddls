@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view of Reference Order F4'
@Metadata: { allowExtensions: true, ignorePropagatedAnnotations: true }
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
/*+[hideWarning] { "IDS" : [ "CARDINALITY_CHECK" ]  } */
define view entity ZI_PORD_REFORD_F4 as select from I_ProductionOrderItem
association [0..1] to I_ProductionOrder as _head on I_ProductionOrderItem.ProductionOrder = _head.ProductionOrder
association [1..1] to I_ProductDescription as _text on I_ProductionOrderItem.Product = _text.Product
                                                    and _text.Language = $session.system_language
association [0..1] to I_ProductionOrderConfirmation as _conf on I_ProductionOrderItem.ProductionOrder = _conf.ProductionOrder
                                                             
{
    @EndUserText: { label: 'Production Order' }
    key I_ProductionOrderItem.ProductionOrder as ProductionOrder,
    @EndUserText: { label: 'Order Item' }
    key I_ProductionOrderItem.ProductionOrderItem as ProductionOrderItem,
    @EndUserText: { label: 'Material' }
    I_ProductionOrderItem.Product as Product,
    @EndUserText: { label: 'Description' }
    _text.ProductDescription as Description,
    @EndUserText: { label: 'Version' }
    I_ProductionOrderItem.ProductionVersion as Version,
    @EndUserText: { label: 'Quantity' }
    cast( _head.OrderPlannedTotalQty as abap.dec( 13, 2 ) ) as OrdQty,
    @EndUserText: { label: 'Rework Qty' }
    cast( _conf.ConfirmationReworkQuantity as abap.dec( 13, 2 ) ) as RwkQty,
    @EndUserText: { label: 'UoM' }
    I_ProductionOrderItem.BaseUnit as UoM,
    @EndUserText: { label: 'Order Type' }
    _head.ProductionOrderType as OrderType,
    @EndUserText: { label: 'Production Plant' }
    _head.ProductionPlant as Plant,
    @EndUserText: { label: 'Storage Location' }
    I_ProductionOrderItem.StorageLocation as StorageLocation,
    /*Associations*/
    _head,
    _conf,
    _text
} where ( ProductionOrderType = 'SORD' )
  and _head.CreationDate <= $session.system_date
//  and _conf.ConfirmationReworkQuantity > 0
  and _conf.FinalConfirmationType = ''
