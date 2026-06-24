@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for Scheduling Agreement'
@Metadata.ignorePropagatedAnnotations: true

define root view entity ZI_SALES_SCHED_AGR_HEAD
  as select from    I_SalesDocument        as _head

    left outer join I_SalesDocumentPartner as shipto   on  _head.SalesDocument    = shipto.SalesDocument
                                                       and shipto.PartnerFunction = 'WE'

    left outer join I_Customer             as cship    on shipto.Customer = cship.Customer

    left outer join I_SalesDocumentPartner as _partner on  _head.SalesDocument      = _partner.SalesDocument
                                                       and _partner.PartnerFunction = 'AP'

  association [0..1] to I_Customer                 as _customer on  _head.SoldToParty = _customer.Customer

  association [0..1] to I_ShippingTypeText         as _shipptxt on  $projection.deliverymode = _shipptxt.ShippingType
  //  association [0..1] to I_PaymentTermsText      as paytxt    on $projection.CustomerPaymentTerms = paytxt.PaymentTerms
  association [0..1] to I_CustomerPaymentTermsText as paytxt    on  $projection.CustomerPaymentTerms = paytxt.CustomerPaymentTerms
                                                                and paytxt.Language                  = $session.system_language
{

  key cast( _head.SalesDocument as vbeln_va preserving type  ) as SalesDocument,

      _head.CreationDate                                       as SalesOrderDate,
      _head.PurchaseOrderByCustomer                            as Customerpono,
      _head.CustomerPaymentTerms,
      paytxt.CustomerPaymentTermsName,
      _head.AssignmentReference                                as ourref,
      _head.ShippingCondition                                  as deliverymode,
      _shipptxt.ShippingTypeName                               as deliverymdename,
      _head.IncotermsClassification                            as deliveryterm,
      _head.IncotermsTransferLocation,
      _partner.ContactPerson,
      _head.CustomerPurchaseOrderDate                          as customerpodate,
      _head.ReferenceSDDocument                                as salesorderquoteno,
      
      _head.SoldToParty,

      _customer.CustomerName,
      _customer.AddressID,
      _customer.BPAddrStreetName                               as StreetName,
      _customer.CityName,
      _customer.Region,
      _customer.PostalCode,
      _customer.Country,
      _customer.TaxNumber3                                     as GSTIN,
      _customer.TaxNumber2                                     as PAN,

      shipto.Customer                                          as ShipToParty,

      cship.CustomerName                                       as shipto_CustomerName,
      cship.BPAddrStreetName                                   as shipto_StreetName,
      cship.CityName                                           as shipto_CityName,
      cship.Region                                             as shipto_Region,
      cship.PostalCode                                         as shipto_PostalCode,
      cship.Country                                            as shipto_Country,
      cship.TaxNumber3                                         as shipto_GSTIN,
      cship.TaxNumber2                                         as shipto_PAN,
      cast( '' as abap.char(3) )                               as priview,
      cast( '' as abap.char(3) )                               as ZIP,
      abap.string' '                                           as pdf_url,
      abap.string' '                                           as status,
      abap.string' '                                           as message

}
