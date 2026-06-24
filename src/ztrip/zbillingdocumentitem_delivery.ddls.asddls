@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'GET DELIVERY FROM BILLING ITEM'
@Metadata.ignorePropagatedAnnotations: false
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZBILLINGDOCUMENTITEM_DELIVERY
  as select distinct from I_BillingDocumentItem
{
  key BillingDocument,
      ReferenceSDDocument
}
