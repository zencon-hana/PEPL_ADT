@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view for invoice items'
@Metadata.allowExtensions: true
//@Metadata.ignorePropagatedAnnotations: true
//@ObjectModel.usageType:{
//    serviceQuality: #X,
//    sizeCategory: #S,
//    dataClass: #MIXED
//}
define view entity ZI_SD_INVOICES_ITEMS
  as select from I_BillingDocumentItem
 association to parent ZC_SD_INVOICES as _Invoices on _Invoices.BillingDocument = $projection.BillingDocument
{
  key BillingDocument,
  key BillingDocumentItem,
      BillingDocumentDate,
      @Semantics.quantity.unitOfMeasure: 'BillingQuantityUnit'
      BillingQuantity,
      BillingQuantityUnit,
      SalesDocument,
      SalesDocumentItem,

     _Invoices

}
