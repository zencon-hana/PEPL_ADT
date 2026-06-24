@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Create Condiion Record Mass'
@Metadata.ignorePropagatedAnnotations: true
define view entity zz1_r_po_condition_records_i
  as select from I_User
    association to parent zz1_r_po_condition_records_H as _header on $projection.Singleton = _header.Singleton
{
  key cast( ' ' as  abap.char(12) ) as UserID,
  key cast( ' ' as  abap.char(1)  ) as Singleton,
  key cast( ' ' as  ebeln )         as SchedulingAgreement,
      cast( ' ' as  ebelp )         as SchedulingAgreementItem,
      cast( ' ' as  kscha )         as ConditionType,
      cast( ' ' as  datum )         as ConditionValidityEndDate,
      cast( ' ' as  datum )         as ConditionValidityStartDate,


            _header
}
where
  1 = 2
