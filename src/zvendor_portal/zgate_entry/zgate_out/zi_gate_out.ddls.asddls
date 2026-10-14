@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - GE - Outward'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_GATE_OUT
  as select from zdt_out_gate
{
  key sap_uuid      as SapUuid,
  key billdoc_no    as BilldocNo,
  key billdoc_item  as BilldocItem,
      gate_no       as GateNo,
      created_by    as CreatedBy,
      display_by    as DisplayBy,
      created_at    as CreatedAt,
      gate_cat      as GateCat,
      dir_ind       as DirInd,
      stat_ind      as StatInd,
      bill_inv_no   as BillInvNo,
      bill_dt       as BillDt,
      cust_no       as CustNo,
      cust_name     as CustName,
      shp_cust_no   as ShpCustNo,
      shp_cust_name as ShpCustName,
      comp_code     as CompCode,
      plant         as Plant,
      str_loc       as StrLoc,
      material      as Material,
      mat_text      as MatText,
      quantity      as Quantity,
      unit          as Unit,
      net_amount    as NetAmount,
      tax_amount    as TaxAmount,
      total_amount  as TotalAmount,
      cust_mat_code as CustMatCode,
      matdoc_no     as MatdocNo,
      matdoc_item   as MatdocItem,
      matdoc_yr     as MatdocYr,
      inv_recvd     as InvRecvd,
      asn_no        as AsnNo,
      vehicle_no    as VehicleNo,
      cast('' as abap.char(3) ) as Xicon,
      cast('' as abap.char(3) ) as Action,
      case when gate_no is initial then 'Ready to Post'
           when gate_no is not initial then 'Gate Entry Posted'
           else 'Ready to Post'
      end as Message,
      case when gate_no is initial then 2
           when gate_no is not initial then 3
           else 2
      end as Criticality
}
