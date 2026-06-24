@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Purchase Order Amendement'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
@ObjectModel.supportedCapabilities: [ #OUTPUT_FORM_DATA_PROVIDER ]
define root view entity zi_po_amedement
  as select from zvpr_item_new as _head

   left outer join zvpr_item_new as _item2 
   on _item2.ebeln = _head.ebeln 
   and _item2.zprid = _head.zprid
   and _item2.lifnr = _head.lifnr
   and _item2.ebelp < _head.ebelp
    left outer join I_Supplier as _lifnr
      on _lifnr.Supplier = _head.lifnr

{
  key _head.zprid                as zprid,
  key _head.lifnr                as lifnr,
  key _head.ebeln                as ebeln,
  key _head.ebelp                as ebelp,
   _head.kschl                as kschl,
   _head.newfr,

      _head.schdt                as schdt,
      _head.curr                 as waers,

      @Semantics.amount.currencyCode: 'waers'
      _head.oldpr                as oldpr,

      _head.oldfr                as oldfr,

      @Semantics.amount.currencyCode: 'waers'
      _head.newpr                as newpr,

      _lifnr.SupplierName        as name1,
      _lifnr.CityName            as city,
      _lifnr.PostalCode          as pincode,
      _lifnr.StreetName          as street,
      _lifnr.AddressID,

      _lifnr.Country             as cntry,
      _head.local_created_at     as erdat,
      _head.del_flg,

      cast( '' as abap.char(3) ) as priview,
      cast( '' as abap.char(3) ) as ZIP,

      abap.string' '             as pdf_url,
      abap.string' '             as status,
      abap.string' '             as message

}
where _head.del_flg != 'X'
and _item2.ebelp is null
