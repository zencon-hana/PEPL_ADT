//@AbapCatalog.sqlViewName: 'ZCPR_RESULTS_V'
//@AbapCatalog.compiler.compareFilter: true
//@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'FInal entity for data display'
//@ObjectModel.query.implementedBy: 'ABAP:ZCPR_READ_API'
define root view entity ZCPR_RESULTS
  as select distinct from ZCPR_I_RESULTS

{
  key amdid,
  key amdno,
  key bstnk,
  key posex,
  key kdmat,
  key refno,
  key txz01,
      status,
      lifnr,

      ablad,
      pcond,
      oldfr,
      oldpr,
      newfr,
      newpr,
      waers,
      meins,
      etrac,
      ntrac,
      newto,
      knumh,
      //refno,
      ritem,
      aubel,
      aupos,
      vkorg,
      vtweg,
      spart,
      kunnr,
      matnr,
      werks,
      lgort,
      vstel,
      kmein,
      kunwe,
      kpein,
      kschl,
      sdate,
      auart,
      usnam,
      cngdt,
      chusr,
      mwskz,
      last_changed_by,
      last_changed_at,
      local_last_changed_at,
      postingcriticality



}
