@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view for Journal Voucher Head'
@Metadata: {
    allowExtensions: true,
    ignorePropagatedAnnotations: true
}
define root view entity ZC_JOURNAL_VOUCHER_HEAD
  provider contract transactional_query as projection on ZI_JOURNAL_VOUCHER
  association [0..*] to ZC_JOURNAL_VOUCHER_ITEM as _item on  $projection.AccountingDocument = _item.AccountingDocument
                                                       and $projection.CompanyCode        = _item.CompanyCode
                                                       and $projection.FiscalYear         = _item.FiscalYear
                                                       and $projection.Ledger              = _item.Ledger
{
    key CompanyCode,
    key FiscalYear,
    key AccountingDocument,
    Ledger,
    LedgerGLLineItem,
    DocumentDate,
    PostingDate,
    Plant,
    CompanyCodeName,
    ReferenceDocument,
    createdby,
    approveby,
    approvedt,
    createdt,
    DocumentReferenceID,
    AccountingDocumentHeaderText,
    NetDueDate,
    Trasctype,
    TransactionCurrency,
    
    priview,
    ZIP,
    pdf_url,
    status,
    message,
    
       
      /*Association*/
      _item
    
}
