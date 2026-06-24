@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@Endusertext: {
  Label: '###GENERATED Core Data Service Entity'
}
@Objectmodel: {
  Sapobjectnodetype.Name: 'ZTBBIN_MATDOC'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_TBBIN_MATDOC
  provider contract TRANSACTIONAL_QUERY
  as projection on ZR_TBBIN_MATDOC
  association [1..1] to ZR_TBBIN_MATDOC as _BaseEntity on $projection.BILLINGDOCUMENT = _BaseEntity.BILLINGDOCUMENT and $projection.BILLINGDOCUMENTITEM = _BaseEntity.BILLINGDOCUMENTITEM and $projection.MATERIALDOCUMENTYEAR = _BaseEntity.MATERIALDOCUMENTYEAR and $projection.MATERIALDOCUMENT = _BaseEntity.MATERIALDOCUMENT
{
  key Billingdocument,
  key Billingdocumentitem,
  key Materialdocumentyear,
  key Materialdocument,
  Referencmatdoc,
  Fgmaterial,
  Packmaterial,
  @Semantics: {
    Quantity.Unitofmeasure: 'Matdocquanunit'
  }
  Matdocquan,
  @Consumption: {
    Valuehelpdefinition: [ {
      Entity.Element: 'UnitOfMeasure', 
      Entity.Name: 'I_UnitOfMeasureStdVH', 
      Useforvalidation: true
    } ]
  }
  Matdocquanunit,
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
