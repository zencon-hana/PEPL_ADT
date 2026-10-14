@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption View for Debit Note Head'

@Metadata: {
    allowExtensions: true,
    ignorePropagatedAnnotations: true
}
define root view entity ZC_AP_DEBIT_NOTE_HEAD
  provider contract transactional_query
  as projection on ZI_AP_DEBIT_NOTE_HEAD
  association [0..*] to ZC_AP_DEBIT_NOTE_ITEM as _item on  $projection.AccountingDocument = _item.AccountingDocument
                                                       and $projection.CompanyCode        = _item.CompanyCode
                                                       and $projection.FiscalYear         = _item.FiscalYear
                                                       and $projection.Ledger              = _item.Ledger
{
  key CompanyCode,
  key FiscalYear,
  key AccountingDocument,
  Ledger,
    LedgerGLLineItem,
    GLAccountName,
    DocumentDate,
      Supplier,
      Plant,
      AuthorizationGroup,
      BusinessPartnerFormOfAddress,
      CompanyCodeCurrency,
      CompanyCodeName,
      SupplierName,
      Region,
      CityName,
      StreetName,
      PostalCode,
      PhoneNumber1,
      TaxNumber3,
      BPTaxNumber,
      GLAccount,
      ReferenceDocument,
      AbsoluteExchangeRate,
      createdby,
      approveby,
      approvedt,
      createdt,
      DocumentReferenceID,
      AccountingDocumentHeaderText,
      NetDueDate,
      Trasctype,
       Remarks,
      TransactionCurrency,
      priview,
      ZIP,
      pdf_url,
      status,
       Remark,
      message,
    
      /*Association*/
      _item
}
