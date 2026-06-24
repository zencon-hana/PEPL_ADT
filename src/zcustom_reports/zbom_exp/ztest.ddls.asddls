@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'TEST'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZTEST
  as select from zi_pp_sub_con_mat_comp_base

  //  //  association [0..1] to C_BOMMaterialVH           as _Material     on  _Material.Product = $projection.Material
  //
  //  association [0..1] to C_BOMMaterialVH           as _MaterialComp on  _MaterialComp.Product = $projection.BillOfMaterialComponent
  //
  //  association [0..1] to ZI_PP_SUB_CON_MATDOC_BASE as _MatDoc       on  _MatDoc.PurchaseOrder = $projection.PurchaseOrder
  //  //                                                                   and _MatDoc.PurchaseOrderItem = $projection.PurchaseOrderItem
  //                                                                   and _MatDoc.BOMComponent  = $projection.BillOfMaterialComponent
  //
  //
  //  association        to parent ZC_PP_SUB_CON_PO   as _Core         on  _Core.PurchaseOrder = $projection.PurchaseOrder
  //  //                                                                 and _Core.PurchaseOrderItem = $projection.PurchaseOrderItem
  //  //                                                                 and _Core.Material          = $projection.Material
  association [1..1] to zjobstock_vend as _vstock on  _vstock.werks = $projection.Plant
                                                  and _vstock.matnr = $projection.BillOfMaterialComponent
                                                  and _vstock.lgort = $projection.StorageLocation
                                                  
  //  //
  //  //   association [1..1] to  ZI_CURRENT_VEND_STOCK as _vcstock on _vcstock.Plant =  $projection.Plant
  //  //                                                           and _vcstock.Material = $projection.BillOfMaterialComponent
  //  //                                                           and _vcstock.Supplier =$projection.Supplier
{
  key  PurchaseOrder,
       //  key  PurchaseOrderItem,
       //  key  Material,
  key  BillOfMaterialComponent,
       //       _Material.MaterialDescription,
  key  Plant,
  key  StorageLocation,
       //       _MaterialComp.MaterialDescription as MatCompDescription,
       PurchaseOrderQuantityUnit,
       @Semantics.quantity.unitOfMeasure: 'PurchaseOrderQuantityUnit'
       MaterialCurrentStock,
       @EndUserText.label: 'Post quantity'
       @Semantics.quantity.unitOfMeasure: 'PurchaseOrderQuantityUnit'
       PostQuantity,
       MatdocItemtext,
       Supplier,
       SupplierName
       //       charg,
       //       cast( get_numeric_value( _vstock.menge ) as abap.dec(13,2) )  as vmenge,
       //       @Semantics.quantity.unitOfMeasure: 'meins'
       //        cast( get_numeric_value( _vcstock.TotalStock ) as abap.dec(13,2) ) as vcstock,
       //       _vcstock.MaterialBaseUnit as meins,
       //       cast(
       //       cast( get_numeric_value( _vstock.menge ) as abap.dec(13,2) ) -
       //       cast( get_numeric_value( _vcstock.TotalStock ) as abap.dec(13,2) ) as abap.dec(13,2) ) as diff,

       //       max( _MatDoc.YearnMatDoc )        as YearnMatDoc,
       //
       //       _Core
}
//where
//  MaterialCurrentStock <> 0
//group by
//  PurchaseOrder,
////  //  PurchaseOrderItem,
////  //  Material,
//  BillOfMaterialComponent,
////  //  _Material.MaterialDescription,
////  _MaterialComp.MaterialDescription,
//  Plant,
//  StorageLocation,
//  PurchaseOrderQuantityUnit,
//  MaterialCurrentStock,
//  PostQuantity,
//  MatdocItemtext,
//  Supplier,
//  SupplierName
////  charg,
////  _vstock.menge,
////  _vcstock.TotalStock,
////  _vcstock.MaterialBaseUnit
