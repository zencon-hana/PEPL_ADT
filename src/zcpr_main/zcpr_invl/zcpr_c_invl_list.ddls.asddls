@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view for Billing List'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZCPR_C_INVL_LIST
  provider contract transactional_query
  as projection on ZCPR_R_INVL_LIST
{
  key Amdid,
  key vbeln,
      posnr,
      Amdno,
      fkdat,
      xblnr,
      Aubel,
      Aupos,
      Bstnk,
      posex,
      Kdmat,
      Txz01,
      Matnr,
      maktx,
      Ablad,
      Pcond,
      Oldfr,
      @Semantics.amount.currencyCode: 'waers'
      Oldpr,
      Newfr,
      @Semantics.amount.currencyCode: 'waers'
      Newpr,
      @Semantics.amount.currencyCode: 'waers'
      netpr,
      Waers,
      //      @Aggregation.default: #SUM
      fkimg,
      //      @Aggregation.default: #SUM
      rtqty,
      //      @Aggregation.default: #SUM
      @Semantics.quantity.unitOfMeasure: 'meins'
      tlqty,
      meins,
      //      @Aggregation.default: #SUM
      @Semantics.amount.currencyCode : 'waers'
      dmbtr,
      Kunwe,
      Kunnr,
      Lgort,
      Spart,
      Sdate,
      Werks,
      Vkorg,
      Vtweg,
      cgrno,
      cgrdt,
      //      @Aggregation.default: #SUM
      Acqty,
      //      @Aggregation.default: #SUM
      Rjqty,
      fkart,
      status,
      exits,
      postingcriticality
}
