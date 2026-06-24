@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@EndUserText: {
  label: '###GENERATED Core Data Service Entity'
}
@ObjectModel: {
  sapObjectNodeType.name: 'ZCPR_ITEM_DB_01'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_CPR_ITEM_DB_01
  provider contract transactional_query
  as projection on ZR_CPR_ITEM_DB_01
  association [1..1] to ZR_CPR_ITEM_DB_01 as _BaseEntity on $projection.Amdid = _BaseEntity.Amdid and $projection.Amdno = _BaseEntity.Amdno
{
  key Amdid,
  key Amdno,
  ID,
  Lifnr,
  Bstnk,
  Posex,
  Kdmat,
  Txz01,
  Ablad,
  Pcond,
  Oldfr,
  @Semantics: {
    amount.currencyCode: 'Waers'
  }
  Oldpr,
  Newfr,
  @Semantics: {
    amount.currencyCode: 'Waers'
  }
  Newpr,
  @Consumption: {
    valueHelpDefinition: [ {
      entity.element: 'Currency', 
      entity.name: 'I_CurrencyStdVH', 
      useForValidation: true
    } ]
  }
  Waers,
  Meins,
  Etrac,
  Ntrac,
  Newto,
  Knumh,
  Nknumh,
  Refno,
  Ritem,
  Aubel,
  Aupos,
  Vkorg,
  Vtweg,
  Spart,
  Kunnr,
  Matnr,
  Werks,
  Lgort,
  Vstel,
  Kmein,
  Kunwe,
  Kpein,
  Kschl,
  Sdate,
  Auart,
  Usnam,
  Cngdt,
  Chusr,
  Mwskz,
  @Semantics: {
    user.createdBy: true
  }
  Cpudt,
  @Semantics: {
    systemDateTime.createdAt: true
  }
  Cputm,
//  @Semantics: {
//    User.Lastchangedby: true
//  }
  Chuser,
  @Semantics: {
    systemDateTime.lastChangedAt: true
  }
  Cngtm,
  @Semantics: {
    user.lastChangedBy: true
  }
  LastChangedBy,
//  @Semantics: {
//    systemDateTime.lastChangedAt: true
//  }
  LastChangedAt,
  @Semantics: {
    systemDateTime.localInstanceLastChangedAt: true
  }
  LocalLastChangedAt,
  Status,
  _BaseEntity
}
