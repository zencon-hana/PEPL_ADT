@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for Scheduling Agreement Item'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_SALES_SCHED_AGR_ITEM
  as select from I_SalesSchedgAgrmtItem as _ITEM

  association [0..1] to I_ProductText                as _desc    on  $projection.Material = _desc.Product
                                                                 and _desc.Language       = $session.system_language

  association [0..1] to I_ProductPlantBasic          as _hsn     on  $projection.Material = _hsn.Product
                                                                 and $projection.Plant    = _hsn.Plant

  association [0..1] to I_SalesDocItemPricingElement as _cgst    on  $projection.SalesSchedulingAgreement     = _cgst.SalesDocument
                                                                 and $projection.SalesSchedulingAgreementItem = _cgst.SalesDocumentItem
                                                                 and _cgst.ConditionType                      = 'JOCG'

  association [0..1] to I_SalesDocItemPricingElement as _igst    on  $projection.SalesSchedulingAgreement     = _igst.SalesDocument
                                                                 and $projection.SalesSchedulingAgreementItem = _igst.SalesDocumentItem
                                                                 and _igst.ConditionType                      = 'JOIG'

  association [0..1] to I_SalesDocItemPricingElement as _sgst    on  $projection.SalesSchedulingAgreement     = _sgst.SalesDocument
                                                                 and $projection.SalesSchedulingAgreementItem = _sgst.SalesDocumentItem
                                                                 and _sgst.ConditionType                      = 'JOSG'
  association [0..1] to I_SalesDocumentItem          as _slitem  on  $projection.SalesSchedulingAgreement     = _slitem.SalesDocument
                                                                 and $projection.SalesSchedulingAgreementItem = _slitem.SalesDocumentItem
  association [0..1] to I_SalesDocItemPricingElement as _netrate on  $projection.SalesSchedulingAgreement     = _netrate.SalesDocument
                                                                 and $projection.SalesSchedulingAgreementItem = _netrate.SalesDocumentItem
                                                                 and _netrate.ConditionType                   = 'ZR00'

   association [0..1] to ZI_SA_DISC_AGG as _disca on $projection.SalesSchedulingAgreement = _disca. SalesDocument
                                                 and $projection.SalesSchedulingAgreementItem = _disca.SalesDocumentItem
{

  key _ITEM.SalesSchedulingAgreement,
  key _ITEM.SalesSchedulingAgreementItem,

      _ITEM.Material,
      _ITEM.MaterialByCustomer,
      _desc.ProductName,
      _ITEM.RequestedQuantityUnit,
      _ITEM.Plant,
      _hsn.ConsumptionTaxCtrlCode as HsnCode,
      _slitem.OrderQuantityUnit   as UOM,

      @Semantics.quantity.unitOfMeasure: 'UOM'
      _slitem.OrderQuantity    as OrderQuantity,
      _disca.Discount,
     _disca.Total_Discount,
     _disca.Total_charage,

      _cgst.ConditionCurrency     as ConditionCurrency,
      @Semantics.amount.currencyCode: 'ConditionCurrency'
      _slitem.NetPriceAmount      as PriceDetnExchangeRate,
      @Semantics.amount.currencyCode: 'ConditionCurrency'
      _cgst.ConditionAmount       as CGSTAMT,

      @Semantics.amount.currencyCode: 'ConditionCurrency'
      _igst.ConditionAmount       as IGSTAMT,

      @Semantics.amount.currencyCode: 'ConditionCurrency'
      _sgst.ConditionAmount       as SGSTAMT,
      _cgst.ConditionRateValue    as CGSTRATE,
      _igst.ConditionRateValue    as IGSTRATE,
      _sgst.ConditionRateValue    as SGSTRATE,
      _netrate.ConditionRateValue as Rate,
      _netrate.TransactionCurrency as currency
      
}
