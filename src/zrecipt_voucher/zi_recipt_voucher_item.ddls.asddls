@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for Recipt Voucher Item'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_RECIPT_VOUCHER_ITEM
  as select from    I_OperationalAcctgDocItem as _head
//    left outer join I_MaterialDocumentHeader_2                                           as _imatdoc on _head.ReferenceDocument = _imatdoc.ReferenceDocument
//    left outer join I_MaterialDocumentItem_2                                             as _imatitm on _imatdoc.MaterialDocument = _imatitm.MaterialDocument
//    left outer join I_ProductText                                                        as _mtdes   on _imatitm.Material = _mtdes.Product
//    left outer join I_AccountingDocumentJournal( P_Language : $session.system_language ) as _head1   on  _head.FiscalYear         = _head1.FiscalYear
//                                                                                                     and _head.AccountingDocument = _head1.AccountingDocument
//                                                                                                     and _head.CompanyCode        = _head1.CompanyCode
//                                                                                                     and _head1.Ledger            = '0L'
//                                                                                                     and _head1.LedgerGLLineItem  = '000001'
      left outer join I_AccountingDocumentJournal( P_Language : $session.system_language ) as _head2   on  _head.FiscalYear         = _head2.FiscalYear
                                                                                                     and _head.AccountingDocument = _head2.AccountingDocument
                                                                                                     and _head.CompanyCode        = _head2.CompanyCode
                                                                                                     and _head2.Ledger            = '0L'
                                                                                                     and _head2.SpecialGLCode  = 'A'                                                                                                
//  association [0..1] to I_SuplrInvcItemPurOrdRefAPI01 as _purch  on  $projection.ReferenceDocument = _purch.ReferenceDocument
//  association [0..1] to I_JournalEntryItem            as _jritm  on  $projection.FiscalYear         = _jritm.FiscalYear
//                                                                 and $projection.AccountingDocument = _jritm.AccountingDocument
//                                                                 and $projection.CompanyCode        = _jritm.CompanyCode
//                                                                 and $projection.Ledger             = _jritm.Ledger
//                                                                 and $projection.LedgerGLLineItem   = _jritm.LedgerGLLineItem

 // association [0..1] to zz1_tax_code1                 as _tax    on  $projection.TaxCode = _tax.tax_code
  association [0..1] to I_JournalEntry                as _ijrnl  on  $projection.FiscalYear         = _ijrnl.FiscalYear
                                                                 and $projection.AccountingDocument = _ijrnl.AccountingDocument
                                                                 and $projection.CompanyCode        = _ijrnl.CompanyCode
  association [0..1] to I_OperationalAcctgDocItem     as _iopacc on  $projection.AccountingDocument = _iopacc.AccountingDocument
                                                                 and $projection.CompanyCode        = _iopacc.CompanyCode
                                                                 and $projection.FiscalYear         = _iopacc.FiscalYear
                                                                 and _iopacc.FinancialAccountType   = 'D'

{
  key _head.AccountingDocument,
  key _head.CompanyCode,
  key _head.FiscalYear,
      _head.ClearingJournalEntry,
 // key _head.Ledger,
 //key _head.LedgerGLLineItem,
      //_head.Supplier,
     // _head.ReferenceDocument,
     // _head.TaxCode,
    //  _purch.ReferenceDocument           as grnnum,
//      _imatdoc.MaterialDocument,
//      _imatdoc.PostingDate,
//      _imatitm.Material,
      _ijrnl.DocumentReferenceID         as refdoc,
      _ijrnl.DocumentDate                as refdte,
 //     _purch.PurchaseOrderQuantityUnit   as UOM,
    //  @Semantics.quantity.unitOfMeasure: 'UOM'
   //   _purch.QuantityInPurchaseOrderUnit as Quantity,
     // @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
 //     _purch.SupplierInvoiceItemAmount   as rate,
  //   _imatitm.CostCenter,
  //    _jritm.CompanyCodeCurrency,
//      cast(_tax.cgst as abap.dec(16,2))  as Cgst_per,
//      cast(_tax.sgst as abap.dec(16,2))  as Sgst_per,
//      cast(_tax.igst as abap.dec(16,2))  as Igst_per,
//      @Semantics.quantity.unitOfMeasure: 'UOM'
//      case
//      when _imatitm.QuantityInBaseUnit < 0
//      then - _imatitm.QuantityInBaseUnit
//      else _imatitm.QuantityInBaseUnit
//      end                                as servqty,
//      @Semantics.quantity.unitOfMeasure: 'UOM'
//      case
//      when _imatitm.QuantityInEntryUnit < 0
//      then - _imatitm.QuantityInEntryUnit
//      else _imatitm.QuantityInEntryUnit
//      end                                as bookqty,
//      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
//      case
//      when _jritm.AmountInTransactionCurrency < 0
//      then - _jritm.AmountInTransactionCurrency
//      else _jritm.AmountInTransactionCurrency
//      end                                as serrte,
//      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
//      case
//      when _jritm.AmountInTransactionCurrency < 0
//      then - _jritm.AmountInTransactionCurrency
//      else _jritm.AmountInTransactionCurrency
//      end                                as amtinr,
      _head.AdditionalCurrency1 as currency,
      @Semantics.amount.currencyCode: 'currency'
//      case
//      when _head.CreditAmountInCoCodeCrcy < 0
//      then - _head.CreditAmountInCoCodeCrcy
//      else _head.CreditAmountInCoCodeCrcy
      //_HEAD.AdditionalCurrency1
      // _head.AbsoluteAmountInCoCodeCrcy as vochamt,
       _head.AmountInTransactionCurrency as vochamt,
//      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
//      case
//      when _jritm.CompanyCodeCurrency = 'USD'
//      then _head1.DebitAmountInTransCrcy
//      else cast( 0 as abap.curr( 23, 2 ) )
//      end                                as AmtUSD,
      @Semantics.amount.currencyCode: 'currency'
      //_iopacc.AmountInTransactionCurrency as AMONTINUSD,
//      case
//      when _head.CreditAmountInTransCrcy < 0
//      then - _head.CreditAmountInTransCrcy
//      else _head.CreditAmountInTransCrcy
      //_head.AbsoluteAmountInTransacCrcy          as AMONTINUSD,
  case when _head.TransactionCurrency = 'USD' then cast( _head.AmountInTransactionCurrency as abap.dec( 23, 2 ) ) else cast( 0 as abap.dec( 23, 2 ) ) end as AMONTINUSD,
      @Semantics.amount.currencyCode: 'currency'
      
      _head2.DebitAmountInFunctionalCrcy as advrecipt,
      @Semantics.amount.currencyCode: 'currency'
      _head.AmountInCompanyCodeCurrency as amountinInr,
      _head.AccountingDocument         as invoice,
      _iopacc.DocumentDate               as invdate,
      _iopacc.NetDueDate                 as duedate
//      _mtdes.ProductName
}
where
  //_head.Ledger = '0L'
   _head.AccountingDocumentType = 'RV'
    or  _head.AccountingDocumentType = 'UE' 
       or _head.AccountingDocumentType = 'DR'
  and _head.AccountingDocumentItemType <> 'T' 
