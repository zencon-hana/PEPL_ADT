@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view for Purchase Voucher head'
@Metadata: {
    allowExtensions: true,
    ignorePropagatedAnnotations: true
}
@ObjectModel.supportedCapabilities: [ #OUTPUT_FORM_DATA_PROVIDER ]
define root view entity ZC_PURCHASE_VCHER_HEAD
  as projection on ZI_PURCHASE_VCHR_HEAD
  association [0..*] to ZC_PURCHASE_VCHER_ITEM as _item on  $projection.AccountingDocument = _item.AccountingDocument
                                                        and $projection.CompanyCode        = _item.CompanyCode
                                                        and $projection.FiscalYear         = _item.FiscalYear
                                                        and $projection.Ledger             = _item.Ledger
                                                       

{
  key ZI_PURCHASE_VCHR_HEAD.AccountingDocument,
  key ZI_PURCHASE_VCHR_HEAD.CompanyCode,
  key ZI_PURCHASE_VCHR_HEAD.FiscalYear,
      ZI_PURCHASE_VCHR_HEAD.Ledger,
      ZI_PURCHASE_VCHR_HEAD.LedgerGLLineItem,
      ZI_PURCHASE_VCHR_HEAD.Plant,
      ZI_PURCHASE_VCHR_HEAD.InvoiceReference,
      ZI_PURCHASE_VCHR_HEAD.InvoiceReferenceFiscalYear,
      ZI_PURCHASE_VCHR_HEAD.Supplier,
      ZI_PURCHASE_VCHR_HEAD.SupplierName,
      ZI_PURCHASE_VCHR_HEAD.StreetName,
      ZI_PURCHASE_VCHR_HEAD.CityName,
      ZI_PURCHASE_VCHR_HEAD.Country,
      ZI_PURCHASE_VCHR_HEAD.PostalCode,
      ZI_PURCHASE_VCHR_HEAD.Region,
      ZI_PURCHASE_VCHR_HEAD.PhoneNumber1,
      ZI_PURCHASE_VCHR_HEAD.TaxNumber3,
      ZI_PURCHASE_VCHR_HEAD.Trnsactionsite,
      ZI_PURCHASE_VCHR_HEAD.ACCsite,
      ZI_PURCHASE_VCHR_HEAD.VocheNumber,
      ZI_PURCHASE_VCHR_HEAD.Vohcerdate,
      ZI_PURCHASE_VCHR_HEAD.Currency,
      ZI_PURCHASE_VCHR_HEAD.AbsoluteExchangeRate,
      ZI_PURCHASE_VCHR_HEAD.PONO,
      ZI_PURCHASE_VCHR_HEAD.Pdte,
      potype,
      SupInvRef,
      SupInvDate,
      RegionCodeDesc,
//      ZI_PURCHASE_VCHR_HEAD.Supinvno,
//      ZI_PURCHASE_VCHR_HEAD.Supinvdte,
      ZI_PURCHASE_VCHR_HEAD.duedte,
      ZI_PURCHASE_VCHR_HEAD.suppacccde,
      GLAccountName,
      ZI_PURCHASE_VCHR_HEAD.DocumentDate,
      ZI_PURCHASE_VCHR_HEAD.Headnarr,
      ZI_PURCHASE_VCHR_HEAD.cretedby,
      ZI_PURCHASE_VCHR_HEAD.creatdte,
      ZI_PURCHASE_VCHR_HEAD.Trasctype,
      ZI_PURCHASE_VCHR_HEAD.priview,
      ZI_PURCHASE_VCHR_HEAD.zip,
      ZI_PURCHASE_VCHR_HEAD.pdf_url,
      ZI_PURCHASE_VCHR_HEAD.status,
      ZI_PURCHASE_VCHR_HEAD.message,
      /*Association*/
      _item
}
