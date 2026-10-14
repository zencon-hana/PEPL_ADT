@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Customer Ageing Report'
@Metadata.ignorePropagatedAnnotations: true

define view entity Z_C_CustomerAgeingReport
  as select from Z_I_CustomerAgeing_P
{
  @UI.lineItem: [{ position: 10 }]
  key CompanyCode,

  @UI.lineItem: [{ position: 20 }]
  key AccountingDocument             as JournalEntry,

  key FiscalYear,
  key AccountingDocumentItem,

  @UI.selectionField: [{ position: 10 }]
  ClearingAccountingDocument,

  @UI.lineItem: [{ position: 30 }]
  Customer,

  @UI.lineItem: [{ position: 40 }]
  AccountingDocumentType             as JournalEntryType,

  @UI.lineItem: [{ position: 50 }]
  PaymentTerms,

  @UI.lineItem: [{ position: 60 }]
  NetDueDate                         as DueDate,

  @UI.lineItem: [{ position: 70 }]
  InvoiceReference,

  @UI.lineItem: [{ position: 80 }]
  AssignmentReference                as Assignment,

  @UI.lineItem: [{ position: 90 }]
  DocumentReferenceID                as Reference,

  @UI.lineItem: [{ position: 100 }]
  JournalEntryDate,

  @UI.lineItem: [{ position: 110 }]
  ExchangeRate,

  @UI.lineItem: [{ position: 120 }]
  GRN,

  @UI.lineItem: [{ position: 130 }]
  GRNDate,

  -- Local Currency References
  Currency,

  @Semantics.amount.currencyCode: 'Currency'
  OriginalAmount,

  @Semantics.amount.currencyCode: 'Currency'
  PaidAdjustedAmount,

  @Semantics.amount.currencyCode: 'Currency'
  OutstandingAmount,

  -- Foreign Currency References
  ForeignCurrency,

  @Semantics.amount.currencyCode: 'ForeignCurrency'
  OriginalAmountFC,

  @Semantics.amount.currencyCode: 'ForeignCurrency'
  PaidAdjustedAmountFC,

  @Semantics.amount.currencyCode: 'ForeignCurrency'
  OutstandingAmountFC
}
