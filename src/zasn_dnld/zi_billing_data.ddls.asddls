@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view for billing document'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZI_BILLING_DATA
  as select from    I_BillingDocumentItem       as YY1_Billing_document
    left outer join I_Customer                  as _customer   on _customer.Customer = YY1_Billing_document.SoldToParty
    left outer join I_Product                   as mara        on mara.Product = YY1_Billing_document.Product
    left outer join I_IN_BusinessPlaceTaxDetail as _taxnum     on  _taxnum.CompanyCode   = YY1_Billing_document.CompanyCode
                                                               and _taxnum.BusinessPlace = YY1_Billing_document.Plant
    left outer join I_SalesSchedgAgrmtItem      as schedulagrm on  schedulagrm.SalesSchedulingAgreement     = YY1_Billing_document.SalesDocument
                                                               and schedulagrm.SalesSchedulingAgreementItem = YY1_Billing_document.SalesDocumentItem
    left outer join I_BillingDocument           as _i_bill     on _i_bill.BillingDocument = YY1_Billing_document.BillingDocument

    left outer join zzeinv_cockpit              as einv        on  einv.docno = YY1_Billing_document.BillingDocument
                                                               and einv.bukrs = YY1_Billing_document.CompanyCode


  association [0..1] to I_DeliveryDocument             as _I_DeliveryDocument            on  _I_DeliveryDocument.DeliveryDocument = YY1_Billing_document.ReferenceSDDocument

  association [0..1] to I_DeliveryDocumentItem         as _I_DeliveryDocumentitem        on  _I_DeliveryDocumentitem.DeliveryDocument     = YY1_Billing_document.ReferenceSDDocument
                                                                                         and _I_DeliveryDocumentitem.DeliveryDocumentItem = YY1_Billing_document.ReferenceSDDocumentItem
  association [0..1] to I_KR_BusinessPlace             as _I_KR_BusinessPlace            on  _I_KR_BusinessPlace.Branch      = YY1_Billing_document.Plant

                                                                                         and _I_KR_BusinessPlace.CompanyCode = YY1_Billing_document.CompanyCode // Ashish

  association [0..1] to ZI_Sales_Area                  as _YY1_Sales_Area                on  _YY1_Sales_Area.SalesDocument = YY1_Billing_document.SalesDocument

  association [0..1] to ZI_SALES_DOCUMENT              as _YY1_sales_document            on  _YY1_sales_document.SalesDocument     = YY1_Billing_document.SalesDocument
                                                                                         and _YY1_sales_document.SalesDocumentItem = YY1_Billing_document.SalesDocumentItem // Ashish

  association [0..1] to I_BillingDocumentBasic         as _I_BillingDocumentBasic        on  _I_BillingDocumentBasic.BillingDocument = YY1_Billing_document.BillingDocument
  association [0..1] to I_BillingDocumentItemBasic     as _I_BillingDocumentitemBasic    on  _I_BillingDocumentitemBasic.BillingDocument     = YY1_Billing_document.BillingDocument
                                                                                         and _I_BillingDocumentitemBasic.BillingDocumentItem = YY1_Billing_document.BillingDocumentItem

  association [0..1] to I_BillingDocItemPrcgElmntBasic as _I_BillingDocItemPrcgElmntBasi on  _I_BillingDocItemPrcgElmntBasi.BillingDocument     = YY1_Billing_document.BillingDocument
                                                                                         and _I_BillingDocItemPrcgElmntBasi.BillingDocumentItem = YY1_Billing_document.BillingDocumentItem
                                                                                         and _I_BillingDocItemPrcgElmntBasi.ConditionType       = 'ZR00'

  association [0..1] to I_BillingDocItemPrcgElmntBasic as _I_BillingDocItemPrcgElmntB_1  on  _I_BillingDocItemPrcgElmntB_1.BillingDocument     = YY1_Billing_document.BillingDocument

                                                                                         and _I_BillingDocItemPrcgElmntB_1.BillingDocumentItem = YY1_Billing_document.BillingDocumentItem
                                                                                         and _I_BillingDocItemPrcgElmntB_1.ConditionType       = 'JOCG'

  association [0..1] to I_BillingDocItemPrcgElmntBasic as _I_BillingDocItemPrcgElmntB_2  on  _I_BillingDocItemPrcgElmntB_2.BillingDocument     = YY1_Billing_document.BillingDocument
                                                                                         and _I_BillingDocItemPrcgElmntB_2.BillingDocumentItem = YY1_Billing_document.BillingDocumentItem
                                                                                         and _I_BillingDocItemPrcgElmntB_2.ConditionType       = 'JOSG'

  association [0..1] to I_BillingDocItemPrcgElmntBasic as _I_BillingDocItemPrcgElmntB_3  on  _I_BillingDocItemPrcgElmntB_3.BillingDocument     = YY1_Billing_document.BillingDocument
                                                                                         and _I_BillingDocItemPrcgElmntB_3.BillingDocumentItem = YY1_Billing_document.BillingDocumentItem
                                                                                         and _I_BillingDocItemPrcgElmntB_3.ConditionType       = 'JOIG'
  association [0..1] to I_BillingDocItemPrcgElmntBasic as _I_BillingDocItemPrcgElmntB_4  on  _I_BillingDocItemPrcgElmntB_4.BillingDocument     = YY1_Billing_document.BillingDocument
                                                                                         and _I_BillingDocItemPrcgElmntB_4.BillingDocumentItem = YY1_Billing_document.BillingDocumentItem
                                                                                         and _I_BillingDocItemPrcgElmntB_4.ConditionType       = 'ZTCS'
  association [0..1] to I_BillingDocItemPrcgElmntBasic as _I_BillingDocItemPrcgElmntB_5  on  _I_BillingDocItemPrcgElmntB_5.BillingDocument     = YY1_Billing_document.BillingDocument
                                                                                         and _I_BillingDocItemPrcgElmntB_5.BillingDocumentItem = YY1_Billing_document.BillingDocumentItem
                                                                                         and _I_BillingDocItemPrcgElmntB_5.ConditionType       = 'JOUG'
  association [0..1] to ZFI_DOCUMENT                   as accdoc                         on  accdoc.BDOC = YY1_Billing_document.BillingDocument



{

  key YY1_Billing_document.BillingDocument                                                       as BillingDocument,
  key YY1_Billing_document.BillingDocumentItem                                                   as BillingDocumentItem,
      _I_BillingDocumentBasic.BillingDocumentType                                                as BillingDocumentType,
      _YY1_sales_document.PurchaseOrderByCustomer                                                as PurchaseOrderByCustomer,
      YY1_Billing_document.Material                                                              as material,
      _YY1_sales_document.MaterialByCustomer                                                     as MaterialByCustomer,
//      @Semantics.quantity.unitOfMeasure: 'BillingQuantityUnit'
      cast(YY1_Billing_document.BillingQuantity as abap.dec(13,2))                               as ASNQuantity,
      YY1_Billing_document.BillingQuantityUnit                                                   as BillingQuantityUnit,
      _I_BillingDocumentBasic.DocumentReferenceID                                                as ReferenceDocNo,
      YY1_Billing_document.BillingDocumentDate                                                   as BillingDocumentDate,
      //      @Semantics.amount.currencyCode: 'TransactionCurrency'
      //      _I_BillingDocumentBasic.TotalNetAmount            as netamt,
      _I_BillingDocumentBasic.TransactionCurrency,
      einv.transporter_document_number                                                           as lrnum,
      einv.transporter_document_date                                                             as lrdate,
      einv.vehicle_number                                                                        as vehno,
      coalesce( cast(_I_BillingDocItemPrcgElmntBasi.ConditionRateValue as abap.dec(15,2) ), 0 )  as baseprice,

      _YY1_sales_document.PurchaseOrderByCustomer                                                as Customerpo,
      YY1_Billing_document.BillingDocumentItem                                                   as billingitemno,
//      @Semantics.quantity.unitOfMeasure: 'BillingQuantityUnit'
      cast(YY1_Billing_document.BillingQuantity  as abap.dec(13,2) )                                                     as BilledQuantity,
      YY1_Billing_document.BillingDocument                                                       as BillingDocumentno,
      YY1_Billing_document.BillingDocumentDate                                                   as BillingDate,
//      @Semantics.amount.currencyCode: 'TransactionCurrency'
      coalesce( cast(_I_BillingDocItemPrcgElmntBasi.ConditionAmount as abap.dec(15,2) ), 0 )     as ConditionAmount_1,
      cast('0' as abap.char(1))                                                                  as ecsvalue,
      cast('0' as abap.char(1))                                                                  as HEcessValue,
      cast('0' as abap.char(1))                                                                  as HEcessrate,
      cast('0' as abap.char(1))                                                                  as ECSRate,
      cast('0' as abap.char(1))                                                                  as BED,
      cast('0' as abap.char(1))                                                                  as AED,
      cast('0' as abap.char(1))                                                                  as SED,
      cast('0' as abap.char(1))                                                                  as Salestax,
      _I_BillingDocumentBasic.DocumentReferenceID                                                as invoicenumber,
      YY1_Billing_document.BillingDocumentDate                                                   as InvDate,
      einv.vehicle_number                                                                        as vehicleno,
      cast('0' as abap.char(1))                                                                  as packingamt,
      cast('0' as abap.char(1))                                                                  as freightamt,
      cast('0' as abap.char(1))                                                                  as Othersamt,
      _I_BillingDocumentBasic.DocumentReferenceID                                                as invoice_number,

      coalesce( cast(_I_BillingDocItemPrcgElmntBasi.ConditionRateValue  as abap.dec(15,2) ), 0 ) as GrossRate,

      coalesce( cast(_I_BillingDocItemPrcgElmntBasi.ConditionRateValue  as abap.dec(15,2) ), 0 ) as Netrate,
//      @Semantics.amount.currencyCode: 'TransactionCurrency'
      coalesce( cast(_I_BillingDocItemPrcgElmntBasi.ConditionAmount  as abap.dec(15,2) ), 0 )    as totaluiNetamt,

//      @Semantics.amount.currencyCode: 'TransactionCurrency'
      coalesce( cast(_I_BillingDocItemPrcgElmntB_1.ConditionAmount  as abap.dec(15,2) ), 0 )     as cgstamt,
//      @Semantics.amount.currencyCode: 'TransactionCurrency'
      coalesce( cast(_I_BillingDocItemPrcgElmntB_2.ConditionAmount as abap.dec(15,2) ), 0 )      as sgstamt,
//      @Semantics.amount.currencyCode: 'TransactionCurrency'
      coalesce( cast(_I_BillingDocItemPrcgElmntB_3.ConditionAmount  as abap.dec(15,2) ), 0 )     as igstamt,

//      @Semantics.amount.currencyCode: 'TransactionCurrency'
      cast(
         (
           coalesce( cast( _I_BillingDocItemPrcgElmntBasi.ConditionAmount  as abap.dec(15,2) ), 0 ) +
           coalesce( cast( _I_BillingDocItemPrcgElmntB_1.ConditionAmount    as abap.dec(15,2) ), 0 ) +
           coalesce( cast( _I_BillingDocItemPrcgElmntB_2.ConditionAmount    as abap.dec(15,2) ), 0 ) +
           coalesce( cast( _I_BillingDocItemPrcgElmntB_3.ConditionAmount    as abap.dec(15,2) ), 0 ) )
         as abap.dec(15,2)
       )                                                                                         as netamt,

//      @Semantics.amount.currencyCode: 'TransactionCurrency'
      cast( ( coalesce( cast( _I_BillingDocItemPrcgElmntB_1.ConditionAmount    as abap.dec(15,2) ), 0 ) +
              coalesce( cast( _I_BillingDocItemPrcgElmntB_2.ConditionAmount    as abap.dec(15,2) ), 0 ) +
              coalesce( cast( _I_BillingDocItemPrcgElmntB_3.ConditionAmount    as abap.dec(15,2) ), 0 )
         )
         as abap.dec(15,2)
       )                                                                                         as gstamt,


      cast('0' as abap.char(1))                                                                  as Compensationcess,
      cast('0' as abap.char(1))                                                                  as tcsvalue,
      coalesce( cast(_I_BillingDocItemPrcgElmntB_1.ConditionRateValue as abap.dec(15,2) ), 0 )   as crate,
      coalesce( cast(_I_BillingDocItemPrcgElmntB_2.ConditionRateValue  as abap.dec(15,2) ), 0 )  as srate,
      coalesce( cast(_I_BillingDocItemPrcgElmntB_3.ConditionRateValue  as abap.dec(15,2) ), 0 )  as irate,
      coalesce( cast(_I_BillingDocItemPrcgElmntB_4.ConditionRateValue  as abap.dec(15,2) ), 0 )  as tcsrate,
      cast(' ' as abap.char(12))                                                                 as roadpermitno,
      cast(' ' as abap.char(10))                                                                 as f4no,
      cast(' ' as abap.char(10))                                                                 as f4date,
      _taxnum.IN_GSTIdentificationNumber                                                         as TaxNumber1,
      mara.ProductDocumentNumber                                                                 as drgrevno,
      cast(' ' as abap.char(40))                                                                 as copcert,
      cast(' ' as abap.char(10))                                                                 as copdate,
      _customer.TaxNumber3                                                                       as tmlgstin,
      cast(' ' as abap.char(10))                                                                 as field1,
      cast(' ' as abap.char(10))                                                                 as field2,
      cast(' ' as abap.char(10))                                                                 as field3,
      cast(' ' as abap.char(10))                                                                 as field4,
      cast(' ' as abap.char(10))                                                                 as field5,
      _YY1_Sales_Area.AccountByCustomer                                                          as receiverid,
      _YY1_Sales_Area.AccountByCustomer                                                          as AccountByCustomer,
    case when substring( _YY1_sales_document.ConsumptionTaxCtrlCode, 1, 2 ) <> '99'
         then _YY1_sales_document.ConsumptionTaxCtrlCode else '' end as ConsumptionTaxCtrlCode_1,

      case _YY1_sales_document.ProductType
      when 'SERV' then _YY1_sales_document.ConsumptionTaxCtrlCode
      else '' end                                                                                as ConsumptionTaxCtrlCode1,

      YY1_Billing_document.BillingDocumentDate                                                   as InDate,
//      @Semantics.amount.currencyCode: 'TransactionCurrency'
      coalesce( cast(_I_BillingDocItemPrcgElmntBasi.ConditionAmount  as abap.dec(15,2) ), 0 )    as subtotal,
//      @Semantics.amount.currencyCode: 'TransactionCurrency'
      coalesce( cast(_I_BillingDocItemPrcgElmntBasi.ConditionAmount   as abap.dec(15,2) ), 0 )   as taxbasevalue,
      coalesce( cast(_I_BillingDocItemPrcgElmntB_5.ConditionRateValue  as abap.dec(15,2) ), 0 )  as utgstrate,
//      @Semantics.amount.currencyCode: 'TransactionCurrency'
      coalesce( cast(_I_BillingDocItemPrcgElmntB_5.ConditionAmount  as abap.dec(15,2) ), 0 )     as Utgstamt,
      //      _I_BillingDocumentBasic.YY1_remark_BDH            as remark,
      //      _I_BillingDocumentitemBasic.YY1_remark1_BDI       as itemremark,
      _YY1_Sales_Area.AccountByCustomer                                                          as partysideremarks,
      einv.signed_qrcode                                                                         as qrcode,
      einv.irn                                                                                   as irnno,
      cast(' ' as abap.char(100))                                                                as filename,
      cast(' ' as abap.char(1))                                                                  as itemclass,
      cast(' ' as abap.char(10))                                                                 as swcode,
      cast(' ' as abap.char(40))                                                                 as PackagingType,
      _i_bill.YY1_No_of_Packages_BDH                                                             as NumberOfPackages,
      einv.eway_bill_no                                                                          as EwayBillNo,
      einv.eway_erdat                                                                            as EwayBillDate,
      einv.transporter_name                                                                      as tname,
      cast(' ' as abap.char(20))                                                                 as batch,
      cast('Domestic' as abap.char(20))                                                          as SalesType,                                                    
      cast(' ' as abap.char(10))                                                                 as ManufactureDate,
      _i_bill.SoldToParty                                                                        as customer,
      YY1_Billing_document.Plant                                                                 as plant
}
where
      _I_BillingDocumentBasic.BillingDocumentType        = 'F2'
  and _I_BillingDocumentBasic.BillingDocumentIsCancelled = ' '
