@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection view on ZC_PP_SUB_CON_PO'
//@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true

define root view entity ZC_PP_SUB_CON_PO_P
  provider contract transactional_query
  as projection on ZC_PP_SUB_CON_PO
{
      @Consumption.valueHelpDefinition: [ { entity: { name: 'ZI_PP_SUB_CON_PO', element: 'PurchaseOrder' },
                                                  useForValidation: true } ]
      //       //       @Consumption.filter:{ mandatory:true }
  key PurchaseOrder,
      //  key PurchaseOrderItem,
      //      //       @Consumption.filter:{ mandatory:true }
      //      @Consumption.valueHelpDefinition: [ { entity: { name: 'C_BOMMaterialVH', element: 'Material' },
      //                                            useForValidation: true } ]
      //  key Material,
      //      //       @Consumption.filter:{ mandatory:true }
      //      @Consumption.valueHelpDefinition: [ { entity: { name: 'C_BOMMaterialVH', element: 'Material' },
      //                                            useForValidation: true } ]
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
      @Consumption.valueHelpDefinition: [ { entity: { name: 'I_Supplier', element: 'Supplier' },
                                                   useForValidation: true } ]
      Supplier,
      SupplierName,
      CreationDate,
      //       @Consumption.valueHelpDefinition: [ { entity: { name: 'ZI_PP_SUB_CON_PO', element: 'PurchaseOrder' },
      //                                             useForValidation: true } ]
      //       //       @Consumption.filter:{ mandatory:true }
      //  key  PurchaseOrder,
      //    PurchaseOrderItem,
      //       //       @Consumption.filter:{ mandatory:true }
      //       @Consumption.valueHelpDefinition: [ { entity: { name: 'C_BOMMaterialVH', element: 'Material' },
      //                                             useForValidation: true } ]
      //    Material,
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
      //       @Consumption.valueHelpDefinition: [ { entity: { name: 'I_Supplier', element: 'Supplier' },
      //                                             useForValidation: true } ]
      //       Supplier,
      //       SupplierName,
      //       @EndUserText.label: 'CGST rate'
      //       cgst_rate,
      //       @Semantics.amount.currencyCode: 'DocumentCurrency'
      //       @EndUserText.label: 'CGST value'
      //       cgst_value,
      //       @EndUserText.label: 'SGST rate'
      //       sgst_rate,
      //       @Semantics.amount.currencyCode: 'DocumentCurrency'
      //       @EndUserText.label: 'SGST value'
      //       sgst_value,
      //       @EndUserText.label: 'IGST rate'
      //       igst_rate,
      //       @Semantics.amount.currencyCode: 'DocumentCurrency'
      //       @EndUserText.label: 'IGST value'
      //       igst_value

      /* Associations */
      _MaterialComponents : redirected to composition child zi_pp_sub_con_mat_comp_p,
      _MatDoc             : redirected to composition child ZI_PP_SUB_CON_MATDOC_P

}
