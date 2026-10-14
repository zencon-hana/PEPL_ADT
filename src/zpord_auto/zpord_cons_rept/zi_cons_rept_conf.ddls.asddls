@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - Rept - Conf Data'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_CONS_REPT_CONF
  as select from I_MfgOrderConfirmation
  association [0..1] to ZI_CONS_REPT_OPER as _oper on _oper.ManufacturingOrder = $projection.ManufacturingOrder
{
  key MfgOrderConfirmationGroup                                as ConfirmationGroup,
  key MfgOrderConfirmation                                     as ConfirmationCount,
      cast( ManufacturingOrder as aufnr preserving type )      as ManufacturingOrder,
      ManufacturingOrderOperation_2                            as Operation,
      cast( ManufacturingOrderType as aufart preserving type ) as OrderType,
      cast( CompanyCode as bukrs preserving type )             as CompCode,
      cast( ConfirmationUnit as meins preserving type )        as ConfUnit,
      cast( ConfirmationTotalQuantity as abap.dec( 13, 3 ) )   as ConfTotQty,
      PostingDate,
      ConfirmationExternalEntryDate,
      EnteredByExternalUser                                    as CreatedBy,
      MaterialDocumentYear,
      MaterialDocument,
      IsFinalConfirmation,
      IsReversal,
      IsReversed,
      YY1_Date_CFM,  //Added by Sukhwinder on 07.10.2026
      
      /* Association */
      _oper
}where ManufacturingOrderOperation_2 = _oper.Operation
