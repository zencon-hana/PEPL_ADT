@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'value help for subcon chln'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZI_SUBC_F4
  as select from I_MaterialDocumentItem_2 as mItem
  association [1..1] to I_MaterialDocumentHeader_2 as mHead  on  $projection.MaterialDocument     = mHead.MaterialDocument
                                                             and $projection.MaterialDocumentYear = mHead.MaterialDocumentYear
                                                             and $projection.GoodsMovementType = '541'
                                                             or $projection.GoodsMovementType = '542'
                                                             or $projection.GoodsMovementType = '543'
                                                             or $projection.GoodsMovementType = '544'
  association [1..*] to I_BillingDocumentItem      as bItem on  bItem.ReferenceSDDocument = $projection.MaterialDocument
                                                            and bItem.ReferenceSDDocumentCategory = '2'

{
  key   mItem.MaterialDocument,
  key   mItem.MaterialDocumentYear,
  key   mItem.MaterialDocumentItem,
        mItem.GoodsMovementType,
        mItem.Supplier,
        bItem.BillingDocument,
        bItem.BillingDocumentItem,
        mItem.MaterialBaseUnit,
        @Semantics.quantity.unitOfMeasure: 'MaterialBaseUnit'
        mItem.QuantityInBaseUnit,
        /* associations */
        mHead,
        bItem 
}
where mItem.InventorySpecialStockType = 'O'
