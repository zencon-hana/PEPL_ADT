//@AbapCatalog.sqlViewName: 'ZCPR_RESULTS_V'
//@AbapCatalog.compiler.compareFilter: true
//@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'FInal entity for data display'
//@ObjectModel.query.implementedBy: 'ABAP:ZCPR_READ_API'
define root view entity ZCPR_I_RESULTS
  as select distinct from ZCPR_UPLD     as et1
    inner join  ZCPR_HeadItem as et2 on et1.bstnk = et2.purchaseorderbycustomer
                                          and et1.posex = et2.underlyingpurchaseorderitem
                                          and et1.kdmat = et2.materialbycustomer
{


  key et1.amdid,
  key et1.amdno,
  key et1.bstnk,
  key et1.posex,
  key et1.kdmat,
  key case when et1.refno is initial then et2.salesdocument        else et1.refno end as refno,
  key et2.salesdocumentitemtext as txz01,
      et1.status,
      et1.lifnr,

      et1.ablad,
      et1.pcond,
      et1.oldfr,
      @Semantics.amount.currencyCode: 'waers'
      et1.oldpr,
      et1.newfr,
      @Semantics.amount.currencyCode: 'waers'
      et1.newpr,
      et1.waers,
      case when et1.meins is initial then et2.OrderQuantityUnit else et1.meins end as meins,
      et1.etrac,
      et1.ntrac,
      et1.newto,
      et1.knumh,
//      case when et1.refno is initial then et2.salesdocument        else et1.refno end as refno,
      case when et1.ritem is initial then et2.salesdocumentitem    else et1.ritem end as ritem,
      et1.aubel,
      et1.aupos,
      case when et1.vkorg is initial then et2.salesorganization    else et1.vkorg end as vkorg,
      case when et1.vtweg is initial then et2.distributionchannel  else et1.vtweg end as vtweg,
      case when et1.spart is initial then et2.organizationdivision else et1.spart end as spart,
      case when et1.kunnr is initial then et2.SoldToParty          else et1.kunnr end as kunnr,
      case when et1.matnr = '000000000000000000' then et2.material             else et1.matnr end as matnr,
      case when et1.werks is initial then et2.plant else et1.werks end as werks,
      
      case when et1.lgort is initial then et2.storagelocation      else et1.lgort end as lgort,
      case when et1.vstel is initial then et2.ShippingPoint        else et1.vstel end as vstel,
      et1.kmein,
      case when et1.kunwe is initial then et2.ShipToParty          else et1.kunwe end as kunwe,
      et1.kpein,
      case when et1.vkorg is initial then 'ZR00'                   else et1.kschl end as kschl,
      et1.sdate,
      case when et1.auart is initial then et2.salesdocumenttype    else et1.auart end as auart,
      et1.usnam,
      et1.cngdt,
      et1.chusr,
      case when et1.mwskz is initial then '29' else et1.mwskz end as mwskz,
      et1.last_changed_by,
      et1.last_changed_at,
      et1.local_last_changed_at,
//      case when et1.status = 'X' or et1.status = '' then 2 else 2 end as postingcriticality
case when et1.status = 'X' then 3 else 2 end as postingcriticality

} 
