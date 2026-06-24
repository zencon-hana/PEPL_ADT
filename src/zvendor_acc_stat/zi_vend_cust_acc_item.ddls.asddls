@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for Vend Cust Acc stat Item'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_VEND_CUST_ACC_ITEM as select from I_AccountingDocumentJournal( P_Language: $session.system_language ) as _head
left outer join I_JournalEntry                                                        as _jhead  on  _head.AccountingDocument = _jhead.AccountingDocument
                                                                                                     and _head.CompanyCode        = _jhead.CompanyCode
                                                                                                     and _head.FiscalYear         = _jhead.FiscalYear
{
   key _head.Supplier,
   key _head.CompanyCode,
   key _head.FiscalYear,
   key _head.Ledger,
   key _head.LedgerGLLineItem,
       _head.DocumentReferenceID as refnumber,
       _head.DocumentDate,
       _head.AccountingDocumentType,
       _jhead.AccountingDocumentHeaderText,
       _jhead.NetAmountIsPosted
}
