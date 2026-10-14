@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view for credit note item'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_AP_crnt_ITEM
  as select from    I_AccountingDocumentJournal( P_Language : $session.system_language ) as _head
    left outer join I_JournalEntryItem                                                   as _jent2   on  _head.AccountingDocument = _jent2.AccountingDocument
                                                                                                     and _head.CompanyCode        = _jent2.CompanyCode
                                                                                                     and _head.FiscalYear         = _jent2.FiscalYear
                                                                                                     and _jent2.Ledger            = '0L'
                                                                                                     and _jent2.LedgerGLLineItem  = '000002'

    left outer join ZI_JournalRefSplitcred                                               as _jhead   on  _head.AccountingDocument = _jhead.AccountingDocument
                                                                                                     and _head.CompanyCode        = _jhead.CompanyCode
                                                                                                     and _head.FiscalYear         = _jhead.FiscalYear

    left outer join I_SuplrInvcItemPurOrdRefAPI01                                        as _quant   on  _jhead.SupplierInvoice           = _quant.SupplierInvoice
                                                                                                     and _jhead.SupplierInvoiceFiscalYear = _quant.FiscalYear

    left outer join I_AccountingDocumentJournal( P_Language : $session.system_language ) as _accdoc1 on  _head.AccountingDocument = _accdoc1.AccountingDocument
                                                                                                     and _head.Ledger             = _accdoc1.Ledger
                                                                                                     and _head.CompanyCode        = _accdoc1.CompanyCode
                                                                                                     and _head.FiscalYear         = _accdoc1.FiscalYear
                                                                                                    // and _head.LedgerGLLineItem = _accdoc1.LedgerGLLineItem
                                                                                                     and _accdoc1.GLAccount = '0020002006'
                                                                                                      //and _accdoc1.CostCenter      is not initial





  //  association [0..1] to I_JournalEntryItem          as _jent   on  $projection.AccountingDocument = _jent.AccountingDocument
  //                                                               and $projection.CompanyCode        = _jent.CompanyCode
  //                                                               and $projection.FiscalYear         = _jent.FiscalYear
  //                                                               and $projection.Ledger             = _jent.Ledger
  //                                                               and $projection.LedgerGLLineItem   = _jent.LedgerGLLineItem
  association [0..1] to I_GLAccountText             as _Acc    on _head.GLAccount = _Acc.GLAccount
  //association [0..1] to I_AccountingDocumentJournal as _accdoc on $projection.GLAccount = _accdoc.GLAccount

  association [0..1] to zz1_tax_code1               as _tax    on _head.TaxCode = _tax.tax_code


{

  key  _head.AccountingDocument,
  key  _head.CompanyCode,
  key  _head.FiscalYear,
  key  _head.Ledger,
  key  _head.LedgerGLLineItem,
       _head.GLAccount,
       _head.GLAccount                 as glcode,
       _head.AccountingDocumentType,
       _head.PostingDate,
       _head.Supplier,
       _head.CostCenter,
        @Semantics.amount.currencyCode: 'TransactionCurrency'
           case
       when  _accdoc1.CreditAmountInCoCodeCrcy < 0
       then - _accdoc1.CreditAmountInCoCodeCrcy

       else  _head.CreditAmountInCoCodeCrcy end as roundoff,
       @Semantics.quantity.unitOfMeasure: 'BaseUnit'
       _quant.QuantityInPurchaseOrderUnit as Quantity,
       _quant.PurchaseOrderPriceUnit      as ReferenceQuantityUnit,
       @Semantics.amount.currencyCode: 'TransactionCurrency'
       case
       when  _jent2.AmountInTransactionCurrency < 0
       then - _jent2.AmountInTransactionCurrency
       else  _jent2.AmountInTransactionCurrency
       end                                as rate,
       _jent2.TransactionCurrency,
       _jent2.BaseUnit,
       @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
       _head.DebitAmountInCoCodeCrcy,
       @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
       case
       when  _head.DebitAmountInCoCodeCrcy < 0
       then - _head.DebitAmountInCoCodeCrcy

       else  _head.DebitAmountInCoCodeCrcy
       end                                as amount,
       _head.CompanyCodeCurrency,
       _Acc.GLAccountName,
      // _head.CostCenter,
       cast(_tax.cgst as abap.dec(16,2))  as Cgst_per,
       cast(_tax.sgst as abap.dec(16,2))  as Sgst_per,
       cast(_tax.igst as abap.dec(16,2))  as Igst_per

}
where
      _head.Ledger                       = '0L'
  and _head.GLAccount <> '0020002006'    
  and _head.TransactionTypeDetermination = ' '
  
