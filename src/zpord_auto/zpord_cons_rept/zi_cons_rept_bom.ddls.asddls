@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - Rept - BOM Data'
@Metadata.ignorePropagatedAnnotations: true
/*+[hideWarning] { "IDS" : [ "CARDINALITY_CHECK" ]  } */
define view entity ZI_CONS_REPT_BOM
  as select from I_BillOfMaterialItemDEX_3
  association [1..1] to I_BillOfMaterialHeaderDEX_2 as _head on  _head.BillOfMaterialCategory = $projection.BillOfMaterialCategory
                                                             and _head.BillOfMaterial         = $projection.BillOfMaterial
                                                             and _head.BillOfMaterialVariant  = $projection.BillOfMaterialVariant
  association [1..1] to I_ProductDescription        as _desc on  _desc.Product  = $projection.BillOfMaterialComponent
                                                             and _desc.Language = $session.system_language
{
  key BillOfMaterialCategory,
  key BillOfMaterial,
  key BillOfMaterialVariant,
  key BillOfMaterialItemNodeNumber,
  key BOMInstceInternalChangeNumber,
      BillOfMaterialComponent,
      _desc.ProductDescription,
      BillOfMaterialItemUnit,
      cast( BillOfMaterialItemQuantity as abap.dec( 13, 3 ) )        as BillOfMaterialItemQuantity,
      cast( _head.BOMHeaderQuantityInBaseUnit as abap.dec( 13, 3 ) ) as BOMHeaderQuantityInBaseUnit,
      _head.BOMHeaderBaseUnit,
      /* Association */
      _head,
      _desc
}
