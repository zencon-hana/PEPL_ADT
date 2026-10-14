@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'view for sub con material documents'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_PP_SUB_CON_MATDOC_BASE
  as select from I_MaterialDocumentItem_2 as MatDoc
    inner join   ZI_PP_SUB_CON_PO         as _PO on  _PO.PurchaseOrder     = MatDoc.PurchaseOrder
//                                                 and _PO.PurchaseOrderItem = MatDoc.PurchaseOrderItem

{
  key MatDoc.MaterialDocumentYear,
  key MatDoc.MaterialDocument,
  key MatDoc.MaterialDocumentItem,
      MatDoc.GoodsMovementType,
      MatDoc.Material                                                                 as BOMComponent,
      @Semantics.quantity.unitOfMeasure: 'MaterialBaseUnit'
      MatDoc.QuantityInBaseUnit,
      MatDoc.MaterialBaseUnit,
      MatDoc.PurchaseOrder,
      MatDoc.PurchaseOrderItem,
      MatDoc.Batch,
//      _PO.Material,
      concat(MatDoc.MaterialDocumentYear,MatDoc.MaterialDocument) as YearnMatDoc,
      cast( concat( '00', MatDoc.MaterialDocumentItem ) as abap.numc( 6 ) ) as matdocItem6

}
where
  MatDoc.GoodsMovementType = '541'
