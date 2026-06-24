@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@Endusertext: {
  Label: '###GENERATED Core Data Service Entity'
}
@Objectmodel: {
  Sapobjectnodetype.Name: 'ZCPR_BADN'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_CPR_BADN
  provider contract TRANSACTIONAL_QUERY
  as projection on ZR_CPR_BADN
  association [1..1] to ZR_CPR_BADN as _BaseEntity on $projection.AMDNO = _BaseEntity.AMDNO and $projection.XBLNR = _BaseEntity.XBLNR
{
  key Amdno,
  key Xblnr,
  Lifnr,
  Ebeln,
  Ebelp,
  Kdmat,
  Txz01,
  Werks,
  Refno,
  Belnr,
  Budat,
  @Consumption: {
    Valuehelpdefinition: [ {
      Entity.Element: 'Currency', 
      Entity.Name: 'I_CurrencyStdVH', 
      Useforvalidation: true
    } ]
  }
  CukyField,
  @Semantics: {
    Amount.Currencycode: 'CukyField'
  }
  Oldpr,
  @Semantics: {
    Amount.Currencycode: 'CukyField'
  }
  Newpr,
  @Semantics: {
    Amount.Currencycode: 'CukyField'
  }
  Netpr,
  @Consumption: {
    Valuehelpdefinition: [ {
      Entity.Element: 'UnitOfMeasure', 
      Entity.Name: 'I_UnitOfMeasureStdVH', 
      Useforvalidation: true
    } ]
  }
  UnitField,
  @Semantics: {
    Quantity.Unitofmeasure: 'UnitField'
  }
  Menge,
  @Semantics: {
    Amount.Currencycode: 'CukyField'
  }
  Netwr,
  Mblnr,
  Grdat,
  Fkdat,
  Cgstn,
  Sgstn,
  @Semantics: {
    User.Createdby: true
  }
  Cpudt,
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
  Status,
  _BaseEntity
}
