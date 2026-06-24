@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - GE - F4'
@Metadata: {    allowExtensions: true,  ignorePropagatedAnnotations: true   }
/*+[hideWarning] { "IDS" : [ "KEY_CHECK" ]  } */
define view entity ZI_GATE_F4
  as select distinct from zdt_gate_entry
{
  key gate_no      as GateNo,
      mdn_no       as MdnNo,
      vend_no      as VendNo,
      vend_name    as VendName,
      cust_no      as CustNo,
      cust_name    as CustName,
      gate_cat     as GateCat,
      dir_ind      as DirInd  
}
