@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - Rept - Prod Ord Data'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_CONS_REPT_PORD
  as select from I_ManufacturingOrderItem
  association [1..1] to I_ManufacturingOrder as _head   on  _head.ManufacturingOrder     = $projection.ManufacturingOrder
                                                        and _head.ManufacturingOrderItem = $projection.ManufacturingOrderItem
  association [1..1] to I_ProductionOrder    as _pord   on  _pord.ProductionOrder = $projection.ManufacturingOrder
  association [1..1] to I_ProductDescription as _fgdesc on  _fgdesc.Product  = $projection.Product
                                                        and _fgdesc.Language = $session.system_language
{
  key cast( ManufacturingOrder as aufnr preserving type )            as ManufacturingOrder,
  key ManufacturingOrderItem                                         as ManufacturingOrderItem,
      _head.CreatedByUser                                            as CreatedByUser,
      _head.CreationDate                                             as CreationDate,
      _head.CreationTime                                             as CreationTime,
      cast( Product as matnr preserving type )                       as Product,
      _fgdesc.ProductDescription                                     as FDescription,
      cast( _head.ManufacturingOrderType as aufart preserving type ) as OrderType,
      cast( _pord.OrderPlannedTotalQty as abap.dec( 13, 3 ) )        as OrderQty,
      _pord.ProductionUnit                                           as FUom,
      Reservation,
      // Target fields required for BOM and Component mapping
      _head.BillOfMaterialInternalID                                 as BillOfMaterialInternalID,
      _head.BillOfMaterialVariant                                    as BillOfMaterialVariant,

      /* Associations */
      _head,
      _fgdesc,
      _pord
}
