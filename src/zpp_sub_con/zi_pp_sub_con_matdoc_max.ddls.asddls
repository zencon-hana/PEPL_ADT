@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Max material document 541 for PO'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_PP_SUB_CON_MATDOC_MAX
  as select from ZI_PP_SUB_CON_MATDOC_BASE
{
  PurchaseOrder,
  max( YearnMatDoc ) as MaxYearnMatDoc
}

group by
  PurchaseOrder
