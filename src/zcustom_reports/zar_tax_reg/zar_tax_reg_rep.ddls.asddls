@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'AR Tax Register Report'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZAR_TAX_REG_REP
  as select from    I_OperationalAcctgDocItem as _opp1
    left outer join I_OperationalAcctgDocItem as _opp      on  _opp.AccountingDocument     = _opp1.AccountingDocument
                                                           and _opp.FiscalYear             = _opp1.FiscalYear
                                                           and _opp.CompanyCode            = _opp1.CompanyCode
                                                           and _opp.AccountingDocumentItem = '002'
    left outer join I_BusinessPlace           as _busplace on _busplace.BusinessPlace = _opp.Plant
    left outer join I_Plant                   as _plant    on _plant.Plant = _opp.Plant
    left outer join I_PurchaseOrderAPI01      as _po       on _po.PurchaseOrder = _opp.PurchasingDocument
    left outer join I_Customer                as _cust     on _cust.Customer = _opp1.Customer
    left outer join I_Product                 as _prod     on _prod.Product = _opp1.Product
    left outer join I_OperationalAcctgDocItem as _opp2     on  _opp2.AccountingDocument           = _opp1.AccountingDocument
                                                           and _opp2.FiscalYear                   = _opp1.FiscalYear
                                                           and _opp2.CompanyCode                  = _opp1.CompanyCode
                                                           and _opp2.TransactionTypeDetermination = 'WIT'
    left outer join I_Withholdingtaxitem      as _with     on _with.WithholdingTaxCode = _opp2.WithholdingTaxCode
    left outer join I_SalesOrderItem          as _sale     on  _sale.SalesOrder     = _opp.SalesDocument
                                                           and _sale.SalesOrderItem = _opp.SalesDocumentItem
    left outer join I_GLAccountText           as _gltext   on _gltext.GLAccount = _with.GLAccount
    left outer join I_JournalEntry            as _jour     on  _jour.AccountingDocument = _opp1.AccountingDocument
                                                           and _jour.FiscalYear         = _opp1.FiscalYear
    left outer join I_OperationalAcctgDocItem as _opp3     on  _opp3.AccountingDocument   = _opp1.AccountingDocument
                                                           and _opp3.FiscalYear           = _opp1.FiscalYear
                                                           and _opp3.CompanyCode          = _opp1.CompanyCode
                                                           and _opp3.FinancialAccountType = 'K'
    left outer join I_OperationalAcctgDocItem as _cgst     on  _cgst.AccountingDocument             = _opp.AccountingDocument
                                                           and _cgst.FiscalYear                     = _opp.FiscalYear
                                                           and _cgst.CompanyCode                    = _opp.CompanyCode
                                                           and (
                                                              _cgst.TransactionTypeDetermination    = 'JIC'
                                                              or _cgst.TransactionTypeDetermination = 'JOC'
                                                            )
                                                           and _cgst.TaxItemGroup                   = _opp.TaxItemGroup

    left outer join I_OperationalAcctgDocItem as _sgst     on  _sgst.AccountingDocument             = _opp.AccountingDocument
                                                           and _sgst.FiscalYear                     = _opp.FiscalYear
                                                           and _sgst.CompanyCode                    = _opp.CompanyCode
                                                           and (
                                                              _sgst.TransactionTypeDetermination    = 'JIS'
                                                              or _sgst.TransactionTypeDetermination = 'JOS'
                                                            )
                                                           and _sgst.TaxItemGroup                   = _opp.TaxItemGroup

    left outer join I_OperationalAcctgDocItem as _igst     on  _igst.AccountingDocument             = _opp.AccountingDocument
                                                           and _igst.FiscalYear                     = _opp.FiscalYear
                                                           and _igst.CompanyCode                    = _opp.CompanyCode
                                                           and (
                                                              _igst.TransactionTypeDetermination    = 'JII'
                                                              or _igst.TransactionTypeDetermination = 'JOI'
                                                            )
                                                           and _igst.TaxItemGroup                   = _opp.TaxItemGroup

    left outer join I_ProductDescription_2    as _proddesc on _proddesc.Product = _opp.Product

{
  key _opp1.AccountingDocument                                                                    as VoucherNumber,
  key _opp1.AccountingDocumentItem,
  key _opp.SalesDocument                                                                          as PurOrderNumber,
  key _opp.SalesDocumentItem                                                                      as PurOrderItem,
      _opp.Plant                                                                                  as AccSiteCode,
      _opp.AccountingDocumentType                                                                 as VoucherType,
      _opp.FiscalPeriod                                                                           as AccPeriod,
      _opp.PostingDate                                                                            as VoucherDate,
      _opp.BaseUnit                                                                               as UOM,
      cast(_opp.AbsoluteAmountInTransacCrcy as abap.dec(13,2))                                    as ItemSerDetailAmt,
      _busplace.IN_GSTIdentificationNumber                                                        as AccSiteGSTIN,
      _plant.PlantName                                                                            as AccSiteDesc,
      _sale.SalesOrderDate                                                                        as PurOrdDate,
      _sale.SalesOrderType                                                                        as PurOrdType,
      _cust.Customer                                                                              as PartyCode,
      _cust.CustomerName                                                                          as PartyDesc,
      _cust.CityName                                                                              as PartyCity,
      _cust.Region                                                                                as PartyState,
      _cust.Country                                                                               as PartyCountry,
      _cust.PostalCode                                                                            as PartyPIN,
      _cust.TaxNumber3                                                                            as PartyGSTIN,
      _opp.Product                                                                                as ItemSerCode,
      _prod.ProductType                                                                           as ItemSerType,
      _prod.ProductGroup                                                                          as ItemSerGrp,
      _prod.ProductCategory                                                                       as ItemSerCat,
      _opp.IN_HSNOrSACCode                                                                        as HSN,
      cast(_with.WhldgTaxBaseAmtInCoCodeCrcy as abap.dec(13,2))                                   as TaxBaseAmt,
      cast(_with.WhldgTaxAmtInCoCodeCrcy as abap.dec(13,2))                                       as WithTaxAmt,
      _opp.TaxCode                                                                                as TaxCode,
      _with.GLAccount                                                                             as GLAcc,
      _with.WithholdingTaxPercent                                                                 as TaxRate,
      _opp1.NetDueDate                                                                            as NetDueDate,
      cast(_sale.OrderQuantity as abap.dec(13,2))                                                 as POQty,
      cast(_sale.NetPriceAmount as abap.dec(13,2))                                                as NetPriceAmt,
      _gltext.GLAccountName                                                                       as GLDesc,
      substring( _jour.OriginalReferenceDocument, 1, 10 )                                         as IRDocNumber,
      cast(_opp1.AbsoluteAmountInTransacCrcy as abap.dec(13,2))                                   as TotalAmount,
      _cgst.TransactionTypeDetermination                                                          as CGSTCode,
      cast(_cgst.AmountInTransactionCurrency as abap.dec(13,2))                                   as CGSTAmount,
      _sgst.TransactionTypeDetermination                                                          as SGSTCode,
      cast(_sgst.AmountInTransactionCurrency as abap.dec(13,2))                                   as SGSTAmount,
      _igst.TransactionTypeDetermination                                                          as IGSTCode,
      cast(_igst.AmountInTransactionCurrency as abap.dec(13,2))                                   as IGSTAmount,
      _proddesc.ProductDescription                                                                as ItemSerCodeDesc,
      case _opp.CompanyCodeCurrency
      when 'INR'
      then 'Domestic Currency'
      else 'Export Currency'
      end                                                                                         as TransType,

      cast(coalesce(get_numeric_value(_cgst.AmountInTransactionCurrency),0) as abap.dec( 16, 2 )) +
      cast(coalesce(get_numeric_value(_sgst.AmountInTransactionCurrency),0) as abap.dec( 16, 2 )) +
      cast(coalesce(get_numeric_value(_igst.AmountInTransactionCurrency),0) as abap.dec( 16, 2 )) as TotalTaxAmt,

      case _opp.TaxCode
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
        else ''
        end                                                                                       as TaxCodeDesc

}
where
  (
       _opp1.AccountingDocumentType = 'DG'
    or _opp1.AccountingDocumentType = 'DR'
  )
  and  _opp1.AccountingDocumentItem = '001'
