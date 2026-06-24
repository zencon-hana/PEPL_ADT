@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Purchase Condition Records WRT to SchAgree'
@Metadata.ignorePropagatedAnnotations: true
define root view entity zz1_c_PurPrcgCondrec
  as projection on zz1_i_PurPrcgCondrec
{
  key ConditionRecord,
      _konh.SchedulingAgreement     as SchedulingAgreement,
      _konh.SchedulingAgreementItem as SchedulingAgreementItem,
      ConditionSequentialNumber,
      ConditionTable,
      ConditionApplication,
      ConditionType,
      ConditionValidityEndDate,
      ConditionValidityStartDate,
      @Semantics.amount.currencyCode: 'ConditionRateValueUnit'
      ConditionRateValue,
      ConditionRateValueUnit,
      CreatedByUser,
      CreationDate,
      _konh.ConditionIsDeleted,
      //      ConditionIsDeleted,
      /* Associations */
      _PurgPrcgCndnRecdSuplmnt,
      _PurgPrcgCndnRecdValidity,
      _PurgPricingCndnRecdScale
}
