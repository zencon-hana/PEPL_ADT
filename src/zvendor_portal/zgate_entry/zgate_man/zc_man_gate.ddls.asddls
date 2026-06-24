@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption View - Gate MAN'
@Metadata: { allowExtensions: true, ignorePropagatedAnnotations: true }
define root view entity ZC_MAN_GATE
  provider contract transactional_query
  as projection on ZI_MAN_GATE
{
  key SapUuid,
  key PurordNo, 
  VenNo,
  VenName,
  GateNo,
  VeninvNo,
  VeninvDt,
  DirInd,
  VehicleNo,
  CreatedBy,
  DisplayBy,
  CreatedAt,
  LastChangedBy,
  LastChangedAt,
  LocalLastChangedAt,
  xicon,
  action,
  message,
  criticality,
  /* Associations */
  _item : redirected to composition child ZC_MAN_GATE_ITEM
} where CreatedBy = $session.user
