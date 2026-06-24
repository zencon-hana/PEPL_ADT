@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Service Purchase Register'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZSER_PUR04
  as select from    I_OperationalAcctgDocItem as a
    left outer join I_OperationalAcctgDocItem as b on  b.AccountingDocument         = a.AccountingDocument
                                                   and b.FiscalYear                 = a.FiscalYear
                                                   and b.CompanyCode                = a.CompanyCode
                                                   and b.AccountingDocumentItemType = 'S'
                                                   and b.AssetTransactionType       is not initial

    left outer join I_OperationalAcctgDocItem as c on  c.AccountingDocument           = a.AccountingDocument
                                                   and c.FiscalYear                   = a.FiscalYear
                                                   and c.CompanyCode                  = a.CompanyCode
                                                   and c.TransactionTypeDetermination = 'JIC'
                                                   and c.TaxItemGroup                 = b.TaxItemGroup

    left outer join I_OperationalAcctgDocItem as d on  d.AccountingDocument           = a.AccountingDocument
                                                   and d.FiscalYear                   = a.FiscalYear
                                                   and d.CompanyCode                  = a.CompanyCode
                                                   and d.TransactionTypeDetermination = 'JIS'
                                                   and d.TaxItemGroup                 = b.TaxItemGroup

    left outer join I_OperationalAcctgDocItem as e on  e.AccountingDocument           = a.AccountingDocument
                                                   and e.FiscalYear                   = a.FiscalYear
                                                   and e.CompanyCode                  = a.CompanyCode
                                                   and e.TransactionTypeDetermination = 'JII'
                                                   and e.TaxItemGroup                 = b.TaxItemGroup

    left outer join I_ProductDescription      as f on b.Product = f.Product
{
  a.AccountingDocument,
  a.FiscalYear,
  a.CompanyCode,
  b.PurchasingDocument,
  b.PurchasingDocumentItem,
  cast(b.Quantity as abap.dec(13,2)) as Quantity,
  b.CompanyCodeCurrency              as waers,
  b.Product,
  b.IN_HSNOrSACCode                  as HSNCode,
  b.Plant,
  b.DocumentDate,
  f.ProductDescription,
  @Semantics.amount.currencyCode: 'waers'
  b.AmountInFunctionalCurrency       as TaxAmount,
  @Semantics.amount.currencyCode: 'waers'
  c.AmountInTransactionCurrency      as CGSTAmount,
  @Semantics.amount.currencyCode: 'waers'
  d.AmountInTransactionCurrency      as SGSTAmount,
  @Semantics.amount.currencyCode: 'waers'
  e.AmountInTransactionCurrency      as IGSTAmount,

  @Semantics.amount.currencyCode:'waers'
  case e.TransactionTypeDetermination
  when 'JII'
  then
  cast((b.AmountInFunctionalCurrency + e.AmountInTransactionCurrency) as abap.curr(16,2))
  else
  cast((b.AmountInFunctionalCurrency + c.AmountInTransactionCurrency + d.AmountInTransactionCurrency) as abap.curr(16,2))
  end                                as Total
}
where
      a.AccountingDocumentType = 'RE'
  and a.AccountingDocumentItem = '001'
