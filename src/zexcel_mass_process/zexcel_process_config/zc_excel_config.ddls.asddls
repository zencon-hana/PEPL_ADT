@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption View For Excel Configuration'
@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZC_EXCEL_CONFIG provider contract transactional_query as projection on ZI_EXCEL_CONFIG
association [1..1] to ZI_EXCEL_CONFIG as _BaseEntity on $projection.ProcessedType = _BaseEntity.ProcessedType
{
    key ProcessedType,
    ProcessedTypet,
    @Semantics.largeObject : {
    mimeType: 'Mimetype',
    fileName: 'Filename',
      // acceptableMimeTypes: [ 'application/vnd.ms excel','application/vnd.openxmlformats-officedocument.spreadsheetml.sheet'],
      contentDispositionPreference: #ATTACHMENT
      }
    DefaultTemplate,
    ProcessedTypeExcelStructure,
    ProcessedClass,
    @UI.hidden: true
    @Semantics.mimeType: true
    Mimetype,
    @UI.hidden: true
    Filename,
    retention_days,
    @UI.hidden: true
    @Semantics: {    user.createdBy: true  }
    LocalCreatedBy,
    @UI.hidden: true
    @Semantics: {    systemDateTime.createdAt: true  }
    LocalCreatedAt,
    @UI.hidden: true
    @Semantics: {    user.localInstanceLastChangedBy: true  }
    LocalLastChangedBy,
    @UI.hidden: true
    @Semantics: {    systemDateTime.localInstanceLastChangedAt: true  }
    LocalLastChangedAt,
    @UI.hidden: true
    @Semantics: {    systemDateTime.lastChangedAt: true  }
    LastChangedAt,
    @UI.hidden: true
  _BaseEntity
}
