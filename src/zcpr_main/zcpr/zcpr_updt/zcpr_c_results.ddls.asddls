@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view for CPR Update'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
@ObjectModel.query.implementedBy: 'ABAP:ZCPR_READ_API'
define root view entity ZCPR_C_RESULTS
  provider contract transactional_query
  as projection on ZCPR_RESULTS
{
  key amdid,
  key amdno,
  key bstnk,
  key posex,
  key kdmat,
  key refno,
  key txz01,
      lifnr,
      ablad,
      pcond,
      oldfr,
      @Semantics.amount.currencyCode: 'waers'
      oldpr,
      newfr,
      @Semantics.amount.currencyCode: 'waers'
      newpr,
      waers,
      meins,
      etrac,
      ntrac,
      newto,
      knumh,
      //    refno,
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
