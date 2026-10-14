@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view for Purchase Order sync'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZC_PURC_SYNC
  provider contract transactional_query
  as projection on ZI_PURC_SYNC
{
  key ebeln,
  key ebelp,
  //key sap_uuid ,
      bukrs,
      ernam,
      erdat,
      lgort,
      werks,
      txz01,
      meins,
      ematn,
      matnr,
      bsart,
      lifnr,
      lifnr_n,
      emlif,
      xicon,
      status,
      criticality,
      message,
      action,
      /* Associations */
      _Bill,
      _Item,
      _tabl
      //_association_name // Make association public
}
