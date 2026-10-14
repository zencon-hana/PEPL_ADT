@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Purchase Register'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZPURCHASE01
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
                                                                                   //                                                                                   or b.TransactionTypeDetermination  = 'RKA'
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

    left outer join I_OperationalAcctgDocItem                     as I        on  a.AccountingDocument             = I.AccountingDocument
                                                                              and a.FiscalYear                     = I.FiscalYear
                                                                              and a.CompanyCode                    = I.CompanyCode
                                                                              and (
                                                                                 I.TransactionTypeDetermination    = 'JII'
                                                                                 or I.TransactionTypeDetermination = 'JIM'
                                                                               )
                                                                              and b.TaxItemGroup                   = I.TaxItemGroup

    left outer join I_OperationalAcctgDocItem                     as q        on  a.AccountingDocument           = q.AccountingDocument
                                                                              and a.FiscalYear                   = q.FiscalYear
                                                                              and a.CompanyCode                  = q.CompanyCode
                                                                              and q.TransactionTypeDetermination = 'DIF'

    left outer join zz1_tax_code1                                 as k        on a.TaxCode = k.tax_code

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
                                                                              and zq.TransactionTypeDetermination = 'WIT'

    left outer join I_Plant                                       as _plant   on _plant.Plant = b.Plant
    left outer join I_BusinessPlace                               as _buplace on _buplace.BusinessPlace = b.Plant
    left outer join I_PurchaseOrderAPI01                          as _po      on _po.PurchaseOrder = b.PurchasingDocument
    left outer join I_Withholdingtaxitem                          as _with    on  _with.WithholdingTaxCode     = zq.WithholdingTaxCode
                                                                              and _with.AccountingDocument     = zq.AccountingDocument
                                                                              and _with.AccountingDocumentItem = zq.AccountingDocumentItem

    left outer join I_OperationalAcctgDocItem                     as _jim     on  a.AccountingDocument              = _jim.AccountingDocument
                                                                              and a.FiscalYear                      = _jim.FiscalYear
                                                                              and a.CompanyCode                     = _jim.CompanyCode
                                                                              and _jim.TransactionTypeDetermination = 'JIM'
                                                                              and b.TaxItemGroup                    = _jim.TaxItemGroup

    left outer join I_OperationalAcctgDocItem                     as _rka     on  a.AccountingDocument              = _rka.AccountingDocument
                                                                              and a.FiscalYear                      = _rka.FiscalYear
                                                                              and a.CompanyCode                     = _rka.CompanyCode
                                                                              and _rka.TransactionTypeDetermination = 'RKA'
                                                                              and b.TaxItemGroup                    = _rka.TaxItemGroup


{
  key   a.AccountingDocument                                                 as DocumentNumber,
  key   a.CompanyCode                                                        as CompanyCode,
  key   a.FiscalYear                                                         as FiscalYear,
        @Semantics.amount.currencyCode:'waers'
        b.AmountInTransactionCurrency,
        zq.WithholdingTaxCode                                                as WithholdingTaxCode,
        zq.AccountingDocument                                                as AD1,
        zq.AccountingDocumentItem                                            as ADItem1,
        case when o.PurchaseOrderType is not initial
        then o.PurchaseOrderType
        else pp.PurchasingDocumentType end                                   as PurchaseOrderType,
        b.AccountingDocument                                                 as AD,
        b.PurchasingDocument                                                 as PO,
        b.PurchasingDocumentItem                                             as POitem,
        substring( l.OriginalReferenceDocument, 1, 10 )                      as IRDocNumber,
        b.Plant                                                              as Plant,
        b.DocumentDate                                                       as DocumentDate,
        a.FiscalPeriod                                                       as FiscalPeriod,
        a.AccountingDocumentType                                             as DocumentType,
        a.PostingDate                                                        as PostingDate,
        a.DebitCreditCode                                                    as DCIndictor,
        b.TaxCode                                                            as TaxCode,
        b.BaseUnit                                                           as meins,
        b.GLAccount                                                          as GLAccount1,
        a.CompanyCodeCurrency                                                as waers,
        z.AccountingDocumentItem                                             as AccountingDocumentItem,
        cast(b.Quantity as abap.dec(13,2))                                   as invoiceQuantity,
        @Semantics.amount.currencyCode:'waers'
        //        b.AmountInFunctionalCurrency                                         as TaxAmount,
        case a.AccountingDocumentType
        when 'RK'
        then b.AmountInFunctionalCurrency
        else
        (case _rka.TransactionTypeDetermination
        when 'RKA'
        then b.AmountInFunctionalCurrency + _rka.AmountInFunctionalCurrency
        else b.AmountInFunctionalCurrency
        end )
        end                                                                  as TaxAmount,

        @Semantics.amount.currencyCode:'waers'
        case a.AccountingDocumentType
        when 'RK'
        then (case I.TransactionTypeDetermination
        when 'JII'
        then
        cast(coalesce(get_numeric_value(b.AmountInFunctionalCurrency),0)as abap.curr( 16, 2 )) + cast(coalesce(get_numeric_value(I.AmountInTransactionCurrency),0)as abap.curr( 16, 2 ))
        when 'JIM'
        then
        cast(coalesce(get_numeric_value(b.AmountInFunctionalCurrency),0)as abap.curr( 16, 2 )) + cast(coalesce(get_numeric_value(I.AmountInTransactionCurrency),0)as abap.curr( 16, 2 ))
        else
        cast(coalesce(get_numeric_value(b.AmountInFunctionalCurrency),0)as abap.curr( 16, 2 )) + cast(coalesce(get_numeric_value(g.AmountInTransactionCurrency),0)as abap.curr( 16, 2 )) + cast(coalesce(get_numeric_value(H.AmountInTransactionCurrency),0)as abap.curr( 16, 2 ))
        end)
        else
        (case _rka.TransactionTypeDetermination
        when 'RKA'
        then
        cast(coalesce(get_numeric_value(b.AmountInFunctionalCurrency),0)as abap.curr( 16, 2 )) + cast(coalesce(get_numeric_value(_rka.AmountInFunctionalCurrency),0)as abap.curr( 16, 2 )) + cast(coalesce(get_numeric_value(g.AmountInTransactionCurrency),0)as abap.curr( 16, 2 )) + cast(coalesce(get_numeric_value(H.AmountInTransactionCurrency),0)as abap.curr( 16, 2 ))
        else
        (case I.TransactionTypeDetermination
        when 'JII'
        then
        cast(coalesce(get_numeric_value(b.AmountInFunctionalCurrency),0)as abap.curr( 16, 2 )) + cast(coalesce(get_numeric_value(I.AmountInTransactionCurrency),0)as abap.curr( 16, 2 ))
        when 'JIM'
        then
        cast(coalesce(get_numeric_value(b.AmountInFunctionalCurrency),0)as abap.curr( 16, 2 )) + cast(coalesce(get_numeric_value(I.AmountInTransactionCurrency),0)as abap.curr( 16, 2 ))
        else
        cast(coalesce(get_numeric_value(b.AmountInFunctionalCurrency),0)as abap.curr( 16, 2 )) + cast(coalesce(get_numeric_value(g.AmountInTransactionCurrency),0)as abap.curr( 16, 2 )) + cast(coalesce(get_numeric_value(H.AmountInTransactionCurrency),0)as abap.curr( 16, 2 ))
        end)
        end)
        end                                                                  as Total,

        @Semantics.amount.currencyCode:'waers'
        (_jim.OriglTxAbsltBaseAmtInAddlCrcy1 - b.AmountInFunctionalCurrency) as AssessableValue,
        b.IN_HSNOrSACCode                                                    as HSNCode,
        c.Supplier                                                           as Vendor,
        c.SupplierName                                                       as VendorName,
        c.TaxNumber3                                                         as VendorGSTIN,
        c.BPAddrCityName                                                     as City,
        c.Region                                                             as Region,
        c.BusinessPartnerPanNumber                                           as PAN,
        d.ProductGroup                                                       as MaterialGroup,
        d.Product                                                            as Poduct1,
        e.ProductDescription                                                 as ProductDescription,
        @Semantics.amount.currencyCode:'waers'
        g.AmountInTransactionCurrency                                        as CGSTAmount,
        @Semantics.amount.currencyCode:'waers'
        H.AmountInTransactionCurrency                                        as SGSTAmount,
        @Semantics.amount.currencyCode:'waers'
        I.AmountInTransactionCurrency                                        as IGSTAmount,
        k.cgst                                                               as Cgst,
        cast(k.sgst as abap.fltp(16,2))                                      as Sgst,
        cast(k.igst as abap.fltp(16,2))                                      as Igst,
        r.DocumentReferenceID                                                as Reference,
        n.GLAccountName                                                      as GLDesc1,
        p.ProductGroupName                                                   as Materialgroupdesc,
        case
        when b.Quantity = 0 then 0
        else cast(b.AmountInFunctionalCurrency as abap.dec( 16,2 )) / cast( b.Quantity as abap.dec( 16,2 ))
        end                                                                  as IR,

        //        @Semantics.amount.currencyCode:'waers'
        //        (case I.TransactionTypeDetermination
        //        when 'JII'
        //        then
        //        cast(coalesce(get_numeric_value(b.AmountInFunctionalCurrency),0)as abap.curr( 16, 2 )) + cast(coalesce(get_numeric_value(I.AmountInTransactionCurrency),0)as abap.curr( 16, 2 ))
        //        when 'JIM'
        //        then
        //        cast(coalesce(get_numeric_value(b.AmountInFunctionalCurrency),0)as abap.curr( 16, 2 )) + cast(coalesce(get_numeric_value(I.AmountInTransactionCurrency),0)as abap.curr( 16, 2 ))
        //        else
        //        cast(coalesce(get_numeric_value(b.AmountInFunctionalCurrency),0)as abap.curr( 16, 2 )) + cast(coalesce(get_numeric_value(g.AmountInTransactionCurrency),0)as abap.curr( 16, 2 )) + cast(coalesce(get_numeric_value(H.AmountInTransactionCurrency),0)as abap.curr( 16, 2 ))
        //        end )
        //        end                                                                  as Total,

        case c.Region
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
        end                                                                  as RegionDesc,

        case b.TaxCode
        //        case zq.WithholdingTaxCode
        when 'A0' then 'Zero Output Tax / Exempted Sale'
        when 'A1' then 'Output - SGST & CGST 5% Domestic'
        when 'A2' then 'Output - SGST & CGST 5% Domestic'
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
        when 'G4' then 'CGST 9% +SGST 9% - Domestic input GST'
        when 'R1' then 'RCM Credit - CGST & SGST 5%'
        when 'R2' then 'RCM Credit - CGST & SGST 12%'
        when 'R3' then 'RCM Credit - CGST & SGST 18%'
        when 'R4' then 'RCM Credit - CGST & SGST 28%'
        when 'R5' then 'RCM Credit - IGST 5%'
        when 'R6' then 'RCM Credit - IGST 12%'
        when 'R7' then 'RCM Credit - IGST 18%'
        when 'R8' then 'RCM Credit - IGST 28%'
        when 'RA' then 'RCM Non Ded - CGST & SGST 5%'
        when 'RB' then 'RCM Non Ded - CGST & SGST 12%'
        when 'RC' then 'RCM Non Ded - CGST & SGST 18%'
        when 'RD' then 'RCM Non Ded - CGST & SGST 28%'
        when 'RE' then 'RCM Non Ded - IGST 5%'
        when 'RF' then 'RCM Non Ded - IGST 12%'
        when 'RG' then 'RCM Non Ded - IGST 18%'
        when 'RH' then 'RCM Non Ded - IGST 28%'
        when 'V0' then 'Zero Input Tax / Exempted Purchase'
        when 'V1' then 'Input Credit - SGST & CGST 5%'
        when 'V2' then 'Input Credit - SGST & CGST 12%'
        when 'V3' then 'Input Credit - SGST & CGST 18%'
        when 'V4' then 'Input Credit - SGST & CGST 28%'
        when 'V5' then 'Input Credit - IGST 5%'
        when 'V6' then 'Input Credit - IGST 12%'
        when 'V7' then 'Input Credit - IGST 18%'
        when 'V8' then 'Input Credit - IGST 28%'
        when 'VA' then 'Input Non Ded - SGST & CGST 5%'
        when 'VB' then 'Input Non Ded - SGST & CGST 12%'
        when 'VC' then 'Input Non Ded - SGST & CGST 18%'
        when 'VD' then 'Input Non Ded - SGST & CGST 28%'
        when 'VE' then 'Input Non Ded - IGST 5%'
        when 'VF' then 'Input Non Ded - IGST 12%'
        when 'VG' then 'Input Non Ded - IGST 18%'
        when 'VH' then 'Input Non Ded - IGST 28%'
        when 'K1' then 'IGST 18% - Imports'
        when 'K2' then 'IGST 18% - Imports + Comp CESS 18%'
        when 'K3' then 'IGST 18% - Imports - ND'
        when 'K4' then 'IGST 18% - Imports + Comp CESS 18% - ND'
        else ''
        end                                                                  as TaxCodeDesc,

        case b.TaxCode
        when 'G0' then 'NO'
        when 'G1' then 'NO'
        when 'G2' then 'NO'
        when 'G4' then 'NO'
        when 'G5' then 'NO'
        when 'G7' then 'NO'
        when 'G8' then 'NO'
        when 'G9' then 'NO'
        when 'GA' then 'NO'
        when 'GB' then 'NO'
        when 'GC' then 'NO'
        when 'GF' then 'NO'
        when 'GH' then 'NO'
        when 'GJ' then 'NO'
        when 'GK' then 'NO'
        when 'GL' then 'NO'
        when 'GM' then 'NO'
        when 'GN' then 'NO'
        when 'GO' then 'NO'
        when 'GP' then 'NO'
        when 'GQ' then 'NO'
        when 'R1' then 'YES'
        when 'R2' then 'YES'
        when 'R3' then 'YES'
        when 'R4' then 'YES'
        when 'R5' then 'YES'
        when 'R6' then 'YES'
        when 'R7' then 'YES'
        when 'R8' then 'YES'
        when 'R9' then 'YES'
        when 'RA' then 'YES'
        when 'RB' then 'YES'
        when 'RC' then 'YES'
        when 'RD' then 'YES'
        when 'RE' then 'YES'
        when 'RF' then 'YES'
        when 'RG' then 'YES'
        when 'RH' then 'YES'
        when 'S1' then 'NO'
        when 'S2' then 'NO'
        when 'S3' then 'NO'
        when 'S4' then 'NO'
        when 'S5' then 'NO'
        when 'S6' then 'NO'
        when 'S7' then 'NO'
        when 'S8' then 'NO'
        when 'S9' then 'NO'
        when 'SA' then 'NO'
        else ''
        end                                                                  as RevercedChargeFlag,

        j.IsReversed                                                         as ReversedIndicator,
        j.ReversalReferenceDocument                                          as ReversalReferenceDocument,

        case a.AccountingDocumentType
        when 'RE' then 'INV'
        when 'KG' then 'CR'
        when 'KR' then 'INV'
        else ' '
        end                                                                  as DocumentType1,

        case a.AccountingDocumentType
        when 'RE' then 'TAX'
        when 'KG' then 'TAX'
        when 'KR' then 'INV'
        else ' '
        end                                                                  as SupplyType,
        @Semantics.amount.currencyCode:'waers'
        q.AmountInTransactionCurrency                                        as dif,
        _plant.PlantName,
        _buplace.IN_GSTIdentificationNumber                                  as PlantGSTIN,
        substring( _buplace.IN_GSTIdentificationNumber, 1, 2 )               as PlantSateCode,
        substring( c.TaxNumber3, 1, 2 )                                      as VendorSateCode,
        _po.PurchaseOrderDate,
        a.DocumentItemText,
        r.CompanyCodeCurrency,
        r.ExchangeRate,
        _with.WithholdingTaxPercent                                          as TDSRate,

        b.CostCenter                                                         as CostCenter,  //Added by SR on 01.06.2026
        b.ProfitCenter                                                       as ProfitCenter //Added by SR on 01.06.2026

}
where
  (
    (
      (
           a.AccountingDocumentType = 'RE'
        or a.AccountingDocumentType = 'KR'
        or a.AccountingDocumentType = 'RR'
        or a.AccountingDocumentType = 'RK'
      )
    )

    or(
      (
//           a.AccountingDocumentType = 'KA'
         a.AccountingDocumentType = 'KG'
      )
    )
  )
  and      a.AccountingDocumentItem = '001'
