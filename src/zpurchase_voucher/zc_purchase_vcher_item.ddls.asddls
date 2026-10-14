@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view for Purchase Vochr Itm'
@Metadata: {
    allowExtensions: true,
    ignorePropagatedAnnotations: true
}
@ObjectModel.supportedCapabilities: [ #OUTPUT_FORM_DATA_PROVIDER ]
define root view entity ZC_PURCHASE_VCHER_ITEM
  provider contract transactional_query
  as projection on ZI_PURCHASE_VCHR_ITEM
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
      PONO,
      PurchaseOrderDate,
      DocumentDate,
      PostingDate,
      Material,
      UOM,
      @Semantics.quantity.unitOfMeasure: 'UOM'
      Quantity,
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      rate,
      CostCenter,
      GRNNUMBER,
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
      ProductName,
      @Semantics.quantity.unitOfMeasure: 'UOM'
      sqty,
      BaseUnit,
      @Semantics.quantity.unitOfMeasure: 'UOM'
      bqty,
      IN_HSNOrSACCode,
      refdoc
}
