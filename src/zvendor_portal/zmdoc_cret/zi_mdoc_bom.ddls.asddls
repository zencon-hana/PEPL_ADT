@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - GR - BOM'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_MDOC_BOM
  as select from zdt_gr_bom
{
  key sap_uuid      as SapUuid,
  key material      as Material,
  key fg_uuid       as FgUuid,
  key fgmaterial    as Fgmaterial,
      mat_text      as MatText,
      fg_mat_text   as FgMatText,
      batch         as Batch,
      gate_no       as GateNo,
      plant         as Plant,
      str_loc       as StrLoc,
      purord_no     as PurordNo,
      purord_item   as PurordItem,
      vendor_no     as VendorNo,
      bom_qty       as BomQty,
      bom_unit      as BomUnit,
      created_by    as CreatedBy,
      $session.user as DisplayBy,
      created_at    as CreatedAt
}
