@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Header Item Table Data'
define view entity ZZ1_I_SALESDOC_DETAILS
    as select from I_SalesDocumentItem 
{
  key SalesDocument,
  key SalesDocumentItem,
      MaterialByCustomer,
      UnderlyingPurchaseOrderItem,
      Material,
      SoldToParty,
      _SalesDocument.PurchaseOrderByCustomer    as purchaseorderbycustomer,
      _SalesDocument.PurchaseOrderByShipToParty as purchaseorderbyshiptoparty,
      _SalesDocument.SalesDocumentType          as salesdocumenttype



}
