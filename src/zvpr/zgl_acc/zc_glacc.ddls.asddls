@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@Endusertext: {
  Label: '###GENERATED Core Data Service Entity'
}
@Objectmodel: {
  Sapobjectnodetype.Name: 'ZGLACC'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_GLACC
  provider contract TRANSACTIONAL_QUERY
  as projection on ZR_GLACC
  association [1..1] to ZR_GLACC as _BaseEntity on $projection.BKLAS = _BaseEntity.BKLAS
{
  key Bklas,
  Hkont,
  @Semantics: {
    User.Createdby: true
  }
  LocalCreatedBy,
  @Semantics: {
    Systemdatetime.Createdat: true
  }
  LocalCreatedAt,
  @Semantics: {
    User.Localinstancelastchangedby: true
  }
  LocalLastChangedBy,
  @Semantics: {
    Systemdatetime.Localinstancelastchangedat: true
  }
  LocalLastChangedAt,
  _BaseEntity
}
