@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view of FG Material BOM'
@Metadata: { allowExtensions: true, ignorePropagatedAnnotations: true }
define root view entity ZC_PORD_BOM
  provider contract transactional_query
  as projection on ZI_PORD_BOM
{
  key Sap_Uuid,
  key Compo,
  key Fg_Uuid,
  key Matnr,
      Cptxt,
      Cmpqt,
      Cmput,
      Cmclq,
      Cmclu,
      Unrst,
      Stuom,
      Maktx,
      Plant,
      Stloc,
      Prver,
      Ortyp,
      Plnor,
      Fquan,
      Funit,
      Crflg,
      Upflg,
      Dlflg,
      Ernam,
      action,
      xicon,
      criticality
}
