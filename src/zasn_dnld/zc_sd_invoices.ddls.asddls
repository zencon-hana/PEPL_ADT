@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Root view of invoices'
@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZC_SD_INVOICES
  as select from ZI_BILLING_DATA //I_BillingDocument
  composition [1..*] of ZI_SD_INVOICES_ITEMS as _invoiceItems
{
  key BillingDocument,
      BillingDocumentItem,
      BillingDocumentType,
      PurchaseOrderByCustomer,
      material,
      MaterialByCustomer,
      @Semantics.quantity.unitOfMeasure: 'BillingQuantityUnit'
      ASNQuantity,
      BillingQuantityUnit,
      ReferenceDocNo,
      BillingDocumentDate,
      TransactionCurrency,
      @Semantics.amount.currencyCode: 'TransactionCurrency'
      netamt,
      baseprice,
      Customerpo,
      billingitemno,
      @Semantics.quantity.unitOfMeasure: 'BillingQuantityUnit'
      BilledQuantity,
      BillingDocumentno,
      BillingDate,
      @Semantics.amount.currencyCode: 'TransactionCurrency'
      ConditionAmount_1,
      ecsvalue,
      HEcessValue,
      HEcessrate,
      ECSRate,
      BED,
      AED,
      SED,
      Salestax,
      invoicenumber,
      InvDate,
      vehicleno,
      packingamt,
      freightamt,
      Othersamt,
      invoice_number,
      GrossRate,
      Netrate,
       @Semantics.amount.currencyCode: 'TransactionCurrency'
      totaluiNetamt,
       @Semantics.amount.currencyCode: 'TransactionCurrency'
      cgstamt,
       @Semantics.amount.currencyCode: 'TransactionCurrency'
      sgstamt,
       @Semantics.amount.currencyCode: 'TransactionCurrency'
      igstamt,
      Compensationcess,
      tcsvalue,
      crate,
      srate,
      irate,
      tcsrate,
      roadpermitno,
      f4no,
      f4date,
      TaxNumber1,
      drgrevno,
      copcert,
      copdate,
      tmlgstin,
      field1,
      field2,
      field3,
      field4,
      field5,
      receiverid,
      AccountByCustomer,
      ConsumptionTaxCtrlCode_1,
      ConsumptionTaxCtrlCode1,
      InDate,
       @Semantics.amount.currencyCode: 'TransactionCurrency'
      subtotal,
       @Semantics.amount.currencyCode: 'TransactionCurrency'
      taxbasevalue,
      utgstrate,
       @Semantics.amount.currencyCode: 'TransactionCurrency'
      Utgstamt,
//      remark,
//      itemremark,
      partysideremarks,
      qrcode,
      irnno,
      filename,
      itemclass,
      swcode,
      _invoiceItems // Make association public
}
