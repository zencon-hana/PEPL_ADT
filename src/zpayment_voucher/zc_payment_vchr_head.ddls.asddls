@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption View Payment Voucher Head'
@Metadata: {
    allowExtensions: true,
    ignorePropagatedAnnotations: true
}
@ObjectModel.supportedCapabilities: [ #OUTPUT_FORM_DATA_PROVIDER ]
define root view entity ZC_PAYMENT_VCHR_HEAD
  provider contract transactional_query
  as projection on ZI_PAYMENT_VCHR_HEAD
  association [0..*] to ZC_PAYMENT_VCHR_ITEM as _item
    on  $projection.AccountingDocument = _item.ClearingAccountingDocument
    and $projection.CompanyCode        = _item.CompanyCode
    and $projection.FiscalYear         = _item.FiscalYear
    //and $projection.Ledger             = _item.Ledger
     //and $projection.LedgerGLLineItem   = _item.LedgerGLLineItem
{
  key ZI_PAYMENT_VCHR_HEAD.AccountingDocument,
  key ZI_PAYMENT_VCHR_HEAD.CompanyCode,
  key ZI_PAYMENT_VCHR_HEAD.FiscalYear,
      ZI_PAYMENT_VCHR_HEAD.Ledger,
      ZI_PAYMENT_VCHR_HEAD.LedgerGLLineItem,
      ZI_PAYMENT_VCHR_HEAD.DocumentDate,
      ZI_PAYMENT_VCHR_HEAD.GLAccount,
      ZI_PAYMENT_VCHR_HEAD.GLAccountName,
      ZI_PAYMENT_VCHR_HEAD.Plant,
      ZI_PAYMENT_VCHR_HEAD.BankInternalID,
      ZI_PAYMENT_VCHR_HEAD.cobnknme,
      ZI_PAYMENT_VCHR_HEAD.TransactionCurrency,
      ZI_PAYMENT_VCHR_HEAD.AccountingDocumentType,
      ZI_PAYMENT_VCHR_HEAD.HouseBank,
      ZI_PAYMENT_VCHR_HEAD.combnknum,
      ZI_PAYMENT_VCHR_HEAD.Trasctype,
      ZI_PAYMENT_VCHR_HEAD.period,
      ZI_PAYMENT_VCHR_HEAD.AbsoluteExchangeRate,
      ZI_PAYMENT_VCHR_HEAD.CompanyCodeName,
      ZI_PAYMENT_VCHR_HEAD.Supplier,
      ZI_PAYMENT_VCHR_HEAD.SupplierName,
      ZI_PAYMENT_VCHR_HEAD.StreetName,
      ZI_PAYMENT_VCHR_HEAD.CityName,
      ZI_PAYMENT_VCHR_HEAD.PostalCode,
      ZI_PAYMENT_VCHR_HEAD.Region,
      ZI_PAYMENT_VCHR_HEAD.RegionCodeDesc,
      ZI_PAYMENT_VCHR_HEAD.TaxNumber3,
      ZI_PAYMENT_VCHR_HEAD.BankAccount,
      ZI_PAYMENT_VCHR_HEAD.BankName,
      ZI_PAYMENT_VCHR_HEAD.BPTaxNumber,
      ZI_PAYMENT_VCHR_HEAD.cretedby,
      ZI_PAYMENT_VCHR_HEAD.creatdte,
      ZI_PAYMENT_VCHR_HEAD.FiscalPeriod,
   //   ZI_PAYMENT_VCHR_HEAD.accountnumberbank,
      ZI_PAYMENT_VCHR_HEAD.fullnamebank,
      ZI_PAYMENT_VCHR_HEAD.BankAccountNumber,
      ZI_PAYMENT_VCHR_HEAD.priview,
      ZI_PAYMENT_VCHR_HEAD.zip,
      ZI_PAYMENT_VCHR_HEAD.pdf_url,
      ZI_PAYMENT_VCHR_HEAD.status,
      ZI_PAYMENT_VCHR_HEAD.message,
      /*Association*/
      _item
 
}
