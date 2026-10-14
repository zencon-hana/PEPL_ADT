@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption View for Domestic SO Head'

@Metadata: {
    allowExtensions: true,
    ignorePropagatedAnnotations: true
}
define root view entity ZC_DOMESTIC_SO_ITEM
  provider contract transactional_query
  as projection on ZI_DOMESTIC_SO_HEAD

  association [1..*] to ZC_DOMESTIC_SO_ITEM_1 as _item on $projection.SalesOrder = _item.SalesOrder
{
  key SalesOrder,
      CreationDate,
      SalesOrderDate,
      CustomerPaymentTerms,
      YY1_Customerdeliveryda_SDH,
      YY1_PortofDischarge_SDH,
      YY1_PortofLoading_SDH,
      PaymentTermsDescription,
      PaymentTermsName,
      TransactionCurrency,
      ContactPerson,
      DeliveryMode,
      deliverymdename,
      Deliveryterms,
      IncotermsClassificationName,
      po_no,
      po_date,
      sales_quote,
      CreatedByUser,
      FirstName,
      LastName,
      Remark,
      Comments,
      Partner,
      portofloading,
      portofdischarge,
      BillingCompanyCode,
      Customer,
      CustomerName,
      CityName,
      PostalCode,
      Country,
      Region,
      StreetName,
      shipCustomerName,
      shipto_CityName,
      shipto_PostalCode,
      shipto_Country,
      shipto_Region,
      shipto_StreetName,
      billto_pan,
      shipto_pan,
      billto_gstin,
      shipto_gstin,
      ZI_DOMESTIC_SO_HEAD.priview,
      ZI_DOMESTIC_SO_HEAD.ZIP,
      ZI_DOMESTIC_SO_HEAD.pdf_url,
      ZI_DOMESTIC_SO_HEAD.status,
      ZI_DOMESTIC_SO_HEAD.message,
      /*Association*/
      _item

}
