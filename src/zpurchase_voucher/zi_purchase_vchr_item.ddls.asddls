@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for purchase voucher item'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.supportedCapabilities: [ #OUTPUT_FORM_DATA_PROVIDER ]
define root view entity ZI_PURCHASE_VCHR_ITEM
  as select from    I_AccountingDocumentJournal( P_Language : $session.system_language ) as _head
    left outer join I_MaterialDocumentHeader_2                                           as _imatdoc on _head.ReferenceDocument = _imatdoc.ReferenceDocument
    left outer join I_MaterialDocumentItem_2                                             as _imatitm on _imatdoc.MaterialDocument = _imatitm.MaterialDocument
    left outer join I_ProductText                                                        as _mtdes   on _imatitm.Material = _mtdes.Product
  association [0..1] to I_SuplrInvcItemPurOrdRefAPI01 as _purch on $projection.ReferenceDocument = _purch.ReferenceDocument
  association [0..1] to I_JournalEntryItem as _jritm on  $projection.FiscalYear         = _jritm.FiscalYear
                                                     and $projection.AccountingDocument = _jritm.AccountingDocument
                                                     and $projection.CompanyCode        = _jritm.CompanyCode
                                                     and $projection.Ledger             = _jritm.Ledger
                                                     and $projection.LedgerGLLineItem   = _jritm.LedgerGLLineItem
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
      _head.ReferenceDocument as grnnum,
      _imatdoc.MaterialDocument,
      _imatdoc.PostingDate,
      _imatitm.Material,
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
  _head.LedgerGLLineItem = '000002'
