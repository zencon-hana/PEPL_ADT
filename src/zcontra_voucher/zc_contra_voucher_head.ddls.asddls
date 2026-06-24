@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view for Contra voucher'
@Metadata: {
    allowExtensions: true,
    ignorePropagatedAnnotations: true
}
@ObjectModel.supportedCapabilities: [ #OUTPUT_FORM_DATA_PROVIDER ]
define root view entity ZC_CONTRA_VOUCHER_HEAD
  as projection on ZI_CONTRA_VOUCHER_HEAD
  association [0..*] to ZC_CONTRA_VOUCHER_ITEM as _item on  $projection.AccountingDocument = _item.AccountingDocument
                                                        and $projection.CompanyCode        = _item.CompanyCode
                                                        and $projection.FiscalYear         = _item.FiscalYear
                                                        and $projection.Ledger             = _item.Ledger
{
  key AccountingDocument,
  key CompanyCode,
  key FiscalYear,
      Ledger,
      LedgerGLLineItem,
      AccountingDocumentItem,
      vouchenum,
      Vouchedte,
      instr,
      Plant,
      DocumentDate,
      Currency,
      Trasctype,
      period,
      ExchangeRate,
      CompanyCodeName,
      GLAccount,
      GLAccountName,
      Supplier,
      SupplierName,
      StreetName,
      CityName,
      PostalCode,
      Region,
      TaxNumber3,
      BankAccount,
      BankName,
      BPTaxNumber,
      creatdte,
      cretedby,
      priview,
      ZIP,
      pdf_url,
      status,
      message,
      /*Association*/
      _item

}
