@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'View for Billing Quantity'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity zcpr_billing_Quantity
  as select from zcpr_xref             as _xref
    inner join   I_BillingDocumentItem as _item on  _item.BillingDocument     = _xref.vgbel
                                                and _item.BillingDocumentItem = _xref.vgpos
{
  key _xref.amdid                  as Amdid,
      //key _xref.vgbel                            as Vgbel,
      //_xref.vgpos                            as vgpos,
      _item.BaseUnit               as rmein,
      @Semantics.quantity.unitOfMeasure: 'rmein'
      sum( _item.BillingQuantity ) as rfimg
}
group by
  _xref.amdid,
  //_xref.vgbel,
  //_xref.vgpos,
  _item.BaseUnit
