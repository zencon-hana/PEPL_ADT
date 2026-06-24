@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
@ObjectModel.sapObjectNodeType.name: 'ZBIN_TRACKING'
@EndUserText.label: '###GENERATED Core Data Service Entity'
define root view entity ZR_BIN_TRACKING
  as select from zbin_tracking

  association of one to one I_ProductText as _BinMaterial on  _BinMaterial.Product  = $projection.BMatnr
                                                          and _BinMaterial.Language = $session.system_language
{
  key matnr                 as Matnr,
  key b_matnr               as BMatnr,
  key lgort                 as Lgort,
      @Semantics.quantity.unitOfMeasure : 'BinQuantityUnit'
      fkimg                 as BinQuantity,
      vrkme                 as BinQuantityUnit,
      @Semantics.user.createdBy: true
      created_by            as CreatedBy,
      @Semantics.systemDateTime.createdAt: true
      created_at            as CreatedAt,
      @Semantics.user.lastChangedBy: true
      last_changed_by       as LastChangedBy,
      @Semantics.systemDateTime.lastChangedAt: true
      last_changed_at       as LastChangedAt,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed_at as LocalLastChangedAt,

      _BinMaterial

}
