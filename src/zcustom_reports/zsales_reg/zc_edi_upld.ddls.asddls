@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@Endusertext: {
  Label: '###GENERATED Core Data Service Entity'
}
@Objectmodel: {
  Sapobjectnodetype.Name: 'ZEDI_UPLD'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_EDI_UPLD
  provider contract TRANSACTIONAL_QUERY
  as projection on ZR_EDI_UPLD
  association [1..1] to ZR_EDI_UPLD as _BaseEntity on $projection.EDINO = _BaseEntity.EDINO
{
  key Edino,
  Odnno,
  @Semantics: {
    User.Createdby: true
  }
  Createdbyuser,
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
