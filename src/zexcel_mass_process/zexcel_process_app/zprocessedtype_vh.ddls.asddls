@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Value Help for Processed Type'
@ObjectModel.dataCategory: #TEXT
@Search.searchable: true

define view entity ZProcessedType_VH
  as select from zexcel_config
{
      @UI.lineItem: [{ position: 10 }]
      @ObjectModel.text.element: ['ProcessedTypet']
  key processed_type  as ProcessedType,

      @UI.lineItem: [{ position: 20 }]
      @Semantics.text: true
      @Search.defaultSearchElement: true
      @Search.fuzzinessThreshold: 0.8
      processed_typet as ProcessedTypet
}
