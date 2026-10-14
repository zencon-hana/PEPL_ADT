@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for purchase voucher item'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.supportedCapabilities: [ #OUTPUT_FORM_DATA_PROVIDER ]
define root view entity ZI_PURCHASE_VCHR_ITEM
 as select from    I_AccountingDocumentJournal( P_Language : $session.system_language ) as _head
    left outer join I_MaterialDocumentHeader_2                                           as _imatdoc on _head.ReferenceDocument = _imatdoc.ReferenceDocument
    left outer join I_MaterialDocumentItem_2                                             as _imatitm on _imatdoc.MaterialDocument = _imatitm.MaterialDocument


    left outer join ZI_JournalRefSplitcred                                               as _jhead   on  _head.AccountingDocument = _jhead.AccountingDocument
                                                                                                     and _head.CompanyCode        = _jhead.CompanyCode
                                                                                                     and _head.FiscalYear         = _jhead.FiscalYear

    left outer join I_SuplrInvcItemPurOrdRefAPI01                                        as _quant   on  _jhead.SupplierInvoice           = _quant.SupplierInvoice
                                                                                                     and _jhead.SupplierInvoiceFiscalYear = _quant.FiscalYear
                                                                                                     and _head.PurchasingDocumentItem = _quant.PurchaseOrderItem
                                                                                                     //and _imatitm.MaterialDocumentItem   = _quant.ReferenceDocumentItem
    left outer join I_ProductText                                                        as _mtdes   on _quant.PurchaseOrderItemMaterial = _mtdes.Product
    left outer join I_MaterialDocumentItem_2                                             as _docdte  on  _quant.ReferenceDocument = _docdte.MaterialDocument
                                                                                                     and _quant.FiscalYear      = _docdte.MaterialDocumentYear
                                                                                                     and _quant.ReferenceDocumentItem = _docdte.MaterialDocumentItem
 
 association [0..1] to I_PurchaseOrderAPI01      as _po     on  $projection.PONO = _po.PurchaseOrder
  //association [0..1] to I_SuplrInvcItemPurOrdRefAPI01 as _purch   on  $projection.ReferenceDocument = _purch.ReferenceDocument
  association [0..1] to I_JournalEntryItem        as _jritm   on  $projection.FiscalYear         = _jritm.FiscalYear
                                                              and $projection.AccountingDocument = _jritm.AccountingDocument
                                                              and $projection.CompanyCode        = _jritm.CompanyCode
                                                              and $projection.Ledger             = _jritm.Ledger
                                                              and $projection.LedgerGLLineItem   = _jritm.LedgerGLLineItem
  association [0..1] to zz1_tax_code1             as _tax     on  $projection.TaxCode = _tax.tax_code
  association [0..1] to I_OperationalAcctgDocItem as _iopacc1 on  $projection.AccountingDocument      = _iopacc1.AccountingDocument
                                                              and $projection.CompanyCode             = _iopacc1.CompanyCode
                                                              and $projection.FiscalYear              = _iopacc1.FiscalYear
                                                              and $projection.AccountingDocumentItem  = _iopacc1.AccountingDocumentItem
                                                              
                                                              
  // and $projection.LedgerGLLineItem   = _iopacc1.LedgerGLLineItem
                                                              and _iopacc1.AccountingDocumentItemType = 'W'
  association [0..1] to I_JournalEntry            as _ijrnl   on  $projection.AccountingDocument = _ijrnl.AccountingDocument
                                                              and $projection.CompanyCode        = _ijrnl.CompanyCode
                                                              and $projection.FiscalYear         = _ijrnl.FiscalYear

{
  key _head.AccountingDocument,
  key _head.CompanyCode,
  key _head.FiscalYear,
  key _head.Ledger,
  key _head.LedgerGLLineItem,
      _head.Supplier,
      _head.ReferenceDocument,
      _head.TaxCode,
      _head.PurchasingDocument as PONO,
      _po.PurchaseOrderDate,
      _head.AccountingDocumentItem,
      _head.ReferenceDocument            as grnnum,
      _docdte.DocumentDate,
      _imatdoc.MaterialDocument,
      _imatdoc.PostingDate,
      // _imatitm.Material,
      _quant.PurchaseOrderQuantityUnit   as UOM,
      @Semantics.quantity.unitOfMeasure: 'UOM'
      _quant.QuantityInPurchaseOrderUnit as Quantity,
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      _quant.SupplierInvoiceItemAmount   as rate,
      _quant.ReferenceDocument           as GRNNUMBER,
      _quant.PurchaseOrderItemMaterial   as Material,
      @Semantics.quantity.unitOfMeasure: 'uom'
      _iopacc1.Quantity                  as sqty,
      _iopacc1.BaseUnit,
      @Semantics.quantity.unitOfMeasure: 'uom'
      _iopacc1.QuantityInEntryUnit       as bqty,
      _iopacc1.IN_HSNOrSACCode,
      _head.CostCenter,
      _jritm.CompanyCodeCurrency,
      cast(_tax.cgst as abap.dec(16,2))  as Cgst_per,
      cast(_tax.sgst as abap.dec(16,2))  as Sgst_per,
      cast(_tax.igst as abap.dec(16,2))  as Igst_per,
      @Semantics.quantity.unitOfMeasure: 'UOM'
      case
      when _imatitm.QuantityInBaseUnit < 0
      then - _imatitm.QuantityInBaseUnit
      else _imatitm.QuantityInBaseUnit
      end                                as servqty,
      @Semantics.quantity.unitOfMeasure: 'UOM'
      case
      when _imatitm.QuantityInEntryUnit < 0
      then - _imatitm.QuantityInEntryUnit
      else _imatitm.QuantityInEntryUnit
      end                                as bookqty,
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      case
      when _jritm.AmountInTransactionCurrency < 0
      then - _jritm.AmountInTransactionCurrency
      else _jritm.AmountInTransactionCurrency
      end                                as serrte,
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      case
      when _jritm.AmountInTransactionCurrency < 0
      then - _jritm.AmountInTransactionCurrency
      else _jritm.AmountInTransactionCurrency
      end                                as amtinr,
      _mtdes.ProductName,
      _ijrnl.DocumentReferenceID         as refdoc
}
where
      _head.TransactionTypeDetermination = 'WRX'
  and _head.Ledger           = '0L'
