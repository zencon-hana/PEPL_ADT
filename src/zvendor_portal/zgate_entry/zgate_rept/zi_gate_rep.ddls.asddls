@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view for Gate Entry Report'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_GATE_REP
  as select from zdt_gate_entry

{
  key sap_uuid                      as SapUuid,
  key gate_no                       as GateNo,
      gate_cat                      as GateCat,
      dir_ind                       as DirInd,
      stat_ind                      as StatInd,
      mdn_no                        as MdnNo,
      vend_inv_no                   as VendInvNo,
      vend_inv_dt                   as VendInvDt,
      vend_no                       as VendNo,
      vend_name                     as VendName,
      purord_no                     as PurordNo,
      purord_item                   as PurordItem,
      comp_code                     as CompCode,
      plant                         as Plant,
      str_loc                       as StrLoc,
      material                      as Material,
      mat_text                      as MatText,
      quantity                      as Quantity,
      unit                          as Unit,
      del_note_qty                  as DelNoteQty,
      del_note_unit                 as DelNoteUnit,
      cust_mat_code                 as CustMatCode,
      matdoc_no                     as MatdocNo,
      matdoc_item                   as MatdocItem,
      matdoc_yr                     as MatdocYr,
      inv_recvd                     as InvRecvd,
      billdoc_no                    as BilldocNo,
      billdoc_item                  as BilldocItem,
      cust_no                       as CustNo,
      cust_name                     as CustName,
      conf_id                       as ConfId,
      asn_no                        as AsnNo,
      vehicle_no                    as VehicleNo,
      reason_code                   as ReasonCode,
      ewb_no                        as EwbNo,
      mode_of_trns                  as ModeOfTrns,
      $session.user                 as DisplayBy,
      created_by                    as CreatedBy,
      tstmp_to_dats( created_at, abap_system_timezone($session.client, 'FAIL'), $session.client, 'NULL' ) as CreatedDate, 
      created_at                    as CreatedAt,
      last_changed_by               as LastChangedBy,
      local_last_changed_at         as LocalLastChangedAt,
      last_changed_at               as LastChangedAt,
      cast( '' as abap.char( 3 )  ) as xicon,
      case when gate_no is not initial and
                matdoc_no is not initial and
                stat_ind = '' then 'All Documents are Posted'
           when gate_no is not initial and
                stat_ind = 'X' then 'Gate Entry is Cancelled'
           when gate_no is not initial and
                matdoc_no is initial and
                stat_ind = '' then 'Gate Entry Posted - GR not Posted'
           else ''
        end                         as Message,
      case when gate_no is not initial and
                matdoc_no is not initial and
                stat_ind = '' then 3
           when gate_no is not initial and
                stat_ind = 'X' then 1
           when gate_no is not initial and
                matdoc_no is initial and
                stat_ind = '' then 1
           else 2
       end                          as Criticality


}
