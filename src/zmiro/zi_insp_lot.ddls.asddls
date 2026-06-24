@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'INSPECTION LOT'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_INSP_LOT as select from I_InspectionLot
  association [0..1] to I_InspLotUsageDecision as _UserDecision on $projection.InspectionLot = _UserDecision.InspectionLot
{
  key InspectionLot, 
      MaterialDocument,
      MaterialDocumentItem,
      MaterialDocumentYear,
      InspectionLotHasUsageDecision,
      @Semantics.quantity.unitOfMeasure: 'InspectionLotQuantityUnit'
      InspLotQtyToBlocked,
      InspectionLotQuantityUnit,
      _UserDecision.InspLotUsageDecisionCodeGroup,
      _UserDecision.InspLotUsageDecisionValuation
}
