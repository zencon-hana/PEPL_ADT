@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View For Excel Configuration'
@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_EXCEL_CONFIG
  as select from zexcel_config
{
  key processed_type                 as ProcessedType,
      processed_typet                as ProcessedTypet,
      @Semantics.largeObject : {
      mimeType: 'Mimetype',
      fileName: 'Filename',
      // acceptableMimeTypes: [ 'application/vnd.ms excel','application/vnd.openxmlformats-officedocument.spreadsheetml.sheet'],
      contentDispositionPreference: #ATTACHMENT
      }
      default_template               as DefaultTemplate,
      processed_type_excel_structure as ProcessedTypeExcelStructure,
      processed_class                as ProcessedClass,
      @Semantics.mimeType: true
      mimetype                       as Mimetype,
      filename                       as Filename,
      retention_days            as retention_days,
      @Semantics.user.createdBy: true
      local_created_by               as LocalCreatedBy,
      @Semantics.systemDateTime.createdAt: true
      local_created_at               as LocalCreatedAt,
      @Semantics.user.localInstanceLastChangedBy: true
      local_last_changed_by          as LocalLastChangedBy,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed_at          as LocalLastChangedAt,
      @Semantics.systemDateTime.lastChangedAt: true
      last_changed_at                as LastChangedAt
}
