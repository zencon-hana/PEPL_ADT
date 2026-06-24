@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@Endusertext: {
  Label: '###GENERATED Core Data Service Entity'
}
@Objectmodel: {
  Sapobjectnodetype.Name: 'Z1TAX_CODE1'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_Z1TAX_CODE1
  provider contract TRANSACTIONAL_QUERY
  as projection on ZR_Z1TAX_CODE1
  association [1..1] to ZR_Z1TAX_CODE1 as _BaseEntity on $projection.TAXCODE = _BaseEntity.TAXCODE
{
  key TaxCode,
  Cgst,
  Sgst,
  Igst,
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
