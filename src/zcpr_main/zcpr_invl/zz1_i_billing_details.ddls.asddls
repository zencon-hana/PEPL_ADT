@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_ALLOWED
@EndUserText.label: 'Billing Document Details'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZZ1_I_BILLING_DETAILS
  as select from I_BillingDocumentItem
{
  key BillingDocument,
  key BillingDocumentItem,
      SalesDocument,
      SalesDocumentItem,
      BillingDocumentItemText,
      Product as material,
      Plant,
      BillingQuantityUnit,
      @Semantics.quantity.unitOfMeasure: 'BillingQuantityUnit'
      BillingQuantity,
      _BillingDocument.BillingDocumentDate as BillingDocumentDate,
      _BillingDocument.DocumentReferenceID as DocumentReferenceID,
      _BillingDocument.BillingDocumentType as BillingDocumentType,
      _BillingDocument.AssignmentReference as AssignmentReference

}
where _BillingDocument.CancelledBillingDocument = ''
and _BillingDocument.BillingDocumentIsCancelled = ''
and BillingQuantity > 0
