@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view for Purchase Order Amendement'
@Metadata: {
    allowExtensions: true,
    ignorePropagatedAnnotations: true
}
define root view entity ZC_PO_AMDEMENT_ITEM provider contract transactional_query
  as projection on ZI_PO_Amedement_ITEM
{
    key zprid,
    key lifnr,
    key ebeln,
    key ebelp,
     key kschl,
  key newfr,
    matnr,
    maktx,
    meins,
    plant,
    schdt,
    waers,
    @Semantics.amount.currencyCode: 'waers'
    oldpr,
    oldfr,
    @Semantics.amount.currencyCode: 'waers'
    newpr,
 
    erdat,
    del_flg,
    ucname,
    uaddress,
    upostcode,
    ucity,
    ustreet
}
