@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
@ObjectModel.sapObjectNodeType.name: 'ZTBBIN_MATDOC'
@EndUserText.label: '###GENERATED Core Data Service Entity'
define root view entity ZR_TBBIN_MATDOC
  as select from ZTB_BIN_MATDOC
{
  key billingdocument as Billingdocument,
  key billingdocumentitem as Billingdocumentitem,
  key materialdocumentyear as Materialdocumentyear,
  key materialdocument as Materialdocument,
  referencmatdoc as Referencmatdoc,
  fgmaterial as Fgmaterial,
  packmaterial as Packmaterial,
  @Semantics.quantity.unitOfMeasure: 'Matdocquanunit'
  matdocquan as Matdocquan,
  @Consumption.valueHelpDefinition: [ {
    entity.name: 'I_UnitOfMeasureStdVH', 
    entity.element: 'UnitOfMeasure', 
    useForValidation: true
  } ]
  matdocquanunit as Matdocquanunit,
  @Semantics.user.createdBy: true
  createdbyuser as Createdbyuser,
  @Semantics.user.lastChangedBy: true
  last_changed_by as LastChangedBy,
  @Semantics.systemDateTime.lastChangedAt: true
  last_changed_at as LastChangedAt,
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  local_last_changed_at as LocalLastChangedAt
}
