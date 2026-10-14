@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - Supp Pay - DB XML'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_XML_STAGE
  as select from zdt_xml_stage
{
  key export_uuid           as ExportUuid,
      filename          as Filename,
      @Semantics.mimeType: true
      mimetype          as MimeType,
      @Semantics.largeObject: {
        mimeType: 'MimeType',
        fileName: 'Filename',
        contentDispositionPreference: #ATTACHMENT
      }
      attachment        as Attachment,
      // Administrative & ETag Fields for RAP Concurrency
      @Semantics.user.createdBy: true
      created_by            as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      created_at            as CreatedAt,
      @Semantics.user.localInstanceLastChangedBy: true
      local_last_changed_by as LocalLastChangedBy,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed_at as LocalLastChangedAt,
      @Semantics.systemDateTime.lastChangedAt: true
      last_changed_at       as LastChangedAt
}
