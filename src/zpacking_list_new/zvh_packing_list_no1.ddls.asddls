
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Value help for Packing List App'

define view entity ZVH_PACKING_LIST_NO1
  as select distinct from zpacking_list
{
  key packinglistno as PackingListNo
}
where packinglistno is not initial
