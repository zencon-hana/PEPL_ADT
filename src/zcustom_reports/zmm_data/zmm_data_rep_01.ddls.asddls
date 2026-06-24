@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Material Master Report'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZMM_DATA_REP_01
  as select from    I_Product                      as a
    left outer join I_BillingDocumentItem          as q  on  a.Product             = q.Product
                                                         and q.BillingDocumentItem = '000010'

    left outer join I_BillingDocumentItem          as qq on  q.BillingDocument     = qq.BillingDocument
                                                         and q.BillingDocumentItem = qq.BillingDocumentItem

    left outer join I_AdditionalMaterialGroup2Text as r  on r.AdditionalMaterialGroup2 = qq.AdditionalMaterialGroup2

    left outer join I_AdditionalMaterialGroup1Text as s  on s.AdditionalMaterialGroup1 = qq.AdditionalMaterialGroup1

{
  key a.Product,
      qq.AdditionalMaterialGroup2    as Make,
      r.AdditionalMaterialGroup2Name as MakeDesc,
      qq.AdditionalMaterialGroup1    as AdditionalMaterialGroup,
      s.AdditionalMaterialGroup1Name as AdditionalMaterialGroupDesc,
      max(q.BillingDocument)         as BillingDoc

}
group by
  a.Product,
  qq.AdditionalMaterialGroup2,
  r.AdditionalMaterialGroup2Name,
  qq.AdditionalMaterialGroup1,
  s.AdditionalMaterialGroup1Name
