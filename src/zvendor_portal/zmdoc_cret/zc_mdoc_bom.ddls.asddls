@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption View - GR - BOM'
@Metadata: { allowExtensions: true, ignorePropagatedAnnotations: true }
define root view entity ZC_MDOC_BOM provider contract transactional_query as projection on ZI_MDOC_BOM
{
    key SapUuid,
    key Material,
    key FgUuid,
    key Fgmaterial,
    MatText,
    FgMatText,
    Batch,
    GateNo,
    Plant,
    StrLoc,
    PurordNo,
    PurordItem,
    VendorNo,
    BomQty,
    BomUnit,
    CreatedBy,
    DisplayBy,
    CreatedAt
}where CreatedBy = $session.user
