@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for VPR Item'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZZ1_R_VPR_ITEM_SIG
  as select from zvpr_item_new as VPR_Item
  association to parent zz1_R_vpr_item_singleton as _parent on _parent.singleton = $projection.singleton

{
  key cast( ' '  as abap.char(1) )   as singleton,
  key zprid                          as Zprid,
  key ebeln                          as Ebeln,
  key ebelp                          as Ebelp,
  key kschl                          as Kschl,
  key newfr                          as Newfr,
      oldfr                          as Oldfr,
      @Semantics.amount.currencyCode: 'Curr'
      oldpr                          as Oldpr,
      @Semantics.amount.currencyCode: 'Curr'
      newpr                          as Newpr,
      curr                           as Curr,
      sdate                          as Sdate,
      newto                          as Newto,
      aprcd                          as Aprcd,
      aprdt                          as Aprdt,
      schdt                          as Schdt,
      oldcd                          as Oldcd,
      newcd                          as Newcd,
      lifnr                          as Lifnr,
      plant                          as plant,
      del_flg                        as Del_flg,
      cast( ' ' as abap.char( 50 ) ) as message,
      @Semantics.user.createdBy: true
      local_created_by               as LocalCreatedBy,
      @Semantics.systemDateTime.createdAt: true
      local_created_at               as LocalCreatedAt,
      @Semantics.user.localInstanceLastChangedBy: true
      local_last_changed_by          as LocalLastChangedBy,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed_at          as LocalLastChangedAt,

            _parent

}
where
  del_flg != 'X'
