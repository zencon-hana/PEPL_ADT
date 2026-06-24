@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Material Document with 101 Movement Type'
@Metadata.allowExtensions: true
define root view entity ZMM_MaterialDocumentItem
  as select from I_MaterialDocumentItem_2
  association [0..1] to I_ProductText             as _ProductText   on  $projection.Material  = _ProductText.Product
                                                                    and _ProductText.Language = $session.system_language
  association [0..*] to Z_ISUPLRINVCITEM          as _Invoice       on  _Invoice.ReferenceDocument           = $projection.MaterialDocument
                                                                    and _Invoice.ReferenceDocumentFiscalYear = $projection.MaterialDocumentYear
                                                                    and _Invoice.ReferenceDocumentItem       = $projection.MaterialDocumentItem
  association [0..1] to I_Supplier                as _SupplierName  on  $projection.Supplier = _SupplierName.Supplier


  association [0..1] to Z_ISUPLRINVCITEM_BALQUANT as _BalQuant      on  _BalQuant.ReferenceDocument           = $projection.MaterialDocument
                                                                    and _BalQuant.ReferenceDocumentFiscalYear = $projection.MaterialDocumentYear
                                                                    and _BalQuant.ReferenceDocumentItem       = $projection.MaterialDocumentItem

  //  association [0..1] to ZI_MATERIALDOCUMENTITEM_RD as _ReturnDelivery on  _ReturnDelivery.InvtryMgmtReferenceDocument = $projection.MaterialDocument
  //                                                                      and _ReturnDelivery.ReferenceDocumentFiscalYear = $projection.MaterialDocumentYear
  //                                                                      and _ReturnDelivery.InvtryMgmtRefDocumentItem   = $projection.MaterialDocumentItem
  //                                                                      and _ReturnDelivery.GoodsMovementType           = '122'
  //                                                                      and _ReturnDelivery.DebitCreditCode             = 'H'

  association [0..1] to ZI_INSPLOTUSAGEDECISION   as _Inspection    on  _Inspection.MaterialDocument     = $projection.MaterialDocument
                                                                    and _Inspection.MaterialDocumentYear = $projection.MaterialDocumentYear
                                                                    and _Inspection.MaterialDocumentItem = $projection.MaterialDocumentItem
  association [0..1] to ZI_MATERIALSTOCK_2        as _MaterailStock on  $projection.Material        = _MaterailStock.Material
                                                                    and $projection.Plant           = _MaterailStock.Plant
                                                                    and $projection.StorageLocation = _MaterailStock.StorageLocation



{
  key      MaterialDocumentYear,
  key      MaterialDocument,
  key      MaterialDocumentItem,
  key      _Invoice.SupplierInvoice                       as Invoice,
  key      _Invoice.FiscalYear                            as InvoiceYear,
  key      _Invoice.SupplierInvoiceItem                   as InvoiceItem,
  key      _Invoice.CreditSupplierInvoice                 as SupplierInvoice,
  key      _Invoice.CreditFiscalYear                      as FiscalYear,
  key      _Invoice.CreditSupplierInvoiceItem             as SupplierInvoiceItem,
  key      _Invoice._ReturnDelivery.MaterialDocumentYear  as RDMaterialDocumentYear,
  key      _Invoice._ReturnDelivery.MaterialDocument      as RDMaterialDocument,
  key      _Invoice._ReturnDelivery.MaterialDocumentItem  as RDMaterialDocumentItem,

           @ObjectModel.text.element: [ 'ProductName' ]
           Material,
           _ProductText.ProductName,
           Plant,
           QuantityInBaseUnit,
           MaterialBaseUnit,
           QuantityInEntryUnit,
           EntryUnit,
           _Invoice._ReturnDelivery.PostingDate,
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
           @ObjectModel.text.element: [ 'SupplierName' ]
           Supplier,
           _SupplierName.BPSupplierName                   as SupplierName,
           Customer,
           CompanyCode,
           StorageLocation,
           _MaterialDocumentHeader.AccountingDocumentType as AccountingDocumentType,
           I_MaterialDocumentItem_2.IssgOrRcvgSpclStockInd,
           _MaterialDocumentHeader.ReferenceDocument,
           @Semantics.quantity.unitOfMeasure: 'OrderPriceUnit'
           _Invoice.CreditQtyInPOUnit                     as QuantityInPurchaseOrderUnit,
           @Semantics.quantity.unitOfMeasure: 'OrderPriceUnit'
           _Invoice._ReturnDelivery.RDQuantityInEntryUnit as RDQuantityInEntryUnit,
           @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
           _Invoice._ReturnDelivery.TotalGoodsMvtAmtInCCCrcy,
           _Inspection.InspectionLot,
           _Inspection.InspLotUsageDecisionValuation,
           _MaterailStock.MatlWrhsStkQtyInMatlBaseUnit,
           @Semantics.quantity.unitOfMeasure: 'OrderPriceUnit'
           _BalQuant.MaterialDocBalQuant,
           _Invoice._ReturnDelivery.EwayBillNo,
           _Invoice._ReturnDelivery.EgenDat               as EWayBillgenDat,
           _Invoice._ReturnDelivery.materialdocumentstr,
           _Invoice._ReturnDelivery.YY1_vehno_MMI

}
where
      GoodsMovementType                              = '101'
  and _MaterialDocumentHeader.AccountingDocumentType = 'WE'
  and ReversedMaterialDocument                       is initial
