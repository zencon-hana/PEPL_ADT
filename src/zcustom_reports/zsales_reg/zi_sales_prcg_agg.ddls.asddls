@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'SALES REGISTER DISCOUNT'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_SALES_PRCG_AGG 
as select from I_BillingDocItemPrcgElmntBasic
{
  key BillingDocument,
  key BillingDocumentItem,

  // Base Price
 max( case when ConditionType = 'ZR00' or ConditionType = 'ZPR0' 
            then ConditionRateValue else 0.00 end ) as BasicRate,
sum( case when ConditionType = 'ZR00' or ConditionType = 'ZPR0' 
            then cast( ConditionAmount as abap.dec(15,2) ) 
            else 0.00 end )                        as BasicValue,

  // GST Conditions
  max( case when ConditionType = 'JOCG' then ConditionRateValue end ) as cgst_per,
 sum( case when ConditionType = 'JOCG' 
            then cast( ConditionAmount as abap.dec(15,2) ) 
            else 0.00 end )                        as cgst_amount,
  max( case when ConditionType = 'JOSG' then ConditionRateValue end ) as sgst_per,
  sum( case when ConditionType = 'JOSG' 
            then cast( ConditionAmount as abap.dec(15,2) ) 
            else 0.00 end )                        as sgst_amount,
  max( case when ConditionType = 'JOIG' then ConditionRateValue end ) as igst_per,
  sum( case when ConditionType = 'JOIG' 
            then cast( ConditionAmount as abap.dec(15,2) ) 
            else 0.00 end )                        as igst_amount,

  // TCS
  max( case when ConditionType = 'ZTCS' then ConditionRateValue end ) as TCS_per,
 sum( case when ConditionType = 'ZTCS' 
            then cast( ConditionAmount as abap.dec(15,2) ) 
            else 0.00 end )                        as TCSAmount,

  // Freight (Combines ZAIR, ZRDF, ZSEA, ZCOR, ZFRP, ZFRV)
  sum( case when ConditionType = 'ZFRP' 
              or ConditionType = 'ZFRV' 
              or ConditionType = 'ZAIR' 
              or ConditionType = 'ZCOR' 
              or ConditionType = 'ZRDF' 
              or ConditionType = 'ZSEA' 
            then cast( ConditionAmount as abap.dec(15,2) ) 
            else 0.00 end )                        as Freight,
  // Header Discount (Combines ZHDP, ZHDV)
  sum( case when ConditionType = 'ZHDP' 
              or ConditionType = 'ZHDV' 
            then cast( ConditionAmount as abap.dec(15,2) ) 
            else 0.00 end )                        as Discount,

  // Item Discount (Combines ZIDP, ZIDV)
  sum( case when ConditionType = 'ZIDP' 
              or ConditionType = 'ZIDV' 
            then cast( ConditionAmount as abap.dec(15,2) ) 
            else 0.00 end )                        as Itemleveldis,
  // Packing (Combines ZPAP, ZPAV)
  sum( case when ConditionType = 'ZPAP' 
              or ConditionType = 'ZPAV' 
            then cast( ConditionAmount as abap.dec(15,2) ) 
            else 0.00 end )                        as Packing
}
group by
  BillingDocument,
  BillingDocumentItem
