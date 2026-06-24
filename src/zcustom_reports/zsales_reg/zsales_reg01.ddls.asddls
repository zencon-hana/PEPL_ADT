@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Sales Register Report'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZSALES_REG01
  as select from    I_BillingDocumentItem          as a
    left outer join I_SalesDocumentItem            as b        on  a.SalesDocument     = b.SalesDocument
                                                               and a.SalesDocumentItem = b.SalesDocumentItem // added by AS on 29:05:2026

    left outer join I_ProductDescription           as c        on a.Product = c.Product

    left outer join I_DeliveryDocument             as e        on  a.ReferenceSDDocument = e.DeliveryDocument
                                                               and a.Plant               = e.ShippingPoint

    left outer join I_Customer                     as f        on a.SoldToParty = f.Customer


    left outer join I_Customer                     as ab       on a.ShipToParty = ab.Customer

    left outer join I_MaterialDocumentItem_2       as ac       on  a.ReferenceSDDocument       = ac.DeliveryDocument
                                                               and a.ReferenceSDDocumentItem   = ac.DeliveryDocumentItem // added by AS on 29:05:2026
                                                               and ac.ReversedMaterialDocument is initial

    left outer join I_MaterialDocumentHeader_2     as g        on ac.MaterialDocument = g.MaterialDocument

    left outer join I_BillingDocItemPrcgElmntBasic as k        on  a.BillingDocument     = k.BillingDocument
                                                               and a.BillingDocumentItem = k.BillingDocumentItem
                                                               and k.ConditionType       = 'ZR00'

    left outer join I_BillingDocItemPrcgElmntBasic as l        on  a.BillingDocument     = l.BillingDocument
                                                               and a.BillingDocumentItem = l.BillingDocumentItem
                                                               and l.ConditionType       = 'JOCG'

    left outer join I_BillingDocItemPrcgElmntBasic as m        on  a.BillingDocument     = m.BillingDocument
                                                               and a.BillingDocumentItem = m.BillingDocumentItem
                                                               and m.ConditionType       = 'JOSG'

    left outer join I_BillingDocItemPrcgElmntBasic as n        on  a.BillingDocument     = n.BillingDocument
                                                               and a.BillingDocumentItem = n.BillingDocumentItem
                                                               and n.ConditionType       = 'JOIG'

    left outer join I_BillingDocItemPrcgElmntBasic as i        on  a.BillingDocument     = i.BillingDocument
                                                               and a.BillingDocumentItem = i.BillingDocumentItem
                                                               and i.ConditionType       = 'ZTCS'

    left outer join I_BillingDocument              as O        on a.BillingDocument = O.BillingDocument

    left outer join zgrn_upld                      as P        on O.DocumentReferenceID = P.vbeln
                                                               or O.BillingDocument     = P.vbeln

    left outer join I_Product                      as q        on a.Product = q.Product

    left outer join I_SalesDocument                as r        on a.SalesDocument = r.SalesDocument

  //    left outer join zedi_upld                      as s        on s.odnno = O.DocumentReferenceID
    left outer join zasn_response                  as s        on s.vbeln = O.DocumentReferenceID

    left outer join I_IN_ElectronicDocTransptRegn  as t        on a.BillingDocument = t.ElectronicDocSourceKey

    left outer join I_IN_ElectronicDocInvoice      as u        on u.ElectronicDocSourceKey = a.BillingDocument

    left outer join I_JournalEntry                 as V        on a.BillingDocument = V.OriginalReferenceDocument

    left outer join I_ProductPlantBasic            as w        on  q.Product = w.Product
                                                               and a.Plant   = w.Plant

    left outer join I_BillingDocumentItem          as x        on  a.BillingDocument             = x.BillingDocument
                                                               and a.BillingDocumentItem         = x.BillingDocumentItem
                                                               and x.ReferenceSDDocumentCategory = 'J'

    left outer join I_OperationalAcctgDocItem      as y        on  V.AccountingDocument     = y.AccountingDocument
                                                               and y.AccountingDocumentItem = '002'
                                                               and y.AccountingDocumentType = 'RV'
                                                               and y.FiscalYear             = V.FiscalYear

    left outer join I_GLAccountText                as z        on y.GLAccount = z.GLAccount

    left outer join I_ProductSalesDelivery         as h        on  q.Product             = h.Product
                                                               and a.SalesOrganization   = h.ProductSalesOrg
                                                               and a.DistributionChannel = h.ProductDistributionChnl

    left outer join I_MatlAccountAssignmentGroupT  as j        on h.AccountDetnProductGroup = j.MatlAccountAssignmentGroup

    left outer join zsls_exp                       as d        on a.BillingDocument = d.belnr

    left outer join ztrip_hdr                      as aa       on aa.vbeln = a.BillingDocument

    left outer join I_BuPaIdentification           as ff       on  f.Customer              = ff.BusinessPartner
                                                               and ff.BPIdentificationType = 'PAN'

    left outer join I_Plant                        as _plant   on _plant.Plant = a.Plant

    left outer join I_BusinessPlace                as _buplace on _buplace.BusinessPlace = a.Plant

    left outer join ZZEINV_COCKPIT_I               as _einv    on  _einv.Docno   = a.BillingDocument
                                                               and _einv.DocYear = V.FiscalYear

{
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_BillingDocumentStdVH', element: 'BillingDocument' }}]
  key a.BillingDocument                                                                                                                                                                                                                                                                                                                                                                                    as BillingNumber,
  key a.BillingDocumentItem                                                                                                                                                                                                                                                                                                                                                                                as Item,
  key ac.MaterialDocument                                                                                                                                                                                                                                                                                                                                                                                  as MaterialDocument,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_PlantStdVH', element: 'Plant' }}]
  key a.Plant                                                                                                                                                                                                                                                                                                                                                                                              as Plant,
      @UI.hidden: true
      a.CreationDate                                                                                                                                                                                                                                                                                                                                                                                       as BillingDocDate,
      V.FiscalYear,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_ProductStdVH', element: 'Product' }}]
      a.Product                                                                                                                                                                                                                                                                                                                                                                                            as material,
      //      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZF4SLS_REG04', element: 'Division' }}]
      a.Division                                                                                                                                                                                                                                                                                                                                                                                           as Division,
      a.ProfitCenter                                                                                                                                                                                                                                                                                                                                                                                       as ProfitCenter,
      a.TransactionCurrency                                                                                                                                                                                                                                                                                                                                                                                as Currency,
      a.ControllingArea                                                                                                                                                                                                                                                                                                                                                                                    as ControllingArea,
      a.SalesOrganization                                                                                                                                                                                                                                                                                                                                                                                  as SalesOrganization,
      //      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZF4SLS_REG03', element: 'DistributionChannel' }}]
      a.DistributionChannel                                                                                                                                                                                                                                                                                                                                                                                as DistributionChannel,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_BillingDocumentTypeStdVH', element: 'BillingDocumentType' }}]
      a.BillingDocumentType                                                                                                                                                                                                                                                                                                                                                                                as BillingType,
      a.BillingDocumentDate                                                                                                                                                                                                                                                                                                                                                                                as DocDate,
      a.TaxCode                                                                                                                                                                                                                                                                                                                                                                                            as TaxCode,
      a.ShipToParty                                                                                                                                                                                                                                                                                                                                                                                        as ShipToParty,
      ab.CustomerName                                                                                                                                                                                                                                                                                                                                                                                      as ShipToPartyName,
      b.UnderlyingPurchaseOrderItem                                                                                                                                                                                                                                                                                                                                                                        as POLineItemNumber,
      b.SalesDocument                                                                                                                                                                                                                                                                                                                                                                                      as SalesDocument,
      c.ProductDescription                                                                                                                                                                                                                                                                                                                                                                                 as MaterialDescription,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_Customer_VH', element: 'Customer' }}]
      f.Customer                                                                                                                                                                                                                                                                                                                                                                                           as Customer,
      f.CustomerName                                                                                                                                                                                                                                                                                                                                                                                       as NameofCustomer,
      f.TaxNumber3,
      ff.BPIdentificationNumber                                                                                                                                                                                                                                                                                                                                                                            as panno,
      f.Country                                                                                                                                                                                                                                                                                                                                                                                            as Country,
      V.AccountingDocumentType                                                                                                                                                                                                                                                                                                                                                                             as DocumentType,
      V.AccountingDocument                                                                                                                                                                                                                                                                                                                                                                                 as DocumentNumber,
      g.ReferenceDocument                                                                                                                                                                                                                                                                                                                                                                                  as Reference,
      k.ConditionCurrency                                                                                                                                                                                                                                                                                                                                                                                  as waers,
      cast(l.ConditionRateValue as abap.fltp(16,2))                                                                                                                                                                                                                                                                                                                                                        as cgst_per,
      cast(l.ConditionAmount as abap.dec(16,2))                                                                                                                                                                                                                                                                                                                                                            as cgst_amount,
      @UI.hidden: true
      l.ConditionType                                                                                                                                                                                                                                                                                                                                                                                      as CGST,
      cast(m.ConditionRateValue as abap.fltp(16,2))                                                                                                                                                                                                                                                                                                                                                        as sgst_per,
      cast(m.ConditionAmount as abap.dec(16,2))                                                                                                                                                                                                                                                                                                                                                            as sgst_amount,
      @UI.hidden: true
      m.ConditionType                                                                                                                                                                                                                                                                                                                                                                                      as SGST,
      cast(n.ConditionRateValue as abap.fltp(16,2))                                                                                                                                                                                                                                                                                                                                                        as igst_per,
      cast(n.ConditionAmount as abap.dec(16,2))                                                                                                                                                                                                                                                                                                                                                            as igst_amount,
      @UI.hidden: true
      n.ConditionType                                                                                                                                                                                                                                                                                                                                                                                      as IGST,
      P.grnno                                                                                                                                                                                                                                                                                                                                                                                              as GRNNO,
      P.grndt                                                                                                                                                                                                                                                                                                                                                                                              as GRNDate,
      P.grqty                                                                                                                                                                                                                                                                                                                                                                                              as GRN_QTY,
      P.acqty                                                                                                                                                                                                                                                                                                                                                                                              as GRAcceptedQty,
      P.rjqty                                                                                                                                                                                                                                                                                                                                                                                              as GRRejectedQty,
      q.ProductType                                                                                                                                                                                                                                                                                                                                                                                        as MaterialType,
      r.PurchaseOrderByCustomer                                                                                                                                                                                                                                                                                                                                                                            as PurchaseOrderNumber,
      r.CustomerPurchaseOrderDate                                                                                                                                                                                                                                                                                                                                                                          as PurchaseOrderDate,
      b.MaterialByCustomer                                                                                                                                                                                                                                                                                                                                                                                 as CustomerMateriaNumber,
      s.asnno                                                                                                                                                                                                                                                                                                                                                                                              as EDI,
      _einv.EwayBillNo                                                                                                                                                                                                                                                                                                                                                                                     as EwayBillNumber,
      t.IN_EDocEWbillCreateTime                                                                                                                                                                                                                                                                                                                                                                            as EwayBillGenTime,
      t.IN_EDocEWbillCancRsnCode                                                                                                                                                                                                                                                                                                                                                                           as IN_EDocEWbillCancRsnCode,
      _einv.EwayErdat                                                                                                                                                                                                                                                                                                                                                                                      as EwayBillGenDate,
      //      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZF4SLS_REG05', element: 'InvoiceNumber' }}]
      O.DocumentReferenceID                                                                                                                                                                                                                                                                                                                                                                                as InvoiceNumber,
      //      u.IN_ElectronicDocInvcRefNmbr                                                                                                                                                                                                                                                                                                                                                                        as IRNNumber,
      _einv.Irn                                                                                                                                                                                                                                                                                                                                                                                            as IRNNumber,
      u.IN_ElectronicDocCancReasonCode                                                                                                                                                                                                                                                                                                                                                                     as ReasonCode,
      u.IN_EDocCancelRemarksTxt                                                                                                                                                                                                                                                                                                                                                                            as RemarksTxt,
      //      u.IN_ElectronicDocAcknDate                                                                                                                                                                                                                                                                                                                                                                           as IRNDate,
      _einv.AckDate                                                                                                                                                                                                                                                                                                                                                                                        as IRNDate,
      u.IN_ElectronicDocAcknTime                                                                                                                                                                                                                                                                                                                                                                           as IRNTime,
      //      e.YY1_TransporterName_DLH                                                                                                                                                                                                                                                                                                                                                                            as Transportername,
      _einv.TransporterName                                                                                                                                                                                                                                                                                                                                                                                as Transportername,
      e.YY1_VehicleNumber_DLH                                                                                                                                                                                                                                                                                                                                                                              as vehicleNumber,
      u.IN_ElectronicDocAcknDate                                                                                                                                                                                                                                                                                                                                                                           as InvDate,
      a.BaseUnit                                                                                                                                                                                                                                                                                                                                                                                           as meins,
      cast(a.BillingQuantity as abap.dec(16,2))                                                                                                                                                                                                                                                                                                                                                            as DeliveryQuantity,
      f.TaxNumber3                                                                                                                                                                                                                                                                                                                                                                                         as GSTIN,
      f.CityName                                                                                                                                                                                                                                                                                                                                                                                           as City,
      // b.YY1_UnloadingPoint_SDI                                                                                                                                                                                                                                                                                                                                                                             as UnloadingPont, //COMMENTED BY AS 29:05:2026
      ab.TaxNumber3                                                                                                                                                                                                                                                                                                                                                                                        as ShiptopartyGSTIN,
      f.PostalCode                                                                                                                                                                                                                                                                                                                                                                                         as PostalCode,
      f.StreetName                                                                                                                                                                                                                                                                                                                                                                                         as Street,

      case a.DistributionChannel
      when '10' then 'DOMESTIC'
      when '20' then 'EXPORTS'
      when '30' then 'OTHERS'
      when '40' then 'DEALERS'
      else ''
      end                                                                                                                                                                                                                                                                                                                                                                                                  as DistributionChannelDescription,

      a.AdditionalMaterialGroup1                                                                                                                                                                                                                                                                                                                                                                           as ProductType,
      a.AdditionalMaterialGroup2                                                                                                                                                                                                                                                                                                                                                                           as Make,
      e.YY1_PackingDetails_DLH                                                                                                                                                                                                                                                                                                                                                                             as PackingDetails,
      O.YY1_remark_BDH                                                                                                                                                                                                                                                                                                                                                                                     as Remark,
      case a.Division
      when '10' then 'OEM'
      when '30' then 'CONT. MANUFACTURING'
      when '40' then 'AFTER MARKET'
      when '50' then 'HI-POT'
      when '60' then 'RETAIL'
      when '70' then 'OTHERS'
      when '20' then 'EXPORTS'
      when '80' then 'FREE OF CHARGE'
      when '90' then 'SCRAP SALE'
      else ''
      end                                                                                                                                                                                                                                                                                                                                                                                                  as DivisionDesc,

      case f.Region
      when 'AN' then '35'
      when 'AP' then '37'
      when 'AR' then '12'
      when 'AS' then '18'
      when 'BR' then '10'
      when 'CG' then '22'
      when 'CH' then '04'
      when 'DH' then '26'
      when 'DL' then '07'
      when 'GA' then '30'
      when 'GJ' then '24'
      when 'HP' then '02'
      when 'HR' then '06'
      when 'JH' then '20'
      when 'JK' then '01'
      when 'KA' then '29'
      when 'KL' then '32'
      when 'LA' then '38'
      when 'LD' then '31'
      when 'MH' then '27'
      when 'ML' then '17'
      when 'MN' then '14'
      when 'MP' then '23'
      when 'MZ' then '15'
      when 'NL' then '13'
      when 'OD' then '21'
      when 'PB' then '03'
      when 'PY' then '34'
      when 'RJ' then '08'
      when 'SK' then '11'
      when 'TN' then '33'
      when 'TR' then '16'
      when 'TS' then '36'
      when 'UK' then '05'
      when 'UP' then '09'
      when 'WB' then '19'
      else '00'
      end                                                                                                                                                                                                                                                                                                                                                                                                  as StateCode,

      case f.Region
      when 'AN' then 'ANDAMAN AND NICOBAR ISLANDS'
      when 'AP' then 'ANDHRA PRADESH'
      when 'AR' then 'ARUNACHAL PRADESH'
      when 'AS' then 'ASSAM'
      when 'BR' then 'BIHAR'
      when 'CG' then 'CHATTISGARH'
      when 'CH' then 'CHANDIGARH'
      when 'DH' then 'DADRA AND NAGAR HAVELI AND DAMAN AND DIU'
      when 'DL' then 'DELHI'
      when 'GA' then 'GOA'
      when 'GJ' then 'GUJRAT'
      when 'HP' then 'HIMACHAL PRADESH'
      when 'HR' then 'HARYANA'
      when 'JH' then 'JHARKHAND'
      when 'JK' then 'JAMMU AND KASHMIR'
      when 'KA' then 'KARNATAKA'
      when 'KL' then 'KERALA'
      when 'LA' then 'LADAKH'
      when 'LD' then 'LAKSHADWEEP'
      when 'MH' then 'MAHARASHTRA'
      when 'ML' then 'MEGHALAYA'
      when 'MN' then 'MANIPUR'
      when 'MP' then 'MADHYA PRADESH'
      when 'MZ' then 'MIZORAM'
      when 'NL' then 'NAGALAND'
      when 'OD' then 'ODISHA'
      when 'PB' then 'PUNJAB'
      when 'PY' then 'PUDUCHERRY'
      when 'RJ' then 'RAJASTHAN'
      when 'SK' then 'SIKKIM'
      when 'TN' then 'TAMIL NADU'
      when 'TR' then 'TRIPURA'
      when 'TS' then 'TELANGANA'
      when 'UK' then 'UTTARAKHAND'
      when 'UP' then 'UTTAR PRADESH'
      when 'WB' then 'WEST BENGAL'
      else ''
      end                                                                                                                                                                                                                                                                                                                                                                                                  as StatecodeDesc,

      case a.AdditionalMaterialGroup1
      when 'AX' then 'Axle'
      when 'BC' then 'Bell Crank'
      when 'BR' then 'Bracket'
      when 'CAS' then 'Carrier assly'
      when 'CS' then 'Center Stand'
      when 'DIS' then 'Distance Tube'
      when 'FRK' then 'Fork Assly'
      when 'GF' then 'Grip Frame'
      when 'HB' then 'Handle Bar'
      when 'HU' then 'Hugger'
      when 'LG' then 'Leg Guard'
      when 'NH' then 'Navi Halte'
      when 'PC' then 'Packing Crate'
      when 'SA' then 'Swing Arm'
      when 'SG' then 'Sari Guard'
      when 'SS' then 'Side Stand'
      when 'STR' then 'Stairing Column'
      when 'TA' then 'Trailing Arm'
      when 'TR' then 'Torque Rod'
      else ''
      end                                                                                                                                                                                                                                                                                                                                                                                                  as ProductTypeDesc,

      case  a.AdditionalMaterialGroup2
      when 'BOX' then 'Boxer'
      when 'BRZ' then 'Bruzer'
      when 'COM' then 'Compact'
      when 'CRG' then 'Cargo'
      when 'CT' then 'Ct100'
      when 'DIS' then 'Discover'
      when 'ERI' then 'E Rick'
      when 'MAX' then 'Maxima'
      when 'OE' then 'Other Export'
      when 'OPT' then 'Optima'
      when 'PLA' then 'Platina'
      when 'PUL' then 'Pulsar'
      when 'QUT' then 'Pulsar'
      when 'V15' then 'Vikrant C101'
      when 'XCD' then 'XCD'
      else ''
      end                                                                                                                                                                                                                                                                                                                                                                                                  as MakeDesc,

      cast(k.ConditionRateAmount as abap.dec(16,2))                                                                                                                                                                                                                                                                                                                                                        as BasicRate,
      cast(k.ConditionAmount as abap.dec(16,2))                                                                                                                                                                                                                                                                                                                                                            as BasicValue,
      cast(i.ConditionAmount as abap.dec(16,2))                                                                                                                                                                                                                                                                                                                                                            as TCSAmount,
      cast(i.ConditionRateValue as abap.dec(16,2))                                                                                                                                                                                                                                                                                                                                                         as TCS_per,
      cast(r.PriceDetnExchangeRate as abap.dec(16,2))                                                                                                                                                                                                                                                                                                                                                      as ExchngeRate,
      w.ConsumptionTaxCtrlCode                                                                                                                                                                                                                                                                                                                                                                             as HSNCode,

      case  q.ProductType
       when 'ROH' then 'Raw Materials'
       when 'ZBOI' then 'Boughout Materials'
       when 'HIBE' then 'Operating Supplies'
       when 'ERSA' then 'Spare Parts'
       when 'VERP' then 'Packinging'
       when 'ZCAP' then 'Capital Goods'
       when 'HALB' then 'Semifinished Products'
       when 'FERT' then 'Finished Materials'
       when 'ZRMS' then 'Raw Material Sales'
       when 'ZNRM' then 'Non Valuated Raw Materials'
       when 'ZNSF' then 'Non Valuated SF Materials'
       when 'ZNFG' then 'Non Valuated FG Materials'
       when 'ABF' then 'Scrap'
       when 'LOAN' then 'Loan Tooling Non Valuated'
       when 'SERV' then 'Service'
       when 'ZB2S' then 'Non Valuated B2S2 Material'
       else ''
       end                                                                                                                                                                                                                                                                                                                                                                                                 as MaterialTypeDesc,

      case a.TaxCode
      when 'S1' then 'OUTPUT Tax 0%'
      when 'S2' then 'OUTPUT(0.1%) CGST 0.05% + SGST 0.05%'
      when 'S3' then 'OUTPUT CGST 2.5% + SGST 2.5%'
      when 'S4' then 'OUTPUT CGST 6% + SGST 6%'
      when 'S5' then 'OUTPUT CGST 9% + SGST 9%'
      when 'S6' then 'OUTPUT CGST 14% + SGST 14%'
      when 'S7' then 'OUTPUT IGST 5%'
      when 'S8' then 'OUTPUT IGST 12%'
      when 'S9' then 'OUTPUT IGST 18%'
      when 'SA' then 'OUTPUT IGST 28% '

      when 'A0' then 'Zero Output Tax / Exempted Sale'
      when 'A1' then 'Output - SGST & CGST 5% Domestic'
      when 'A2' then 'Output - SGST & CGST 12% Domestic'
      when 'A3' then 'Output - SGST & CGST 18% Domestic'
      when 'A4' then 'Output - SGST & CGST 28% Domestic'
      when 'A5' then 'Output - IGST 5% Domestic'
      when 'A6' then 'Output - IGST 12% Domestic'
      when 'A7' then 'Output - IGST 18% Domestic'
      when 'A8' then 'Output - IGST 28% Domestic'
      when 'E1' then 'Output - IGST 5% Exports'
      when 'E2' then 'Output - IGST 12% Exports'
      when 'E3' then 'Output - IGST 18% Exports'
      when 'E4' then 'Output - IGST 28% Exports'
      else ''
      end                                                                                                                                                                                                                                                                                                                                                                                                  as TaxCodeDesc,

      d.portcd                                                                                                                                                                                                                                                                                                                                                                                             as Portcd,
      d.shippingbillno                                                                                                                                                                                                                                                                                                                                                                                     as shippingbillno,
      d.shippingbilldate                                                                                                                                                                                                                                                                                                                                                                                   as shippingbilldate,
      cast(d.fobvalueofgoods as abap.dec(16,2))                                                                                                                                                                                                                                                                                                                                                            as fobvalueofgoods,
      d.bankrealisatiocertificate                                                                                                                                                                                                                                                                                                                                                                          as bankrealisatiocertificate,
      d.billofladding                                                                                                                                                                                                                                                                                                                                                                                      as billofladding,
      x.ReferenceSDDocument                                                                                                                                                                                                                                                                                                                                                                                as DeliveryDocumentNumber,
      y.GLAccount                                                                                                                                                                                                                                                                                                                                                                                          as GLAccount,
      z.GLAccountLongName                                                                                                                                                                                                                                                                                                                                                                                  as GLDesc,
      h.AccountDetnProductGroup                                                                                                                                                                                                                                                                                                                                                                            as AccountGroup,
      j.MatlAccountAssignmentGroupName                                                                                                                                                                                                                                                                                                                                                                     as AccountGroupDesc,
      aa.acknumber                                                                                                                                                                                                                                                                                                                                                                                         as AckNumber,
      @Aggregation.default: #SUM
      cast(coalesce(get_numeric_value(k.ConditionAmount),0) as abap.dec( 16, 2 )) + cast(coalesce(get_numeric_value(l.ConditionAmount),0) as abap.dec( 16, 2 )) + cast(coalesce(get_numeric_value(m.ConditionAmount),0) as abap.dec( 16, 2 )) + cast(coalesce(get_numeric_value(n.ConditionAmount), 0) as abap.dec( 16, 2 )) + cast(coalesce(get_numeric_value(i.ConditionAmount),0) as abap.dec( 16, 2 )) as GrossAmtinINR,
      _plant.PlantName,
      _buplace.IN_GSTIdentificationNumber                                                                                                                                                                                                                                                                                                                                                                  as PlantGSTIN,
      substring( _buplace.IN_GSTIdentificationNumber, 1, 2 )                                                                                                                                                                                                                                                                                                                                               as PlantSateCode,
      substring( f.TaxNumber3, 1, 2 )                                                                                                                                                                                                                                                                                                                                                                      as CustomerSateCode

}
where
      V.AccountingDocument is not initial
  and a.BillingQuantity    > 0
