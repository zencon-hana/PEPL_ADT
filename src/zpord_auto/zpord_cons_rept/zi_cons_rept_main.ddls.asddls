@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - Rept - Main Data'
@Metadata: { allowExtensions: true, ignorePropagatedAnnotations: true }
define root view entity ZI_CONS_REPT_MAIN
  as select from    ZI_CONS_REPT_PORD      as _Pord

  // 3. Join Downwards to Link to Material Document (1:N)
    left outer join ZI_CONS_REPT_LINK_MDOC as _Link on _Link.ManufacturingOrder = _Pord.ManufacturingOrder

  // 1. Join Downwards to Confirmation Logs (1:N)
    left outer join ZI_CONS_REPT_CONF      as _Conf on  _Conf.ConfirmationGroup = _Link.MfgOrderConfirmationGroup
                                                    and _Conf.ConfirmationCount = _Link.MfgOrderConfirmation

  // 3. Join Downwards to Component Requirements (1:N)
    left outer join ZI_CONS_REPT_COMP      as _Comp on  _Comp.Reservation     = _Link.Reservation
                                                    and _Comp.ReservationItem = _Link.ReservationItem
                                                    and _Comp.ProductionOrder = _Link.ManufacturingOrder


  // 2. Join Downwards to Material Documents / Goods Movements via Confirmations (1:N)
    left outer join ZI_CONS_REPT_MDOC      as _Mdoc on  _Mdoc.ManufacturingOrder   = _Link.ManufacturingOrder
                                                    and _Mdoc.MaterialDocument     = _Link.MaterialDocument
                                                    and _Mdoc.MaterialDocumentItem = _Link.MaterialDocumentItem
                                                    and _Mdoc.MaterialDocumentYear = _Link.MaterialDocumentYear

{

  key _Pord.ManufacturingOrder                                                                          as ProductionOrder,
  key _Pord.ManufacturingOrderItem                                                                      as ProductionOrderItem,
  key _Mdoc.MaterialDocument                                                                            as MaterialDocument,
  key _Mdoc.MaterialDocumentItem                                                                        as MaterialDocumentItem,
  key _Comp.Reservation                                                                                 as Reservation,
  key _Comp.ReservationItem                                                                             as ReservationItem,
  key _Conf.ConfirmationGroup                                                                           as ConfirmationGroup,
  key _Conf.ConfirmationCount                                                                           as ConfirmationCount,

      _Pord.OrderType,
      _Pord.Product,
      _Pord.FDescription,
      _Pord.OrderQty,
      _Pord.FUom,
      _Pord.CreatedByUser                                                                               as OrdCreatedBy,
      _Pord.CreationDate                                                                                as OrdCreationDate,

      _Conf.Operation,
      _Conf.PostingDate                                                                                 as ConfPostingDate,
      _Conf.CreatedBy                                                                                   as ConfCreatedBy,
      _Conf.ConfTotQty,
      _Conf.ConfUnit,
      _Conf.IsFinalConfirmation,
      _Conf.IsReversal,
      _Conf.IsReversed,
      _Conf.YY1_Date_CFM, //Added by Sukhwinder on 07.10.2026

      _Mdoc.MaterialDocumentYear                                                                        as MdocYear,
      _Mdoc.PostingDate                                                                                 as MdocPostingDate,
      _Mdoc.CreatedByUser                                                                               as MdocCreatedBy,
      _Mdoc.Material,
      _Mdoc.MaterialDocumentItemText,
      _Mdoc.Plant,
      _Mdoc.StorageLocation,
      _Mdoc.GoodsMovementType,
      _Mdoc.QuantityInEntryUnit,
      _Mdoc.EntryUnit,

      _Comp.BillOfMaterial,
      _Comp.BillOfMaterialItemQuantity,
      _Comp.BillOfMaterialItemUnit,
      _Comp.BOMHeaderQuantityInBaseUnit,
      _Comp.BOMHeaderBaseUnit,
      _Comp.CompQtyPerHeaderUnit,
      _Comp.ReqQtyforMdoc,
      _Comp.BillOfMaterialItemNumber,

      cast(_Conf.ConfTotQty * _Comp.CompQtyPerHeaderUnit as abap.dec(13,3))                             as QtyConsmp,

      cast(_Conf.ConfTotQty * _Comp.CompQtyPerHeaderUnit as abap.dec(13,3)) - _Mdoc.QuantityInEntryUnit as DiffCons

}
