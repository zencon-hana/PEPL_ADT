@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'TDS Report'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZTDS_REP
  as select from    I_OperationalAcctgDocItem as a
    left outer join I_OperationalAcctgDocItem as b on  a.AccountingDocument           = b.AccountingDocument
                                                   and a.FiscalYear                   = b.FiscalYear
                                                   and a.CompanyCode                  = b.CompanyCode
    //                                                   and a.AccountingDocumentItem       = b.AccountingDocumentItem
                                                   and (
                                                      b.AccountingDocumentItemType    = 'W'
                                                      or b.AccountingDocumentItemType = 'M'
                                                    )

    left outer join I_OperationalAcctgDocItem as h on  a.AccountingDocument     = h.AccountingDocument
                                                   and a.FiscalYear             = h.FiscalYear
                                                   and a.CompanyCode            = h.CompanyCode
                                                   and h.AccountingDocumentItem = '002'

    left outer join I_Supplier                as c on a.Supplier = c.Supplier

    left outer join I_Product                 as d on b.Product = d.Product

    left outer join I_Withholdingtaxitem      as e on  a.AccountingDocument     = e.AccountingDocument
                                                   and a.AccountingDocumentItem = e.AccountingDocumentItem
                                                   and a.FiscalYear             = e.FiscalYear

    left outer join I_GLAccountText           as F on e.GLAccount = F.GLAccount

    left outer join I_JournalEntry            as g on  a.AccountingDocument = g.AccountingDocument
                                                   and a.FiscalYear         = g.FiscalYear
    left outer join I_Plant                   as i on i.Plant = b.Plant

    left outer join I_WithholdingTaxCode      as j on j.WithholdingTaxCode = e.WithholdingTaxCode
{
  key a.AccountingDocument                                                                 as AccountingDocument,
  key e.GLAccount                                                                          as GLAccount,
  key substring( a.OriginalReferenceDocument, 1, 10 )                                      as BillPassingnumber,
      a.FiscalYear                                                                         as FiscalYear,
      a.DocumentDate                                                                       as DocumentDate,
      a.PostingDate                                                                        as PostingDate,
      a.AccountingDocumentType                                                             as AccountingDocumentType,
      b.Plant                                                                              as Plant,
      a.CompanyCodeCurrency                                                                as waers,
      @Semantics.amount.currencyCode:'waers'
      @UI.hidden: true
      a.TaxAmount                                                                          as TaxAmount,
      c.Supplier                                                                           as Vendor,
      c.SupplierName                                                                       as VendorName,
      c.BusinessPartnerPanNumber                                                           as PAN,
      h.Product                                                                            as Product,
      F.GLAccountName                                                                      as GLDesc,
      g.DocumentReferenceID                                                                as Reference,
      g.IsReversed                                                                         as ReversalIndicator,
      g.ReversalReferenceDocument                                                          as ReversalReferenceDocument,
      e.WithholdingTaxCode                                                                 as TaxCode,
      e.WithholdingTaxPercent                                                              as TaxPercentage,
      @Semantics.amount.currencyCode:'waers'
      @Aggregation.default: #SUM
      e.WhldgTaxBaseAmtInCoCodeCrcy                                                        as TaxBaseAmount,
      @Semantics.amount.currencyCode:'waers'
      @Aggregation.default: #SUM
      e.WhldgTaxAmtInCoCodeCrcy                                                            as WithholdingTaxAmount,
      @Semantics.amount.currencyCode:'waers'
      @Aggregation.default: #SUM
      cast ((e.WhldgTaxBaseAmtInCoCodeCrcy - e.WhldgTaxAmtInCoCodeCrcy) as abap.dec(16,2)) as NetBillAmount,
      i.PlantName,
      j.WhldgTaxCodeName                                                                   as TaxCodeDesc,
      e.SupplierRecipientType                                                              as deducteeCat,
      b.IN_HSNOrSACCode                                                                    as HSNCode //Added by SR on 01.06.2026
}
where
  (
       a.AccountingDocumentType = 'RE'
    or a.AccountingDocumentType = 'KA'
    or a.AccountingDocumentType = 'KR'
    or a.AccountingDocumentType = 'RR'
  )
  and  a.AccountingDocumentItem = '001'
  and  e.GLAccount              is not initial
