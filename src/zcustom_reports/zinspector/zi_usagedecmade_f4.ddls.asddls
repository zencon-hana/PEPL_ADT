@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'F4 for Usage Decision Made'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_USAGEDECMADE_F4
  as select distinct from I_InspectionLot
{
  key case InspectionLotHasUsageDecision
    when 'X' then 'YES'
    else 'NO'
    end as UsageDecisionMade
}
