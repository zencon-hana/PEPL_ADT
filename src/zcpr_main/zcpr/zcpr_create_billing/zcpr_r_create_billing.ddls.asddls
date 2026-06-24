@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view for the Create Billing App'
@Metadata.ignorePropagatedAnnotations: true
define root view entity zcpr_r_create_billing
  as select distinct from zcpr_i_create_billing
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
      get_numeric_value( acgst_p ) * get_numeric_value( netwr )                                                                                                                               as acgst,
      get_numeric_value( asgst_p ) * get_numeric_value( netwr )                                                                                                                               as asgst,
      get_numeric_value( aigst_p ) * get_numeric_value( netwr )                                                                                                                               as aigst,
      @Semantics.amount.currencyCode: 'Waers'
      cast( get_numeric_value( total ) + ( get_numeric_value( acgst_p ) * get_numeric_value( netwr ) + ( get_numeric_value( asgst_p ) * get_numeric_value( netwr ) ) ) as abap.curr( 13,2 ) ) as total,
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
      cancel,
      case when Vbeln is initial or cancel is not initial  then '2' else '3' end                                                                                                              as ccriticlty,
      cast(' ' as abap.char( 1 ) )                                                                                                                                                            as Status
}
