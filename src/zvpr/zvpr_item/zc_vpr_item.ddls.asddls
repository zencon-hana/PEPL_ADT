@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@EndUserText: {
  label: '###GENERATED Core Data Service Entity'
}
@ObjectModel: {
  sapObjectNodeType.name: 'ZVPR_ITEM'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_VPR_ITEM
  provider contract transactional_query
  as projection on ZR_VPR_ITEM
  association [1..1] to ZR_VPR_ITEM as _BaseEntity on $projection.Zprid = _BaseEntity.Zprid and $projection.Ebeln = _BaseEntity.Ebeln and $projection.Ebelp = _BaseEntity.Ebelp and $projection.Kschl = _BaseEntity.Kschl and $projection.Newfr = _BaseEntity.Newfr
{
  key Zprid,
  key Ebeln,
  key Ebelp,
  key Kschl,
  key Newfr,
  Oldfr,
  @Semantics: {
    amount.currencyCode: 'Curr'
  }
  Oldpr,
  @Semantics: {
    amount.currencyCode: 'Curr'
  }
  Newpr,
  @Consumption: {
    valueHelpDefinition: [ {
      entity.element: 'Currency', 
      entity.name: 'I_CurrencyStdVH', 
      useForValidation: true
    } ]
  }
  Curr,
  Sdate,
  Newto,
  Aprcd,
  Aprdt,
  Schdt,
  Oldcd,
  Newcd,
  Lifnr,
  Plant,
  DelFlg,
  @Semantics: {
    user.createdBy: true
  }
  LocalCreatedBy,
  createdat,
  @Semantics: {
    systemDateTime.createdAt: true
  }
  LocalCreatedAt,
  @Semantics: {
    user.localInstanceLastChangedBy: true
  }
  LocalLastChangedBy,
  @Semantics: {
    systemDateTime.localInstanceLastChangedAt: true
  }
  LocalLastChangedAt,
  _BaseEntity
}
