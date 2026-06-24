@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view for vend ITEM'
@Metadata: {
    allowExtensions: true,
    ignorePropagatedAnnotations: true
}
define root view entity zc_vend_dbcd_ITEM as projection on ZI_VEND_DBCD_item
{
    key SupplierInvoice,
    key FiscalYear,
    key SupplierInvoiceItem,
    PurchaseOrder,
    Plant,
    PurchaseOrderItemMaterial,
    ProductDescription,
    ConsumptionTaxCtrlCode,
    PurchaseOrderQuantityUnit,
    @Semantics.quantity.unitOfMeasure: 'PurchaseOrderQuantityUnit'
    QuantityInPurchaseOrderUnit,
    TaxCode,
    DocumentCurrency,
    @Semantics.amount.currencyCode: 'DocumentCurrency'
    SupplierInvoiceItemAmount,
    @Semantics.amount.currencyCode: 'DocumentCurrency'
    charg,
    Batch,
    Cgst_per,
    Sgst_per,
    Igst_per,
    Cgst_Amount,
    Sgst_Amount,
    Igst_Amount,
    Total,
    CGST_Type,
    SGST_Type,
    IGST_Type
    
    
}
