@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view for AR Credit Note Head'
@Metadata: {
    allowExtensions: true,
    ignorePropagatedAnnotations: true
}
define root view entity ZC_AR_CRNT_HEAD
  provider contract transactional_query
  as projection on ZI_AR_CRNT_HEAD
  association [1..*] to ZC_AR_CRNT_ITEM as _item on  $projection.AccountingDocument = _item.AccountingDocument
                                                 and $projection.CompanyCode        = _item.CompanyCode
                                                 and $projection.FiscalYear         = _item.FiscalYear
                                                 and $projection.Ledger             = _item.Ledger
  association [1..*] to ZC_AR_CRNT_ITEM_1 as _item1 on  $projection.AccountingDocument = _item1.AccountingDocument
                                                 and $projection.CompanyCode        = _item1.CompanyCode
                                                 and $projection.FiscalYear         = _item1.FiscalYear
                                                 and $projection.Ledger             = _item1.Ledger                                               
{
  key ZI_AR_CRNT_HEAD.AccountingDocument,
  key ZI_AR_CRNT_HEAD.CompanyCode,
  key ZI_AR_CRNT_HEAD.FiscalYear,
      ZI_AR_CRNT_HEAD.Ledger,
      ZI_AR_CRNT_HEAD.LedgerGLLineItem,
      ZI_AR_CRNT_HEAD.Plant,
      CreationDate,
      doctype,
      ZI_AR_CRNT_HEAD.IN_ElectronicDocInvcRefNmbr,
      ZI_AR_CRNT_HEAD.IN_ElectronicDocAcknNmbr,
      ZI_AR_CRNT_HEAD.IN_ElectronicDocAcknDate,
      ZI_AR_CRNT_HEAD.Customer,
      ZI_AR_CRNT_HEAD.CustomerName,
      ZI_AR_CRNT_HEAD.Region,
      ZI_AR_CRNT_HEAD.RegionCodeDesc,
      ZI_AR_CRNT_HEAD.CustGSTIN,
      ZI_AR_CRNT_HEAD.StreetName,
      ZI_AR_CRNT_HEAD.CityName,
      ZI_AR_CRNT_HEAD.Country,
      ZI_AR_CRNT_HEAD.PostalCode,
      ZI_AR_CRNT_HEAD.Trasctype,
      ZI_AR_CRNT_HEAD.currency,
      ZI_AR_CRNT_HEAD.vochrnu,
      ZI_AR_CRNT_HEAD.CompanyCodeName,
      ZI_AR_CRNT_HEAD.vochdte,
      ZI_AR_CRNT_HEAD.AbsoluteExchangeRate,
      ZI_AR_CRNT_HEAD.aginvno,
      ZI_AR_CRNT_HEAD.narration,
      ZI_AR_CRNT_HEAD.AckDate,
      ZI_AR_CRNT_HEAD.AckNo,
      ZI_AR_CRNT_HEAD.irn,
      SignedQrcode,
      DocumentReferenceID,
      ZI_AR_CRNT_HEAD.priview,
      ZI_AR_CRNT_HEAD.ZIP,
      ZI_AR_CRNT_HEAD.pdf_url,
      ZI_AR_CRNT_HEAD.status,
      ZI_AR_CRNT_HEAD.message,
      /*Association*/
      _item,
      _item1

}
