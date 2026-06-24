@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Veiw for Employee Amount details'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity zz1_i_employe_limit
  as select from    ZR_EMP_MASTER
    left outer join zmatdoc_ret_nret on zmatdoc_ret_nret.employee = ZR_EMP_MASTER.Empid
{
  key ZR_EMP_MASTER.Empid,
      @Semantics.amount.currencyCode: 'Waers'
      ZR_EMP_MASTER.Vlimit           as AmountLimit,
      @Semantics.amount.currencyCode: 'Waers'
      sum( zmatdoc_ret_nret.amount ) as consumed_amont,
      ZR_EMP_MASTER.Waers            as Waers

}
group by
  ZR_EMP_MASTER.Empid,
  ZR_EMP_MASTER.Vlimit,
  ZR_EMP_MASTER.Waers
