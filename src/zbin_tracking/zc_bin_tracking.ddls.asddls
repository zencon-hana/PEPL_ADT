@Metadata.allowExtensions: true
@EndUserText.label: '###GENERATED Core Data Service Entity'
@AccessControl.authorizationCheck: #CHECK
define root view entity ZC_BIN_TRACKING
  provider contract transactional_query
  as projection on ZR_BIN_TRACKING
{
  key Matnr,
  key BMatnr,
  key Lgort,
      @Semantics.quantity.unitOfMeasure : 'BinQuantityUnit'
      BinQuantity,
      BinQuantityUnit,
      CreatedBy,
      CreatedAt,
      LastChangedBy,
      LastChangedAt,
      LocalLastChangedAt

}
