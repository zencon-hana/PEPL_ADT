@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view for Recipt Voucher Head'
@Metadata: {
    allowExtensions: true,
    ignorePropagatedAnnotations: true
}
@ObjectModel.supportedCapabilities: [ #OUTPUT_FORM_DATA_PROVIDER ]
define root view entity ZC_RECIPT_VOUCHER_HEAD
  as projection on ZI_RECIPT_VOUCHER_HEAD
  association [0..*] to ZC_RECIPT_VOUCHER_ITEM as _item on  $projection.AccountingDocument = _item.ClearingJournalEntry
                                                        and $projection.CompanyCode        = _item.CompanyCode
                                                        and $projection.FiscalYear         = _item.FiscalYear
                                                       // and $projection.Ledger             = _item.Ledger
{
  key ZI_RECIPT_VOUCHER_HEAD.AccountingDocument,
  key ZI_RECIPT_VOUCHER_HEAD.CompanyCode,
  key ZI_RECIPT_VOUCHER_HEAD.FiscalYear,
    ZI_RECIPT_VOUCHER_HEAD.Ledger,
      ZI_RECIPT_VOUCHER_HEAD.LedgerGLLineItem,
      ZI_RECIPT_VOUCHER_HEAD.AccountingDocumentItem,
      ZI_RECIPT_VOUCHER_HEAD.HouseBank,
      ZI_RECIPT_VOUCHER_HEAD.BankAccount,
      ZI_RECIPT_VOUCHER_HEAD.BankName,
      ZI_RECIPT_VOUCHER_HEAD.Plant,
      
      ZI_RECIPT_VOUCHER_HEAD.instru,
      instdte,
      ZI_RECIPT_VOUCHER_HEAD.InvoiceReference,
      ZI_RECIPT_VOUCHER_HEAD.InvoiceReferenceFiscalYear,
      ZI_RECIPT_VOUCHER_HEAD.Customer,
      ZI_RECIPT_VOUCHER_HEAD.CustomerName,
      ZI_RECIPT_VOUCHER_HEAD.StreetName,
      ZI_RECIPT_VOUCHER_HEAD.CityName,
      ZI_RECIPT_VOUCHER_HEAD.Country,
      ZI_RECIPT_VOUCHER_HEAD.PostalCode,
      ZI_RECIPT_VOUCHER_HEAD.Region,
      ZI_RECIPT_VOUCHER_HEAD.RegionCodeDesc,
      ZI_RECIPT_VOUCHER_HEAD.TelephoneNumber1,
      ZI_RECIPT_VOUCHER_HEAD.TaxNumber3,
      ZI_RECIPT_VOUCHER_HEAD.Trnsactionsite,
      ZI_RECIPT_VOUCHER_HEAD.ACCsite,
      ZI_RECIPT_VOUCHER_HEAD.VocheNumber,
      ZI_RECIPT_VOUCHER_HEAD.Vohcerdate,
      ZI_RECIPT_VOUCHER_HEAD.Currency,
      ZI_RECIPT_VOUCHER_HEAD.AbsoluteExchangeRate,
      ZI_RECIPT_VOUCHER_HEAD.PONO,
      ZI_RECIPT_VOUCHER_HEAD.Pdte,
      ZI_RECIPT_VOUCHER_HEAD.potype,
      ZI_RECIPT_VOUCHER_HEAD.SupInvRef,
      ZI_RECIPT_VOUCHER_HEAD.SupInvDate,
      ZI_RECIPT_VOUCHER_HEAD.duedte,
      ZI_RECIPT_VOUCHER_HEAD.cusacccde,
      ZI_RECIPT_VOUCHER_HEAD.cusaccdes,
      ZI_RECIPT_VOUCHER_HEAD.legacccde,
      ZI_RECIPT_VOUCHER_HEAD.legaccdes,
      ZI_RECIPT_VOUCHER_HEAD.Headnarr,
      ZI_RECIPT_VOUCHER_HEAD.cretedby,
      ZI_RECIPT_VOUCHER_HEAD.creatdte,
      ZI_RECIPT_VOUCHER_HEAD.Trasctype,
      ZI_RECIPT_VOUCHER_HEAD.priview,
      ZI_RECIPT_VOUCHER_HEAD.zip,
      ZI_RECIPT_VOUCHER_HEAD.pdf_url,
      ZI_RECIPT_VOUCHER_HEAD.status,
      ZI_RECIPT_VOUCHER_HEAD.message,
      /*Association*/
      _item



}
