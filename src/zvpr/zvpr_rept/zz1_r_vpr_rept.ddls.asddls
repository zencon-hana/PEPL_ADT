@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Amendment Creation Status Report'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZZ1_R_VPR_REPT
  as select from    zvpr_item_new             as _item
    left outer join I_Supplier            as _lifnr on _lifnr.Supplier = _item.lifnr
    left outer join I_SchedgAgrmtItmApi01 as _sch   on  _sch.SchedulingAgreement     = _item.ebeln
                                                    and _sch.SchedulingAgreementItem = _item.ebelp
{
  key _item.zprid                                                     as zprid,
  key _item.ebeln                                                     as ebeln,
  key _item.ebelp                                                     as ebelp,
  key _item.newfr                                                     as newfr,
      _item.created_at                                                as amndt,
      _item.schdt                                                     as schdt,
      _item.oldfr                                                     as oldfr,
      _item.curr                                                      as waers,
      @Semantics.amount.currencyCode: 'waers'
      _item.oldpr                                                     as oldpr,
      @Semantics.amount.currencyCode: 'waers'
      _item.newpr                                                     as newpr,
      _item.lifnr                                                     as lifnr,
      _lifnr.SupplierFullName                                         as name1,
      _item.aprdt                                                     as aprdt,
      _sch.Material                                                   as matnr,
      _sch.PurchasingDocumentItemText                                 as maktx,
      case when _item.newcd is not initial  then  'YES' else 'NO' end as xupdt


}
where
  _item.del_flg != 'X'
