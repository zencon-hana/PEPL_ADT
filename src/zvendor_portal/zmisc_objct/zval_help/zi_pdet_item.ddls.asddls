@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - Purc. Doc F4 Item'
@Metadata: { allowExtensions: true, ignorePropagatedAnnotations: true }
define root view entity ZI_PDET_ITEM as select from ZTF_PO_ITEM
{
    key ebeln,
    key ebelp,
    bukrs,
    werks,
    splnt,
    lgort,
    matnr,
    maktx,
    meins,
    waers,
    netpr,
    peins,
    lifnr,
    lname,
    po_cat
}
