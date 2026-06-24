@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection View for Header'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZC_EXCEL_HEADER
  provider contract transactional_query
  as projection on ZI_EXCEL_HEADER

{
  key Id,
      @Consumption.valueHelpDefinition: [{
            entity: { name: 'ZProcessedType_VH', element: 'ProcessedType' }
        }]
      @ObjectModel.text.element: ['ProcessedTypet']
      @UI.textArrangement: #TEXT_ONLY
      ProcessedType,
      //@UI.hidden: true
      _ProcessedTypeVH.ProcessedTypet as ProcessedTypet,
      @EndUserText.label: 'Upload Excel'
      @Semantics.largeObject : {
      mimeType: 'Mimetype',
      fileName: 'Filename',
      contentDispositionPreference: #ATTACHMENT
      }
      
      
      ExcelUpload,
      
      HideFile,
      status,
      StatusText,
      StatusCriticality,
      @Semantics.mimeType: true
      Mimetype,
      Filename,
      LocalCreatedBy,
      LocalCreatedAt,
      LocalLastChangedBy,
      LocalLastChangedAt,
      LastChangedAt,
      /* Associations */
      _Items : redirected to composition child ZC_EXCEL_CHILD,
      _ProcessedTypeVH
}
