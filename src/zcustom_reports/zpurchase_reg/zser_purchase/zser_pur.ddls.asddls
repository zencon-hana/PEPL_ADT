@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Service Purchase Register'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZSER_PUR
  as select from ZSER_PUR02 as _Pur
{
  key _Pur.DocumentNumber,
  key _Pur.CompanyCode,
  key _Pur.FiscalYear,
  key _Pur.AccountingDocumentItem,
  key _Pur.IRDocNumber,
      _Pur.AssetCode,
      _Pur.PO,
      _Pur.POitem,
      _Pur.PurchaseOrderType,
      _Pur.SupplierInvoiceItem,
      _Pur.DocumentType,
      _Pur.Plant,
      _Pur.DocumentDate,
      _Pur.FiscalPeriod,
      _Pur.PostingDate,
      _Pur.DCIndictor,
      _Pur.TaxCode,
      _Pur.meins,
      @UI.hidden: true
      _Pur.waers,
      _Pur.invoiceQuantity,
      _Pur.IR,
      @Semantics.amount.currencyCode:'waers'
      @Aggregation.default: #SUM
      _Pur.TaxAmount,
      _Pur.HSNCode,
      _Pur.Vendor,
      _Pur.VendorName,
      _Pur.VendorGSTIN,
      _Pur.City,
      _Pur.Region,
      _Pur.MaterialGroup,
      _Pur.Poduct1,
      _Pur.ProductDescription,
      @Semantics.amount.currencyCode:'waers'
      @Aggregation.default: #SUM
      _Pur.CGSTAmount,
      @Semantics.amount.currencyCode:'waers'
      @Aggregation.default: #SUM
      _Pur.SGSTAmount,
      @Semantics.amount.currencyCode:'waers'
      @Aggregation.default: #SUM
      _Pur.IGSTAmount,
      _Pur.Cgst,
      _Pur.Sgst,
      _Pur.Igst,
      _Pur.Reference,
      _Pur.Materialgroupdesc,
      @Semantics.amount.currencyCode:'waers'
      @Aggregation.default: #SUM
      _Pur.Total,
      _Pur.RegionDesc,
      _Pur.TaxCodeDesc,
      @UI.hidden: true
      _Pur.IsInvoice,
      @UI.hidden: true
      _Pur.IsSubsequentDebitCredit,
      _Pur.ReversedIndicator,
      _Pur.ReversalReferenceDocument,
      _Pur.IRDocType,
      _Pur.RevercedChargeFlag,
      _Pur.DocumentType1,
      _Pur.SupplyType,
      _Pur.Eligibilityindicator,
      _Pur.PAN,
      @Semantics.amount.currencyCode:'waers'
      @Aggregation.default: #SUM
      _Pur.WithholdingTaxAmount,
      _Pur.WithholdingTaxCode,

      case
      when _Pur.AssetCode is null
      then _Pur.GLAccount1
      else _Pur.GLAccount
      end                                          as GLAccount,

      case
      when _Pur.AssetCode is null
      then _Pur.GLDesc1
      else _Pur.GLDesc
      end                                          as GLDesc,

      _Pur.MaterialDocument,
      _Pur.invoiceReference,
      _Pur.PlantName,
      _Pur.PlantGSTIN,
      _Pur.PlantSateCode,
      _Pur.GSTPartyType,
      _Pur.TransactionType,
      _Pur.PurchaseOrderDate,
      _Pur.DocumentItemText,
      _Pur.CompanyCodeCurrency,
      cast(_Pur.ExchangeRate as abap.dec( 13, 2 )) as ExchangeRate,
      _Pur.TDSRate,
      _Pur.CostCenter,
      _Pur.ProfitCenter

}
