@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view for ASN Data'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZC_ASN_DATA 
provider contract transactional_query 
as projection on ZR_ASN_DATA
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
    SgstRt,
    CgstRt,
    IgstRt,
    @Semantics.amount.currencyCode: 'ForCur'
    totItemVal,    
    ForCur,
    Sup_Gstin,
    Buy_gstin,
    vehno,
    part_rev,
    Irn,
    remark
}
