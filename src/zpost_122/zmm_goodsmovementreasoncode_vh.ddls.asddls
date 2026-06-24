@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Goods Movement Reason Code'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
@ObjectModel.resultSet.sizeCategory: #XS
define view entity ZMM_GoodsMovementReasonCode_VH
  as select from I_GoodsMovementReasonCode
{
  key GoodsMovementType,
      @ObjectModel.text.element: [ 'GoodsMovementReasonName' ]
  key GoodsMovementReasonCode,
      @Semantics.text: true
      _Text[ Language = 'E' ].GoodsMovementReasonName
}
where
  GoodsMovementType = '122'
