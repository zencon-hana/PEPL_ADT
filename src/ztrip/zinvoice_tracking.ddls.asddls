@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'TRACKING INVOICE'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZINVOICE_TRACKING
  as select from ztrip_hdr
{
  key dbkey           as Dbkey,
      tknum           as Tknum,
      vbeln           as Vbeln,
      reference       as Reference,
      acknumber       as Acknumber,
      vehno           as Vehno,
      dname           as Dname,
      tnam            as Tnam,
      kunnr           as Kunnr,
      cname           as Cname,
      unlod           as Unlod,
      comp            as Comp,
      lrnum           as Lrnum,
      fileupload      as Fileupload,
      created_by      as CreatedBy,
      created_at      as CreatedAt,
      last_changed_by as LastChangedBy,
      last_changed_at as LastChangedAt,
      deleted
}
