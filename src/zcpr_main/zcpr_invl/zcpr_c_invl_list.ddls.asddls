@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for the Billing  List Application'
@Metadata.allowExtensions: true
@ObjectModel.query.implementedBy: 'ABAP:ZCPR_BILLING_READ'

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
      Oldpr,
      Newfr,
      Newpr,
      netpr,
      Waers,
//      @Aggregation.default: #SUM
      fkimg,
//      @Aggregation.default: #SUM
      rtqty,
//      @Aggregation.default: #SUM
      tlqty,
      meins,
//      @Aggregation.default: #SUM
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
      fkart ,
      status,
      exits,
      postingcriticality
}
