@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface Cheque Print'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_CHEQUE_PRINT
  as select from    ZI_CHEQUE_SUM as _head
    left outer join I_Supplier    as _sup on _head.Supplier = _sup.Supplier
{
  key _head.CompanyCode,
  key _head.AccountingDocument,
  key _head.FiscalYear,
      _sup.SupplierName,
      _head.PostingDate,
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      _head.Amount,
      _head.CompanyCodeCurrency,
      cast( '' as abap.char(3) ) as priview,
      cast( '' as abap.char(3) ) as zip,
      abap.string' '             as pdf_url,
      abap.string' '             as status,
      abap.string' '             as message
}
