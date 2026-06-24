@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for Vend Cust Acc stat'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_VEND_CUST_ACC_HEAD
   as select from I_AccountingDocumentJournal(
                    P_Language: $session.system_language ) as _head

    left outer join I_AccountingDocumentJournal(
                    P_Language: $session.system_language ) as _head2
      on  _head.AccountingDocument = _head2.AccountingDocument
      and _head.CompanyCode        = _head2.CompanyCode
      and _head.FiscalYear         = _head2.FiscalYear
      and _head2.Ledger            = '0L'
      and _head2.LedgerGLLineItem  = '000002'

    association [0..1] to I_Customer as _customer
      on $projection.Customer = _customer.Customer

    association [0..1] to I_Supplier as _supplier
      on $projection.Supplier = _supplier.Supplier

{
  key _head.CompanyCode,
  key _head.FiscalYear,
  key _head.Supplier,
      _head.FiscalPeriod,
      _head.AccountingDocument,
      _head.Ledger,
      _head.LedgerGLLineItem,
      _head2.Plant,
      _supplier.SupplierName,
      _supplier.StreetName,
      _supplier.PostalCode,
      _supplier.CityName,
      _supplier.Region,
      _supplier.Country,
      _head.Customer,
      _customer.CustomerName,

      _customer.StreetName as custreet,
      _customer.PostalCode as custpost,
      _customer.CityName   as custcity,
      _customer.Region     as custreg,
      _customer.Country    as custcoun,

      cast( '' as abap.char(3) ) as priview,
      cast( '' as abap.char(3) ) as ZIP,
      abap.string' '             as pdf_url,
      abap.string' '             as status,
      abap.string' '             as message
}
where
      _head.Ledger           = '0L'
  and _head.LedgerGLLineItem = '000001'
