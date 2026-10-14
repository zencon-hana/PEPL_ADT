@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for AR DEbit Note Item'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_AR_DBNT_ITEM
  as select from    I_AccountingDocumentJournal ( P_Language : $session.system_language ) as _head


    left outer join I_JournalEntryItem                                                    as _item2 on  _head.AccountingDocument = _item2.AccountingDocument
                                                                                                    and _head.CompanyCode        = _item2.CompanyCode
                                                                                                    and _head.FiscalYear         = _item2.FiscalYear
                                                                                                    and _item2.Ledger            = '0L'
                                                                                                    and _item2.LedgerGLLineItem  = '000002'
    left outer join I_JournalEntryItem                                                    as _item3 on  _head.AccountingDocument = _item3.AccountingDocument
                                                                                                    and _head.CompanyCode        = _item3.CompanyCode
                                                                                                    and _head.FiscalYear         = _item3.FiscalYear
                                                                                                    and _item3.Ledger            = '0L'
                                                                                                    and _head.LedgerGLLineItem  = _item3.LedgerGLLineItem

    left outer join I_ProductText                                                         as _mtdes on _item2.Material = _mtdes.Product

    left outer join zz1_tax_code1                                                         as _tax   on _head.TaxCode = _tax.tax_code
    left outer join I_AccountingDocumentJournal( P_Language : $session.system_language )  as _fogl  on  _head.AccountingDocument = _fogl.AccountingDocument
                                                                                                    and _head.CompanyCode        = _fogl.CompanyCode
                                                                                                    and _head.FiscalYear         = _fogl.FiscalYear
                                                                                                    and _fogl.Ledger             = '0L'
                                                                                                    and _fogl.LedgerGLLineItem   = '000001'

  association [0..1] to I_ProductPlantBasic       as _hsn    on  $projection.Material = _hsn.Product
  association [0..1] to I_OperationalAcctgDocItem as _iopacc on  $projection.AccountingDocument = _iopacc.AccountingDocument
                                                             and $projection.CompanyCode        = _iopacc.CompanyCode
                                                             and $projection.FiscalYear         = _iopacc.FiscalYear
                                                             and _iopacc.AccountingDocumentItem = '002'
{
  key _head.AccountingDocument,
  key _head.CompanyCode,
  key _head.FiscalYear,
  key _head.Ledger,
  key _head.LedgerGLLineItem,
      _head.AccountingDocumentItem,
      _head.TaxCode,
      _mtdes.ProductName,
      _head.GLAccount,
      _head.GLAccountName,
      _head.CompanyCodeCurrency,
      _iopacc.IN_HSNOrSACCode,
      _fogl.DocumentItemText,
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      case
        when _head.CreditAmountInCoCodeCrcy < 0
        then -_head.CreditAmountInCoCodeCrcy
        else _head.CreditAmountInCoCodeCrcy
      end                               as amount,
      //      _head.DebitAmountInCoCodeCrcy     as amount,

      _item2.Material,
      _hsn.ConsumptionTaxCtrlCode,
      _item2.Plant,
      _item2.BaseUnit,

      @Semantics.quantity.unitOfMeasure: 'BaseUnit'
      case
             when _item3.Quantity < 0
             then -_item3.Quantity
             else _item3.Quantity
           end                          as Quantity,
      //_item2.Quantity,

      cast(_tax.cgst as abap.dec(16,2)) as Cgst_per,
      cast(_tax.sgst as abap.dec(16,2)) as Sgst_per,
      cast(_tax.igst as abap.dec(16,2)) as Igst_per
}
where
      _head.Ledger                       = '0L'
  and _head.TransactionTypeDetermination = ' '
