@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
@ObjectModel.sapObjectNodeType.name: 'ZJOBSTOCK_VEND000'
@EndUserText.label: '###GENERATED Core Data Service Entity'
define root view entity ZR_JOBSTOCK_VEND000
  as select from zjobstock_vend
{
  key werks                 as Werks,
  key lifnr                 as Lifnr,
  key matnr                 as Matnr,
      menge                 as Menge,
      menge1                as Menge1,
      lgort                 as Lgort,
      @Semantics.user.createdBy: true
      creteduser            as Creteduser,
      @Semantics.user.lastChangedBy: true
      last_changed_by       as LastChangedBy,
      @Semantics.systemDateTime.lastChangedAt: true
      last_changed_at       as LastChangedAt,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed_at as LocalLastChangedAt
}
