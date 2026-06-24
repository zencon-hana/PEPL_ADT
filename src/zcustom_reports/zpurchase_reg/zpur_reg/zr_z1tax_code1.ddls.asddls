@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
@ObjectModel.sapObjectNodeType.name: 'Z1TAX_CODE1'
@EndUserText.label: '###GENERATED Core Data Service Entity'
define root view entity ZR_Z1TAX_CODE1
  as select from ZZ1_TAX_CODE1
{
  key tax_code as TaxCode,
  cgst as Cgst,
  sgst as Sgst,
  igst as Igst,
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
