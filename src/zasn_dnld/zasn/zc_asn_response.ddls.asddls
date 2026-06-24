@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@EndUserText: {
  label: '###GENERATED Core Data Service Entity'
}
@ObjectModel: {
  sapObjectNodeType.name: 'ZASN_RESPONSE'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_ASN_RESPONSE
  provider contract transactional_query
  as projection on ZR_ASN_RESPONSE
  association [1..1] to ZR_ASN_RESPONSE as _BaseEntity on $projection.Vbeln = _BaseEntity.Vbeln and $projection.Asnno = _BaseEntity.Asnno
{
  key Vbeln,
  key Asnno,
  Ponum,
  Poitem,
  Menge,
  Digis,
  Error,
  Status,
  @Semantics: { user.createdBy: true }
  Creteduser,
  @Semantics: { user.lastChangedBy: true }
  LastChangedBy,
  @Semantics: { systemDateTime.lastChangedAt: true }
  LastChangedAt,
  @Semantics: { systemDateTime.localInstanceLastChangedAt: true }
  LocalLastChangedAt,
  _BaseEntity
}
