@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'cds for sub con material document list'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_PP_SUB_CON_MATDOC 
  as select from ZI_PP_SUB_CON_MATDOC_BASE as MatDoc
  
  inner join ZI_PP_SUB_CON_MATDOC_MAX as _mat_comp on _mat_comp.MaxYearnMatDoc = MatDoc.YearnMatDoc
//  inner join zi_pp_sub_con_mat_comp as _mat_comp on _mat_comp.YearnMatDoc = MatDoc.YearnMatDoc
//  association [0..*] to I_BillingDocumentItem   as _billItem on  _billItem.ReferenceSDDocument     = $projection.MaterialDocument
//                                                             and _billItem.ReferenceSDDocumentItem = $projection.matdocItem6

  association        to parent ZC_PP_SUB_CON_PO as _Core     on  _Core.PurchaseOrder     = $projection.PurchaseOrder
//                                                             and _Core.PurchaseOrderItem = $projection.PurchaseOrderItem
//                                                             and _Core.Material          = $projection.Material

{
  key MatDoc.MaterialDocumentYear,
  key MatDoc.MaterialDocument,
//  key MatDoc.MaterialDocumentItem,
  key MatDoc.BOMComponent,
  key  MatDoc.Batch,
      MatDoc.GoodsMovementType,
      @Semantics.quantity.unitOfMeasure: 'MaterialBaseUnit'
      MatDoc.QuantityInBaseUnit,
      MatDoc.MaterialBaseUnit,
      MatDoc.PurchaseOrder,
     
//      MatDoc.PurchaseOrderItem,
//      _billItem.BillingDocument,
//      _billItem.BillingDocumentItem,
//      MatDoc.Material,
//      MatDoc.matdocItem6,
      MatDoc.YearnMatDoc,
      _mat_comp.MaxYearnMatDoc as matCompYearnMatDoc,
//      _mat_comp.YearnMatDoc as matCompYearnMatDoc,
      _Core
}
group by
      MatDoc.MaterialDocumentYear,
      MatDoc.MaterialDocument,
      MatDoc.GoodsMovementType,
      MatDoc.BOMComponent,
      MatDoc.Batch,
      MatDoc.QuantityInBaseUnit,
      MatDoc.MaterialBaseUnit,
      MatDoc.PurchaseOrder,

//      MatDoc.PurchaseOrderItem,
//      _billItem.BillingDocument,
//      _billItem.BillingDocumentItem,
//      MatDoc.Material,
//      MatDoc.matdocItem6,
      MatDoc.YearnMatDoc,
      _mat_comp.MaxYearnMatDoc
