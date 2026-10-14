@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - Gate MAN Item'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_MAN_GATE_ITEM
  as select from zdt_man_gate_i as _item

  association        to parent ZI_MAN_GATE       as __head on  $projection.HeadUuid = __head.SapUuid
                                                           and $projection.PurordNo = __head.PurordNo

{
  key _item.sap_uuid                                                                                      as SapUuid,
  key _item.purord_no                                                                                     as PurordNo,
  key _item.purord_item                                                                                   as PurordItem,
  key _item.head_uuid                                                                                     as HeadUuid,
      _item.vend_no                                                                                       as VendNo,
      _item.del_note_qty                                                                                  as DelNoteQty,
      _item.del_note_unit                                                                                 as DelNoteUnit,
      _item.sch_open_qty                                                                                  as SchOpenQty,
      _item.sch_oqty_unit                                                                                 as SchOqtyUnit,
      _item.net_amount                                                                                    as NetAmount,
      _item.qty_per                                                                                       as QtyPer,
      coalesce( cast(_item.net_amount  /  _item.qty_per  as abap.dec(13,3) ),cast( 0 as abap.dec(13,3) )) as PerPieceRate,
      _item.total_amount                                                                                  as TotalAmount,
      _item.material                                                                                      as Material,
      _item.mat_text                                                                                      as MatText,
      _item.comp_code                                                                                     as CompCode,
      _item.plant                                                                                         as Plant,
      _item.str_loc                                                                                       as StrLoc,
      _item.ven_name                                                                                      as VenName,
      _item.gate_cat                                                                                      as GateCat,
      _item.createdby                                                                                     as Createdby,
      _item.displayby                                                                                     as Displayby,
      _item.createdat                                                                                     as Createdat,
      _item.lastchangedat                                                                                 as Lastchangedat,
      _item.locallastchangedat                                                                            as Locallastchangedat,
      _item.lastchangedby                                                                                 as Lastchangedby,

      __head
}
