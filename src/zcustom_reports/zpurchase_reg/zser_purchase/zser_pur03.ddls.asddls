@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Service Purchase Register'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZSER_PUR03
  as select from I_SuplrInvcItemPurOrdRefAPI01
{
  key SupplierInvoice          as SupplierInvoice,
  key FiscalYear               as FiscalYear,
      //    PurchaseOrder,
      //    PurchaseOrderItem,
      IsSubsequentDebitCredit  as IsSubsequentDebitCredit,
      min(SupplierInvoiceItem) as SupplierInvoiceItem
}
group by
  SupplierInvoice,
  FiscalYear,
  IsSubsequentDebitCredit
//         PurchaseOrder,
//         PurchaseOrderItem
