@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
@ObjectModel.sapObjectNodeType.name: 'ZCPR_ITEM_DB_01'
@EndUserText.label: '###GENERATED Core Data Service Entity'
define root view entity ZR_CPR_ITEM_DB_01
  as select from ZCPR_ITEM_DB_01
{
  key amdid as Amdid,
  key amdno as Amdno,
  id as ID,
  lifnr as Lifnr,
  bstnk as Bstnk,
  posex as Posex,
  kdmat as Kdmat,
  txz01 as Txz01,
  ablad as Ablad,
  pcond as Pcond,
  oldfr as Oldfr,
  @Semantics.amount.currencyCode: 'Waers'
  oldpr as Oldpr,
  newfr as Newfr,
  @Semantics.amount.currencyCode: 'Waers'
  newpr as Newpr,
  @Consumption.valueHelpDefinition: [ {
    entity.name: 'I_CurrencyStdVH', 
    entity.element: 'Currency', 
    useForValidation: true
  } ]
  waers as Waers,
  meins as Meins,
  etrac as Etrac,
  ntrac as Ntrac,
  newto as Newto,
  knumh as Knumh,
  nknumh as Nknumh,
  refno as Refno,
  ritem as Ritem,
  aubel as Aubel,
  aupos as Aupos,
  vkorg as Vkorg,
  vtweg as Vtweg,
  spart as Spart,
  kunnr as Kunnr,
  matnr as Matnr,
  werks as Werks,
  lgort as Lgort,
  vstel as Vstel,
  kmein as Kmein,
  kunwe as Kunwe,
  kpein as Kpein,
  kschl as Kschl,
  sdate as Sdate,
  auart as Auart,
  usnam as Usnam,
  cngdt as Cngdt,
  chusr as Chusr,
  mwskz as Mwskz,
  @Semantics.user.createdBy: true
  cpudt as Cpudt,
  @Semantics.systemDateTime.createdAt: true
  cputm as Cputm,
  @Semantics.user.lastChangedBy: true
  chuser as Chuser,
  @Semantics.systemDateTime.lastChangedAt: true
  cngtm as Cngtm,
  @Semantics.user.lastChangedBy: true
  last_changed_by as LastChangedBy,
  @Semantics.systemDateTime.lastChangedAt: true
  last_changed_at as LastChangedAt,
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  local_last_changed_at as LocalLastChangedAt,
  status as Status
}
