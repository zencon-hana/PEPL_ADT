@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - Gate MAN'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_MAN_GATE
  as select from zdt_man_gate_h as _head
  composition [1..*] of ZI_MAN_GATE_ITEM as _item
{
    key _head.sap_uuid  as SapUuid,
    key _head.purord_no as PurordNo,

    _head.ven_no        as VenNo,
    _head.ven_name      as VenName,
    _head.gate_no       as GateNo,
    _head.veninv_no     as VeninvNo,
    _head.veninv_dt     as VeninvDt,
    _head.dir_ind       as DirInd,
    _head.vehicle_no    as VehicleNo,
    _head.created_by    as CreatedBy,
    _head.display_by    as DisplayBy,
    _head.created_at    as CreatedAt,
    _head.last_changed_by       as LastChangedBy,
    _head.local_last_changed_at as LocalLastChangedAt,
    _head.last_changed_at       as LastChangedAt,
    
    cast('' as abap.char(3)) as xicon,
    cast('' as abap.char(3)) as action,

    case when _head.gate_no is not initial then 'Gate Entry - Manual Created'
         else 'Ready to Create'
    end as message,

    case when _head.gate_no is not initial then 3
         else 2
    end as criticality,

    _item
}
