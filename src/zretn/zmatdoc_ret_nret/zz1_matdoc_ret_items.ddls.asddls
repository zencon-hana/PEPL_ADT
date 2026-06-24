@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Matdoc Material Item Remaining Value'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
@Metadata.allowExtensions: true
/*+[hideWarning] { "IDS" : [ "CARDINALITY_CHECK" ]  } */
define view entity ZZ1_MATDOC_RET_ITEMS
  as select from zmatdoc_material_item

  association [1..1] to zmatdoc_return_details as _returnheader on  $projection.Uuid                 = _returnheader.uuid
                                                                and $projection.MaterialDocument     = _returnheader.ReturnMatdoc
                                                                and $projection.MaterialDocumentItem = _returnheader.ReturnMatdocYear

{
  key Uuid,
  key MaterialDocumentYear,
  key MaterialDocument,
  key MaterialDocumentItem,
      Material,
      @Semantics.quantity.unitOfMeasure: 'MaterialBaseUnit'
      QuantityInBaseUnit,
      MaterialBaseUnit,

      _returnheader


}
