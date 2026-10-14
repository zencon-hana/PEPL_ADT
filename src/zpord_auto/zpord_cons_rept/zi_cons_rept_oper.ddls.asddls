@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - Rept - Oper Data'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_CONS_REPT_OPER as select from I_ManufacturingOrderOperation
{
    key cast( ManufacturingOrder as aufnr preserving type ) as ManufacturingOrder,
    max ( ManufacturingOrderOperation_2 ) as Operation
}
group by ManufacturingOrder
