@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Service Purchase Register'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZSER_PUR02
  as select from    ZSER_PUR01             as a
    left outer join I_SupplierInvoiceAPI01 as m on  a.IRDocNumber = m.SupplierInvoice
                                                and m.FiscalYear  = a.FiscalYear
                                                and m.CompanyCode = a.CompanyCode

    left outer join ZSER_PUR03             as s on  m.SupplierInvoice = s.SupplierInvoice
                                                and a.FiscalYear      = s.FiscalYear

    left outer join ZSER_PUR04             as p on  p.AccountingDocument     = a.DocumentNumber
                                                and p.FiscalYear             = a.FiscalYear
                                                and p.CompanyCode            = a.CompanyCode
                                                and p.PurchasingDocument     = a.PO
                                                and p.PurchasingDocumentItem = a.POitem

    left outer join ZSER_PUR06             as q on  q.PurchaseOrder     = a.PO
                                                and q.PurchaseOrderItem = a.POitem
                                                and q.SupplierInvoice   = a.IRDocNumber
                                                and q.FY                = a.FiscalYear

    left outer join I_Withholdingtaxitem   as e on  a.AD1                =  e.AccountingDocument
                                                and a.FiscalYear         =  e.FiscalYear
                                                and e.WithholdingTaxCode <> '4Q'
{
  key a.DocumentNumber,
      a.AD,
      a.PO,
      a.POitem,
      a.PurchaseOrderType,
      s.SupplierInvoiceItem,
      a.DocumentType,
      a.Plant,
      a.DocumentDate,
      a.CompanyCode,
      a.FiscalYear,
      a.FiscalPeriod,
      a.PostingDate,
      a.DCIndictor,
      a.TaxCode,
      a.meins,
      a.waers,
      a.AccountingDocumentItem,
      case when a.invoiceQuantity is not initial then a.invoiceQuantity else p.Quantity end                 as invoiceQuantity,
      a.IR,
      @Semantics.amount.currencyCode:'waers'
      case when a.TaxAmount is not initial then a.TaxAmount else p.TaxAmount end                            as TaxAmount,
      case when a.HSNCode is not initial then a.HSNCode else p.HSNCode end                                  as HSNCode,
      a.Vendor,
      a.VendorName,
      a.VendorGSTIN,
      a.City,
      a.Region,
      a.PAN,
      a.MaterialGroup,
      case when a.Poduct1 is not initial then a.Poduct1 else p.Product end                                  as Poduct1,
      case when a.ProductDescription is not initial then a.ProductDescription else p.ProductDescription end as ProductDescription,
      @Semantics.amount.currencyCode:'waers'
      case when a.CGSTAmount is not initial then a.CGSTAmount else p.CGSTAmount end                         as CGSTAmount,
      @Semantics.amount.currencyCode:'waers'
      case when a.SGSTAmount is not initial then a.SGSTAmount else p.SGSTAmount end                         as SGSTAmount,
      @Semantics.amount.currencyCode:'waers'
      case when a.IGSTAmount is not initial then a.IGSTAmount else p.IGSTAmount end                         as IGSTAmount,
      a.Cgst,
      a.Sgst,
      a.Igst,
      a.Reference,
      a.Materialgroupdesc,
      @Semantics.amount.currencyCode:'waers'
      case when a.Total is not initial then a.Total else p.Total end                                        as Total,
      a.RegionDesc,
      a.TaxCodeDesc,
      a.IRDocNumber,
      m.IsInvoice                                                                                           as IsInvoice,
      s.IsSubsequentDebitCredit                                                                             as IsSubsequentDebitCredit,
      a.ReversedIndicator,
      a.ReversalReferenceDocument,

      case
      when m.IsInvoice = 'X' and s.IsSubsequentDebitCredit ='' then 'Invoice'
      when m.IsInvoice ='' and s.IsSubsequentDebitCredit ='' then 'Credit Memo'
      when m.IsInvoice = 'X' and s.IsSubsequentDebitCredit = 'X' then 'Subsequent Debit'
      when m.IsInvoice = '' and s.IsSubsequentDebitCredit = 'X' then 'Subsequent Credit'
      else ''
      end                                                                                                   as IRDocType,

      a.RevercedChargeFlag,
      a.DocumentType1,
      a.SupplyType,
      q.GLAccount,
      q.GLDesc,

      case when a.Eligibilityindicator2 is not initial
      then a.Eligibilityindicator2
      when q.Eligibilityindicator3 is not initial
      then q.Eligibilityindicator3
      else a.Eligibilityindicator1
      end                                                                                                   as Eligibilityindicator,

      @Semantics.amount.currencyCode:'waers'
      @Aggregation.default: #SUM
      e.WhldgTaxAmtInCoCodeCrcy                                                                             as WithholdingTaxAmount,
      e.WithholdingTaxCode                                                                                  as WithholdingTaxCode,
      q.FixedAsset                                                                                          as AssetCode,

      a.GLAccount1,
      a.GLDesc1,
      //      case a.GLAccount1
      //      when '200100' then 'C.W.I.P.'
      //      else ' '
      //      end                                                                                                   as GLDesc1,

      q.MaterialDocument,
      q.invoiceReference,

      a.PlantName,
      a.PlantGSTIN,
      a.PlantSateCode,
      a.VendorSateCode,

      case
      when a.VendorGSTIN is initial
      then 'Unregisered'
      else 'Registered'
      end                                                                                                   as GSTPartyType,

      case
      when a.PlantSateCode = a.VendorSateCode
      then 'IntraState'
      when a.PlantSateCode <> a.VendorSateCode
      then 'InterState'
      else ' '
      end                                                                                                   as TransactionType,
      a.PurchaseOrderDate,
      a.DocumentItemText,
      a.CompanyCodeCurrency,
      a.ExchangeRate,
      a.TDSRate,
      a.CostCenter,
      a.ProfitCenter
}
