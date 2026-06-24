@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@Endusertext: {
  Label: '###GENERATED Core Data Service Entity'
}
@Objectmodel: {
  Sapobjectnodetype.Name: 'ZCSPLANT'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_CSPLANT
  provider contract TRANSACTIONAL_QUERY
  as projection on ZR_CSPLANT
  association [1..1] to ZR_CSPLANT as _BaseEntity on $projection.PLANT = _BaseEntity.PLANT and $projection.COSTCENTER = _BaseEntity.COSTCENTER
{
  key Plant,
  key Costcenter,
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
