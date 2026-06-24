@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view for BOM sync'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZC_BOM_SYNC
  provider contract transactional_query
  as projection on ZI_BOM_SYNC
{
  key Uuid,
  key Fgmat,
  key Plant,
  key Bomno,
  key Compo,
      Fmaktx,
      Cmaktx,
      Busage,
      Altbom,
      Itnode,
      Counter,
      Unit,
      Quantity,
      Itcat,
      Cunit,
      Cqty,
      Erdat,
      Action,
      Xicon,
      status,
      CreatedBy,
      CreatedAt,
      criticality,
      mstxt
}


