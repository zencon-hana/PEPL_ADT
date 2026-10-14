@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - Sales Register'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_SALES_REG01 
  as select from ZI_SALES_REG 
{
  key AccountingDocument,
  key AccountingDocumentItem,
  key BillingNumber,
  key Item,
  key MaterialDocument,
  key material,
  key Plant,
  key GLAccount,
  key TaxCode,
  key  
case
    when TaxableAmt1 is not initial then
        case
            when IsReversal = 'X'
                 and (TYPE = 'DG' or TYPE = 'ZC')
            then
                case
                    when TaxableAmt1 > 0
                    then TaxableAmt1
                    else -TaxableAmt1
                end
            else -TaxableAmt1
        end

    else
        case BillingType
            when 'S1'    then -TaxableAmt
            when 'CBRE'  then -TaxableAmt
            when 'G2'    then -TaxableAmt
            else TaxableAmt
        end
        end as TaxableAmt,
//     case when TaxableAmt1 is not initial
//      then TaxableAmt1
//      else case BillingType
//      when 'S1'
//      then (-TaxableAmt)
//      when 'CBRE'
//      then (-TaxableAmt)
//      when 'G2'
//      then (-TaxableAmt)
//      else
//      TaxableAmt
//      end
//      end as TaxableAmt,
      FiscalYear,
      CompanyCode,
      AccountingDocumentType,
      DocumentDate,
      PostingDate,
      ExchangeRate,
      DocumentCurrency,
      BusinessPlace,
      ReportingCurrency,
      Reference,
      ExchangeRateType,
      BillingDocumentType,
      InvoiceNumber,
      Remark,
      BillingDocDate,
      Division,
      ProfitCenter,
      Currency,
//      TaxableAmt1,
      ControllingArea,
      SalesOrganization,
      DistributionChannel,
      BillingType,
      DocDate,
      //      TaxCode,
      ShipToParty,
      meins,
      case BillingType
      when 'S1'
      then (-DeliveryQuantity)
      when 'CBRE'
      then (-DeliveryQuantity)
      when 'G2'
      then (-DeliveryQuantity)
      else
      DeliveryQuantity
      end as DeliveryQty,
      @Semantics.quantity.unitOfMeasure: 'MEINS'
      case AccountingDocumentType
      when 'DG' then (-Quantity)
      when 'ZC' then (-Quantity)
      else Quantity
      end as Quantity,
      createdon,
     // @Semantics.quantity.unitOfMeasure: 'MEINS'
     // qtyunit,
      DistributionChannelDescription,
      ProductType,
      Make,
      DivisionDesc,
      ProductTypeDesc,
      MakeDesc,
      case when TaxCodeDesc1 is not initial
      then TaxCodeDesc1
      else TaxCodeDesc
      end as TaxCodeDesc,
      POLineItemNumber,
      SalesDocument,
      CustomerMateriaNumber,
      MaterialDescription,
      customer,
      NameofCustomer,
      TaxNumber3,
      Country,
      GSTIN,
      case
      when GSTIN is not null and GSTIN <> ''
       then 'Registered'
      else 'Non Registered'
      end as gstsalestype,
      City,
      PostalCode,
      Street,
      case when StateCode1 is not initial
      then StateCode1
      else StateCode
      end as StateCode,
      case when StatecodeDesc1 is not initial
      then StatecodeDesc1
      else StatecodeDesc
      end as StatecodeDesc,
      CustomerSateCode,
      waers,
      BasicRate,
      case when Cgstper is not initial
      then Cgstper
      else cgst_per
      end as cgst_per,
      CGST,
     case
    when CGSTAmount is not initial then
        case
            when IsReversal = 'X'
                 and (TYPE = 'DG' or TYPE = 'ZC')
            then
                case
                    when CGSTAmount > 0
                    then CGSTAmount
                    else -CGSTAmount
                end
            else -CGSTAmount
        end

    else
        case BillingType
            when 'S1'    then -cgst_amount
            when 'CBRE'  then -cgst_amount
            when 'G2'    then -cgst_amount
            else cgst_amount
        end
        end as cgst_amt,
//      case when CGSTAmount is not initial
//       then  CGSTAmount
//      else case BillingType
//      when 'S1'
//      then (-cgst_amount)
//      when 'CBRE'
//      then (-cgst_amount)
//      when 'G2'
//      then (-cgst_amount)
//      else
//      cgst_amount
//      end
//      end as cgst_amt,
      case when Sgstper is not initial
      then Sgstper
      else sgst_per
      end as sgst_per,
      SGST,
//      case when SGSTAmount is not initial
//      then SGSTAmount
//      else case BillingType
//      when 'S1'
//      then (-sgst_amount)
//      when 'CBRE'
//      then (-sgst_amount)
//      when 'G2'
//      then (-sgst_amount)
//      else
//      sgst_amount
//      end
//      end as sgst_amt,
       case
    when SGSTAmount is not initial then
        case
            when IsReversal = 'X'
                 and (TYPE = 'DG' or TYPE = 'ZC')
            then case
                    when SGSTAmount > 0
                    then SGSTAmount
                    else -SGSTAmount
                end
            else -SGSTAmount
        end

    else
        case BillingType
            when 'S1'   then -sgst_amount
            when 'CBRE' then -sgst_amount
            when 'G2'   then -sgst_amount
            else sgst_amount
        end
     end as sgst_amt,
      case when Igstper is not initial
      then Igstper
      else igst_per
      end as igst_per,
        case
    when IGSTAmount is not initial then
        case
            when IsReversal = 'X'
                 and (TYPE = 'DG' or TYPE = 'ZC')
            then case
                    when IGSTAmount > 0
                    then IGSTAmount
                    else -IGSTAmount
                end
            else -IGSTAmount
        end

    else
        case BillingType
            when 'S1'   then -igst_amount
            when 'CBRE' then -igst_amount
            when 'G2'   then -igst_amount
            else igst_amount
        end
     end as igst_amt,
//      case when IGSTAmount is not initial
//      then IGSTAmount
//      else case BillingType
//      when 'S1'
//      then (-igst_amount)
//      when 'CBRE'
//      then (-igst_amount)
//      when 'G2'
//      then (-igst_amount)
//      else
//      igst_amount
//      end
//      end as igst_amt,
      IGST,
      GRNNO,
      GRNDate,
      case BillingType
      when 'S1'
      then (-GRN_QTY)
      else
      GRN_QTY
      end as GRN_Quantity,
      GRAcceptedQty,
      GRRejectedQty,
      MaterialType,
      MaterialTypeDesc,
      PurchaseOrderNumber,
      PurchaseOrderDate,
//      case when Basicvalue1 is not initial
//      then Basicvalue1
//      else case BillingType
//      when 'S1'
//      then (-BasicValue)
//      when 'CBRE'
//      then (-BasicValue)
//      when 'G2'
//      then (-BasicValue)
//      else
//      BasicValue
//      end
//      end as BasicVal,
         case
    when Basicvalue1 is not initial then
        case
            when IsReversal = 'X'
                 and (TYPE = 'DG' or TYPE = 'ZC')
            then case
                    when Basicvalue1 > 0
                    then Basicvalue1
                    else -Basicvalue1
                end
            else -Basicvalue1
        end

    else
        case BillingType
            when 'S1'   then -BasicValue
            when 'CBRE' then -BasicValue
            when 'G2'   then -BasicValue
            else BasicValue
        end
     end as BasicVal,
      case BillingType
      when 'S1'
      then (-TCSAmount)
      when 'CBRE'
      then (-TCSAmount)
      when 'G2'
      then (-TCSAmount)
      else
      TCSAmount
      end as TCSAmt,
      TCS_per,
//      case when TotalAmt is not initial
//      then TotalAmt
//      else case BillingType
//      when 'S1'
//      then (-GrossAmtinINR)
//      when 'CBRE'
//      then (-GrossAmtinINR)
//      when 'G2'
//      then (-GrossAmtinINR)
//      else
//      GrossAmtinINR
//      end
//      end as GrossAmountinINR,
       case
    when TotalAmt is not initial then
        case
            when IsReversal = 'X'
                 and (TYPE = 'DG' or TYPE = 'ZC')
            then case
                    when TotalAmt > 0
                    then TotalAmt
                    else -TotalAmt
                end
            else -TotalAmt
        end

    else
        case BillingType
            when 'S1'   then -GrossAmtinINR
            when 'CBRE' then -GrossAmtinINR
            when 'G2'   then -GrossAmtinINR
            else GrossAmtinINR
        end
     end as GrossAmountinINR,
      Portcd,
      EDI,
      EwayBillGenTime,
      IN_EDocEWbillCancRsnCode,
      ReasonCode,
      RemarksTxt,
      HSNCode,
      DeliveryDocumentNumber,
      GLDesc,
      AccountGroup,
      AccountGroupDesc,
      shippingbillno,
      shippingbilldate,
      fobvalueofgoods,
      bankrealisatiocertificate,
      billofladding,
      panno,
      PlantName,
      PlantGSTIN,
      PlantSateCode,
      EwayBillNumber,
      EwayBillGenDate,
      IRNNumber,
      IRNDate,
      Transportername,
      vehicleNumber,
      InvDate,
      AckNumber,
      Freight,
      Discount,
      case
      when waers = 'USD'
      then
          cast(
              Discount / ExchangeRate
              as abap.dec(16,2)
          )
      else
          cast(Discount  as abap.dec(16,2))
      end as disffc,
      Packing,
      Itemleveldis,

      case
      when GSTIN is initial
      then 'Unregisered'
      else 'Registered'
      end as GSTPartyType,
      case AccountingDocumentType
    when 'DG' then 'Customer credit memo'
    when 'DR' then 'Customer invoice'
    when 'ZC' then 'Customer CN Non GST'
    when 'ZD' then 'Customer DN Non GST'
    else 'Other'
end as AccountingDocumentTypeDesc,
      case
      when PlantSateCode = CustomerSateCode
      then 'IntraState'
      when PlantSateCode <> CustomerSateCode
      then 'InterState'
      else ' '
      end as SalesType,

      case
      when CustomerSateCode is initial
      then 'B2C'
      else 'B2B'
      end as Section2,

      case
      when waers = 'USD'
      then
          cast(
              GrossAmtinINR / ExchangeRate
              as abap.dec(16,2)
          )
      else
          cast(GrossAmtinINR as abap.dec(16,2))
      end as ItemAmt,

      case
      when waers = 'USD'
      then
          cast(
              Freight / ExchangeRate
              as abap.dec(16,2)
          )
      else
          cast(Freight  as abap.dec(16,2))
      end as freightffc,

      case
      when waers = 'USD'
      then
          cast(
               Packing / ExchangeRate
              as abap.dec(16,2)
          )
      else
          cast( Packing  as abap.dec(16,2))
      end as packffc
}
