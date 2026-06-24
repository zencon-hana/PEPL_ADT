@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Summation of the Debit Invoice'
@Metadata.ignorePropagatedAnnotations: true
define view entity zz1_i_debit_invoice
  as select from I_SuplrInvcItemPurOrdRefAPI01
{

  PurchaseOrder,
  PurchaseOrderItem,
  ReferenceDocument,
  ReferenceDocumentFiscalYear,
  ReferenceDocumentItem,
  DebitCreditCode,
  PurchaseOrderQuantityUnit,
  @Semantics.quantity.unitOfMeasure: 'PurchaseOrderQuantityUnit'
  sum( QuantityInPurchaseOrderUnit ) as QuantityInPurchaseOrderUnit
}
where
  DebitCreditCode = 'H' and I_SuplrInvcItemPurOrdRefAPI01._SupplierInvoiceAPI01.ReverseDocument is initial
group by
  PurchaseOrder,
  PurchaseOrderItem,
  ReferenceDocument,
  ReferenceDocumentFiscalYear,
  ReferenceDocumentItem,
  DebitCreditCode,
  PurchaseOrderQuantityUnit
