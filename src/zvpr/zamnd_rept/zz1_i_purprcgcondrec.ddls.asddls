@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Purchase Condition Records WRT to SchAgree'
@Metadata.ignorePropagatedAnnotations: true
define root view entity zz1_i_PurPrcgCondrec
  as select distinct from I_PurgPrcgConditionRecord

  //    association of exact one to exact one   I_SchedgAgrmtItmCndnValdtyTP_2 as _konh on  I_PurgPrcgConditionRecord.ConditionRecord = _konh.ConditionRecord
  //                                                                                    and _konh.ConditionValidityEndDate = '99991231'
  association of exact one to exact one I_SchedgAgrmtItmCndnAPI01 as _konh on  I_PurgPrcgConditionRecord.ConditionRecord =  _konh.ConditionRecord
                                                                           and _konh.ConditionValidityEndDate            =  '99991231'
                                                                           and _konh.ConditionIsDeleted                  != 'X'


{
  key I_PurgPrcgConditionRecord.ConditionRecord,
      I_PurgPrcgConditionRecord.ConditionSequentialNumber,
      I_PurgPrcgConditionRecord.ConditionTable,
      I_PurgPrcgConditionRecord.ConditionApplication,
      I_PurgPrcgConditionRecord.ConditionType,
      I_PurgPrcgConditionRecord.ConditionValidityEndDate,
      I_PurgPrcgConditionRecord.ConditionValidityStartDate,
      I_PurgPrcgConditionRecord.CreatedByUser,
      I_PurgPrcgConditionRecord.CreationDate,
      I_PurgPrcgConditionRecord.ConditionTextID,
      I_PurgPrcgConditionRecord.PricingScaleType,
      I_PurgPrcgConditionRecord.PricingScaleBasis,
      @Semantics.quantity.unitOfMeasure: 'ConditionScaleQuantityUnit'
      I_PurgPrcgConditionRecord.ConditionScaleQuantity,
      I_PurgPrcgConditionRecord.ConditionScaleQuantityUnit,
      @Semantics.amount.currencyCode: 'ConditionScaleAmountCurrency'
      I_PurgPrcgConditionRecord.ConditionScaleAmount,
      I_PurgPrcgConditionRecord.ConditionScaleAmountCurrency,
      I_PurgPrcgConditionRecord.ConditionCalculationType,
      @Semantics.amount.currencyCode: 'ConditionRateValueUnit'
      I_PurgPrcgConditionRecord.ConditionRateValue,
      I_PurgPrcgConditionRecord.ConditionRateValueUnit,
      I_PurgPrcgConditionRecord.ConditionRateRatio,
      I_PurgPrcgConditionRecord.ConditionRateRatioUnit,
      I_PurgPrcgConditionRecord.ConditionRateAmount,
      I_PurgPrcgConditionRecord.ConditionCurrency,
      I_PurgPrcgConditionRecord.ConditionQuantity,
      I_PurgPrcgConditionRecord.ConditionQuantityUnit,
      I_PurgPrcgConditionRecord.ConditionToBaseQtyNmrtr,
      I_PurgPrcgConditionRecord.ConditionToBaseQtyDnmntr,
      I_PurgPrcgConditionRecord.BaseUnit,
      @Semantics.amount.currencyCode: 'ConditionAlternativeCurrency'
      I_PurgPrcgConditionRecord.ConditionLowerLimit,
      I_PurgPrcgConditionRecord.ConditionLowerLimitAmount,
      I_PurgPrcgConditionRecord.ConditionLowerLimitRatio,
      @Semantics.amount.currencyCode: 'ConditionAlternativeCurrency'
      I_PurgPrcgConditionRecord.ConditionUpperLimit,
      I_PurgPrcgConditionRecord.ConditionUpperLimitAmount,
      I_PurgPrcgConditionRecord.ConditionUpperLimitRatio,
      I_PurgPrcgConditionRecord.ConditionAlternativeCurrency,
      I_PurgPrcgConditionRecord.ConditionExclusion,
      I_PurgPrcgConditionRecord.ConditionIsDeleted,
      I_PurgPrcgConditionRecord.AdditionalValueDays,
      I_PurgPrcgConditionRecord.FixedValueDate,
      I_PurgPrcgConditionRecord.PaymentTerms,
      I_PurgPrcgConditionRecord.CndnMaxNumberOfSalesOrders,
      @Semantics.quantity.unitOfMeasure: 'ConditionQuantityUnit'
      I_PurgPrcgConditionRecord.MinimumConditionBasisValue,
      @Semantics.quantity.unitOfMeasure: 'ConditionQuantityUnit'
      I_PurgPrcgConditionRecord.MaximumConditionBasisValue,
      @Semantics.amount.currencyCode: 'ConditionAlternativeCurrency'
      I_PurgPrcgConditionRecord.MaximumConditionAmount,
      I_PurgPrcgConditionRecord.IncrementalScale,
      I_PurgPrcgConditionRecord.PricingScaleLine,
      I_PurgPrcgConditionRecord.ConditionReleaseStatus,
      I_PurgPrcgConditionRecord._AlternativeCurrency,
      I_PurgPrcgConditionRecord._PurgPrcgCndnRecdSuplmnt,
      I_PurgPrcgConditionRecord._PurgPrcgCndnRecdValidity,
      I_PurgPrcgConditionRecord._PurgPricingCndnRecdScale,
      I_PurgPrcgConditionRecord._QuantityUnit,
      I_PurgPrcgConditionRecord._RateValueUnit,
      I_PurgPrcgConditionRecord._ScaleAmountCurrency,
      I_PurgPrcgConditionRecord._ScaleQuantityUnit,

      _konh
}
