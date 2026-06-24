@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view for VK11'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZCPR_C_COND_RECORD provider contract transactional_query
  as projection on ZCPR_COND_RECORDS_ITEM
{
  key AmendmentID,
  key amendmentNo,
      CRecord,
      vendorNo,
      PODocument,
      POItem,
      BALPartNo,
      PartDescription,
      OldCondition,
      CreatedDate,
      ConditionType,
      ExFrom,
      OldUpto,
      @Semantics.amount.currencyCode : 'Curr'
      ExstRate,
      @Semantics.amount.currencyCode : 'Curr'
      NewRate,
      @Semantics.amount.currencyCode : 'Curr'
      rateDiff,
      Curr,
      NewFrom,
      SupUpto,
      NewUpto,
      SalesOrg,
      DChaln,
      Division,
      SalesDocType,
      Material,
      UnloadLocn,
      Customer,
      Per,
      PerUnit,
      Status,
      NewCondRec,
      condreccriticlty
}
