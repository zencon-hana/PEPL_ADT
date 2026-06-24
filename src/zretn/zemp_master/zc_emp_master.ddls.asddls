@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@Endusertext: {
  Label: '###GENERATED Core Data Service Entity'
}
@Objectmodel: {
  Sapobjectnodetype.Name: 'ZEMP_MASTER'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_EMP_MASTER
  provider contract TRANSACTIONAL_QUERY
  as projection on ZR_EMP_MASTER
  association [1..1] to ZR_EMP_MASTER as _BaseEntity on $projection.EMPID = _BaseEntity.EMPID
{
  key Empid,
  Empnm,
  @Consumption: {
    Valuehelpdefinition: [ {
      Entity.Element: 'Currency', 
      Entity.Name: 'I_CurrencyStdVH', 
      Useforvalidation: true
    } ]
  }
  Waers,
  @Semantics: {
    Amount.Currencycode: 'Waers'
  }
  Vlimit,
  Deptid,
  Werks,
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
