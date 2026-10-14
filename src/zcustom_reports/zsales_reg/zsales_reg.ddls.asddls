@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Sales Register Report'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZSALES_REG
  as select from ZSALES_REG01 as a

{
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_BillingDocumentStdVH', element: 'BillingDocument' }}]
  key a.BillingNumber,
  key a.Item,
  key a.MaterialDocument,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_PlantStdVH', element: 'Plant' }}]
  key a.Plant,
  key a.material,
  key a.DocumentNumber,
  key a.GLAccount,
      case a.BillingType
      when 'S1'
      then (-a.TaxableAmt)
      when 'CBRE'
      then (-a.TaxableAmt)
      when 'G2'
      then (-a.TaxableAmt)
      else
      a.TaxableAmt
      end as TaxableAmt,
//      a.TaxableAmt,
      a.FiscalYear,
      @UI.hidden: true
      a.BillingDocDate,
      a.Division,
      a.ProfitCenter,
      a.Currency,
      a.ControllingArea,
      a.SalesOrganization,
      a.DistributionChannel,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_BillingDocumentTypeStdVH', element: 'BillingDocumentType' }}]
      a.BillingType,
      a.DocDate,
      a.TaxCode,
      a.ShipToParty,
      a.ShipToPartyName,
      a.POLineItemNumber,
      a.SalesDocument,
      a.MaterialDescription,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_Customer_VH', element: 'Customer' }}]
      a.Customer,
      a.NameofCustomer,
      a.panno,
      a.Country,
      a.DocumentType,
      a.Reference,
      a.waers,
      a.cgst_per,
      @Aggregation.default: #SUM
      case a.BillingType
      when 'S1'
      then (-a.cgst_amount)
      when 'CBRE'
      then (-a.cgst_amount)
      when 'G2'
      then (-a.cgst_amount)
      else
      a.cgst_amount
      end as cgst_amt,
      @UI.hidden: true
      a.CGST,
      a.sgst_per,
      @Aggregation.default: #SUM
      case a.BillingType
      when 'S1'
      then (-a.sgst_amount)
      when 'CBRE'
      then (-a.sgst_amount)
      when 'G2'
      then (-a.sgst_amount)
      else
      a.sgst_amount
      end as sgst_amt,
      @UI.hidden: true
      a.SGST,
      a.igst_per,
      @Aggregation.default: #SUM
      case a.BillingType
      when 'S1'
      then (-a.igst_amount)
      when 'CBRE'
      then (-a.igst_amount)
      when 'G2'
      then (-a.igst_amount)
      else
      a.igst_amount
      end as igst_amt,
      @UI.hidden: true
      a.IGST,
      a.GRNNO,
      a.GRNDate,
      case a.BillingType
      when 'S1'
      then (-a.GRN_QTY)
      else
      a.GRN_QTY
      end as GRN_Quantity,
      a.GRAcceptedQty,
      a.GRRejectedQty,
      a.MaterialType,
      a.PurchaseOrderNumber,
      a.PurchaseOrderDate,
      a.CustomerMateriaNumber,
      a.EDI,
      a.EwayBillNumber,
      a.IN_EDocEWbillCancRsnCode,
      a.EwayBillGenDate,
      a.InvoiceNumber,
      a.IRNNumber,
      a.ReasonCode,
      a.RemarksTxt,
      a.IRNDate,
      a.IRNTime,
      a.Transportername,
      a.vehicleNumber,
      a.InvDate,
      a.meins,
      @Aggregation.default: #SUM
      case a.BillingType
      when 'S1'
      then (-a.DeliveryQuantity)
      when 'CBRE'
      then (-a.DeliveryQuantity)
      when 'G2'
      then (-a.DeliveryQuantity)
      else
      a.DeliveryQuantity
      end as DeliveryQty,
      a.GSTIN,
      a.City,
      a.ShiptopartyGSTIN,
      a.PostalCode,
      a.Street,
      a.DistributionChannelDescription,
      a.ProductType,
      a.Make,
      a.Remark,
      a.DivisionDesc,
      a.StateCode,
      a.StatecodeDesc,
      a.ProductTypeDesc,
      a.MakeDesc,
      a.BasicRate,
      @Aggregation.default: #SUM
      case a.BillingType
      when 'S1'
      then (-a.BasicValue)
      when 'CBRE'
      then (-a.BasicValue)
      when 'G2'
      then (-a.BasicValue)
      else
      a.BasicValue
      end as BasicVal,
      @Aggregation.default: #SUM
      case a.BillingType
      when 'S1'
      then (-a.TCSAmount)
      when 'CBRE'
      then (-a.TCSAmount)
      when 'G2'
      then (-a.TCSAmount)
      else
      a.TCSAmount
      end as TCSAmt,
      a.TCS_per,
      a.ExchngeRate,
      a.HSNCode,
      a.MaterialTypeDesc,
      a.TaxCodeDesc,
      a.Portcd,
      a.shippingbillno,
      a.shippingbilldate,
      a.fobvalueofgoods,
      a.bankrealisatiocertificate,
      a.billofladding,
      a.DeliveryDocumentNumber,
      a.GLDesc,
      a.AccountGroup,
      a.AccountGroupDesc,
      a.AckNumber,
      @Aggregation.default: #SUM
      case a.BillingType
      when 'S1'
      then (-a.GrossAmtinINR)
      when 'CBRE'
      then (-a.GrossAmtinINR)
      when 'G2'
      then (-a.GrossAmtinINR)
      else
      a.GrossAmtinINR
      end as GrossAmountinINR,
      a.PlantName,
      a.PlantGSTIN,
      a.PlantSateCode,

      case
      when a.GSTIN is initial
      then 'Unregisered'
      else 'Registered'
      end as GSTPartyType,

      case
      when a.PlantSateCode = a.CustomerSateCode
      then 'IntraState'
      when a.PlantSateCode <> a.CustomerSateCode
      then 'InterState'
      else ' '
      end as SalesType,

      case
      when a.CustomerSateCode is initial
      then 'B2C'
      else 'B2B'
      end as Section2,

      case
      when a.waers = 'USD'
      then
          cast(
              a.GrossAmtinINR / a.ExchngeRate
              as abap.dec(16,2)
          )
      else
          cast(a.GrossAmtinINR as abap.dec(16,2))
      end as ItemAmt,
       @Aggregation.default: #SUM
      a.Freight,
       @Aggregation.default: #SUM
      case
      when a.waers = 'USD'
      then
          cast(
              a.Freight / a.ExchngeRate
              as abap.dec(16,2)
          )
      else
          cast(0  as abap.dec(16,2))
      end as freightffc,
       @Aggregation.default: #SUM
      a.Discount,
       @Aggregation.default: #SUM
      case
      when a.waers = 'USD'
      then
          cast(
              a.Discount / a.ExchngeRate
              as abap.dec(16,2)
          )
      else
//          cast(a.Discount  as abap.dec(16,2))
          cast(0  as abap.dec(16,2))
      end as disffc,
       @Aggregation.default: #SUM
      a.Packing,
       @Aggregation.default: #SUM
      case
      when a.waers = 'USD'
      then
          cast(
               a.Packing / a.ExchngeRate
              as abap.dec(16,2)
          )
      else
          cast( 0  as abap.dec(16,2))
      end as packffc,
      a.Itemleveldis
}
