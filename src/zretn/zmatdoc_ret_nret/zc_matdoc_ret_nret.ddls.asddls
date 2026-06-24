@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@EndUserText: {
  label: '###GENERATED Core Data Service Entity'
}
@ObjectModel: {
  sapObjectNodeType.name: 'ZMATDOC_RET_NRET'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_MATDOC_RET_NRET
  provider contract transactional_query
  as projection on ZR_MATDOC_RET_NRET
  association [1..1] to ZR_MATDOC_RET_NRET as _BaseEntity on $projection.UUID = _BaseEntity.UUID and $projection.Matdoc = _BaseEntity.Matdoc and $projection.Mjahr = _BaseEntity.Mjahr
{
  key UUID,
  key Matdoc,
  key Mjahr,
  Mtype,
  RefMatdoc,
  Employee,
  Lifnr,
  Werks,
  Lgort,
  Kostl,
  Vehno,
  Remrk,
  @Semantics: {
    amount.currencyCode: 'Currency'
  }
  Amount,
  @Consumption: {
    valueHelpDefinition: [ {
      entity.element: 'Currency', 
      entity.name: 'I_CurrencyStdVH', 
      useForValidation: true
    } ]
  }
  Currency,
  @Semantics: {
    user.createdBy: true
  }
  CreatedBy,
  @Semantics: {
    systemDateTime.createdAt: true
  }
  CreatedAt,
  @Semantics: {
    user.localInstanceLastChangedBy: true
  }
  LocalLastChangedBy,
  @Semantics: {
    systemDateTime.localInstanceLastChangedAt: true
  }
  LocalLastChangedAt,
  _BaseEntity
}
