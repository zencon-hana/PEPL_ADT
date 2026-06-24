@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'projection on zi_pp_sub_con_mat_comp'
//@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
@Search.searchable: true
define view entity zi_pp_sub_con_mat_comp_p
  as projection on zi_pp_sub_con_mat_comp
{
  key PurchaseOrder,
//  key PurchaseOrderItem,
//      @EndUserText.label: 'FG material'
//      @Search.defaultSearchElement: true
//      @Search.ranking: #HIGH
//      @Search.fuzzinessThreshold : 0.75
//  key Material,
      @Search.defaultSearchElement: true
      @Search.ranking: #MEDIUM
      @Search.fuzzinessThreshold : 0.75
  key BillOfMaterialComponent,
  key Plant,
  key StorageLocation,
//      @EndUserText.label: 'FG material description'
//      MaterialDescription,
      @EndUserText.label: 'Material desc.'
      MatCompDescription,
      @EndUserText.label: 'Current stock'
      PurchaseOrderQuantityUnit,
      @Semantics.quantity.unitOfMeasure: 'PurchaseOrderQuantityUnit'
      @EndUserText.label: 'Current stock'
      MaterialCurrentStock,
      @EndUserText.label: 'Post Qty'
      @Semantics.quantity.unitOfMeasure: 'PurchaseOrderQuantityUnit'
      PostQuantity,
      @EndUserText.label: 'Material doc. item text'
      MatdocItemtext,
      @EndUserText.label: 'Material doc. number'
      YearnMatDoc,
//      @EndUserText.label: 'Batch'

//     charg,
       vmenge,
       vcstock,
       meins,
       diff,
      /* Associations */
      _Core : redirected to parent ZC_PP_SUB_CON_PO_P
}
