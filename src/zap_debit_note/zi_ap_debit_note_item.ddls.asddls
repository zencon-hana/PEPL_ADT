@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for Debit Note Item'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_AP_DEBIT_NOTE_ITEM
  as select from    I_AccountingDocumentJournal( P_Language : $session.system_language ) as _head
    left outer join I_JournalEntryItem                                                   as _jent2 on  _head.AccountingDocument = _jent2.AccountingDocument
                                                                                                   and _head.CompanyCode        = _jent2.CompanyCode
                                                                                                   and _head.FiscalYear         = _jent2.FiscalYear
                                                                                                   and _jent2.Ledger            = '0L'
                                                                                                   and _jent2.LedgerGLLineItem  = '000002'
    left outer join I_JournalEntryItem                                                   as _item2 on  _head.AccountingDocument = _item2.AccountingDocument
                                                                                                   and _head.CompanyCode        = _item2.CompanyCode
                                                                                                   and _head.FiscalYear         = _item2.FiscalYear
                                                                                                   and _item2.Ledger            = '0L'
                                                                                                   and _item2.LedgerGLLineItem  = '000002'
    left outer join ZI_JournalRefSplit                                                       as _jhead on  _head.AccountingDocument = _jhead.AccountingDocument
                                                                                                   and _head.CompanyCode        = _jhead.CompanyCode
                                                                                                   and _head.FiscalYear         = _jhead.FiscalYear

   left outer join I_SuplrInvcItemPurOrdRefAPI01 as _quant
  on _jhead.SupplierInvoice           = _quant.SupplierInvoice
 and _jhead.SupplierInvoiceFiscalYear = _quant.FiscalYear
 and _head.PurchasingDocumentItem = _quant.PurchaseOrderItem

  association [0..1] to I_JournalEntryItem          as _jent   on  $projection.AccountingDocument = _jent.AccountingDocument
                                                               and $projection.CompanyCode        = _jent.CompanyCode
                                                               and $projection.FiscalYear         = _jent.FiscalYear
                                                               and $projection.Ledger             = _jent.Ledger
                                                               and $projection.LedgerGLLineItem   = _jent.LedgerGLLineItem


  association [0..1] to I_GLAccountText             as _Acc    on  $projection.GLAccount = _Acc.GLAccount
  association [0..1] to I_AccountingDocumentJournal as _accdoc on  $projection.GLAccount = _accdoc.GLAccount
  association [0..1] to zz1_tax_code1               as _tax    on  _head.TaxCode = _tax.tax_code

{

  key _head.AccountingDocument,
  key _head.CompanyCode,
  key _head.FiscalYear,
  key _head.Ledger,
  key _head.LedgerGLLineItem,
      _head.GLAccount,
      _head.AccountingDocumentType,
      _head.PostingDate,
      _head.Supplier,
      
      @Semantics.quantity.unitOfMeasure: 'BaseUnit'
      _quant.QuantityInPurchaseOrderUnit as Quantity,
      _quant.PurchaseOrderPriceUnit as ReferenceQuantityUnit,
      @Semantics.amount.currencyCode: 'TransactionCurrency'
      case
      when  _jent.AmountInTransactionCurrency < 0
      then - _jent.AmountInTransactionCurrency
      else  _jent.AmountInTransactionCurrency
      end                                as rate,
      _head.TransactionCurrency,
      _jent2.BaseUnit,
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      _jent.DebitAmountInCoCodeCrcy,
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      case
      when  _head.CreditAmountInCoCodeCrcy < 0
      then - _head.CreditAmountInCoCodeCrcy
      else  _head.CreditAmountInCoCodeCrcy
      end                                as amount,


      _jent.CompanyCodeCurrency,
      _Acc.GLAccountName,
      cast(_tax.cgst as abap.dec(16,2))  as Cgst_per,
      cast(_tax.sgst as abap.dec(16,2))  as Sgst_per,
      cast(_tax.igst as abap.dec(16,2))  as Igst_per



}
where _head.Ledger                       = '0L'
and _head.TransactionTypeDetermination = ' '
 // _head.LedgerGLLineItem = '000002'
