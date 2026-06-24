@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@Endusertext: {
  Label: '###GENERATED Core Data Service Entity'
}
@Objectmodel: {
  Sapobjectnodetype.Name: 'ZMAT_TOLE'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_MAT_TOLE
  provider contract TRANSACTIONAL_QUERY
  as projection on ZR_MAT_TOLE
  association [1..1] to ZR_MAT_TOLE as _BaseEntity on $projection.MATNR = _BaseEntity.MATNR
{
  key Matnr,
  MengeKg,
  MengeNos,
  @Semantics: {
    User.Createdby: true
  }
  CreatedBy,
  @Semantics: {
    Systemdatetime.Createdat: true
  }
  CreatedAt,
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
