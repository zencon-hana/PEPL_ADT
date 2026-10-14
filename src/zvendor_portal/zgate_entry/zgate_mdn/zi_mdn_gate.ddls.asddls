@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - Gate MDN'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_MDN_GATE
  as select from zdt_mdn_gate
{
  key sap_uuid                    as SapUuid,
  key mdn_no                      as MdnNo,
      mdn_item                    as MdnItem,
      gate_no                     as GateNo,
      created_by                  as CreatedBy,
      $session.user               as DisplayBy,
      created_at                  as CreatedAt,
      gate_cat                    as GateCat,
      dir_ind                     as DirInd,
      stat_ind                    as StatInd,
      vend_inv_no                 as VendInvNo,
      vend_inv_dt                 as VendInvDt,
      vend_no                     as VendNo,
      vend_name                   as VendName,
      shp_vend_no                 as ShpVendNo,
      shp_vend_name               as ShpVendName,
      purord_no                   as PurordNo,
      purord_item                 as PurordItem,
      comp_code                   as CompCode,
      plant                       as Plant,
      str_loc                     as StrLoc,
      material                    as Material,
      mat_text                    as MatText,
      quantity                    as Quantity,
      unit                        as Unit,
      del_note_qty                as DelNoteQty,
      del_note_unit               as DelNoteUnit,
      sch_open_qty                as SchOpenQty,
      sch_oqty_unit               as SchOqtyUnit,
      net_amount                  as NetAmount,
      qty_per                     as QtyPer,
      coalesce( cast(net_amount  /  qty_per  as abap.dec(13,3) ),cast( 0 as abap.dec(13,3) )) as PerPieceRate,
      total_amount                as TotalAmount,
      cust_mat_code               as CustMatCode,
      mat_drw_no                  as MatDrwNo,
      matdoc_no                   as MatdocNo,
      matdoc_item                 as MatdocItem,
      matdoc_yr                   as MatdocYr,
      inv_recvd                   as InvRecvd,
      billdoc_no                  as BilldocNo,
      billdoc_item                as BilldocItem,
      cust_no                     as CustNo,
      cust_name                   as CustName,
      conf_id                     as ConfId,
      asn_no                      as AsnNo,
      vehicle_no                  as VehicleNo,
      ewb_no                      as EwbNo,
      mode_of_trns                as ModeOfTrns,
      cast( '' as abap.char( 3 )) as xicon,
      cast( '' as abap.char( 3 )) as action,
      case when gate_no is not initial then 'MDN - Gate Entry Created'
           else 'Ready to Create'
       end                        as Message,
      case when gate_no is not initial then 3
           else 2
       end                        as criticality
}
