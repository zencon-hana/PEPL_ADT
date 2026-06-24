@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - Gate Entry CRUD'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_GATE_CRUD
  as select from zdt_gate_entry
{
  key sap_uuid              as SapUuid,
  key gate_no               as GateNo,
      gate_cat              as GateCat,
      dir_ind               as DirInd,
      stat_ind              as StatInd,
      mdn_no                as MdnNo,
      vend_inv_no           as VendInvNo,
      vend_inv_dt           as VendInvDt,
      vend_no               as VendNo,
      vend_name             as VendName,
      purord_no             as PurordNo,
      purord_item           as PurordItem,
      comp_code             as CompCode,
      plant                 as Plant,
      str_loc               as StrLoc,
      material              as Material,
      mat_text              as MatText,
      quantity              as Quantity,
      unit                  as Unit,
      del_note_qty          as DelNoteQty,
      del_note_unit         as DelNoteUnit,
      cust_mat_code         as CustMatCode,
      mat_drw_no            as MatDrwNo,
      matdoc_no             as MatdocNo,
      matdoc_item           as MatdocItem,
      matdoc_yr             as MatdocYr,
      inv_recvd             as InvRecvd,
      billdoc_no            as BilldocNo,
      billdoc_item          as BilldocItem,
      cust_no               as CustNo,
      cust_name             as CustName,
      conf_id               as ConfId,
      asn_no                as AsnNo,
      vehicle_no            as VehicleNo,
      reason_code           as ReasonCode,
      ewb_no                as EwbNo,
      mode_of_trns          as ModeOfTrns,
      @Semantics: { user: { createdBy: true } }
      created_by            as CreatedBy,
      @Semantics: { systemDateTime: { createdAt: true } }
      created_at            as CreatedAt,
      @Semantics: { user: { lastChangedBy: true } }
      last_changed_by       as LastChangedBy,
      @Semantics: { systemDateTime: { localInstanceLastChangedAt: true } }
      local_last_changed_at as LocalLastChangedAt,
      @Semantics: { systemDateTime: { lastChangedAt: true } }
      last_changed_at       as LastChangedAt
}
