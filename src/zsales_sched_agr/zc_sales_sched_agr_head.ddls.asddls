@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption View for Scheduling Agree'
@Metadata: { ignorePropagatedAnnotations: true,
               allowExtensions: true
}
define root view entity ZC_SALES_SCHED_AGR_HEAD
  provider contract transactional_query
  as projection on ZI_SALES_SCHED_AGR_HEAD
  association [0..*] to ZC_SALES_SCHED_AGR_ITEM as _item on $projection.SalesDocument = _item.SalesSchedulingAgreement
{
  key ZI_SALES_SCHED_AGR_HEAD.SalesDocument,
      ZI_SALES_SCHED_AGR_HEAD.SalesOrderDate,
      ZI_SALES_SCHED_AGR_HEAD.Customerpono,
      ZI_SALES_SCHED_AGR_HEAD.CustomerPaymentTerms,
      ZI_SALES_SCHED_AGR_HEAD.CustomerPaymentTermsName,
      ZI_SALES_SCHED_AGR_HEAD.ourref,
      ZI_SALES_SCHED_AGR_HEAD.deliverymode,
      ZI_SALES_SCHED_AGR_HEAD.deliverymdename,
      ZI_SALES_SCHED_AGR_HEAD.deliveryterm,
      ZI_SALES_SCHED_AGR_HEAD.IncotermsTransferLocation,
      ZI_SALES_SCHED_AGR_HEAD.ContactPerson,
      ZI_SALES_SCHED_AGR_HEAD.customerpodate,
      ZI_SALES_SCHED_AGR_HEAD.salesorderquoteno,
      ZI_SALES_SCHED_AGR_HEAD.SoldToParty,
      ZI_SALES_SCHED_AGR_HEAD.CustomerName,
      ZI_SALES_SCHED_AGR_HEAD.AddressID,
      ZI_SALES_SCHED_AGR_HEAD.StreetName,
      ZI_SALES_SCHED_AGR_HEAD.CityName,
      ZI_SALES_SCHED_AGR_HEAD.Region,
      ZI_SALES_SCHED_AGR_HEAD.PostalCode,
      ZI_SALES_SCHED_AGR_HEAD.Country,
      ZI_SALES_SCHED_AGR_HEAD.GSTIN,
      ZI_SALES_SCHED_AGR_HEAD.PAN,
      ZI_SALES_SCHED_AGR_HEAD.ShipToParty,
      ZI_SALES_SCHED_AGR_HEAD.shipto_CustomerName,
      ZI_SALES_SCHED_AGR_HEAD.shipto_StreetName,
      ZI_SALES_SCHED_AGR_HEAD.shipto_CityName,
      ZI_SALES_SCHED_AGR_HEAD.shipto_Region,
      ZI_SALES_SCHED_AGR_HEAD.shipto_PostalCode,
      ZI_SALES_SCHED_AGR_HEAD.shipto_Country,
      ZI_SALES_SCHED_AGR_HEAD.shipto_GSTIN,
      ZI_SALES_SCHED_AGR_HEAD.shipto_PAN,
      ZI_SALES_SCHED_AGR_HEAD.priview,
      ZI_SALES_SCHED_AGR_HEAD.ZIP,
      ZI_SALES_SCHED_AGR_HEAD.pdf_url,
      ZI_SALES_SCHED_AGR_HEAD.status,
      ZI_SALES_SCHED_AGR_HEAD.message,
      /*Association*/
      _item


}
