@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view for Billing Data for ASN'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_ASN_DATA
  as select from I_BillingDocumentItem  as item

   left outer join I_BillingDocument as header on header.BillingDocument = item.BillingDocument
   left outer join   I_SalesSchedgAgrmtItem as schdtl on  schdtl.SalesSchedulingAgreement     = item.SalesDocument
                                                 and schdtl.SalesSchedulingAgreementItem = item.SalesDocumentItem
   left outer join   I_SalesDocumentItem as sodtl on sodtl.SalesDocument    = item.SalesDocument
                                                 and sodtl.SalesDocumentItem = item.SalesDocumentItem

  left outer join I_IN_BusinessPlaceTaxDetail    as _taxnum on _taxnum.CompanyCode   = item.CompanyCode
                                                           and _taxnum.BusinessPlace = item.Plant
  left outer join I_Customer                     as _customer    on _customer.Customer = item.SoldToParty                                                        
  left outer join zzeinv_cockpit                 as irn on irn.docno = item.BillingDocument
                                                       and irn.bukrs = item.CompanyCode
  left outer join I_Product                      as mara on mara.Product = item.Product                                                       
  
  association [0..1] to I_BillingDocItemPrcgElmntBasic as Price on  Price.BillingDocument     = item.BillingDocument
                                                                and Price.BillingDocumentItem = item.BillingDocumentItem
                                                                and Price.ConditionType       = 'ZR00'

  association [0..1] to I_BillingDocItemPrcgElmntBasic as jocg  on  jocg.BillingDocument     = item.BillingDocument
                                                                and jocg.BillingDocumentItem = item.BillingDocumentItem
                                                                and jocg.ConditionType       = 'JOCG'

  association [0..1] to I_BillingDocItemPrcgElmntBasic as josg  on  josg.BillingDocument     = item.BillingDocument
                                                                and josg.BillingDocumentItem = item.BillingDocumentItem
                                                                and josg.ConditionType       = 'JOSG'

  association [0..1] to I_BillingDocItemPrcgElmntBasic as joig  on  joig.BillingDocument     = item.BillingDocument
                                                                and joig.BillingDocumentItem = item.BillingDocumentItem
                                                                and joig.ConditionType       = 'JOIG'
{
  key item.BillingDocument                                                   as vbeln,
  key item.BillingDocumentItem                                               as posnr,
      header.DocumentReferenceID                                             as Inv_no,
      item.BillingDocumentDate                                               as inv_dt,
      case
      when schdtl.SalesSchedulingAgreement is not initial 
      then schdtl.PurchaseOrderByCustomer else sodtl.PurchaseOrderByCustomer end  as porefr,
      
      case 
      when schdtl.SalesSchedulingAgreement is not initial 
      then schdtl.UnderlyingPurchaseOrderItem else sodtl.UnderlyingPurchaseOrderItem end as slno,
      
      @Semantics.quantity.unitOfMeasure: 'meins'
      item.BillingQuantity                                                   as qty,
      item.BillingQuantityUnit                                               as meins,
      @Semantics.amount.currencyCode: 'ForCur'
      Price.ConditionRateValue                                             as unitPrice,
      @Semantics.amount.currencyCode: 'ForCur'      
      Price.ConditionRateValue                                                as NetunitPrice,
      @Semantics.amount.currencyCode: 'ForCur'
      case jocg.ConditionType
       when 'JOCG' then jocg.ConditionBaseValue 
       when 'JOSG' then josg.ConditionBaseValue 
       else joig.ConditionBaseValue end as totamt,
      @Semantics.amount.currencyCode: 'ForCur'    
       case jocg.ConditionType   
       when 'JOCG' then jocg.ConditionBaseValue 
       when 'JOSG' then josg.ConditionBaseValue 
       else joig.ConditionBaseValue end as assamt,
      @Semantics.amount.currencyCode: 'ForCur'       
      josg.ConditionAmount                                                   as SgstVal,
      @Semantics.amount.currencyCode: 'ForCur'      
      jocg.ConditionAmount                                                   as CgstVal,
      @Semantics.amount.currencyCode: 'ForCur'      
      joig.ConditionAmount                                                   as igstval,
      josg.ConditionRateValue                                                as SgstRt,
      jocg.ConditionRateValue                                                as CgstRt,
      joig.ConditionRateValue                                                as IgstRt,
      Price.ConditionCurrency                                                as ForCur,
      _taxnum.IN_GSTIdentificationNumber                                     as Sup_Gstin,
      _customer.TaxNumber3                                                   as Buy_gstin,
      irn.vehicle_number                                                     as vehno,
      mara.ProductDocumentNumber                                             as part_rev,
      irn.irn                                                                as Irn,
      case _customer.Customer
      when '0000100047' then 'TML' 
      when '0000100065' then 'TML'
      when '0000100066' then 'TML'
      when '0000100067' then 'TML'
      when '0000100068' then 'TML'
      when '0000100069' then 'TML'else 'Others' end as remark
} where item.BillingQuantity > 0
