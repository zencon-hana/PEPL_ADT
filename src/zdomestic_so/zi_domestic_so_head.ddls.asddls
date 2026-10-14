@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for Domestic SO Head'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_DOMESTIC_SO_HEAD
  as select from    I_SalesOrder        as _head

    left outer join I_SalesOrderPartner as _billto    on  _head.SalesOrder        = _billto.SalesOrder
                                                      and _billto.PartnerFunction = 'RE'
    left outer join I_Customer          as _billtoadr on _billto.Customer = _billtoadr.Customer

    left outer join I_SalesOrderPartner as _shipto    on  _head.SalesOrder        = _shipto.SalesOrder
                                                      and _shipto.PartnerFunction = 'WE'
    left outer join I_Customer          as _shiptoadr on _shipto.Customer = _shiptoadr.Customer
  association [0..*] to I_SalesOrderPartner           as _part      on  _head.SalesOrder      = _part.SalesOrder
                                                                    and _part.PartnerFunction = 'AP'
  association [0..1] to I_IncotermsClassificationText as _incotext  on  $projection.Deliveryterms = _incotext.IncotermsClassification
                                                                    //and _incotext.Language            = $session.system_language
  association [0..1] to I_ShippingTypeText         as _shipptxt on  $projection.DeliveryMode = _shipptxt.ShippingType
  association [0..*] to I_PaymentTermsText            as _paytxt    on  $projection.CustomerPaymentTerms = _paytxt.PaymentTerms
  association [0..*] to I_Businesspartnertaxnumber    as _pan       on  _billto.Customer = _pan.BusinessPartner
                                                                    and _pan.BPTaxType   = 'IN1'
  association [0..*] to I_Businesspartnertaxnumber    as _gstin     on  _billto.Customer = _gstin.BusinessPartner
                                                                    and _gstin.BPTaxType = 'IN3'
  association [0..*] to I_Businesspartnertaxnumber    as _panship   on  _shipto.Customer   = _panship.BusinessPartner
                                                                    and _panship.BPTaxType = 'IN1'
  association [0..*] to I_Businesspartnertaxnumber    as _gstinship on  _shipto.Customer     = _gstinship.BusinessPartner
                                                                    and _gstinship.BPTaxType = 'IN3'
  association [0..1] to I_SalesDocument as _sles on $projection.SalesOrder = _sles.SalesDocument
  association [0..1] to I_BusinessUserBasic as _user on $projection.CreatedByUser = _user.UserID                                                                
{

  key _head.SalesOrder,
      _head.CreationDate,
      _head.SalesOrderDate,
      _head.CustomerPaymentTerms,
      _head.CreatedByUser,
      _head.YY1_Customerdeliveryda_SDH,
      _head.YY1_PortofDischarge_SDH,
      _head.YY1_PortofLoading_SDH,
      _sles.YY1_Comments_SDH as Comments,
      _sles.YY1_remark_SDH as Remark,
      _paytxt.PaymentTermsDescription,
      _paytxt.PaymentTermsName,
      _user.FirstName,
      _user.LastName,
      _part.ContactPerson,
      _head.YY1_Delivery_Mode_Sale_SDH         as DeliveryMode,
      case _head.YY1_Delivery_Mode_Sale_SDH 
        when '01'
         then 'Road'
        when '02'
         then 'Rail'
        when '03'
         then 'Sea'
        when '04'
         then 'Air'
         else ''
         end as deliverymdename,
       //_shipptxt.ShippingTypeName     as deliverymdename,
      _head.IncotermsClassification   as Deliveryterms,
      _incotext.IncotermsClassificationName,
      _head.PurchaseOrderByCustomer   as po_no,
      _head.CustomerPurchaseOrderDate as po_date,
      _head.ReferenceSDDocument       as sales_quote,
      _billto.Partner,
      _head.BillingCompanyCode,
      _head.TransactionCurrency,
      _billto.Customer,
      _billtoadr.CustomerName,
      _billtoadr.CityName,
      _billtoadr.PostalCode,
      _billtoadr.Country,
      _billtoadr.Region,
      _billtoadr.StreetName,
      _sles.YY1_PortofLoading_SDH as portofloading,
      _sles.YY1_PortofDischarge_SDH as portofdischarge,
      _shiptoadr.CustomerName         as shipCustomerName,
      _shiptoadr.CityName             as shipto_CityName,
      _shiptoadr.PostalCode           as shipto_PostalCode,
      _shiptoadr.Country              as shipto_Country,
      _shiptoadr.Region               as shipto_Region,
      _shiptoadr.StreetName           as shipto_StreetName,
      _pan.BPTaxNumber                as billto_pan,
      _panship.BPTaxNumber            as shipto_pan,
      _gstin.BPTaxNumber              as billto_gstin,
      _gstinship.BPTaxNumber          as shipto_gstin,
      
      cast( '' as abap.char(3) ) as priview,
      cast( '' as abap.char(3) ) as ZIP,
      abap.string' '             as pdf_url,
      abap.string' '             as status,
      abap.string' '             as message


}
