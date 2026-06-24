@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@Endusertext: {
  Label: '###GENERATED Core Data Service Entity'
}
@Objectmodel: {
  Sapobjectnodetype.Name: 'ZTRIP_HDR'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_TRIP_HDR
  provider contract TRANSACTIONAL_QUERY
  as projection on ZR_TRIP_HDR
  association [1..1] to ZR_TRIP_HDR as _BaseEntity on $projection.DBKEY = _BaseEntity.DBKEY
{
  key Dbkey,
  Vbeln,
  Reference,
  Tknum,
  Acknumber,
  Vehno,
  Dname,
  Tnam,
  Kunnr,
  Cname,
  Unlod,
  Comp,
  Lrnum,
  Fileupload,
  CreatedAt,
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
  Deleted,
  _BaseEntity
}
