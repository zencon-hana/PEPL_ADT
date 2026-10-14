@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view for Ar credit item 1'
@Metadata.ignorePropagatedAnnotations: true
define root view entity zi_ar_crnt_item_1
  as select from I_AccountingDocumentJournal  ( P_Language : $session.system_language ) as _head
  association [0..1] to zz1_tax_code1             as _tax    on  $projection.TaxCode = _tax.tax_code
  
{
  key _head.AccountingDocument,
  key _head.CompanyCode,
  key _head.FiscalYear,
  key _head.Ledger,
  key _head.LedgerGLLineItem,
      _head.AccountingDocumentItem,
      _head.TaxCode,
      _head.CompanyCodeCurrency,
      
     // _head.AmountInTransactionCurrency,
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      case
      when _head.DebitAmountInCoCodeCrcy < 0
      then -_head.DebitAmountInCoCodeCrcy
      else _head.DebitAmountInCoCodeCrcy
      end                               as amount,
      
      cast(_tax.cgst as abap.dec(16,2)) as Cgst_per,
      cast(_tax.sgst as abap.dec(16,2)) as Sgst_per,
      cast(_tax.igst as abap.dec(16,2)) as Igst_per
}
where
      _head.Ledger           = '0L'
  and _head.TransactionTypeDetermination = ' '
