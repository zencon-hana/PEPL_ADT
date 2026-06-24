@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@Endusertext: {
  Label: '###GENERATED Core Data Service Entity'
}
@Objectmodel: {
  Sapobjectnodetype.Name: 'ZGRN_UPLD'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_GRN_UPLD
  provider contract TRANSACTIONAL_QUERY
  as projection on ZR_GRN_UPLD
  association [1..1] to ZR_GRN_UPLD as _BaseEntity on $projection.VBELN = _BaseEntity.VBELN and $projection.GRNNO = _BaseEntity.GRNNO
{
  key Vbeln,
  key Grnno,
  Grndt,
  Mjahr,
  Grqty,
  Acqty,
  Rjqty,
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
