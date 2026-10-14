@AccessControl.authorizationCheck: #NOT_REQUIRED
@Search.searchable: true
@EndUserText.label: 'Consumption View - Cons Rept'
@Metadata: { allowExtensions: true, ignorePropagatedAnnotations: true }
define root view entity ZC_CONS_REPT_MAIN
  provider contract transactional_query
  as projection on ZI_CONS_REPT_MAIN
{
    @Search.defaultSearchElement: true
    key ProductionOrder,
    key ProductionOrderItem,
    @Search.defaultSearchElement: true
    key MaterialDocument,
    key MaterialDocumentItem,
    key Reservation,
    key ReservationItem,
    key ConfirmationGroup,
    key ConfirmationCount,
    OrderType,
    @Search.defaultSearchElement: true
    Product,
    FDescription,
    OrderQty,
    FUom,
    OrdCreatedBy,
    OrdCreationDate,
    Operation,
    ConfPostingDate,
    ConfCreatedBy,
    ConfTotQty,
    ConfUnit,
    IsFinalConfirmation,
    IsReversal,
    IsReversed,
    MdocYear,
    MdocPostingDate,
    MdocCreatedBy,
    @Search.defaultSearchElement: true
    Material,
    MaterialDocumentItemText,
    Plant,
    StorageLocation,
    GoodsMovementType,
    QuantityInEntryUnit,
    EntryUnit,
    BillOfMaterial,
    BillOfMaterialItemNumber,
    BillOfMaterialItemQuantity,
    BillOfMaterialItemUnit,
    BOMHeaderQuantityInBaseUnit,
    BOMHeaderBaseUnit,
    CompQtyPerHeaderUnit,
    ReqQtyforMdoc,
    QtyConsmp,
    DiffCons,
    YY1_Date_CFM //Added by Sukhwinder on 07.10.2026

}
