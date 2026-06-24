@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for AR DEbit Note Item'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_AR_DBNT_ITEM as select from    I_AccountingDocumentJournal ( P_Language : $session.system_language ) as _head

  
    left outer join I_JournalEntryItem                                                    as _item2 on  _head.AccountingDocument = _item2.AccountingDocument
                                                                                                    and _head.CompanyCode        = _item2.CompanyCode
                                                                                                    and _head.FiscalYear         = _item2.FiscalYear
                                                                                                    and _item2.Ledger            = '0L'
                                                                                                    and _item2.LedgerGLLineItem  = '000002'

    left outer join I_ProductText                                                         as _mtdes on _item2.Material = _mtdes.Product

    left outer join zz1_tax_code1                                                         as _tax   on _head.TaxCode = _tax.tax_code

association [0..1] to I_ProductPlantBasic            as _hsn   on  $projection.Material = _hsn.Product
                                                                
{
  key _head.AccountingDocument,
  key _head.CompanyCode,
  key _head.FiscalYear,
  key _head.Ledger,
  key _head.LedgerGLLineItem,

      _head.TaxCode,
      _mtdes.ProductName,
      _head.CompanyCodeCurrency,

      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
//      case
//        when _head.CreditAmountInCoCodeCrcy < 0
//        then -_head.CreditAmountInCoCodeCrcy
//        else _head.CreditAmountInCoCodeCrcy
//      end                               as amount,
      _head.DebitAmountInCoCodeCrcy as amount,
      
      _item2.Material,
      _hsn.ConsumptionTaxCtrlCode,
      _item2.Plant,
      _item2.BaseUnit,

      @Semantics.quantity.unitOfMeasure: 'BaseUnit'
      _item2.Quantity,

      cast(_tax.cgst as abap.dec(16,2)) as Cgst_per,
      cast(_tax.sgst as abap.dec(16,2)) as Sgst_per,
      cast(_tax.igst as abap.dec(16,2)) as Igst_per
}
where
      _head.Ledger           = '0L'
  and _head.LedgerGLLineItem = '000001'
