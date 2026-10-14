@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view for Credit Note ITEM'
@Metadata: {
    allowExtensions: true,
    ignorePropagatedAnnotations: true
}
@ObjectModel.supportedCapabilities: [ #OUTPUT_FORM_DATA_PROVIDER ]
define root view entity ZC_AP_crnt_ITEM
  provider contract transactional_query
  as projection on ZI_AP_crnt_ITEM

{
  key AccountingDocument,
  key CompanyCode,
  key FiscalYear,
  key Ledger,
  key LedgerGLLineItem,
      GLAccount,
      PostingDate,
      glcode,
      CostCenter,
      @Semantics.quantity.unitOfMeasure: 'BaseUnit'
      Quantity,
      @Semantics.amount.currencyCode: 'TransactionCurrency'
      roundoff,
      ReferenceQuantityUnit,
      @Semantics.amount.currencyCode: 'TransactionCurrency'
      rate,
      TransactionCurrency,
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      DebitAmountInCoCodeCrcy,
      CompanyCodeCurrency,
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      amount,
      BaseUnit,
      GLAccountName,
      Cgst_per,
      Sgst_per,
      Igst_per

}
