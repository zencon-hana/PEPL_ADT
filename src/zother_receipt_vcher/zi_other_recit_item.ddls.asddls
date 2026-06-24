@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view for Other Reciept Voucher Item'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_OTHER_RECIT_Item as select from    I_AccountingDocumentJournal( P_Language : $session.system_language ) as _head
    left outer join I_MaterialDocumentHeader_2                                           as _imatdoc on _head.ReferenceDocument = _imatdoc.ReferenceDocument
    left outer join I_MaterialDocumentItem_2                                             as _imatitm on _imatdoc.MaterialDocument = _imatitm.MaterialDocument
    left outer join I_ProductText                                                        as _mtdes   on _imatitm.Material = _mtdes.Product
    left outer join I_JournalEntryItem as _jritm on  _head.FiscalYear         = _jritm.FiscalYear
                                                     and _head.AccountingDocument = _jritm.AccountingDocument
                                                     and _head.CompanyCode        = _jritm.CompanyCode
                                                     and _head.Ledger             = _jritm.Ledger
                                                     and _head.LedgerGLLineItem   = _jritm.LedgerGLLineItem
  association [0..1] to I_Customer                as _isupp  on  $projection.Customer = _isupp.Customer
  association [0..1] to I_SuplrInvcItemPurOrdRefAPI01 as _purch on $projection.ReferenceDocument = _purch.ReferenceDocument
  
  association [0..1] to zz1_tax_code1      as _tax   on  $projection.TaxCode = _tax.tax_code
{
  key _head.AccountingDocument,
  key _head.CompanyCode,
  key _head.FiscalYear,
  key _head.Ledger,
  key _head.LedgerGLLineItem,
      _head.Supplier,
      _head.ReferenceDocument,
      _head.TaxCode,
      _purch.ReferenceDocument as grnnum,
      _imatdoc.MaterialDocument,
      _imatdoc.PostingDate,
      _imatitm.Material,
      _jritm.Customer,
      _isupp.CustomerName,
      _purch.PurchaseOrderQuantityUnit as UOM,
      @Semantics.quantity.unitOfMeasure: 'UOM'
      _purch.QuantityInPurchaseOrderUnit as Quantity,
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      _purch.SupplierInvoiceItemAmount as rate,
      _imatitm.CostCenter,
      _jritm.CompanyCodeCurrency,
      cast(_tax.cgst as abap.dec(16,2)) as Cgst_per,
      cast(_tax.sgst as abap.dec(16,2)) as Sgst_per,
      cast(_tax.igst as abap.dec(16,2)) as Igst_per,
      @Semantics.quantity.unitOfMeasure: 'UOM'
      case
      when _imatitm.QuantityInBaseUnit < 0
      then - _imatitm.QuantityInBaseUnit
      else _imatitm.QuantityInBaseUnit
      end                       as servqty,
      @Semantics.quantity.unitOfMeasure: 'UOM'
      case
      when _imatitm.QuantityInEntryUnit < 0
      then - _imatitm.QuantityInEntryUnit
      else _imatitm.QuantityInEntryUnit
      end                       as bookqty,
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      case
      when _jritm.AmountInTransactionCurrency < 0
      then - _jritm.AmountInTransactionCurrency
      else _jritm.AmountInTransactionCurrency
      end                       as serrte,
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      case
      when _jritm.AmountInTransactionCurrency < 0
      then - _jritm.AmountInTransactionCurrency
      else _jritm.AmountInTransactionCurrency
      end                       as amtinr,
      _mtdes.ProductName
}
where
  _head.LedgerGLLineItem <> '000001'
