@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view for Other Recipt Voucher Item'
@Metadata: {
    allowExtensions: true,
    ignorePropagatedAnnotations: true
}
define root view entity ZC_OTHER_RECIPT_Item as select from ZI_OTHER_RECIT_Item

{
    key AccountingDocument,
    key CompanyCode,
    key FiscalYear,
    key Ledger,
    key LedgerGLLineItem,
    Supplier,
    ReferenceDocument,
    CustomerName,
    TaxCode,
    grnnum,
    MaterialDocument,
    PostingDate,
    Material,
    UOM,
     @Semantics.quantity.unitOfMeasure: 'UOM'
    Quantity,
    @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
    rate,
    CostCenter,
    CompanyCodeCurrency,
    Cgst_per,
    Sgst_per,
    Igst_per,
    @Semantics.quantity.unitOfMeasure: 'UOM'
    servqty,
    @Semantics.quantity.unitOfMeasure: 'UOM'
    bookqty,
    @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
    serrte,
    @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
    amtinr,
    ProductName
  
}
