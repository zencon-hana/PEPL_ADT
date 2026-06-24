@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'root view for sub con'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZC_PP_SUB_CON_PO

as select from ZI_PP_SUB_CON_PO_header
  composition [0..*] of zi_pp_sub_con_mat_comp as _MaterialComponents
  composition [0..*] of ZI_PP_SUB_CON_MATDOC   as _MatDoc

{
  key  PurchaseOrder,
       Supplier,
       SupplierName,
       CreationDate,
       
       // Make association public
       _MaterialComponents,
       _MatDoc
}

//  as select from zi_pp_sub_con_mat_comp
//{
//  key PurchaseOrder,
//  key PurchaseOrderItem,
//  key Material,
//  key BillOfMaterialComponent,
//      MaterialDescription,
//      MatCompDescription,
//      Plant,
//      StorageLocation,
//      PurchaseOrderQuantityUnit,
//      @Semantics.quantity.unitOfMeasure: 'PurchaseOrderQuantityUnit'
//      MaterialCurrentStock,
//      @EndUserText.label: 'Post quantity'
//      @Semantics.quantity.unitOfMeasure: 'PurchaseOrderQuantityUnit'
//      PostQuantity,
//      MatdocItemtext,
//      Supplier,
//      SupplierName
//}


//  as select from ZI_PP_SUB_CON_PO
//  composition [0..*] of zi_pp_sub_con_mat_comp as _MaterialComponents
//  composition [0..*] of ZI_PP_SUB_CON_MATDOC   as _MatDoc
//
//{
//  key  PurchaseOrder,
//       PurchaseOrderItem,
//       Material,
//       MaterialDescription,
//       Plant,
//       StorageLocation,
//       MaterialGroup,
//       MaterialType,
//       PurchaseOrderItemCategory,
//       TaxCode,
//       PurchaseOrderQuantityUnit,
//       @Semantics.quantity.unitOfMeasure: 'PurchaseOrderQuantityUnit'
//       OrderQuantity,
//       @Semantics.quantity.unitOfMeasure: 'PurchaseOrderQuantityUnit'
//       MaterialCurrentStock,
//       DocumentCurrency,
//       @Semantics.amount.currencyCode: 'DocumentCurrency'
//       NetAmount,
//       @Semantics.amount.currencyCode: 'DocumentCurrency'
//       GrossAmount,
//       Supplier,
//       SupplierName,
//       cgst_rate,
//       @Semantics.amount.currencyCode: 'DocumentCurrency'
//       cgst_value,
//       sgst_rate,
//       @Semantics.amount.currencyCode: 'DocumentCurrency'
//       sgst_value,
//       igst_rate,
//       @Semantics.amount.currencyCode: 'DocumentCurrency'
//       igst_value,
//
//       // Make association public
//       _MaterialComponents,
//       _MatDoc
//}
