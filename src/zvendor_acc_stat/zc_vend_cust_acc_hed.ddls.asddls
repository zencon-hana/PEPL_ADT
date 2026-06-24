@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumtion view for Acc Head'
@Metadata: {
    allowExtensions: true,
    ignorePropagatedAnnotations: true
}
define root view entity ZC_VEND_CUST_ACC_HED
  provider contract transactional_query
  as projection on ZI_VEND_CUST_ACC_HEAD
  association [1..*] to ZC_VEND_CUST_ACC_ITM as _item on  $projection.Supplier    = _item.SUPPLIER
                                                      and $projection.CompanyCode = _item.CompanyCode
                                                      and $projection.FiscalYear  = _item.FiscalYear
                                                      and $projection.Ledger      = _item.Ledger
{
  key ZI_VEND_CUST_ACC_HEAD.CompanyCode,
  key ZI_VEND_CUST_ACC_HEAD.FiscalYear,
  key ZI_VEND_CUST_ACC_HEAD.Supplier,
      FiscalPeriod,
      AccountingDocument,
      ZI_VEND_CUST_ACC_HEAD.Ledger,
      ZI_VEND_CUST_ACC_HEAD.LedgerGLLineItem,
      ZI_VEND_CUST_ACC_HEAD.Plant,

      ZI_VEND_CUST_ACC_HEAD.SupplierName,
      ZI_VEND_CUST_ACC_HEAD.StreetName,
      ZI_VEND_CUST_ACC_HEAD.PostalCode,
      ZI_VEND_CUST_ACC_HEAD.CityName,
      ZI_VEND_CUST_ACC_HEAD.Region,
      ZI_VEND_CUST_ACC_HEAD.Country,
      ZI_VEND_CUST_ACC_HEAD.Customer,
      ZI_VEND_CUST_ACC_HEAD.CustomerName,
      ZI_VEND_CUST_ACC_HEAD.custreet,
      ZI_VEND_CUST_ACC_HEAD.custpost,
      ZI_VEND_CUST_ACC_HEAD.custcity,
      ZI_VEND_CUST_ACC_HEAD.custreg,
      ZI_VEND_CUST_ACC_HEAD.custcoun,
      ZI_VEND_CUST_ACC_HEAD.priview,
      ZI_VEND_CUST_ACC_HEAD.ZIP,
      ZI_VEND_CUST_ACC_HEAD.pdf_url,
      ZI_VEND_CUST_ACC_HEAD.status,
      ZI_VEND_CUST_ACC_HEAD.message,
      /*Association*/
      _item
}
