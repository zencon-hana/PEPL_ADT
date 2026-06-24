@EndUserText.label: 'Projection View for Invoice Tracking'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Metadata.allowExtensions: true
define root view entity ZBILLINGDOCUMENT_TRIP_P
  provider contract transactional_query
  as projection on ZBillingDocument_TRIP_TP

{
  key BillingDocument,
      BillingDocumentType,
      BillingDocumentDate,
      DocumentReferenceID,
      SoldToParty,
      SoldToPartyName,
      DeliveryDocument,
      Tknum,
      Acknumber,
      Vehno,
      Dname,
      Tnam,
      Kunnr,
      Cname,
      Unlod,
      Comp,
      Lrnum,
      Fileupload,
      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LastChangedAt,
      Dbkey
//      Criticality
}
where
     BillingDocumentType = 'F2'
  or BillingDocumentType = 'F8'
  or BillingDocumentType = 'JSN'
