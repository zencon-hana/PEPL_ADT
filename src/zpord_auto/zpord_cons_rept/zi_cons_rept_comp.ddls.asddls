@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - Rept - Order Comp Data'
@Metadata.ignorePropagatedAnnotations: true
/*+[hideWarning] { "IDS" : [ "CARDINALITY_CHECK" ]  } */
define view entity ZI_CONS_REPT_COMP
  as select from I_ProductionOrderComponent
  association [1..1] to I_ProductionOrder           as _pord on  _pord.ProductionOrder          = I_ProductionOrderComponent.ProductionOrder
                                                             and _pord.Reservation              = I_ProductionOrderComponent.Reservation
                                                             and _pord.BillOfMaterialInternalID = I_ProductionOrderComponent.BillOfMaterialInternalID
                                                             and _pord.BillOfMaterialVariant    = I_ProductionOrderComponent.BillOfMaterialVariant
  association [0..1] to I_BillOfMaterialItemBasic   as _ibom on  _ibom.BillOfMaterial               = $projection.BillOfMaterialInternalID
                                                             and _ibom.BillOfMaterialItemCategory   = $projection.BillOfMaterialItemCategory
                                                             and _ibom.BillOfMaterialItemNodeNumber = $projection.BillOfMaterialItemNodeNumber
                                                             and _ibom.BillOfMaterialItemNumber     = $projection.BillOfMaterialItemNumber
                                                             and _ibom.BillOfMaterialComponent      = $projection.Material
  association [1..1] to I_BillOfMaterialHeaderDEX_2 as _head on  _head.BillOfMaterial        = I_ProductionOrderComponent.BillOfMaterialInternalID
                                                             and _head.BillOfMaterialVariant = I_ProductionOrderComponent.BillOfMaterialVariant
{
  key Reservation,
  key ReservationItem,
  key ReservationRecordType,
  key ProductionOrder,
      Material,
      Plant,
      cast( _ibom.BillOfMaterial as abap.char( 8 ) )                 as BillOfMaterial,
      BillOfMaterialVariant,
      BillOfMaterialInternalID,
      BillOfMaterialItemCategory,
      BillOfMaterialItemNodeNumber,
      BillOfMaterialItemNumber,
      cast( _ibom.BillOfMaterialItemQuantity as abap.dec( 13, 3 ) )  as BillOfMaterialItemQuantity,
      cast( _ibom.BillOfMaterialItemUnit as meins preserving type )  as BillOfMaterialItemUnit,
      cast( _head.BOMHeaderQuantityInBaseUnit as abap.dec( 13, 3 ) ) as BOMHeaderQuantityInBaseUnit,
      _head.BOMHeaderBaseUnit,
      coalesce(    case when _head.BOMHeaderQuantityInBaseUnit is null or _head.BOMHeaderQuantityInBaseUnit = 0
                        then cast( 0.0 as abap.dec( 13, 3 ) )
                        else cast( _ibom.BillOfMaterialItemQuantity as abap.dec( 13, 3 ) ) / cast( _head.BOMHeaderQuantityInBaseUnit as abap.dec( 13, 3 ) )
                   end, cast( 0.0 as abap.dec( 13, 3 ) )
      )                                                              as CompQtyPerHeaderUnit,
      cast( RequiredQuantity as abap.dec( 13, 3 ) )                  as ReqQtyforMdoc,
      /* Associations */
      _ibom,
      _pord,
      _head
}
