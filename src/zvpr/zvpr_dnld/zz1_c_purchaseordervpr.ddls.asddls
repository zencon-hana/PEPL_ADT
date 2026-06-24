@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Purchase Order Details for VPR'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity zz1_c_PurchaseOrderVpr
  provider contract transactional_query
  as projection on ZZ1_R_PurchaseOrderVpr
  //association of exact one to exact one I_SchedgAgrmtHdrTP_2 as _rels on _rels.SchedulingAgreement =  $projection.ebeln
{

  key ebeln,
  key ebelp,
      newfr,
      Material,
      PurchasingDocumentItemText,
      Plant,
      SupplierName,
      Curr,
      @Semantics.amount.currencyCode: 'Curr'
      newpr,
      newcd,
      newto,
      lifnr,
      _a016.CreationDate               as CreationDate,
      _a016.ConditionType              as ConditionType,
      _a016.ConditionRecord            as ConditionRecord,
       @Semantics.amount.currencyCode: 'Curr'
      _a016.ConditionRateValue         as ConditionRateValue,
      _a016.ConditionRateValueUnit     as ConditionRateValueUnit,
      _a016.ConditionValidityStartDate as ConditionValidityStartDate,
      _a016.ConditionValidityEndDate   as ConditionValidityEndDate,
      DocumentCurrency,
      _rel.ReleaseIsNotCompleted       as frgke

} // where _rel.ReleaseIsNotCompleted = ' '
