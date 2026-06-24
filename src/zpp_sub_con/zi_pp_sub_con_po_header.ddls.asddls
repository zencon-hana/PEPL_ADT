@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'view for sub con PO header'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_PP_SUB_CON_PO_header
  as select from ZI_PP_SUB_CON_PO
{
  key  PurchaseOrder,
       cast( Supplier as kunag preserving type ) as Supplier,
       SupplierName,
       CreationDate

}
group by
  PurchaseOrder,
  Supplier,
  SupplierName,
  CreationDate
