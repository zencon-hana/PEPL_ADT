@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #CHECK
@EndUserText.label: 'Customer Ageing Report Data Model'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #L,
    dataClass: #MIXED
}
define view entity Z_I_CustomerAgeing_P
  as select from I_OperationalAcctgDocItem as Item

  -- Join to Header Journal Entry details
  left outer join I_JournalEntry as Header
    on  Item.CompanyCode        = Header.CompanyCode
    and Item.AccountingDocument = Header.AccountingDocument
    and Item.FiscalYear         = Header.FiscalYear

  -- Join to Material Document Item via Purchasing Document & Item
  left outer join I_MaterialDocumentItem_2 as MatDoc
    on  Item.PurchasingDocument     = MatDoc.PurchaseOrder
    and Item.PurchasingDocumentItem = MatDoc.PurchaseOrderItem

{
  key Item.CompanyCode,
  key Item.AccountingDocument,
  key Item.FiscalYear,
  key Item.AccountingDocumentItem,

      -- Clearing Information
     Item.ClearingJournalEntry as ClearingAccountingDocument,

      -- Customer & Bassic Info
      Item.Customer,
      Item.AccountingDocumentType,
      Item.PaymentTerms,
      Item.NetDueDate,
      Item.InvoiceReference,
      Item.AssignmentReference,

      -- Header / Reference Fields
      Header.DocumentReferenceID,
      Header.DocumentDate                     as JournalEntryDate,
      Header.AbsoluteExchangeRate             as ExchangeRate,

      -- GRN Details
      MatDoc.MaterialDocument                 as GRN,
      MatDoc.DocumentDate                     as GRNDate,

      -- Amounts in Company Code Currency (Local Currency)
      Item.BalanceTransactionCurrency         as Currency,
      @Semantics.amount.currencyCode: 'Currency'
      Item.AbsoluteAmountInCoCodeCrcy         as OriginalAmount,
      @Semantics.amount.currencyCode: 'Currency'
      Item.NetPaymentAbsoluteAmount           as PaidAdjustedAmount,

    -- Calculated Outstanding Amount (Local Currency)
  @Semantics.amount.currencyCode: 'Currency'
  cast(
    ( cast( coalesce(Item.AbsoluteAmountInCoCodeCrcy, cast( 0 as abap.curr(23,2) ) ) as abap.dec(23,2) ) -
      cast( coalesce( Item.NetPaymentAbsoluteAmount, cast( 0 as abap.curr(23,2) ) ) as abap.dec(23,2) )
    ) as abap.curr(23,2)
  ) as OutstandingAmount,
      -- Amounts in Transaction Currency (Foreign Currency)
      Item.TransactionCurrency                as ForeignCurrency,
      @Semantics.amount.currencyCode: 'ForeignCurrency'
      abs( Item.AmountInTransactionCurrency ) as OriginalAmountFC,
      @Semantics.amount.currencyCode: 'ForeignCurrency'
      Item.NetPaymentAbsoluteAmount           as PaidAdjustedAmountFC,

      -- Calculated Outstanding Amount (Foreign Currency)
      @Semantics.amount.currencyCode: 'ForeignCurrency'
      cast(
      ( cast( coalesce(Item.AmountInTransactionCurrency, cast( 0 as abap.curr(23,2) ) ) as abap.dec(23,2) ) -
      cast( coalesce( Item.NetPaymentAbsoluteAmount, cast( 0 as abap.curr(23,2) ) ) as abap.dec(23,2) )
    ) as abap.curr(23,2)
      )                                       as OutstandingAmountFC
}
