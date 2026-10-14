@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view for Credit Note head'
@Metadata: {
    allowExtensions: true,
    ignorePropagatedAnnotations: true
}
//@ObjectModel.supportedCapabilities: [ #OUTPUT_FORM_DATA_PROVIDER ]
define root view entity ZC_AP_CRNT_HEAD
  provider contract transactional_query
  as projection on ZI_AP_CRNT_HEAD
  association [1..*] to ZC_AP_crnt_ITEM as _item on  $projection.AccountingDocument = _item.AccountingDocument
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
      Supplier,
      DocumentDate,
      Plant,
      note,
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
      TransactionCurrency,
      Remarks,
      
      priview,
      ZIP,
      pdf_url,
      status,
      Remark,
      message,
      /*Association*/
      _item
}
