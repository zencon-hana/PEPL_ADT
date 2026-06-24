@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Good Movement Type'
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
@ObjectModel.dataCategory: #VALUE_HELP
@ObjectModel.resultSet.sizeCategory: #XS
define view entity ZZ1_I_GoodsMovementTypeStdVH
  as select from I_GoodsMovementType
{
      @ObjectModel: {
                      text: {
                              element:['GoodsMovementTypeName']
                            }
                    }
      @Search: {
                 defaultSearchElement: true,
                 fuzzinessThreshold: 0.8,
                 ranking: #HIGH
               }
  key GoodsMovementType,
      @Semantics.text: true
      _Text[1:Language=$session.system_language].GoodsMovementTypeName
}
where
     GoodsMovementType = '941'
  or GoodsMovementType = '951'
  or GoodsMovementType = '952'
