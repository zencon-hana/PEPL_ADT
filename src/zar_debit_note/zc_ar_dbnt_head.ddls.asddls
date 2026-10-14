@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption View for AR Debit Note Head'
@Metadata : {
ignorePropagatedAnnotations: true,
allowExtensions: true
}
define root view entity ZC_AR_DBNT_HEAD 
provider contract transactional_query as projection on ZI_AR_DBNT_HEAD
association [1..*] to ZC_AR_DBNT_ITEM as _item on $projection.AccountingDocument = _item.AccountingDocument
                                              and $projection.CompanyCode = _item.CompanyCode
                                              and $projection.FiscalYear = _item.FiscalYear
                                              and $projection.Ledger             = _item.Ledger
association [1..*] to ZC_AR_DBNT_ITEM1 as _item1 on  $projection.AccountingDocument = _item1.AccountingDocument
                                                 and $projection.CompanyCode        = _item1.CompanyCode
                                                 and $projection.FiscalYear         = _item1.FiscalYear
                                                 and $projection.Ledger             = _item1.Ledger                                     
{
 key ZI_AR_DBNT_HEAD.AccountingDocument,
 key ZI_AR_DBNT_HEAD.CompanyCode,
 key ZI_AR_DBNT_HEAD.FiscalYear,
 ZI_AR_DBNT_HEAD.Ledger,
 ZI_AR_DBNT_HEAD.LedgerGLLineItem,
 CreationDate,
 DOCTYPE,
 ZI_AR_DBNT_HEAD.Plant,
 ZI_AR_DBNT_HEAD.IN_ElectronicDocInvcRefNmbr,
 ZI_AR_DBNT_HEAD.IN_ElectronicDocAcknNmbr,
 ZI_AR_DBNT_HEAD.IN_ElectronicDocAcknDate,
 ZI_AR_DBNT_HEAD.Customer,
 ZI_AR_DBNT_HEAD.CustomerName,
 ZI_AR_DBNT_HEAD.Region,
 ZI_AR_DBNT_HEAD.RegionCodeDesc,
 ZI_AR_DBNT_HEAD.CustGSTIN,
 ZI_AR_DBNT_HEAD.StreetName,
 ZI_AR_DBNT_HEAD.CityName,
 ZI_AR_DBNT_HEAD.Country,
 ZI_AR_DBNT_HEAD.PostalCode,
 ZI_AR_DBNT_HEAD.Trasctype,
 ZI_AR_DBNT_HEAD.currency,
 ZI_AR_DBNT_HEAD.vochrnu,
 ZI_AR_DBNT_HEAD.CompanyCodeName,
 ZI_AR_DBNT_HEAD.vochdte,
 ZI_AR_DBNT_HEAD.AbsoluteExchangeRate,
 ZI_AR_DBNT_HEAD.aginvno,
 ZI_AR_DBNT_HEAD.narration,
 ZI_AR_DBNT_HEAD.AckDate,
 ZI_AR_DBNT_HEAD.AckNo,
 ZI_AR_DBNT_HEAD.irn,
 SignedQrcode,
 DocumentReferenceID,
 ZI_AR_DBNT_HEAD.priview,
 ZI_AR_DBNT_HEAD.ZIP,
 ZI_AR_DBNT_HEAD.pdf_url,
 ZI_AR_DBNT_HEAD.status,
 ZI_AR_DBNT_HEAD.message,
  /*Association*/

    _item,

    _item1

   
  
}
