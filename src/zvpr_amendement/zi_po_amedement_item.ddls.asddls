@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Purchase Order Amendement Item'
@Metadata: {
    allowExtensions: true,
    ignorePropagatedAnnotations: true
}
define root view entity ZI_PO_Amedement_ITEM
  as select from    I_SchedgAgrmtItmApi01 as _sch

    left outer join zvpr_item_new             as _item  on  _item.ebeln = _sch.SchedulingAgreement
                                                    and _item.ebelp = _sch.SchedulingAgreementItem

    left outer join I_KR_BusinessPlace    as _bupla on  _bupla.CompanyCode = _sch.CompanyCode
                                                    and _bupla.Branch      = _sch.CompanyCode

{
  key _item.zprid                     as zprid,
  key _item.lifnr                     as lifnr,
  key _sch.SchedulingAgreement        as ebeln,
  key _sch.SchedulingAgreementItem    as ebelp,
  key _item.kschl,
  key _item.newfr,

      _sch.Material                   as matnr,
      _sch.PurchasingDocumentItemText as maktx,
      _sch.OrderQuantityUnit          as meins,
      _sch.Plant                      as plant,

      _item.schdt                     as schdt,
      _item.curr                      as waers,

      @Semantics.amount.currencyCode: 'waers'
      _item.oldpr                     as oldpr,

      _item.oldfr                     as oldfr,

      @Semantics.amount.currencyCode: 'waers'
      _item.newpr                     as newpr,


      _item.local_created_at          as erdat,
      _item.del_flg,

      _bupla.CompanyName              as ucname,
      _bupla.AddressName              as uaddress,
      _bupla.PostalCode               as upostcode,
      _bupla.CityName                 as ucity,
      _bupla.StreetName               as ustreet
}
