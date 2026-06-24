@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View of FG Material BOM'
@Metadata: { allowExtensions: true, ignorePropagatedAnnotations: true }
define root view entity ZI_PORD_BOM
  as select from zdt_pord_cr_item as item
{
  key item.sap_uuid                  as Sap_Uuid,
  key item.compo                     as Compo,
  key item.fg_uuid                   as Fg_Uuid,
  key item.matnr                     as Matnr,
      item.cptxt                     as Cptxt,
      item.cmpqt                     as Cmpqt,
      item.cmput                     as Cmput,
      item.cmclq                     as Cmclq,
      item.cmclu                     as Cmclu,
      item.unrst                     as Unrst,
      item.stuom                     as Stuom,
      item.maktx                     as Maktx,
      item.plant                     as Plant,
      item.stloc                     as Stloc,
      item.prver                     as Prver,
      item.ortyp                     as Ortyp,
      item.plnor                     as Plnor,
      item.fquan                     as Fquan,
      item.funit                     as Funit,
      item.crflg                     as Crflg,
      item.upflg                     as Upflg,
      item.dlflg                     as Dlflg,
      item.ernam                     as Ernam,
      cast ( '' as abap.char( 3 ) )  as action,
      cast ( ''  as abap.char( 3 ) ) as xicon,
      case when dlflg is initial then 0
           when dlflg is not initial then 1
           else 0
      end                            as criticality

}
where
  ernam = $session.user
