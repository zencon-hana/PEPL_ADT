@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view for AR Credit Note Item'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_AR_CRNT_ITEM
  as select from    I_AccountingDocumentJournal ( P_Language : $session.system_language ) as _head


    left outer join I_JournalEntryItem                                                    as _item2  on  _head.AccountingDocument = _item2.AccountingDocument
                                                                                                    and _head.CompanyCode        = _item2.CompanyCode
                                                                                                     and _head.FiscalYear         = _item2.FiscalYear
                                                                                                     and _item2.Ledger            = '0L'
                                                                                                     and _item2.LedgerGLLineItem  = '000002'

    left outer join I_ProductText                                                         as _mtdes  on _head.Material = _mtdes.Product
    left outer join I_JournalEntryItem                                                    as _item3  on  _head.AccountingDocument = _item3.AccountingDocument
                                                                                                     and _head.CompanyCode        = _item3.CompanyCode
                                                                                                     and _head.FiscalYear         = _item3.FiscalYear
                                                                                                     and _item3.Ledger            = '0L'
                                                                                                     and _head.LedgerGLLineItem   = _item3.LedgerGLLineItem
    left outer join zz1_tax_code1                                                         as _tax    on _head.TaxCode = _tax.tax_code
    left outer join I_AccountingDocumentJournal( P_Language : $session.system_language )  as _fogl   on  _head.AccountingDocument = _fogl.AccountingDocument
                                                                                                     and _head.CompanyCode        = _fogl.CompanyCode
                                                                                                     and _head.FiscalYear         = _fogl.FiscalYear
                                                                                                     and _fogl.Ledger             = '0L'
                                                                                                     and _fogl.LedgerGLLineItem   = '000001'

    left outer join I_OperationalAcctgDocItem                                             as _iopacc on  _head.AccountingDocument       = _iopacc.AccountingDocument
                                                                                                     and _head.CompanyCode              = _iopacc.CompanyCode
                                                                                                     and _head.FiscalYear               = _iopacc.FiscalYear
                                                                                                     and _iopacc.AccountingDocumentItem = '002'
  left outer join I_ProductPlantBasic as _hsn on _head.Material = _hsn.Product
                                               and  _iopacc.BusinessPlace = _hsn.Plant
{
  key _head.AccountingDocument,
  key _head.CompanyCode,
  key _head.FiscalYear,
  key _head.Ledger,
  key _head.LedgerGLLineItem,
      _head.AccountingDocumentItem,
      _head.TaxCode,
      _mtdes.ProductName,
      _head.CompanyCodeCurrency,
      _head.GLAccount,
      _head.GLAccountName,
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      _head.DebitAmountInCoCodeCrcy     as amount,
      _head.Material,
      _hsn.ConsumptionTaxCtrlCode,
      _iopacc.BusinessPlace as Plant,
      _head.BaseUnit,
      _iopacc.IN_HSNOrSACCode,
      _fogl.DocumentItemText,
     // _head.DocumentItemText,
      @Semantics.quantity.unitOfMeasure: 'BaseUnit'
      _item3.Quantity,

      cast(_tax.cgst as abap.dec(16,2)) as Cgst_per,
      cast(_tax.sgst as abap.dec(16,2)) as Sgst_per,
      cast(_tax.igst as abap.dec(16,2)) as Igst_per
}
where
      _head.Ledger                       = '0L'
  and _head.TransactionTypeDetermination = ' '
