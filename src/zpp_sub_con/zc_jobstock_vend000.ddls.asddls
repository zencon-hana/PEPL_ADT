@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@EndUserText: {
  label: '###GENERATED Core Data Service Entity'
}
@ObjectModel: {
  sapObjectNodeType.name: 'ZJOBSTOCK_VEND000'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_JOBSTOCK_VEND000
  provider contract transactional_query
  as projection on ZR_JOBSTOCK_VEND000
  association [1..1] to ZR_JOBSTOCK_VEND000 as _BaseEntity on  $projection.Werks = _BaseEntity.Werks
                                                           and $projection.Matnr = _BaseEntity.Matnr
{
  key Werks,
  key Lifnr,
  key Matnr,
      Menge,
      Menge1,
      Lgort,
      @Semantics: {
        user.createdBy: true
      }
      Creteduser,
      @Semantics: {
        user.lastChangedBy: true
      }
      LastChangedBy,
      @Semantics: {
        systemDateTime.lastChangedAt: true
      }
      LastChangedAt,
      @Semantics: {
        systemDateTime.localInstanceLastChangedAt: true
      }
      LocalLastChangedAt,
      _BaseEntity
}
