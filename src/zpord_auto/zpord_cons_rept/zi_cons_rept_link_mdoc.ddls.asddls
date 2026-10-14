@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - Rept - Mdoc Link'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_CONS_REPT_LINK_MDOC
  as select from I_MfgOrderConfMatlDocItem
  association [0..1] to I_ProductDescription as _desc on  _desc.Product  = $projection.Material
                                                      and _desc.Language = $session.system_language
{
  key min( MfgOrderConfirmationGroup )                 as MfgOrderConfirmationGroup,
  key min( MfgOrderConfirmation )                      as MfgOrderConfirmation,
  key MaterialDocument,
  key MaterialDocumentYear,
  key min( MaterialDocumentItem )                      as MaterialDocumentItem,
      cast( ManufacturingOrder as aufnr preserving type ) as ManufacturingOrder,
      Material,
      _desc.ProductDescription,
      CreatedByUser,
      PostingDate,
      DocumentDate,
      ManufacturingOrderOperation_2                       as Operation,
      EntryUnit,
      @Semantics.quantity.unitOfMeasure: 'EntryUnit'
      sum( cast( QuantityInEntryUnit as abap.dec( 13, 3 ) ) ) as QuantityInEntryUnit,
      GoodsMovementType,
      Plant,
      StorageLocation,
      Reservation,
      ReservationItem,
      IsFinalConfirmation,
      IsCompletelyDelivered,
      IsReversal,
      IsReversed

}
group by
  MaterialDocument,
  MaterialDocumentYear,
  ManufacturingOrder,
  Material,
  _desc.ProductDescription,
  CreatedByUser,
  PostingDate,
  DocumentDate,
  ManufacturingOrderOperation_2,
  EntryUnit,
  GoodsMovementType,
  Plant,
  StorageLocation,
  Reservation,
  ReservationItem,
  IsFinalConfirmation,
  IsCompletelyDelivered,
  IsReversal,
  IsReversed
