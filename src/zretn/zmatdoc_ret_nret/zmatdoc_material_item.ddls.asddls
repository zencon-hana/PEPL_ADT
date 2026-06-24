@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Matdoc Material Item'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity zmatdoc_material_item
  as select from I_MaterialDocumentItem_2 as _material

    inner join   zz1_matdoc_details       as _header on  _header.Matdoc = _material.MaterialDocument
                                                     and _header.Mjahr  = _material.MaterialDocumentYear
    inner join   I_ProductText            as _makt   on _material.Material = _makt.Product
  //    left outer join I_ProductPlantBasic as _hsn on _hsn.Plant = _material.Plant
  //                                               and _hsn.Product = _material.Material
  //    left outer join I_Supplier          as _lfa1 on _lfa1.Supplier = _header.Lifnr
  //    left outer join zz1_i_productvaluation as _val on _val.Product = _material.Material
  //                                                  and _val.ValuationArea = _header.Werks
{
  key _header.Uuid,
  key _material.MaterialDocumentYear,
  key _material.MaterialDocument,
  key _material.MaterialDocumentItem,
      _material.Material,
      _makt.ProductName,
      @Semantics.quantity.unitOfMeasure: 'MaterialBaseUnit'
      _material.QuantityInBaseUnit,
      _material.MaterialBaseUnit,
      _header.RefMatdoc as refdoc
      //      _hsn.ConsumptionTaxCtrlCode as hsncd,
      //      _lfa1.TaxNumber3 as vgstn,
      //      _material.CompanyCodeCurrency as waers,
      //      @Semantics.amount.currencyCode: 'waers'
      //      _val.Price as price

}
where
  _material.IsAutomaticallyCreated <> 'X'
