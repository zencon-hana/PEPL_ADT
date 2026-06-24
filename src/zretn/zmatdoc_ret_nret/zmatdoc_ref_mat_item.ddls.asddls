@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Matdoc Material Item'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity Zmatdoc_ref_mat_item
  as select from I_MaterialDocumentItem_2 as _material

    inner join   zz1_matdoc_details       as _header on  _header.Matdoc = _material.MaterialDocument
                                                     and _header.Mjahr  = _material.MaterialDocumentYear
{
  key _header.RefMatdoc,
      _material.Material,
      //_material.MaterialDocumentItem,
      _material.MaterialBaseUnit,
      @Semantics.quantity.unitOfMeasure: 'MaterialBaseUnit'
      sum(_material.QuantityInBaseUnit) as QuantityInBaseUnit
}
where
  _material.IsAutomaticallyCreated <> 'X'
group by
  _header.RefMatdoc,
  _material.Material,
  //_material.MaterialDocumentItem,
  _material.MaterialBaseUnit
