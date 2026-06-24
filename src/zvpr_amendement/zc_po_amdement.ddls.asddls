@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view for Po Amdement'
@Metadata: {
    allowExtensions: true,
    ignorePropagatedAnnotations: true
}
@ObjectModel.supportedCapabilities: [ #OUTPUT_FORM_DATA_PROVIDER ]
define root view entity ZC_PO_AMDEMENT
  as projection on zi_po_amedement
  association [0..*] to ZC_PO_AMDEMENT_ITEM as _item on  $projection.ebeln = _item.ebeln
                                                     and $projection.zprid = _item.zprid
                                                     and $projection.lifnr = _item.lifnr
//                                                     and $projection.kschl = _item.kschl
//                                                     and $projection.newfr = _item.newfr


{
  key zprid,
  key lifnr,
  key ebeln,
  key ebelp,
      kschl,
      newfr,
      schdt,
      waers,
      name1,
      city,
      pincode,
      street,
      AddressID,
      cntry,
      erdat,
      del_flg,
      priview,
      ZIP,
      pdf_url,
      status,
      message,
      /*Association*/
      _item
      // Make association public
}
