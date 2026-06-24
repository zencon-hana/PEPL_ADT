@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - Purc. Doc F4 Head'
@Metadata: { allowExtensions: true, ignorePropagatedAnnotations: true }
define root view entity ZI_PDET_HEAD as select from ZTF_PO_HEAD
{
    key ebeln,
    bukrs,
    bsart,
    lifnr,
    lname
}
