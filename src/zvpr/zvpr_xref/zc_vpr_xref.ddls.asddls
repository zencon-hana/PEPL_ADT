@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@Endusertext: {
  Label: '###GENERATED Core Data Service Entity'
}
@Objectmodel: {
  Sapobjectnodetype.Name: 'ZVPR_XREF'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_VPR_XREF
  provider contract TRANSACTIONAL_QUERY
  as projection on ZR_VPR_XREF
  association [1..1] to ZR_VPR_XREF as _BaseEntity on $projection.ZPRID = _BaseEntity.ZPRID and $projection.BELNR = _BaseEntity.BELNR and $projection.GJAHR = _BaseEntity.GJAHR and $projection.BUZEI = _BaseEntity.BUZEI and $projection.REFNO = _BaseEntity.REFNO and $projection.ZLINE = _BaseEntity.ZLINE
{
  key Zprid,
  key Belnr,
  key Gjahr,
  key Buzei,
  key Refno,
  key Zline,
  Ebeln,
  Ebelp,
  Lifnr,
  Xblnr,
  Bldat,
  Refdt,
  @Semantics: {
    Amount.Currencycode: 'Curr'
  }
  Oldpr,
  @Semantics: {
    Amount.Currencycode: 'Curr'
  }
  Newpr,
  @Semantics: {
    Amount.Currencycode: 'Curr'
  }
  Znetpr,
  @Semantics: {
    Quantity.Unitofmeasure: 'Quan'
  }
  Menge,
  @Semantics: {
    Amount.Currencycode: 'Curr'
  }
  Netwr,
  @Semantics: {
    Amount.Currencycode: 'Curr'
  }
  Wrbtr,
  @Semantics: {
    Amount.Currencycode: 'Curr'
  }
  Inamt,
  Zlast,
  @Semantics: {
    Quantity.Unitofmeasure: 'Quan'
  }
  Vmeng,
  @Semantics: {
    Amount.Currencycode: 'Curr'
  }
  Vrate,
  Supiv,
  Supyr,
  @Consumption: {
    Valuehelpdefinition: [ {
      Entity.Element: 'Currency', 
      Entity.Name: 'I_CurrencyStdVH', 
      Useforvalidation: true
    } ]
  }
  Curr,
  @Consumption: {
    Valuehelpdefinition: [ {
      Entity.Element: 'UnitOfMeasure', 
      Entity.Name: 'I_UnitOfMeasureStdVH', 
      Useforvalidation: true
    } ]
  }
  Quan,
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
