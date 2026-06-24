@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'view to get material component'
@Metadata.ignorePropagatedAnnotations: true
define view entity zi_pp_sub_con_mat_comp_base
  as select from ZI_PP_SUB_CON_PO          as POItems
    inner join   I_MaterialBOMLink         as _BOMLink  on _BOMLink.Material = POItems.Material
    inner join   I_BillOfMaterialItemBasic as _BOMItems on _BOMItems.BillOfMaterial = _BOMLink.BillOfMaterial

  association [0..1] to zi_pp_sub_con_stock_sloc as _Stock     on  _Stock.Material                  = $projection.BillOfMaterialComponent
                                                               and _Stock.Plant                     = $projection.Plant
                                                               and _Stock.InventoryStockType        = '01'
                                                               and _Stock.InventorySpecialStockType = ' '
                                                               and _Stock.MaterialBaseUnit          = $projection.PurchaseOrderQuantityUnit
                                                               and _Stock.Currency                  = $projection.DocumentCurrency
                                                               and _Stock.ValuationAreaType         = '1'

  association [1]    to zsubcon_mat_comp         as _DBMatComp on  _DBMatComp.purchaseorder           = $projection.PurchaseOrder
  //                                                               and _DBMatComp.purchaseorderitem       = $projection.PurchaseOrderItem
  //                                                               and _DBMatComp.material                = $projection.Material
                                                               and _DBMatComp.billofmaterialcomponent = $projection.BillOfMaterialComponent

{
  key  POItems.PurchaseOrder,
  key  POItems.PurchaseOrderItem,
  key  POItems.Material,
  key  _BOMItems.BillOfMaterialComponent,
  key  POItems.Plant,
  key  _Stock.StorageLocation,
       POItems.Supplier,
       POItems.SupplierName,
       //       POItems.StorageLocation,
       //       max( _Stock.StorageLocation )                                      as StorageLocation,
       POItems.DocumentCurrency,
       _BOMItems.BillOfMaterialItemUnit                                   as PurchaseOrderQuantityUnit,
       @Semantics.quantity.unitOfMeasure: 'PurchaseOrderQuantityUnit'
       _Stock.MaxQty                                                      as MaterialCurrentStock,
       @Semantics.quantity.unitOfMeasure: 'PurchaseOrderQuantityUnit'
       coalesce( _DBMatComp.post_quantity, cast( 0 as abap.quan(15,3) ) ) as PostQuantity,
       coalesce( _DBMatComp.matdocitemtext, cast( '' as abap.char(30) ) ) as MatdocItemtext
//       _DBMatComp.charg
} where _BOMItems.BillOfMaterialItemQuantity > 0
group by
  POItems.PurchaseOrder,
  POItems.PurchaseOrderItem,
  POItems.Material,
  _BOMItems.BillOfMaterialComponent,
  POItems.Supplier,
  POItems.SupplierName,
  POItems.Plant,
  _Stock.StorageLocation,
  POItems.DocumentCurrency,
  _BOMItems.BillOfMaterialItemUnit,
  _Stock.MaxQty,
  _DBMatComp.post_quantity,
  _DBMatComp.matdocitemtext
//  _DBMatComp.charg
