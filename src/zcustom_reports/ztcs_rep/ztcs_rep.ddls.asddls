@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'TCS Report'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZTCS_REP
  as select from    I_OperationalAcctgDocItem as _opp1
//    left outer join I_OperationalAcctgDocItem as _opp    on  _opp.AccountingDocument = _opp1.AccountingDocument
//                                                         and _opp.FiscalYear         = _opp1.FiscalYear
//                                                         and _opp.CompanyCode        = _opp1.CompanyCode
    left outer join I_Plant                   as _plant  on _plant.Plant = _opp1.Plant
    left outer join I_Customer                as _cust   on _cust.Customer = _opp1.Customer
    left outer join I_OperationalAcctgDocItem as _opp2   on  _opp2.AccountingDocument           = _opp1.AccountingDocument
                                                         and _opp2.FiscalYear                   = _opp1.FiscalYear
                                                         and _opp2.CompanyCode                  = _opp1.CompanyCode
                                                         and _opp2.TransactionTypeDetermination = 'WIT'
    left outer join I_Withholdingtaxitem      as _with   on  _with.WithholdingTaxCode     = _opp2.WithholdingTaxCode
                                                         and _with.AccountingDocument     = _opp2.AccountingDocument
//                                                         and _with.AccountingDocumentItem = _opp2.AccountingDocumentItem
    left outer join I_GLAccountText           as _gltext on _gltext.GLAccount = _opp1.GLAccount



{
  key _opp1.AccountingDocument                                   as VoucherNumber,
  key _opp1.AccountingDocumentItem,
  key _opp1.Customer                                             as PartyCode,
      _opp1.Plant                                                as AccSiteCode,
      _plant.PlantName                                          as AccSiteDesc,
      _cust.CustomerName                                        as PartyDesc,
      ' '                                                       as deducteeCat,
      ' '                                                       as PartyPAN,
      _with.WithholdingTaxCode                                  as TCSTaxCode,
      _with.WithholdingTaxPercent                               as TCSTaxPer,
      _opp1.AccountingDocumentType                               as VoucherType,
      _opp1.PostingDate                                          as VoucherDate,
      _opp1.GLAccount                                            as LedgerAccCode,
      _gltext.GLAccountName                                     as LedgerAccDesc,
      cast(_opp1.TaxAmount as abap.dec(13,2))                   as TransAmt,
      cast(_with.WhldgTaxBaseAmtInCoCodeCrcy as abap.dec(13,2)) as GrossAmt,
      cast(_with.WhldgTaxAmtInCoCodeCrcy as abap.dec(13,2))     as TCSAmt,
      _opp1.DocumentItemText                                     as Narration
}
where
  _opp1.AccountingDocumentItem = '001'
//  (
//       _opp.AccountingDocumentType  = 'DG'
//    or _opp.AccountingDocumentType  = 'DR'
//  )
//  and  _opp1.AccountingDocumentItem = '001'
