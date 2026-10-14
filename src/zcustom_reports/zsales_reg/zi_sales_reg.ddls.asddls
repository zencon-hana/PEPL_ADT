@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - Sales Register'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_SALES_REG
  as select from    I_OperationalAcctgDocItem      as opp

    left outer join I_OperationalAcctgDocItem      as opp1       on  opp.AccountingDocument                 =  opp1.AccountingDocument
                                                                 and opp.FiscalYear                         =  opp1.FiscalYear
                                                                 and opp.CompanyCode                        =  opp1.CompanyCode
                                                                 and (
                                                                    opp1.AccountingDocumentItemType         =  'W'
                                                                    //                                                                           or b.CostCenter                 is not initial
                                                                    or opp1.AccountingDocumentItemType      =  'M'
                                                                    or opp1.AccountingDocumentItem          =  '002'
                                                                    //                                                                    or opp1.AccountingDocumentItem          = '003'
                                                                    or opp1.AccountingDocumentItemType      =  'F'
                                                                    or(
                                                                      opp1.FinancialAccountType             =  'S'
                                                                      and opp1.FinancialAccountType         <> 'D'
                                                                      and opp1.AccountingDocumentItemType   <> 'T'
                                                                      and (opp1.AccountingDocumentType = 'DG'
                                                                      or opp1.AccountingDocumentType = 'DR'
                                                                      or opp1.AccountingDocumentType = 'ZD'
                                                                      or opp1.AccountingDocumentType = 'ZC')
                                                                    )
                                                                    //                                                                    or (opp.AccountingDocumentItemType <> 'T'
                                                                    //                                                                    and opp1.FinancialAccountType = 'S')
                                                                    or(
                                                                      opp1.AccountingDocumentItemType       =  'S'
                                                                      and opp1.TransactionTypeDetermination =  'KBS'
                                                                      //                                                                                   or b.TransactionTypeDetermination  = 'RKA'
                                                                    )
                                                                  )

    left outer join I_JournalEntry                 as jour       on  jour.AccountingDocument     = opp.AccountingDocument
                                                                 and jour.FiscalYear             = opp.FiscalYear
                                                                 and jour.AccountingDocumentType = opp.AccountingDocumentType

    left outer join I_BillingDocument              as bill       on  bill.AccountingDocument = opp.AccountingDocument
                                                                 and bill.FiscalYear         = opp.FiscalYear

    left outer join I_BillingDocumentItem          as billitem   on  billitem.BillingDocument = bill.BillingDocument
                                                                 and billitem.BillingQuantity > 0
  //                                                               and billitem.BillingDocumentItem = opp.
  //                                                                and billitem.Plant           = opp.Plant

    left outer join I_SalesDocumentItem            as sales      on  sales.SalesDocument     = billitem.SalesDocument
                                                                 and sales.SalesDocumentItem = billitem.SalesDocumentItem

    left outer join I_ProductDescription           as proddesc   on proddesc.Product = billitem.Product

    left outer join I_DeliveryDocument             as del        on  billitem.ReferenceSDDocument = del.DeliveryDocument
                                                                 and billitem.Plant               = del.ShippingPoint

    left outer join I_Customer                     as cust       on billitem.SoldToParty = cust.Customer

    left outer join I_Customer                     as cust1      on opp1.Customer = cust1.Customer

    left outer join I_MaterialDocumentItem_2       as matitem    on  billitem.ReferenceSDDocument     = matitem.DeliveryDocument
                                                                 and billitem.ReferenceSDDocumentItem = matitem.DeliveryDocumentItem // added by AS on 29:05:2026
                                                                 and matitem.ReversedMaterialDocument is initial

    left outer join I_MaterialDocumentHeader_2     as mathead    on matitem.MaterialDocument = mathead.MaterialDocument

    left outer join I_BillingDocItemPrcgElmntBasic as bilbasic1  on  billitem.BillingDocument     = bilbasic1.BillingDocument
                                                                 and billitem.BillingDocumentItem = bilbasic1.BillingDocumentItem
                                                                 and (
                                                                    bilbasic1.ConditionType       = 'ZR00'
                                                                    or bilbasic1.ConditionType    = 'ZPR0'

                                                                  )

    left outer join I_BillingDocItemPrcgElmntBasic as bilbasic2  on  billitem.BillingDocument     = bilbasic2.BillingDocument
                                                                 and billitem.BillingDocumentItem = bilbasic2.BillingDocumentItem
                                                                 and bilbasic2.ConditionType      = 'JOCG'

    left outer join I_OperationalAcctgDocItem      as opp2       on  opp.AccountingDocument            = opp2.AccountingDocument
                                                                 and opp.FiscalYear                    = opp2.FiscalYear
                                                                 and opp.CompanyCode                   = opp2.CompanyCode
                                                                 and opp2.TransactionTypeDetermination = 'JOC'
                                                                 and opp1.TaxItemGroup                 = opp2.TaxItemGroup

    left outer join I_BillingDocItemPrcgElmntBasic as bilbasic3  on  billitem.BillingDocument     = bilbasic3.BillingDocument
                                                                 and billitem.BillingDocumentItem = bilbasic3.BillingDocumentItem
                                                                 and bilbasic3.ConditionType      = 'JOSG'

    left outer join I_OperationalAcctgDocItem      as opp3       on  opp.AccountingDocument            = opp3.AccountingDocument
                                                                 and opp.FiscalYear                    = opp3.FiscalYear
                                                                 and opp.CompanyCode                   = opp3.CompanyCode
                                                                 and opp3.TransactionTypeDetermination = 'JOS'
                                                                 and opp1.TaxItemGroup                 = opp3.TaxItemGroup


    left outer join I_BillingDocItemPrcgElmntBasic as bilbasic4  on  billitem.BillingDocument     = bilbasic4.BillingDocument
                                                                 and billitem.BillingDocumentItem = bilbasic4.BillingDocumentItem
                                                                 and bilbasic4.ConditionType      = 'JOIG'

    left outer join I_OperationalAcctgDocItem      as opp4       on  opp.AccountingDocument              = opp4.AccountingDocument
                                                                 and opp.FiscalYear                      = opp4.FiscalYear
                                                                 and opp.CompanyCode                     = opp4.CompanyCode
                                                                 and (
                                                                    opp4.TransactionTypeDetermination    = 'JII'
                                                                  or  opp4.TransactionTypeDetermination    = 'JOI'
                                                                    
                                                                    or opp4.TransactionTypeDetermination = 'JIM'
                                                                  )
                                                                 and opp1.TaxItemGroup                   = opp4.TaxItemGroup

    left outer join zz1_tax_code1                  as tax        on opp1.TaxCode = tax.tax_code

    left outer join I_BillingDocItemPrcgElmntBasic as bilbasic5  on  billitem.BillingDocument     = bilbasic5.BillingDocument
                                                                 and billitem.BillingDocumentItem = bilbasic5.BillingDocumentItem
                                                                 and bilbasic5.ConditionType      = 'ZTCS'

    left outer join zgrn_upld                      as zgrn       on bill.DocumentReferenceID = zgrn.vbeln
                                                                 or bill.BillingDocument     = zgrn.vbeln

    left outer join I_Product                      as prod       on prod.Product = billitem.Product

    left outer join I_SalesDocument                as sdoc       on sdoc.SalesDocument = billitem.SalesDocument

    left outer join I_BillingDocumentPartner       as _portcode  on  billitem.BillingDocument  = _portcode.BillingDocument
                                                                 and _portcode.PartnerFunction = 'Z1'

    left outer join zasn_response                  as zasn       on zasn.vbeln = bill.DocumentReferenceID

    left outer join I_IN_ElectronicDocTransptRegn  as zedoc      on billitem.BillingDocument = zedoc.ElectronicDocSourceKey

    left outer join I_IN_ElectronicDocInvoice      as zeinv      on zeinv.ElectronicDocSourceKey = billitem.BillingDocument

    left outer join I_ProductPlantBasic            as prodplant  on  billitem.Product = prodplant.Product
                                                                 and billitem.Plant   = prodplant.Plant

    left outer join I_ProductPlantBasic            as prodplant1 on  opp.Product = prodplant1.Product
                                                                 and opp.Plant   = prodplant1.Plant

    left outer join I_BillingDocumentItem          as billitem1  on  billitem.BillingDocument                = billitem1.BillingDocument
                                                                 and billitem.BillingDocumentItem            = billitem1.BillingDocumentItem
                                                                 and (
                                                                    billitem1.ReferenceSDDocumentCategory    = 'J'
                                                                    or billitem1.ReferenceSDDocumentCategory = 'T'
                                                                  )

    left outer join I_GLAccountText                as GLtxt      on GLtxt.GLAccount = opp.GLAccount

    left outer join I_ProductSalesDelivery         as prodsale   on  billitem.Product             = prodsale.Product
                                                                 and billitem.SalesOrganization   = prodsale.ProductSalesOrg
                                                                 and billitem.DistributionChannel = prodsale.ProductDistributionChnl

    left outer join zsls_exp                       as zsls       on billitem.BillingDocument = zsls.belnr

    left outer join I_BuPaIdentification           as custpan    on  opp.Customer                 = custpan.BusinessPartner
                                                                 and custpan.BPIdentificationType = 'PAN'

    left outer join I_Plant                        as plant      on plant.Plant = billitem.Plant

    left outer join I_Plant                        as plant1     on plant1.Plant = opp.Plant

    left outer join I_BusinessPlace                as buplace    on buplace.BusinessPlace = billitem.Plant

    left outer join I_BusinessPlace                as buplace1   on buplace1.BusinessPlace = opp.Plant

    left outer join zzeinv_cockpit                 as einv       on  einv.docno    = billitem.BillingDocument
                                                                 and einv.doc_year = jour.FiscalYear
                                                                 and einv.doc_type = billitem.BillingDocumentType

    left outer join I_BillingDocItemPrcgElmntBasic as fre        on  billitem.BillingDocument     = fre.BillingDocument //Added on 16.07.2026
                                                                 and billitem.BillingDocumentItem = fre.BillingDocumentItem
                                                                 and (
                                                                    fre.ConditionType             = 'ZFRP'
                                                                    or fre.ConditionType          = 'ZFRV'
                                                                    or fre.ConditionType          = 'ZRDF'
                                                                    or fre.ConditionType          = 'ZAIR'
                                                                    or fre.ConditionType          = 'ZSEA'
                                                                    or fre.ConditionType          = 'ZCOR'
                                                               
                                                                    
                                                                    //                                                                   or fre.ConditionType          = 'ZAIR'
                                                                    //                                                                   or fre.ConditionType          = 'ZCOR'
                                                                    //                                                                   or fre.ConditionType          = 'ZRDF'
                                                                    //                                                                   or fre.ConditionType          = 'ZSEA'
                                                                  )

    left outer join I_BillingDocItemPrcgElmntBasic as dis        on  billitem.BillingDocument     = dis.BillingDocument  //Added on 16.07.2026
                                                                 and billitem.BillingDocumentItem = dis.BillingDocumentItem
                                                                 and (
                                                                    dis.ConditionType             = 'ZHDP'
                                                                    or dis.ConditionType          = 'ZHDV'
                                                                  )

    left outer join I_BillingDocItemPrcgElmntBasic as pack       on  billitem.BillingDocument     = pack.BillingDocument //Added on 16.07.2026
                                                                 and billitem.BillingDocumentItem = pack.BillingDocumentItem
                                                                 and (
                                                                    pack.ConditionType            = 'ZPAP'
                                                                    or pack.ConditionType         = 'ZPAV'
                                                                  )

    left outer join I_BillingDocItemPrcgElmntBasic as itemdis    on  billitem.BillingDocument     = itemdis.BillingDocument //Added on 16.07.2026
                                                                 and billitem.BillingDocumentItem = itemdis.BillingDocumentItem
                                                                 and (
                                                                    itemdis.ConditionType         = 'ZIDP'
                                                                    or itemdis.ConditionType      = 'ZIDV'
                                                                  )
      left outer join I_AccountingDocumentJournal(P_Language : $session.system_language )      as opp7       on  opp1.AccountingDocument              = opp7.AccountingDocument
                                                                 and opp1.FiscalYear                      = opp7.FiscalYear
                                                                 and opp1.CompanyCode                     = opp7.CompanyCode
                                                                 and ( opp7.AccountingDocumentType = 'DG'
                                                                         or opp7.AccountingDocumentType = 'ZC' )
                                                                 and opp7.AccountingDocumentItem = '001'    
                                                                 and opp7.Ledger = '0L'   
       
{
  key opp.AccountingDocument,
  key opp.AccountingDocumentItem,
  key bill.BillingDocument                                                                                  as BillingNumber,
  key billitem.BillingDocumentItem                                                                          as Item,
  key matitem.MaterialDocument                                                                              as MaterialDocument,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_ProductStdVH', element: 'Product' }}]
  key billitem.Material                                                                                     as material,
  key case when opp.Plant is not initial
      then opp.Plant
      else billitem.Plant
      end                                                                                                   as Plant,
  key opp.GLAccount                                                                                         as GLAccount,
      opp.FiscalYear,
      opp.CompanyCode,
      opp.AccountingDocumentType,
      opp.DocumentDate,
      opp.PostingDate,
      case jour.AccountingDocumentType
      when 'DG' then jour.AbsoluteExchangeRate
      when 'DR' then jour.AbsoluteExchangeRate
      when 'ZD' then jour.AbsoluteExchangeRate
      when 'ZC' then jour.AbsoluteExchangeRate
      when 'RV' then bill.AccountingExchangeRate
      else 0
      end                                                                                                   as ExchangeRate,
      opp.AdditionalCurrency1                                                                               as DocumentCurrency,
      opp.BusinessPlace,
      opp.CompanyCodeCurrency                                                                               as ReportingCurrency,
      jour.DocumentReferenceID                                                                              as Reference,
      jour.ExchangeRateType,
      bill.BillingDocumentType,
      bill.DocumentReferenceID                                                                              as InvoiceNumber,
      bill.YY1_remark_BDH                                                                                   as Remark,
      @UI.hidden: true
      billitem.CreationDate                                                                                 as BillingDocDate,

      //      V.FiscalYear,
      billitem.Division                                                                                     as Division,
      case when opp1.ProfitCenter is not initial
      then opp1.ProfitCenter
      else billitem.ProfitCenter
      end                                                                                                   as ProfitCenter,
      //billitem.TransactionCurrency                                  as Currency,
      case when opp1.CompanyCodeCurrency is not initial
      then opp1.CompanyCodeCurrency
      else case
      when billitem.TransactionCurrency <> 'INR'
      then 'INR'
      else
          billitem.TransactionCurrency
      end
      end                                                                                                   as Currency,
      case
      when billitem.TransactionCurrency = 'USD'
      then cast(
           cast(billitem.NetAmount as abap.dec(13,2)) *
           cast(jour.AbsoluteExchangeRate as abap.dec(16,2))
         as abap.dec(16,2) )
      else
           cast(billitem.NetAmount as abap.dec(13,2))
      end                                                                                                   as TaxableAmt,
       case 
      when opp.AccountingDocumentType = 'DG'
        or opp.AccountingDocumentType = 'DR'
        or opp.AccountingDocumentType = 'ZD'
        or opp.AccountingDocumentType = 'ZC'
     then 
      cast(opp1.AmountInCompanyCodeCurrency as abap.dec(16,3))   else cast( 0 as abap.dec(16,3))    end as TaxableAmt1,

      billitem.ControllingArea                                                                              as ControllingArea,
      billitem.SalesOrganization                                                                            as SalesOrganization,
      billitem.DistributionChannel                                                                          as DistributionChannel,
      @Consumption.valueHelpDefinition: [{ entity: { name: 'I_BillingDocumentTypeStdVH', element: 'BillingDocumentType' }}]
      billitem.BillingDocumentType                                                                          as BillingType,
      billitem.BillingDocumentDate                                                                          as DocDate,
      case when opp1.TaxCode is not initial
      then opp1.TaxCode
      else billitem.TaxCode
      end                                                                                                   as TaxCode,
      billitem.ShipToParty                                                                                  as ShipToParty,
      case when opp1.BaseUnit is not initial
      then opp1.BaseUnit
      else billitem.BaseUnit
      end                                                                                                   as meins,
      cast(billitem.BillingQuantity as abap.dec(16,2))                                                      as DeliveryQuantity,
     // cast(opp1.Quantity as abap.dec(16,2))                                                                 as Quantity,
      @Semantics.quantity.unitOfMeasure: 'MEINS' 
      opp1.Quantity                                                                  as Quantity,
      jour.DocumentDate as createdon,
     // @Semantics.quantity.unitOfMeasure: 'MEINS'
    /// opp1.QuantityInEntryUnit as qtyunit,
      case billitem.DistributionChannel
      when '10' then 'DOMESTIC'
      when '20' then 'EXPORTS'
      when '30' then 'OTHERS'
      when '40' then 'DEALERS'
      else ''
      end                                                                                                   as DistributionChannelDescription,

      billitem.AdditionalMaterialGroup1                                                                     as ProductType,
      billitem.AdditionalMaterialGroup2                                                                     as Make,
      case billitem.Division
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
      end                                                                                                   as DivisionDesc,

      case billitem.AdditionalMaterialGroup1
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
      end                                                                                                   as ProductTypeDesc,

      case  billitem.AdditionalMaterialGroup2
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
      end                                                                                                   as MakeDesc,

      case billitem.TaxCode
      when 'A0' then 'Zero Output Tax / Exempted Sale'
      when 'A1' then 'Output - SGST & CGST 5% Domestic'
      when 'A2' then 'Output - SGST & CGST 12% Domestic'
      when 'A3' then 'Output - SGST & CGST 18% Domestic'
      when 'A4' then 'Output - SGST & CGST 28% Domestic'
      when 'A5' then 'Output - IGST 5% Domestic'
      when 'A6' then 'Output - IGST 12% Domestic'
      when 'A7' then 'Output - IGST 18% Domestic'
      when 'A8' then 'Output - IGST 28% Domestic'
      when 'E0' then 'IGST exports without duty'
      when 'E1' then 'Output - IGST 5% Exports'
      when 'E2' then 'Output - IGST 12% Exports'
      when 'E3' then 'Output - IGST 18% Exports'
      when 'E4' then 'Output - IGST 28% Exports'
      when 'E5' then 'Output IGST Export Refund'
      when 'F0' then 'Exempted output  IGST'
      when 'F1' then 'Exempted output  CGST + SGST'
      when 'F2' then 'Exempted output  CGST+ UTGST'
      when 'F3' then 'IGST 18% - Domestic output GST'
      when 'F4' then 'CGST 9% +SGST 9% - Domestic output GST'
      when 'F5' then 'CGST 9% +UTGST 9% - Domestic output GST'
      when 'F6' then 'IGST 18% + Comp CESS 18%- Domestic output GST'
      when 'F7' then 'CGST 9% +SGST 9% + Comp CESS 18%- Dmstc output GST'
      when 'F8' then 'CGST 9% +UTGST 9% + Comp CESS 18%-Dmstc output GST'
      else ''
      end                                                                                                   as TaxCodeDesc,

      case opp1.TaxCode
      when 'A0' then 'Zero Output Tax / Exempted Sale'
      when 'A1' then 'Output - SGST & CGST 5% Domestic'
      when 'A2' then 'Output - SGST & CGST 12% Domestic'
      when 'A3' then 'Output - SGST & CGST 18% Domestic'
      when 'A4' then 'Output - SGST & CGST 28% Domestic'
      when 'A5' then 'Output - IGST 5% Domestic'
      when 'A6' then 'Output - IGST 12% Domestic'
      when 'A7' then 'Output - IGST 18% Domestic'
      when 'A8' then 'Output - IGST 28% Domestic'
      when 'E0' then 'IGST exports without duty'
      when 'E1' then 'Output - IGST 5% Exports'
      when 'E2' then 'Output - IGST 12% Exports'
      when 'E3' then 'Output - IGST 18% Exports'
      when 'E4' then 'Output - IGST 28% Exports'
      when 'E5' then 'Output IGST Export Refund'
      when 'F0' then 'Exempted output  IGST'
      when 'F1' then 'Exempted output  CGST + SGST'
      when 'F2' then 'Exempted output  CGST+ UTGST'
      when 'F3' then 'IGST 18% - Domestic output GST'
      when 'F4' then 'CGST 9% +SGST 9% - Domestic output GST'
      when 'F5' then 'CGST 9% +UTGST 9% - Domestic output GST'
      when 'F6' then 'IGST 18% + Comp CESS 18%- Domestic output GST'
      when 'F7' then 'CGST 9% +SGST 9% + Comp CESS 18%- Dmstc output GST'
      when 'F8' then 'CGST 9% +UTGST 9% + Comp CESS 18%-Dmstc output GST'
      else ''
      end                                                                                                   as TaxCodeDesc1,

      sales.UnderlyingPurchaseOrderItem                                                                     as POLineItemNumber,
      sales.SalesDocument                                                                                   as SalesDocument,
      sales.MaterialByCustomer                                                                              as CustomerMateriaNumber,
      proddesc.ProductDescription                                                                           as MaterialDescription,

      case when opp.Customer is not initial
      then opp.Customer
      else cust.Customer
      end                                                                                                   as customer,
      case when cust1.CustomerName is not initial
      then cust1.CustomerName
      else cust.CustomerName
      end                                                                                                   as NameofCustomer,
      case when cust1.TaxNumber3 is not initial
      then cust1.TaxNumber3
      else cust.TaxNumber3
      end                                                                                                   as TaxNumber3,
      case when cust1.Country is not initial
      then cust1.Country
      else cust.Country
      end                                                                                                   as Country,
      case when cust1.TaxNumber3 is not initial
      then cust1.TaxNumber3
      else cust.TaxNumber3
      end                                                                                                   as GSTIN,
      case when cust1.CityName is not initial
      then cust1.CityName
      else cust.CityName
      end                                                                                                   as City,
      case when cust1.PostalCode is not initial
      then cust1.PostalCode
      else cust.PostalCode
      end                                                                                                   as PostalCode,
      case when cust1.StreetName is not initial
      then cust1.StreetName
      else cust.StreetName
      end                                                                                                   as Street,

      case cust.Region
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
      when 'IN'  then 'IN'
      when 'TX'  then 'TX'
      when 'NC'  then 'NC'
      when 'WA'  then 'WA'
      when 'CA'  then 'CA'
      when 'IL'  then 'IL'
      when 'OH'  then 'OH'
      when 'AH'  then 'AH'
      when 'ZJ'  then 'ZJ'
      when 'LN'  then 'LN'
      when 'SC'  then 'SC'
      when 'HN'  then 'HN'
      when 'GD'  then 'GD'
      when 'SH'  then 'SH'
      when 'JS'  then 'JS'
      when '11'  then '11'
      when '28'  then '28'
      when '41'  then '41'
      when 'VE'  then 'VE'
      when 'FI'  then 'FI'
      when 'BS'  then 'BS'
      when '14'  then 'CL'
      when 'P2'  then 'P2'
      when 'VIC' then 'VIC'
      when 'CAY' then 'CAY'
      when 'DEV' then 'DEV'
      when '30'  then '30'
      when 'S'   then 'S'
      when 'HSQ' then 'HSQ'
      when 'NWT' then 'NWT'
      when 'TPE' then 'TPE'
      when 'HK'  then 'HK'
      when 'SG'  then 'SG'
      else '00'
      end                                                                                                   as StateCode,

      case cust.Region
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
      when 'IN'  then 'Indiana'
      when 'TX'  then 'Texas'
      when 'NC'  then 'North Carolina'
      when 'WA'  then 'Washington'
      when 'CA'  then 'California'
      when 'IL'  then 'Illinois'
      when 'OH'  then 'Ohio'
      when 'AH'  then 'Anhui'
      when 'ZJ'  then 'Zhejiang'
      when 'LN'  then 'Liaoning'
      when 'SC'  then 'Sichuan'
      when 'HN'  then 'Hunan'
      when 'GD'  then 'Guangdong'
      when 'SH'  then 'Shanghai'
      when 'JS'  then 'Jiangsu'
      when '11'  then 'Seoul'
      when '28'  then 'Incheon'
      when '41'  then 'Gyeonggi-do'
      when 'VE'  then 'Veneto'
      when 'FI'  then 'Florence'
      when 'BS'  then 'Brescia'
      when '14'  then 'Calvados'
      when 'P2'  then 'Madhesh Province'
      when 'VIC' then 'Victoria'
      when 'CAY' then 'Caerphilly'
      when 'DEV' then 'Devon'
      when '30'  then 'Nairobi'
      when 'S'   then 'Varmland County'
      when 'HSQ' then 'Hsinchu County'
      when 'NWT' then 'New Taipei City'
      when 'TPE' then 'Taipei City'
      when 'HK'  then 'Hong Kong'
      when 'SG'  then 'Singapore'
      else ''
      end                                                                                                   as StatecodeDesc,

      case cust1.Region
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
      when 'IN'  then 'IN'
      when 'TX'  then 'TX'
      when 'NC'  then 'NC'
      when 'WA'  then 'WA'
      when 'CA'  then 'CA'
      when 'IL'  then 'IL'
      when 'OH'  then 'OH'
      when 'AH'  then 'AH'
      when 'ZJ'  then 'ZJ'
      when 'LN'  then 'LN'
      when 'SC'  then 'SC'
      when 'HN'  then 'HN'
      when 'GD'  then 'GD'
      when 'SH'  then 'SH'
      when 'JS'  then 'JS'
      when '11'  then '11'
      when '28'  then '28'
      when '41'  then '41'
      when 'VE'  then 'VE'
      when 'FI'  then 'FI'
      when 'BS'  then 'BS'
      when '14'  then 'CL'
      when 'P2'  then 'P2'
      when 'VIC' then 'VIC'
      when 'CAY' then 'CAY'
      when 'DEV' then 'DEV'
      when '30'  then '30'
      when 'S'   then 'S'
      when 'HSQ' then 'HSQ'
      when 'NWT' then 'NWT'
      when 'TPE' then 'TPE'
      when 'HK'  then 'HK'
      when 'SG'  then 'SG'
      else '00'
      end                                                                                                   as StateCode1,

      case cust1.Region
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
      when 'IN'  then 'Indiana'
      when 'TX'  then 'Texas'
      when 'NC'  then 'North Carolina'
      when 'WA'  then 'Washington'
      when 'CA'  then 'California'
      when 'IL'  then 'Illinois'
      when 'OH'  then 'Ohio'
      when 'AH'  then 'Anhui'
      when 'ZJ'  then 'Zhejiang'
      when 'LN'  then 'Liaoning'
      when 'SC'  then 'Sichuan'
      when 'HN'  then 'Hunan'
      when 'GD'  then 'Guangdong'
      when 'SH'  then 'Shanghai'
      when 'JS'  then 'Jiangsu'
      when '11'  then 'Seoul'
      when '28'  then 'Incheon'
      when '41'  then 'Gyeonggi-do'
      when 'VE'  then 'Veneto'
      when 'FI'  then 'Florence'
      when 'BS'  then 'Brescia'
      when '14'  then 'Calvados'
      when 'P2'  then 'Madhesh Province'
      when 'VIC' then 'Victoria'
      when 'CAY' then 'Caerphilly'
      when 'DEV' then 'Devon'
      when '30'  then 'Nairobi'
      when 'S'   then 'Varmland County'
      when 'HSQ' then 'Hsinchu County'
      when 'NWT' then 'New Taipei City'
      when 'TPE' then 'Taipei City'
      when 'HK'  then 'Hong Kong'
      when 'SG'  then 'Singapore'
      else ''
      end                                                                                                   as StatecodeDesc1,

      case when cust1.TaxNumber3 is not initial
      then substring( cust1.TaxNumber3, 1, 2 )
      else substring( cust.TaxNumber3, 1, 2 )
      end                                                                                                   as CustomerSateCode,

      //      mathead.ReferenceDocument                        as Reference
      bilbasic1.ConditionCurrency                                                                           as waers,
      cast(bilbasic1.ConditionRateAmount as abap.dec(16,2))                                                 as BasicRate,
      cast(bilbasic2.ConditionRateValue as abap.fltp(16,2))                                                 as cgst_per,
      @UI.hidden: true
      bilbasic2.ConditionType                                                                               as CGST,
      
      case
      when billitem.TransactionCurrency = 'USD'
      then cast(
          cast(bilbasic2.ConditionAmount as abap.dec(16,2)) *
          cast(jour.AbsoluteExchangeRate as abap.dec(16,2))
        as abap.dec(16,2) )
      else
          cast(bilbasic2.ConditionAmount as abap.dec(16,2))
      end                                                                                                   as cgst_amount,
      case 
      when opp.AccountingDocumentType = 'DG'
        or opp.AccountingDocumentType = 'DR'
        or opp.AccountingDocumentType = 'ZD'
        or opp.AccountingDocumentType = 'ZC'
     then 
      cast(opp2.AmountInTransactionCurrency as abap.dec(16,2))                                              
      else cast( 0 as abap.dec(16,3))    end as CGSTAmount,

      cast(bilbasic3.ConditionRateValue as abap.fltp(16,2))                                                 as sgst_per,
      @UI.hidden: true
      bilbasic3.ConditionType                                                                               as SGST,
      
      case
      when billitem.TransactionCurrency = 'USD'
      then cast(
           cast(bilbasic3.ConditionAmount as abap.dec(16,2)) *
           cast(jour.AbsoluteExchangeRate as abap.dec(16,2))
         as abap.dec(16,2) )
      else
           cast(bilbasic3.ConditionAmount as abap.dec(16,2))
      end                                                                                                   as sgst_amount,

      case 
      when opp.AccountingDocumentType = 'DG'
        or opp.AccountingDocumentType = 'DR'
        or opp.AccountingDocumentType = 'ZD'
        or opp.AccountingDocumentType = 'ZC'
     then 
      cast(opp3.AmountInTransactionCurrency as abap.dec(16,2))                    
      else cast( 0 as abap.dec(16,3))    end                          as SGSTAmount,

      cast(bilbasic4.ConditionRateValue as abap.fltp(16,2))                                                 as igst_per,
     
      case
      when billitem.TransactionCurrency = 'USD'
      then cast(
          cast(bilbasic4.ConditionAmount as abap.dec(16,2)) *
          cast(jour.AbsoluteExchangeRate as abap.dec(16,2))
        as abap.dec(16,2) )
      else
          cast(bilbasic4.ConditionAmount as abap.dec(16,2))
      end                                                                                                   as igst_amount,
       case 
      when opp.AccountingDocumentType = 'DG'
        or opp.AccountingDocumentType = 'DR'
        or opp.AccountingDocumentType = 'ZD'
        or opp.AccountingDocumentType = 'ZC'
     then 
      cast(opp4.AmountInTransactionCurrency as abap.dec(16,2))                                       
     else cast( 0 as abap.dec(16,3))    end as     IGSTAmount,
     
      tax.cgst                                                                                              as Cgstper,
      cast(tax.sgst as abap.fltp(16,2))                                                                     as Sgstper,
      cast(tax.igst as abap.fltp(16,2))                                                                     as Igstper,

      @UI.hidden: true
      bilbasic4.ConditionType                                                                               as IGST,
      zgrn.grnno                                                                                            as GRNNO,
      zgrn.grndt                                                                                            as GRNDate,
      zgrn.grqty                                                                                            as GRN_QTY,
      zgrn.acqty                                                                                            as GRAcceptedQty,
      zgrn.rjqty                                                                                            as GRRejectedQty,
      prod.ProductType                                                                                      as MaterialType,
      case  prod.ProductType
       when 'ZBOP' then 'Bought Out Parts'
       when 'ZCAP' then 'Capital Items'
       when 'ZCPT' then 'Captive Items'
       when 'KMAT' then 'Configurable Materials'
       when 'ZCOM' then 'Consumable Material'
       when 'HIBE' then 'Consumable Material'
       when 'FERT' then 'Finished Materials'
       when 'ZIMP' then 'Import Parts'
       when 'ZMAI' then 'Maintenance'
       when 'HERS' then 'Manufacturer Part'
       when 'MAT'  then 'Material general'
       when 'NLAG' then 'Non-Stock Material'
       when 'UNBW' then 'Nonvaluated Material'
       when 'VERP' then 'Packaging'
       when 'PIPE' then 'Pipeline Materials'
       when 'FHMI' then 'Production Resource/Tool'
       when 'ROH'  then 'Raw Materials'
       when 'LEIH' then 'Returnable packaging'
       when 'ZSCR' then 'Scrap Material'
       when 'ZASS' then 'Semi Finished Process Mat'
       when 'HALB' then 'Semifinished Product'
       when 'SERV' then 'Service Product'
       when 'ERSA' then 'Spare Parts'
       when 'ZSTN' then 'Stationary Material'
       when 'SBPD' then 'Sub. Billing Product'
       when 'SBRE' then 'Sub. Billing Rate Element'
       when 'ZTOL' then 'Tools'
       when 'HAWA' then 'Trading Goods'
       else ''
       end                                                                                                  as MaterialTypeDesc,

      sdoc.PurchaseOrderByCustomer                                                                          as PurchaseOrderNumber,
      sdoc.CustomerPurchaseOrderDate                                                                        as PurchaseOrderDate,
      
      case
         when billitem.TransactionCurrency = 'USD'
         then
             cast(
                 (
                     cast(bilbasic1.ConditionAmount as abap.dec(16,2)) *
                     cast(jour.AbsoluteExchangeRate as abap.dec(16,6))
                 )
                 +
                 coalesce(
                     cast(bilbasic5.ConditionAmount as abap.dec(16,2)) *
                     cast(jour.AbsoluteExchangeRate as abap.dec(16,6)),
                     cast(0 as abap.dec(16,2))
                 )
             as abap.dec(16,2))

         else
             cast(
                 cast(bilbasic1.ConditionAmount as abap.dec(16,2))
                 +
                 coalesce(
                     cast(bilbasic5.ConditionAmount as abap.dec(16,2)),
                     cast(0 as abap.dec(16,2))
                 )
             as abap.dec(16,2))
      end                                                                                                   as BasicValue,
      
      case 
      when opp.AccountingDocumentType = 'DG'
        or opp.AccountingDocumentType = 'DR'
        or opp.AccountingDocumentType = 'ZD'
        or opp.AccountingDocumentType = 'ZC'
     then 
      cast(opp1.AmountInCompanyCodeCurrency as abap.dec(16,3))    
      else cast( 0 as abap.dec(16,3))    end as Basicvalue1,                                       
     
      case
      when billitem.TransactionCurrency = 'USD'
      then cast(
           cast(bilbasic5.ConditionAmount as abap.dec(16,2)) *
           cast(jour.AbsoluteExchangeRate as abap.dec(16,2))
         as abap.dec(16,2) )
      else
           cast(bilbasic5.ConditionAmount as abap.dec(16,2))
      end                                                                                                   as TCSAmount,

      cast(bilbasic5.ConditionRateValue as abap.dec(16,2))                                                  as TCS_per,
  
      case
            when billitem.TransactionCurrency = 'USD'
            then
              cast(
                (
                  cast( coalesce( get_numeric_value( billitem.NetAmount ), 0 ) as abap.dec(16,2) ) +
                  cast( coalesce( get_numeric_value( bilbasic2.ConditionAmount ), 0 ) as abap.dec(16,2) ) +
                  cast( coalesce( get_numeric_value( bilbasic3.ConditionAmount ), 0 ) as abap.dec(16,2) ) +
                  cast( coalesce( get_numeric_value( bilbasic4.ConditionAmount ), 0 ) as abap.dec(16,2) )
      //cast( coalesce( get_numeric_value( i.ConditionAmount ), 0 ) as abap.dec(16,2) )
                ) *
                cast( sdoc.PriceDetnExchangeRate as abap.dec(16,2) )
                as abap.dec(16,2)
              )

            else
              cast(coalesce( get_numeric_value( billitem.NetAmount ), 0 ) as abap.dec(16,2)) +
              cast(coalesce( get_numeric_value( bilbasic2.ConditionAmount ), 0 ) as abap.dec(16,2)) +
              cast(coalesce( get_numeric_value( bilbasic3.ConditionAmount ), 0 ) as abap.dec(16,2)) +
              cast(coalesce( get_numeric_value( bilbasic4.ConditionAmount ), 0 ) as abap.dec(16,2))
      //cast(coalesce( get_numeric_value( i.ConditionAmount ), 0 ) as abap.dec(16,2))
             end                                                                                            as GrossAmtinINR,
    
        case 
      when opp.AccountingDocumentType = 'DG'
        or opp.AccountingDocumentType = 'DR'
        or opp.AccountingDocumentType = 'ZD'
        or opp.AccountingDocumentType = 'ZC'
     then 
      cast(coalesce( get_numeric_value( opp1.AmountInCompanyCodeCurrency ), 0 ) as abap.dec(16,2)) +
               cast(coalesce( get_numeric_value( opp2.AmountInTransactionCurrency ), 0 ) as abap.dec(16,2)) +
               cast(coalesce( get_numeric_value( opp3.AmountInTransactionCurrency ), 0 ) as abap.dec(16,2)) +
               cast(coalesce( get_numeric_value( opp4.AmountInTransactionCurrency ), 0 ) as abap.dec(16,2))
               else cast( 0 as abap.dec(16,3))    end  as TotalAmt,

      _portcode.ReferenceBusinessPartner                                                                    as Portcd,
      zasn.asnno                                                                                            as EDI,
      zedoc.IN_EDocEWbillCreateTime                                                                         as EwayBillGenTime,
      zedoc.IN_EDocEWbillCancRsnCode                                                                        as IN_EDocEWbillCancRsnCode,
      zeinv.IN_ElectronicDocCancReasonCode                                                                  as ReasonCode,
      zeinv.IN_EDocCancelRemarksTxt                                                                         as RemarksTxt,
      case when opp1.IN_HSNOrSACCode is not initial
      then opp1.IN_HSNOrSACCode
      else prodplant.ConsumptionTaxCtrlCode
      end                                                                                                   as HSNCode,
      billitem1.ReferenceSDDocument                                                                         as DeliveryDocumentNumber,
      GLtxt.GLAccountLongName                                                                               as GLDesc,
      prodsale.AccountDetnProductGroup                                                                      as AccountGroup,
      case  prodsale.AccountDetnProductGroup
       when '11' then 'Finished Goods'
       when '12' then 'Scrap'
       when '13' then 'Services'
       when '14' then 'Semifinished'
       when '15' then 'Asset'
       when '16' then 'Jobwork'
       else ''
       end                                                                                                  as AccountGroupDesc,

      zsls.shippingbillno                                                                                   as shippingbillno,
      zsls.shippingbilldate                                                                                 as shippingbilldate,
      cast(zsls.fobvalueofgoods as abap.dec(16,2))                                                          as fobvalueofgoods,
      zsls.bankrealisatiocertificate                                                                        as bankrealisatiocertificate,
      zsls.billofladding                                                                                    as billofladding,
      custpan.BPIdentificationNumber                                                                        as panno,
      case when plant1.PlantName is not initial
      then plant1.PlantName
      else plant.PlantName
      end                                                                                                   as PlantName,
      case when buplace1.IN_GSTIdentificationNumber is not initial
      then buplace1.IN_GSTIdentificationNumber
      else buplace.IN_GSTIdentificationNumber
      end                                                                                                   as PlantGSTIN,
      case when buplace1.IN_GSTIdentificationNumber is not initial
      then substring( buplace1.IN_GSTIdentificationNumber, 1, 2 )
      else substring( buplace1.IN_GSTIdentificationNumber, 1, 2 )
      end                                                                                                   as PlantSateCode,
      einv.eway_bill_no                                                                                     as EwayBillNumber,
      einv.eway_erdat                                                                                       as EwayBillGenDate,
      einv.irn                                                                                              as IRNNumber,
      einv.ack_date                                                                                         as IRNDate,
      einv.transporter_name                                                                                 as Transportername,
      einv.vehicle_number                                                                                   as vehicleNumber,
      einv.ack_date                                                                                         as InvDate,
      einv.ack_no                                                                                           as AckNumber,

      case
      when billitem.TransactionCurrency = 'USD'
      then cast(
           cast(fre.ConditionAmount as abap.dec(13,2)) *
           cast(jour.AbsoluteExchangeRate as abap.dec(16,2))
         as abap.dec(16,2) )
      else
           cast(fre.ConditionAmount as abap.dec(13,2))
      end                                                                                                   as Freight,

      case
      when billitem.TransactionCurrency = 'USD'
      then cast(
           cast(dis.ConditionAmount as abap.dec(13,2))   *
           cast(jour.AbsoluteExchangeRate as abap.dec(16,2))
         as abap.dec(16,2) )
      else
          cast(dis.ConditionAmount as abap.dec(13,2))
      end                                                                                                   as Discount,

      case
      when billitem.TransactionCurrency = 'USD'
      then cast(
           cast(pack.ConditionAmount as abap.dec(13,2))   *
           cast(jour.AbsoluteExchangeRate as abap.dec(16,2))
         as abap.dec(16,2) )
      else
          cast(pack.ConditionAmount as abap.dec(13,2))
      end                                                                                                   as Packing,

      cast(itemdis.ConditionAmount as abap.dec(13,2))                                                       as Itemleveldis,
      opp7.IsReversal,
      opp7.AccountingDocumentType as TYPE

}
where
  (
       opp.AccountingDocumentType = 'RV'
    or opp.AccountingDocumentType = 'DG'
    or opp.AccountingDocumentType = 'DR'
    or opp.AccountingDocumentType = 'ZD'
    or opp.AccountingDocumentType = 'ZC'
  )
  and  opp.AccountingDocumentItem = '001'
//  and  billitem.BillingQuantity   > 0
