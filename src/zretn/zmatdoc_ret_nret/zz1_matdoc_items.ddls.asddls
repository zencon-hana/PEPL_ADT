@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Matdoc Material Item Remaining Value'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity zz1_matdoc_items
  as select from zmatdoc_material_item

  association of exact one to one Zmatdoc_ref_mat_item  as _remvalue on  $projection.MaterialDocument = _remvalue.RefMatdoc
                                                                     and $projection.Material         = _remvalue.Material
  //and $projection.MaterialDocumentItem = _remvalue.MaterialDocumentItem

  association              to parent zz1_matdoc_details as _header   on  $projection.Uuid                 = _header.Uuid
                                                                     and $projection.MaterialDocument     = _header.Matdoc
                                                                     and $projection.MaterialDocumentYear = _header.Mjahr


{
  key Uuid,
  key MaterialDocumentYear,
  key MaterialDocument,
  key MaterialDocumentItem,
      Material,
      ProductName,
      @Semantics.quantity.unitOfMeasure: 'MaterialBaseUnit'
      QuantityInBaseUnit,
      MaterialBaseUnit,
      @Semantics.quantity.unitOfMeasure: 'MaterialBaseUnit'
      cast( coalesce( get_numeric_value(QuantityInBaseUnit) - get_numeric_value(_remvalue.QuantityInBaseUnit), get_numeric_value(QuantityInBaseUnit) ) as abap.quan(13,3) ) as RemQuantityinbaseunit,
      @Semantics.quantity.unitOfMeasure: 'MaterialBaseUnit'
      cast( 0.00 as abap.quan(13,3) )                                                                                                                                       as RetQuantityinbaseunit,
      cast(' ' as abap.char(10)) as Batch,
      _header.Werks as plant,

      _header
}
