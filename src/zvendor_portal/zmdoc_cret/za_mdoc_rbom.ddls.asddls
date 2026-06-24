@EndUserText.label: 'Abstract Entity - VP - Recalculate BOM'
define abstract entity ZA_MDOC_RBOM
{
  sap_uuid              : sysuuid_x16;
  gate_no               : abap.char(10);
  mdn_no                : abap.char(10);
  gate_cret_at          : abp_creation_tstmpl;
  created_by            : abp_creation_user;
  display_by            : abp_creation_user;
  created_at            : abp_creation_tstmpl;
  vendor_no             : abap.char(10);
  bm_material           : abap.char(18);
  batch                 : charg_d;
  purord_no             : abap.char(10);
  purord_item           : abap.numc(5);
  comp_code             : abap.char(4);
  plant                 : abap.char(4);
  str_loc               : abap.char(4);
  sch_open_qty          : abap.dec(13,2);
  actual_qty            : abap.dec(13,2);
  quantity              : abap.dec(13,2);
  unit                  : abap.char(3);
  del_note_qty          : abap.dec(13,2);
  del_note_unit         : abap.char(3);
  dir_ind               : abap.char(1);
  mat_text              : abap.char(40);
  vend_inv_no           : abap.char(16);
  vend_inv_date         : abap.dats;
  vehicle_no            : abap.char(20);
  matdoc_no             : abap.char(10);
  matdoc_yr             : abap.char(4);
  cust_mat_code         : abap.char(35);
  vend_name             : abap.char(35);
  stat_ind              : abap.char(1);
  reason_code           : abap.char(4);
  matdoc_item           : abap.numc(4);
  category              : abap.char(4);
  conf_id               : abap.char(10);
  last_changed_by       : abp_lastchange_user;
  local_last_changed_at : abp_locinst_lastchange_tstmpl;
  last_changed_at       : abp_lastchange_tstmpl;
}
