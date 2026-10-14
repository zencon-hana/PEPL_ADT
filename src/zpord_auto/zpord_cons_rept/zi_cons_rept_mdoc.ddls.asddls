@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - Rept - Mat Doc Data'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_CONS_REPT_MDOC
  as select from I_MaterialDocumentItem_2
  association [1..1] to I_MaterialDocumentHeader_2 as _head on  _head.MaterialDocument     = $projection.MaterialDocument
                                                            and _head.MaterialDocumentYear = $projection.MaterialDocumentYear
  association [1..1] to I_ProductDescription        as _desc on  _desc.Product  = $projection.Material
                                                            and _desc.Language = $session.system_language
{
  key MaterialDocument,
  key MaterialDocumentYear,
      // Aggregated to allow grouping by Reservation instead of individual Material Document items
      min( MaterialDocumentItem )                             as MaterialDocumentItem,
      _head.PostingDate,
      _head.CreatedByUser                                     as CreatedByUser,
      Material,
      _desc.ProductDescription                                as MaterialDocumentItemText,
      Plant,
      StorageLocation,
      GoodsMovementType,
      sum( cast( QuantityInEntryUnit as abap.dec( 13, 3 ) ) ) as QuantityInEntryUnit,
      EntryUnit,
      ManufacturingOrder,
      ManufacturingOrderItem,
      Reservation,
      ReservationItem,

      /* Associations */
      _head,
      _desc
}
where
  ManufacturingOrder is not initial
group by
  MaterialDocument,
  MaterialDocumentYear,
  _head.PostingDate,
  _head.CreatedByUser,
  Material,
  _desc.ProductDescription,
  Plant,
  StorageLocation,
  GoodsMovementType,
  EntryUnit,
  ManufacturingOrder,
  ManufacturingOrderItem,
  Reservation,
  ReservationItem
