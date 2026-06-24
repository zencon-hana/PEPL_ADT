@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption View for Job Work Consumption'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZC_JOB_WORK_CONS
  as projection on ZI_JOB_WORK_CONS
{
  key MaterialDocument,
  key MaterialDocumentItem,
      Plant,
      PostingDate,
      PurchaseOrder,
      PurchaseOrderItem,
      Supplier,
      BusinessPartnerName,
      Material,
      ProductName,
      GoodsMovementType
}
