@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view for Contra Voucher Item'
@Metadata: {
    allowExtensions: true,
    ignorePropagatedAnnotations: true
}
define root view entity ZC_CONTRA_VOUCHER_ITEM
  as select from ZI_CONTRA_VOUCHER_ITEM as _item
{
  key AccountingDocument,
  key CompanyCode,
  key FiscalYear,
  key Ledger,
  key LedgerGLLineItem,
      HouseBank,
      HouseBankAccount,
      ledgr,
      ledgedes,
      refdoc,
      CompanyCodeCurrency,
       @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      amount,
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      credit,
      accountno
   
     
}
