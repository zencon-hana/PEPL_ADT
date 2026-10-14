@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption View - Gate Out'
@Metadata: { allowExtensions: true, ignorePropagatedAnnotations: true }
define root view entity ZC_GATE_OUT
  provider contract transactional_query as projection on ZI_GATE_OUT
{
    key SapUuid,
    key BilldocNo,
    key BilldocItem,
    GateNo,
    CreatedBy,
    DisplayBy,
    CreatedAt,
    GateCat,
    DirInd,
    StatInd,
    BillInvNo,
    BillDt,
    CustNo,
    CustName,
    ShpCustNo,
    ShpCustName,
    CompCode,
    Plant,
    StrLoc,
    Material,
    MatText,
    Quantity,
    Unit,
    NetAmount,
    TaxAmount,
    TotalAmount,
    CustMatCode,
    MatdocNo,
    MatdocItem,
    MatdocYr,
    InvRecvd,
    AsnNo,
    VehicleNo,
    Xicon,
    Action,
    Message,
    Criticality
}
