@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view - Inspection Lot Report'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZC_INSP_REP
  provider contract transactional_query
  as projection on ZI_INSP_REP
{
  key InspectionLotNumber,
  key Material,
  key Plant,
  key PurchasingDocument,
  key PurchasingDocumentItem,
      InspectionlotQty,
      BaseUnit,
      BlockedStock,
      UnrestrictedUseStock,
      InspectionLotCreatedOn,
      UsageDecisionMade,
      InspectorName,
      MaterialDocumentHeaderText,
      @UI.hidden: true
      MaterialDocument,
      @UI.hidden: true
      MaterialDocumentYear,
      PostingDoc,
      Batch,
      CreatedBy,
      ChangedBy,
      ChangedOn,
      Supplier,
      DocumentDate,
      SupplierName,
      ProductDescription,
      GRNNumber
}
