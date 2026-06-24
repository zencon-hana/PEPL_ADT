@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Value Help for Sales Document'
@Metadata.ignorePropagatedAnnotations: true
define view entity zvh_sales_document as select from  I_SalesDocument
{
  key SalesDocument,
      PurchaseOrderByCustomer,
      CustomerPurchaseOrderDate,
      YY1_PortofLoading_SDH
}
