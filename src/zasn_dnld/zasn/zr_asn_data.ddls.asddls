@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'View for ASN data'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZR_ASN_DATA 
as select from ZI_ASN_DATA
{
    key vbeln,
    key posnr,
    Inv_no,
    inv_dt,
    porefr,
    slno,
    @Semantics.quantity.unitOfMeasure: 'meins'
    qty,
    meins,
    @Semantics.amount.currencyCode: 'ForCur'
    unitPrice,
    @Semantics.amount.currencyCode: 'ForCur'
    NetunitPrice,
    @Semantics.amount.currencyCode: 'ForCur'
    totamt,
    @Semantics.amount.currencyCode: 'ForCur'
    assamt,
    @Semantics.amount.currencyCode: 'ForCur'
    SgstVal,
    @Semantics.amount.currencyCode: 'ForCur'
    CgstVal,
    @Semantics.amount.currencyCode: 'ForCur'
    igstval,
    @Semantics.amount.currencyCode: 'ForCur'
    SgstRt,
    CgstRt,
    IgstRt,
//    @Semantics.amount.currencyCode: 'ForCur'
//    cast( get_numeric_value(totamt) + get_numeric_value(SgstVal) +  get_numeric_value(CgstVal) +  get_numeric_value(igstval) as abap.curr(13,2)) as totItemVal,
    cast(
    coalesce( cast(totamt  as abap.dec(13,2)), 0 ) +
    coalesce( cast(SgstVal as abap.dec(13,2)), 0 ) +
    coalesce( cast(CgstVal as abap.dec(13,2)), 0 ) +
    coalesce( cast(igstval as abap.dec(13,2)), 0 ) as abap.dec(13,2)) as totItemVal,
    ForCur,
    Sup_Gstin,
    Buy_gstin,
    vehno,
    part_rev,
    Irn,
    remark

}
