@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@EndUserText: {
  label: '###GENERATED Core Data Service Entity'
}
@ObjectModel: {
  sapObjectNodeType.name: 'ZGRN_UPLD'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_GRN_UPLD
  provider contract transactional_query
  as projection on ZR_GRN_UPLD
  association [1..1] to ZR_GRN_UPLD as _BaseEntity on $projection.VBELN = _BaseEntity.VBELN and $projection.GRNNO = _BaseEntity.GRNNO
{
  key Vbeln,
  key Grnno,
  key matnr,
  Grndt,
  Mjahr,
  Grqty,
  Acqty,
  Rjqty,
  @Semantics: {
    user.createdBy: true
  }
  CreatedBy,
  @Semantics: {
    systemDateTime.createdAt: true
  }
  CreatedAt,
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
