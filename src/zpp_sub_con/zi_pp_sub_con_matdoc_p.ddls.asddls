@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'projection view on ZI_PP_SUB_CON_MATDOC'
//@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZI_PP_SUB_CON_MATDOC_P
  as projection on ZI_PP_SUB_CON_MATDOC
{
  key MaterialDocumentYear,
  key MaterialDocument,
//  key MaterialDocumentItem,
  key BOMComponent,
  key Batch,
      GoodsMovementType,
      @Semantics.quantity.unitOfMeasure: 'MaterialBaseUnit'
      QuantityInBaseUnit,
      MaterialBaseUnit,
      PurchaseOrder,

//      PurchaseOrderItem,
//      Material,
//      BillingDocument,
//      BillingDocumentItem,
      YearnMatDoc,
            
      /* Associations */
      _Core : redirected to parent ZC_PP_SUB_CON_PO_P
}
