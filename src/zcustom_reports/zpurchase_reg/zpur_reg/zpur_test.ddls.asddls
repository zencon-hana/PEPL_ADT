@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'TEST'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZPUR_TEST
  as select from    I_OperationalAcctgDocItem                     as a
    left outer join I_OperationalAcctgDocItem                     as b        on  a.AccountingDocument                = b.AccountingDocument
                                                                              and a.FiscalYear                        = b.FiscalYear
                                                                              and a.CompanyCode                       = b.CompanyCode
                                                                              and (
                                                                                 b.AccountingDocumentItemType         = 'W'
                                                                                 //                                                                           or b.CostCenter                 is not initial
                                                                                 or b.AccountingDocumentItemType      = 'M'
                                                                                 or b.AccountingDocumentItem          = '002'
                                                                                 or b.AccountingDocumentItemType      = 'F'
                                                                                 or(
                                                                                   b.AccountingDocumentItemType       = 'S'
                                                                                   and b.TransactionTypeDetermination = 'KBS'
                                                                                 )
                                                                               )
    left outer join I_Supplier                                    as c        on a.Supplier = c.Supplier

    left outer join I_Product                                     as d        on b.Product = d.Product

    left outer join I_ProductDescription                          as e        on d.Product = e.Product

    left outer join I_ProductPlantBasic                           as f        on  b.Product = f.Product
                                                                              and b.Plant   = f.Plant
    left outer join I_OperationalAcctgDocItem                     as g        on  a.AccountingDocument           = g.AccountingDocument
                                                                              and a.FiscalYear                   = g.FiscalYear
                                                                              and a.CompanyCode                  = g.CompanyCode
                                                                              and g.TransactionTypeDetermination = 'JIC'
                                                                              and b.TaxItemGroup                 = g.TaxItemGroup

    left outer join I_OperationalAcctgDocItem                     as H        on  a.AccountingDocument           = H.AccountingDocument
                                                                              and a.FiscalYear                   = H.FiscalYear
                                                                              and a.CompanyCode                  = H.CompanyCode
                                                                              and H.TransactionTypeDetermination = 'JIS'
                                                                              and b.TaxItemGroup                 = H.TaxItemGroup
    left outer join I_OperationalAcctgDocItem                     as z        on  a.AccountingDocument         = z.AccountingDocument
                                                                              and a.FiscalYear                 = z.FiscalYear
                                                                              and a.CompanyCode                = z.CompanyCode
                                                                              and b.TaxItemGroup               = z.TaxItemGroup
                                                                              and z.AccountingDocumentItemType = 'W'
    left outer join I_OperationalAcctgDocItem                     as zz       on  a.AccountingDocument      = zz.AccountingDocument
                                                                              and a.FiscalYear              = zz.FiscalYear
                                                                              and a.CompanyCode             = zz.CompanyCode
                                                                              and b.TaxItemGroup            = zz.TaxItemGroup
                                                                              and a.FiscalYear              = zz.FiscalYear
                                                                              and zz.AccountingDocumentItem = '002'
    left outer join I_OperationalAcctgDocItem                     as I        on  a.AccountingDocument           = I.AccountingDocument
                                                                              and a.FiscalYear                   = I.FiscalYear
                                                                              and a.CompanyCode                  = I.CompanyCode
                                                                              and I.TransactionTypeDetermination = 'JII'
                                                                              and b.TaxItemGroup                 = I.TaxItemGroup

    left outer join I_OperationalAcctgDocItem                     as q        on  a.AccountingDocument           = q.AccountingDocument
                                                                              and a.FiscalYear                   = q.FiscalYear
                                                                              and a.CompanyCode                  = q.CompanyCode
                                                                              and q.TransactionTypeDetermination = 'DIF'
    left outer join zz1_tax_code1                                 as k        on zz.TaxCode = k.tax_code
    left outer join I_JournalEntry                                as l        on  a.AccountingDocument    = l.AccountingDocument
                                                                              and l.ReferenceDocumentType = 'RMRP'
                                                                              and a.FiscalYear            = l.FiscalYear
    left outer join I_JournalEntry                                as r        on  a.AccountingDocument = r.AccountingDocument
                                                                              and a.FiscalYear         = r.FiscalYear
                                                                              and a.CompanyCode        = r.CompanyCode
    left outer join I_ProductGroupText_2                          as p        on d.ProductGroup = p.ProductGroup

    left outer join I_AccountingDocumentJournal( P_Language:'E' ) as j        on  a.AccountingDocument = j.AccountingDocument
                                                                              and j.LedgerGLLineItem   = '000001'
                                                                              and j.Ledger             = '0L'
                                                                              and a.FiscalYear         = j.FiscalYear
                                                                              and a.CompanyCode        = j.CompanyCode

    left outer join I_GLAccountText                               as n        on b.GLAccount = n.GLAccount

    left outer join I_PurchaseOrderAPI01                          as o        on o.PurchaseOrder = b.PurchasingDocument

    left outer join I_SchedgagrmthdrApi01                         as pp       on pp.SchedulingAgreement = b.PurchasingDocument

    left outer join I_OperationalAcctgDocItem                     as zq       on  a.AccountingDocument            = zq.AccountingDocument
                                                                              and a.FiscalYear                    = zq.FiscalYear
                                                                              and a.CompanyCode                   = zq.CompanyCode
    //                                                                        and b.TaxItemGroup               = z.TaxItemGroup
                                                                              and zq.TransactionTypeDetermination = 'WIT'
//
    left outer join I_Plant                                       as _plant   on _plant.Plant = b.Plant
    left outer join I_BusinessPlace                               as _buplace on _buplace.BusinessPlace = b.Plant
    left outer join I_PurchaseOrderAPI01                          as _po      on _po.PurchaseOrder = b.PurchasingDocument
    left outer join I_Withholdingtaxitem                          as _with    on _with.WithholdingTaxCode = zq.WithholdingTaxCode
{
  key   a.AccountingDocument                            as DocumentNumber,
  key   a.CompanyCode                                   as CompanyCode,
  key   a.FiscalYear                                    as FiscalYear,
        a.FiscalPeriod                                  as FiscalPeriod,
        a.AccountingDocumentType                        as DocumentType,
        a.PostingDate                                   as PostingDate,
        a.DebitCreditCode                               as DCIndictor,
        a.CompanyCodeCurrency                           as waers,
        b.AccountingDocument                            as AD,
        b.PurchasingDocument                            as PO,
        b.PurchasingDocumentItem                        as POitem,
        b.Plant                                         as Plant,
        b.DocumentDate                                  as DocumentDate,
        b.TaxCode                                       as TaxCode,
        b.BaseUnit                                      as meins,
        b.GLAccount                                     as GLAccount1,
        cast(b.Quantity as abap.dec(13,2))              as invoiceQuantity,
        @Semantics.amount.currencyCode:'waers'
        b.AmountInFunctionalCurrency                    as TaxAmount,
        b.IN_HSNOrSACCode                               as HSNCode,
        case
        when b.Quantity = 0 then 0
        else cast(b.AmountInFunctionalCurrency as abap.dec( 16,2 )) / cast( b.Quantity as abap.dec( 16,2 ))
        end                                             as IR,
        c.Supplier                                      as Vendor,
        c.SupplierName                                  as VendorName,
        c.TaxNumber3                                    as VendorGSTIN,
        c.BPAddrCityName                                as City,
        c.Region                                        as Region,
        c.BusinessPartnerPanNumber                      as PAN,
        substring( c.TaxNumber3, 1, 2 )                 as VendorSateCode,
        d.ProductGroup                                  as MaterialGroup,
        d.Product                                       as Poduct1,
        e.ProductDescription                            as ProductDescription,
        @Semantics.amount.currencyCode:'waers'
        g.AmountInTransactionCurrency                   as CGSTAmount,
        @Semantics.amount.currencyCode:'waers'
        H.AmountInTransactionCurrency                   as SGSTAmount,
        z.AccountingDocumentItem                        as AccountingDocumentItem,
        @Semantics.amount.currencyCode:'waers'
        I.AmountInTransactionCurrency                   as IGSTAmount,
        @Semantics.amount.currencyCode:'waers'
        q.AmountInTransactionCurrency                   as dif,
        k.cgst                                          as Cgst,
        cast(k.sgst as abap.fltp(16,2))                 as Sgst,
        cast(k.igst as abap.fltp(16,2))                 as Igst,
        substring( l.OriginalReferenceDocument, 1, 10 ) as IRDocNumber,
        r.DocumentReferenceID                           as Reference,
        r.CompanyCodeCurrency,
        r.ExchangeRate,
        _with.WithholdingTaxPercent                            as TDSRate
}
where
  (
    (
      (
           a.AccountingDocumentType = 'RE'
        or a.AccountingDocumentType = 'KR'
        or a.AccountingDocumentType = 'RR'
      )
      //      and b.AmountInTransactionCurrency > 1
    )

    or(
      (
           a.AccountingDocumentType = 'KA'
        or a.AccountingDocumentType = 'KG'
      )
      //      and b.AmountInTransactionCurrency < 0
    )
  )
  and      a.AccountingDocumentItem = '001'
