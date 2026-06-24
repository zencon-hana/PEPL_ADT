@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view of Order Type F4'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_PORD_OTYPE_F4
  as select from I_OrderTypeText
{
  key cast ( OrderType as aufart preserving type ) as OrderType,
  key cast ( Language as spras preserving type )   as Language,
      OrderTypeName,
      /* Associations */
      _Language,
      _OrderType
}
where
       Language  = $session.system_language
  and(
       OrderType = 'SORD'
    or OrderType = 'REWK'
    or OrderType = 'DISM'
  )
