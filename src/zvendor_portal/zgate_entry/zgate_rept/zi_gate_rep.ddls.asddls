@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view for Gate Entry Report'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_GATE_REP
  as select from zdt_gate_entry
  association [1..1] to ZI_PDET_ITEM             as _item on  _item.ebeln = $projection.PurordNo
                                                          and _item.ebelp = $projection.PurordItem
  association [0..1] to I_MaterialDocumentItem_2 as _grn  on  _grn.MaterialDocument     = $projection.MatdocNo
                                                          and _grn.MaterialDocumentItem = $projection.MatdocItem
                                                          and _grn.MaterialDocumentYear = $projection.MatdocYr


{
  key sap_uuid                                                                                            as SapUuid,
  key gate_no                                                                                             as GateNo,
      gate_cat                                                                                            as GateCat,
      dir_ind                                                                                             as DirInd,
      stat_ind                                                                                            as StatInd,
      mdn_no                                                                                              as MdnNo,
      vend_inv_no                                                                                         as VendInvNo,
      vend_inv_dt                                                                                         as VendInvDt,
      vend_no                                                                                             as VendNo,
      vend_name                                                                                           as VendName,
      purord_no                                                                                           as PurordNo,
      purord_item                                                                                         as PurordItem,
      comp_code                                                                                           as CompCode,
      plant                                                                                               as Plant,
      str_loc                                                                                             as StrLoc,
      material                                                                                            as Material,
      mat_text                                                                                            as MatText,
      quantity                                                                                            as Quantity,
      unit                                                                                                as Unit,
      del_note_qty                                                                                        as DelNoteQty,
      del_note_unit                                                                                       as DelNoteUnit,
      _item.netpr                                                                                         as NetAmt,
      _item.peins                                                                                         as NetQty,
      case
        when _grn.MaterialDocument is not initial
             and _grn.QuantityInEntryUnit is not initial
             and _grn.QuantityInEntryUnit <> 0
        then
          cast(
            cast(
              _grn.TotalGoodsMvtAmtInCCCrcy
              as abap.dec(23,2)
            )
            / _grn.QuantityInEntryUnit
            as abap.dec(13,3)
          )

        when _item.peins is not initial
             and _item.peins <> 0
        then
          cast(
            _item.netpr / _item.peins
            as abap.dec(13,3)
          )

        else
          cast(
            0 as abap.dec(13,3)
          )
      end                                                                                                 as PerPieceprice,
      //      case
      //      when _item.peins is not initial
      //          and _item.peins <> 0
      //      then cast(
      //            _item.netpr / _item.peins
      //            as abap.dec(13,3)
      //          )
      //      else cast(
      //            0 as abap.dec(13,3)
      //          )
      //      end                                                                                                 as PerPieceprice,
      cust_mat_code                                                                                       as CustMatCode,
      matdoc_no                                                                                           as MatdocNo,
      matdoc_item                                                                                         as MatdocItem,
      matdoc_yr                                                                                           as MatdocYr,
      inv_recvd                                                                                           as InvRecvd,
      billdoc_no                                                                                          as BilldocNo,
      billdoc_item                                                                                        as BilldocItem,
      cust_no                                                                                             as CustNo,
      cust_name                                                                                           as CustName,
      conf_id                                                                                             as ConfId,
      asn_no                                                                                              as AsnNo,
      vehicle_no                                                                                          as VehicleNo,
      reason_code                                                                                         as ReasonCode,

      ewb_no                                                                                              as EwbNo,
      mode_of_trns                                                                                        as ModeOfTrns,
      $session.user                                                                                       as DisplayBy,
      created_by                                                                                          as CreatedBy,
      tstmp_to_dats( created_at, abap_system_timezone($session.client, 'FAIL'), $session.client, 'NULL' ) as CreatedDate,
      created_at                                                                                          as CreatedAt,
      last_changed_by                                                                                     as LastChangedBy,
      local_last_changed_at                                                                               as LocalLastChangedAt,
      last_changed_at                                                                                     as LastChangedAt,
      cast( '' as abap.char( 3 )  )                                                                       as xicon,
      case when gate_no is not initial and
                matdoc_no is not initial and
                stat_ind = '' then 'All Documents are Posted'
           when gate_no is not initial and
                stat_ind = 'X' then 'Gate Entry is Cancelled'
           when gate_no is not initial and
                matdoc_no is initial and
                dir_ind = '1' and
                stat_ind = '' then 'Gate Entry Posted - GR not Posted'
           when gate_no is not initial and
                matdoc_no is initial and
                dir_ind = '2' and
                stat_ind = '' then 'All Documents are Posted'
           else ''
        end                                                                                               as Message,
      case when gate_no is not initial and
                matdoc_no is not initial and
                stat_ind = '' then 3
           when gate_no is not initial and
                stat_ind = 'X' then 1
           when gate_no is not initial and
                matdoc_no is initial and
                dir_ind = '1' and
                stat_ind = '' then 1
           when gate_no is not initial and
                matdoc_no is initial and
                dir_ind = '2' and
                stat_ind = '' then 3
           else 2
       end                                                                                                as Criticality,

      /* Association */
      _item


}
