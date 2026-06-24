@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Invoice Upload to XREF'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZZ1_C_VPR_XREF as projection on ZZ1_R_VPR_XREF
{
    key singleton,
    key Zprid,
    key Belnr,
    key Gjahr,
    key Buzei,
    key Refno,
    key Zline,
    Ebeln,
    Ebelp,
    Lifnr,
    Xblnr,
    Bldat,
    Refdt,
    Oldpr,
    Newpr,
    Menge,
    Netwr,
    Wrbtr,
    Inamt,
    Zlast,
    Vmeng,
    Vrate,     
    Znetpr,
    @Semantics.currencyCode: true
    Curr,
     @Semantics.unitOfMeasure: true
    Quan,
    supiv,
    supyr,
    LocalCreatedBy,
    LocalCreatedAt,
    LocalLastChangedBy,
    LocalLastChangedAt,
    /* Associations */
    _parent
}
