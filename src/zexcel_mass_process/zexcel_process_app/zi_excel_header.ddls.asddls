@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View For Excel Header'
@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_EXCEL_HEADER
  as select from zexcel_header
  composition [0..*] of ZI_EXCEL_CHILD    as _Items
  association [0..1] to ZProcessedType_VH as _ProcessedTypeVH on $projection.ProcessedType = _ProcessedTypeVH.ProcessedType
{
  key id                        as Id,
      processed_type            as ProcessedType,
      @Semantics.largeObject : {
      mimeType: 'Mimetype',
      fileName: 'Filename',
      contentDispositionPreference: #ATTACHMENT
      }
      excel_upload              as ExcelUpload,
      status,
      case when status = 'N' then 'New'
           when status = 'S' then 'Scheduled'
           when status = 'I' then 'In Process'
           else 'Completed' end as StatusText,
      case when status = 'N' then '1'
           when status = 'S' then '4'
           when status = 'I' then '2'
           else '3' end as StatusCriticality,
      cast( case when status <> 'N' then 'X' else ' ' end as abap_boolean ) as HideFile,
      @Semantics.mimeType: true
      mimetype                  as Mimetype,
      filename                  as Filename,
      @Semantics.user.createdBy: true
      local_created_by          as LocalCreatedBy,
      @Semantics.systemDateTime.createdAt: true
      local_created_at          as LocalCreatedAt,
      @Semantics.user.lastChangedBy: true
      local_last_changed_by     as LocalLastChangedBy,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed_at     as LocalLastChangedAt,
      @Semantics.systemDateTime.lastChangedAt: true
      last_changed_at           as LastChangedAt,
      _Items,
      _ProcessedTypeVH
}
