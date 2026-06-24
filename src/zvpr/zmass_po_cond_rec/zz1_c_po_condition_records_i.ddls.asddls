@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Create Condiion Record Mass'
@Metadata.ignorePropagatedAnnotations: true
define view entity zz1_C_po_condition_records_i
  as projection on zz1_r_po_condition_records_i
{
  key UserID,
      @EndUserText.label: 'Singleton'
      @UI.lineItem: [{ position: 10 , label : 'Singleton' }]
      @UI.hidden: true
  key Singleton,
      @EndUserText.label: 'Singleton'
      @UI.lineItem: [{ position: 20 , label : 'SchedulingAgreement' }]
  key SchedulingAgreement,
      @EndUserText.label: 'Singleton'
      @UI.lineItem: [{ position: 30 , label : 'SchedulingAgreementItem' }]
      SchedulingAgreementItem,
      @EndUserText.label: 'Singleton'
      @UI.lineItem: [{ position: 40 , label : 'ConditionType' }]
      ConditionType,
      @EndUserText.label: 'Singleton'
      @UI.lineItem: [{ position: 60 , label : 'ConditionValidityEndDate' }]
      ConditionValidityEndDate,
      @EndUserText.label: 'Singleton'
      @UI.lineItem: [{ position: 50 , label : 'ConditionValidityStartDate' }]
      ConditionValidityStartDate,
      /* Associations */
      _header : redirected to parent zz1_C_po_condition_records_H
}
