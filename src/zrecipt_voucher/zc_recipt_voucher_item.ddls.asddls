@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view for Recipt Voucher Item'
@Metadata: {
    allowExtensions: true,
    ignorePropagatedAnnotations: true
}
define root view entity ZC_RECIPT_VOUCHER_ITEM
  as select from ZI_RECIPT_VOUCHER_ITEM

{
  key AccountingDocument,
  key CompanyCode,
  key FiscalYear,
  key Ledger,
  key LedgerGLLineItem,
      Supplier,
      ReferenceDocument,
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
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      vochamt,
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      amtusd,
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      advrecipt,
      invoice,
      invdate,
      duedate,
      refdoc,
      refdte,
      ProductName

}
