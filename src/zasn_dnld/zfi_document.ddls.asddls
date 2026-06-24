@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'FI DOCUMENT'
@Metadata.ignorePropagatedAnnotations: true
//@ObjectModel.usageType:{
//    serviceQuality: #X,
//    sizeCategory: #S,
//    dataClass: #MIXED
//}
define view entity ZFI_DOCUMENT as select from I_JournalEntry as A
inner join I_BillingDocumentBasic as B on A.DocumentReferenceID = B.DocumentReferenceID
{
    A.AccountingDocument as ACDOC,
    B.BillingDocument as BDOC,
    A.DocumentReferenceID as REFDOC
}
where A.AccountingDocumentType = 'RV'
