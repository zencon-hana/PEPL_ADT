@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - Pur Doc - F4'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_PUR_DOC_F4 as select from ZI_PDET_ITEM
{
    key ebeln,
    key ebelp,
    lifnr,
    lname,
    matnr,
    maktx
}
