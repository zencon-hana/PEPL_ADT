@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
@ObjectModel.sapObjectNodeType.name: 'ZGRN_UPLD'
@EndUserText.label: '###GENERATED Core Data Service Entity'
define root view entity ZR_GRN_UPLD
  as select from zgrn_upld
{
  key vbeln as Vbeln,
  key grnno as Grnno,
  key matnr as matnr,
  grndt as Grndt,
  mjahr as Mjahr,
  grqty as Grqty,
  acqty as Acqty,
  rjqty as Rjqty,
  @Semantics.user.createdBy: true
  created_by as CreatedBy,
  @Semantics.systemDateTime.createdAt: true
  created_at as CreatedAt,
  @Semantics.user.lastChangedBy: true
  last_changed_by as LastChangedBy,
  @Semantics.systemDateTime.lastChangedAt: true
  last_changed_at as LastChangedAt,
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  local_last_changed_at as LocalLastChangedAt
}
