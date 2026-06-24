@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@Endusertext: {
  Label: '###GENERATED Core Data Service Entity'
}
@Objectmodel: {
  Sapobjectnodetype.Name: 'ZSUBCON_LGORT'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_SUBCON_LGORT
  provider contract TRANSACTIONAL_QUERY
  as projection on ZR_SUBCON_LGORT
  association [1..1] to ZR_SUBCON_LGORT as _BaseEntity on $projection.WERKS = _BaseEntity.WERKS and $projection.LGORT = _BaseEntity.LGORT
{
  key Werks,
  key Lgort,
  @Semantics: {
    User.Createdby: true
  }
  Creteduser,
  @Semantics: {
    User.Lastchangedby: true
  }
  LastChangedBy,
  @Semantics: {
    Systemdatetime.Lastchangedat: true
  }
  LastChangedAt,
  @Semantics: {
    Systemdatetime.Localinstancelastchangedat: true
  }
  LocalLastChangedAt,
  _BaseEntity
}
