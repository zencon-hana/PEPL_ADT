@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'DATA FOR FORM PRINTING'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZVPR_R_AMND
  as select from    zvpr_item_new             as _ITEM
    left outer join I_SchedgAgrmtItmApi01 as _sch   on  _sch.SchedulingAgreement     = _ITEM.ebeln
                                                    and _sch.SchedulingAgreementItem = _ITEM.ebelp
    left outer join I_Supplier            as _lifnr on _lifnr.Supplier = _ITEM.lifnr
    left outer join I_KR_BusinessPlace    as _bupla on  _bupla.CompanyCode = _sch.CompanyCode
                                                    and _bupla.Branch      = _sch.CompanyCode
{
  key _ITEM.zprid                     as zprid,
  key _ITEM.lifnr                     as lifnr,
  key _ITEM.ebeln                     as ebeln,
  key _ITEM.ebelp                     as ebelp,
      _ITEM.schdt                     as schdt,
      _sch.Material                   as matnr,
      _sch.PurchasingDocumentItemText as maktx,
      _sch.OrderQuantityUnit          as meins,
      _ITEM.curr                      as waers,
      @Semantics.amount.currencyCode: 'waers'
      _ITEM.oldpr                     as oldpr,
      _ITEM.oldfr                     as oldfr,
      @Semantics.amount.currencyCode: 'waers'
      _ITEM.newpr                     as newpr,
      _ITEM.newfr                     as newfr,
      _lifnr.SupplierName             as name1,
      _lifnr.CityName                 as city,
      _lifnr.PostalCode               as pincode,
      _lifnr.StreetName               as street,
      _lifnr.AddressID,
      _lifnr.Country                  as cntry,
      _bupla.CompanyName              as ucname,
      _bupla.AddressName              as uaddress,
      _bupla.PostalCode               as upostcode,
      _bupla.CityName                 as ucity,
      _bupla.StreetName               as ustreet,
      _ITEM.created_at                as erdat,
      _ITEM.del_flg

}
where
  _ITEM.del_flg != 'X'
