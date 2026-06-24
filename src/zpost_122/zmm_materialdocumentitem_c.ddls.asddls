@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Material Document with 101 Movement Type'
@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: false
@UI.presentationVariant: [{
    requestAtLeast: [ 'materialdocumentstr' ],
    sortOrder: [{by: 'SupplierInvoice',direction: #DESC},{by: 'FiscalYear',direction: #DESC}]
}]
define root view entity ZMM_MATERIALDOCUMENTITEM_C
  provider contract transactional_query
  as projection on ZMM_MaterialDocumentItem
{
  key      MaterialDocumentYear,
  key      MaterialDocument,
  key      MaterialDocumentItem,
  key      Invoice,
  key      InvoiceYear,
  key      InvoiceItem,
  key      SupplierInvoice,
  key      FiscalYear,
  key      SupplierInvoiceItem,
  key      RDMaterialDocumentYear,
  key      RDMaterialDocument,
  key      RDMaterialDocumentItem,

           Material,
           ProductName,
           Plant,
           QuantityInBaseUnit,
           MaterialBaseUnit,
           QuantityInEntryUnit,
           EntryUnit,
           PostingDate,
           DocumentDate,
           PurchaseOrder,
           PurchaseOrderItem,
           QtyInPurchaseOrderPriceUnit,
           OrderPriceUnit,
           QuantityInDeliveryQtyUnit,
           DeliveryQuantityUnit,
           MaterialDocumentPostingType,
           OriginalMaterialDocumentItem,
           CompanyCodeCurrency,
           Supplier,
           SupplierName,
           Customer,
           CompanyCode,
           StorageLocation,
           AccountingDocumentType,
           IssgOrRcvgSpclStockInd,
           ReferenceDocument,
           QuantityInPurchaseOrderUnit,
           RDQuantityInEntryUnit,
           InspectionLot,
           InspLotUsageDecisionValuation,
           MatlWrhsStkQtyInMatlBaseUnit,
           MaterialDocBalQuant,
//           EwayBillNo,
//           EWayBillgenDat,
           materialdocumentstr,
           YY1_vehno_MMI,
           @ObjectModel.virtualElementCalculatedBy: 'ABAP:ZCL_GET_MATDOC_PO'
  virtual  RDPurchaseOrder :ebeln
}
