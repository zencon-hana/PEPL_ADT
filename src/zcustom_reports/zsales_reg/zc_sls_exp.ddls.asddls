@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@Endusertext: {
  Label: '###GENERATED Core Data Service Entity'
}
@Objectmodel: {
  Sapobjectnodetype.Name: 'ZSLS_EXP'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_SLS_EXP
  provider contract TRANSACTIONAL_QUERY
  as projection on ZR_SLS_EXP
  association [1..1] to ZR_SLS_EXP as _BaseEntity on $projection.BELNR = _BaseEntity.BELNR
{
  key Belnr,
  Portcd,
  Shippingbillno,
  Shippingbilldate,
  @Consumption: {
    Valuehelpdefinition: [ {
      Entity.Element: 'Currency', 
      Entity.Name: 'I_CurrencyStdVH', 
      Useforvalidation: true
    } ]
  }
  Currency,
  @Semantics: {
    Amount.Currencycode: 'Currency'
  }
  Fobvalueofgoods,
  Bankrealisatiocertificate,
  Billofladding,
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
