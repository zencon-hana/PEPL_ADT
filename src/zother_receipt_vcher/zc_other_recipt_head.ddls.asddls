@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view for Other Recipt Voucher'
@Metadata: {
    allowExtensions: true,
    ignorePropagatedAnnotations: true
}
define root view entity ZC_OTHER_RECIPT_HEAD  as projection on ZI_OTHER_RECIT_HEADER
 association [0..*] to ZC_OTHER_RECIPT_Item as _item on  $projection.AccountingDocument = _item.AccountingDocument
                                                        and $projection.CompanyCode        = _item.CompanyCode
                                                        and $projection.FiscalYear         = _item.FiscalYear
                                                        and $projection.Ledger             = _item.Ledger

{
    key AccountingDocument,
    key CompanyCode,
    key FiscalYear,
    Ledger,
    LedgerGLLineItem,
    AccountingDocumentItem,
    HouseBank,
    BankAccount,
    BankName,
    Plant,
    instru,
    InvoiceReference,
    InvoiceReferenceFiscalYear,
    Customer,
    CustomerName,
    StreetName,
    CityName,
    Country,
    PostalCode,
    Region,
    RegionCodeDesc,
    TelephoneNumber1,
    TaxNumber3,
    Trnsactionsite,
    ACCsite,
    VocheNumber,
    Vohcerdate,
    DocumentDate,
    Currency,
    AbsoluteExchangeRate,
    PONO,
    Pdte,
    potype,
    SupInvRef,
    SupInvDate,
    duedte,
    cusacccde,
    cusaccdes,
    legacccde,
    legaccdes,
    Headnarr,
    cretedby,
    creatdte,
    Trasctype,
    priview,
    zip,
    pdf_url,
    status,
    message,
      /*Association*/
      _item
    
}
