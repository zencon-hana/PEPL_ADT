@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'TRANSACTIONAL VIEW FOR TRACKING'
define root view entity ZINVOICE_TRACKING_TP
  as select from ZINVOICE_TRACKING
  association [0..1] to I_BillingDocumentTP as _BillingHeader on $projection.Vbeln = _BillingHeader.BillingDocument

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
      deleted,
      _BillingHeader
} where deleted != 'X'
