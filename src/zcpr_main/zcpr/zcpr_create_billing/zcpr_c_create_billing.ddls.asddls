@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumpton view for the create billing app'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity zcpr_c_create_billing
  provider contract transactional_query
  as projection on zcpr_r_create_billing
{
  key Amdid,
  key Amdno,
  key vgbel,
  key vgpos,
      Aubel,
      Aupos,
      xblnr,
      fkdat,
      Vbeln,
      Posnr,
      vgref,
      vgdat,
      Lifnr,
      Bstnk,
      Posex,
      Kdmat,
      Txz01,
      Matnr,
      maktx,
      Ablad,
      Oldfr,
      @Semantics.amount.currencyCode: 'waers'
      Oldpr,
      Newfr,
      tdate,
      @Semantics.amount.currencyCode: 'waers'
      Newpr,
      @Semantics.amount.currencyCode: 'waers'
      srate,
      Waers,
      rcgst,
      rsgst,
      rigst,
      BillingQuantityUnit,
      fkimg,
      Meins,
      @Semantics.amount.currencyCode: 'waers'
      netwr,
      acgst,
      asgst,
      aigst,
      @Semantics.amount.currencyCode: 'waers'
      total,
      Kunwe,
      bstdk,
      Kunnr,
      Lgort,
      Spart,
      Sdate,
      Werks,
      Vkorg,
      Vtweg,
      cgrno,
      cgrdt,
      acqty,
      rjqty,
      Mwskz,
      Status,
      ccriticlty
}
