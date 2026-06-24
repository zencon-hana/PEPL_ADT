@EndUserText.label: 'Projection View for Invoice Tracking'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Metadata.allowExtensions: true
define root view entity ZINVOICE_TRACKING_P
  provider contract transactional_query
  as projection on ZINVOICE_TRACKING_TP
  //  association [0..1] to I_BillingDocumentTP as _Header on $projection.Vbeln = _Header.BillingDocument
{
  key Dbkey,
      Tknum,
      Vbeln,
      Reference,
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
      @Semantics.user.createdBy: true
      CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      CreatedAt,
      @Semantics.user.lastChangedBy: true
      LastChangedBy,
      @Semantics.systemDateTime.lastChangedAt: true
      LastChangedAt,
      _BillingHeader.BillingDocumentType as BillingDocumentType,
      _BillingHeader.BillingDocumentDate as BillingDocumentDate,
      _BillingHeader.DocumentReferenceID as DocumentReferenceID,
      _BillingHeader.SoldToParty         as SoldToParty
      //      _Header
}
