@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view for GR creation'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_MDOC_CRET
  as select from zdt_gr_cret
{

  key sap_uuid                                                                                as SapUuid,
  key gate_no                                                                                 as GateNo,
      mdn_no                                                                                  as MdnNo,
      gate_cret_at                                                                            as GateCretAt,
      created_by                                                                              as CreatedBy,
      $session.user                                                                           as DisplayBy,
      created_at                                                                              as CreatedAt,
      vendor_no                                                                               as VendorNo,
      material                                                                                as Material,
      mat_grp                                                                                 as MatGrp,
      item_cat                                                                                as ItemCat,
      hsn_code                                                                                as HsnCode,
      batch                                                                                   as Batch,
      purord_no                                                                               as PurordNo,
      purord_item                                                                             as PurordItem,
      comp_code                                                                               as CompCode,
      plant                                                                                   as Plant,
      str_loc                                                                                 as StrLoc,
      sch_open_qty                                                                            as SchOpenQty,
      actual_qty                                                                              as ActualQty,
      quantity                                                                                as Quantity,
      unit                                                                                    as Unit,
      qty_alt_unit                                                                            as QtyAltUnit,
      alt_unit                                                                                as AltUnit,
      factor                                                                                  as Factor,
      del_note_qty                                                                            as DelNoteQty,
      del_note_unit                                                                           as DelNoteUnit,
      net_amount                                                                              as NetAmount,
      qty_per                                                                                 as QtyPer,
      coalesce( cast( net_amount / qty_per as abap.dec(13,3)  ), cast( 0 as abap.dec(13,3) )) as PerPieceprice,
      cgst_amount                                                                             as CgstAmt,
      sgst_amount                                                                             as SgstAmt,
      igst_amount                                                                             as IgstAmt,
      total_amount                                                                            as TotalAmount,
      doc_curr                                                                                as DocCurr,
      dir_ind                                                                                 as DirInd,
      mat_text                                                                                as MatText,
      vend_inv_no                                                                             as VendInvNo,
      vend_inv_date                                                                           as VendInvDate,
      vehicle_no                                                                              as VehicleNo,
      matdoc_no                                                                               as MatdocNo,
      matdoc_yr                                                                               as MatdocYr,
      cust_mat_code                                                                           as CustMatCode,
      vend_name                                                                               as VendName,
      stat_ind                                                                                as StatInd,
      reason_code                                                                             as ReasonCode,
      matdoc_item                                                                             as MatdocItem,
      category                                                                                as Category,
      conf_id                                                                                 as ConfId,
      cast('' as abap.char(3) )                                                               as xicon,
      cast('' as abap.char(3) )                                                               as action,
      case when matdoc_no is initial then 'Ready to post'
           when matdoc_no is not initial then 'Goods receipt posted'
           else 'Ready to post'
           end                                                                                as message,

      case when matdoc_no is initial then 2
      when matdoc_no is not initial then 3
      else 2
      end                                                                                     as criticality

}
