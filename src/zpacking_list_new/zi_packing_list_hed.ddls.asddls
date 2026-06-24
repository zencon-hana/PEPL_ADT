@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view for pack comb'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_PACKING_LIST_Hed
  as select from    I_DeliveryDocumentItem as Item
    left outer join I_SalesDocument        as _SalesDoc on Item.ReferenceSDDocument = _SalesDoc.SalesDocument
    left outer join zpacking_list          as _zpcking  on Item.DeliveryDocument = _zpcking.deliverydoc
    left outer join I_ShippingTypeText     as _shiptxt  on _SalesDoc.ShippingType = _shiptxt.ShippingType
    left outer join I_DeliveryDocument     as _Delivery on Item.DeliveryDocument = _Delivery.DeliveryDocument
    left outer join I_Customer             as _Customer on _zpcking.soldtoparty = _Customer.Customer
    left outer join I_Supplier             as _supplier on _zpcking.shiptoparty = _supplier.Supplier
  association [0..1] to I_ProductPlantBasic as _ProductPlant on  $projection.Product = _ProductPlant.Product
                                                             and $projection.Plant   = _ProductPlant.Plant

{

  key Item.DeliveryDocument,
      Item.DeliveryDocumentItem,
      Item.DeliveryDocument as delv,
      Item.CreationDate,
      
      _zpcking.buyorderno               as buyerno,
      _zpcking.buyerdate                as buyerdte,
      _SalesDoc.SalesDocument           as exportref,
      _SalesDoc.IncotermsLocation1      as termofdelivery,
      _SalesDoc.CustomerPaymentTerms    as termofpaymet,
      _shiptxt.ShippingTypeName         as delvmde,
      _shiptxt.ShippingTypeName         as Pre_Carriage,
      _zpcking.packinglistno,
      _zpcking.precarriageby,
      _zpcking.customsealno,
      _zpcking.portsealno,
      _zpcking.notifyto,
      _zpcking.portofloading,
      _supplier.SupplierName            as Byuername,
      _supplier.StreetName              as buystreet,
      _supplier.PostalCode              as buypostcde,
      _supplier.Region                  as byureg,
      case _supplier.Region
       when 'AN' then 'ANDAMAN AND NICOBAR ISLANDS'
      when 'AP' then 'ANDHRA PRADESH'
      when 'AR' then 'ARUNACHAL PRADESH'
      when 'AS' then 'ASSAM'
      when 'BR' then 'BIHAR'
      when 'CG' then 'CHATTISGARH'
      when 'CH' then 'CHANDIGARH'
      when 'DH' then 'DADRA AND NAGAR HAVELI AND DAMAN AND DIU'
      when 'DL' then 'DELHI'
      when 'GA' then 'GOA'
      when 'GJ' then 'GUJRAT'
      when 'HP' then 'HIMACHAL PRADESH'
      when 'HR' then 'HARYANA'
      when 'JH' then 'JHARKHAND'
      when 'JK' then 'JAMMU AND KASHMIR'
      when 'KA' then 'KARNATAKA'
      when 'KL' then 'KERALA'
      when 'LA' then 'LADAKH'
      when 'LD' then 'LAKSHADWEEP'
      when 'MH' then 'MAHARASHTRA'
      when 'ML' then 'MEGHALAYA'
      when 'MN' then 'MANIPUR'
      when 'MP' then 'MADHYA PRADESH'
      when 'MZ' then 'MIZORAM'
      when 'NL' then 'NAGALAND'
      when 'OD' then 'ODISHA'
      when 'PB' then 'PUNJAB'
      when 'PY' then 'PUDUCHERRY'
      when 'RJ' then 'RAJASTHAN'
      when 'SK' then 'SIKKIM'
      when 'TN' then 'TAMIL NADU'
      when 'TR' then 'TRIPURA'
      when 'TS' then 'TELANGANA'
      when 'UK' then 'UTTARAKHAND'
      when 'UP' then 'UTTAR PRADESH'
      when 'WB' then 'WEST BENGAL'
      else ''
      end                               as buyRegionCodeDesc,
      Item.Product,
      Item.Plant,
      Item.DeliveryQuantityUnit         as UOM,
      @Semantics.quantity.unitOfMeasure: 'UOM'
      Item.ActualDeliveryQuantity,
      _Delivery.ShippingPoint           as placeofrecptbypre,
      _zpcking.soldtoparty,
      _zpcking.shiptoparty,
      _zpcking.portofdischarge,
      _zpcking.containerno,
      _zpcking.totaluom,
      @Semantics.quantity.unitOfMeasure: 'totaluom'
      _zpcking.totalquantity,
      @Semantics.quantity.unitOfMeasure: 'totaluom'
      _zpcking.totalnetweight,
      @Semantics.quantity.unitOfMeasure: 'totaluom'
      _zpcking.totalgrossweight,
      _zpcking.remarks,
      _zpcking.created_by,
    _zpcking.created_at,
     _zpcking.last_changed_by,
    _zpcking.last_changed_at,
      _Delivery.DeliveryDocumentBySupplier,
      _Customer.CustomerName            as ConsigneeName,
      _Customer.StreetName,
      _Customer.PostalCode,
      _Customer.Region,
      case _Customer.Region
      when 'AN' then 'ANDAMAN AND NICOBAR ISLANDS'
      when 'AP' then 'ANDHRA PRADESH'
      when 'AR' then 'ARUNACHAL PRADESH'
      when 'AS' then 'ASSAM'
      when 'BR' then 'BIHAR'
      when 'CG' then 'CHATTISGARH'
      when 'CH' then 'CHANDIGARH'
      when 'DH' then 'DADRA AND NAGAR HAVELI AND DAMAN AND DIU'
      when 'DL' then 'DELHI'
      when 'GA' then 'GOA'
      when 'GJ' then 'GUJRAT'
      when 'HP' then 'HIMACHAL PRADESH'
      when 'HR' then 'HARYANA'
      when 'JH' then 'JHARKHAND'
      when 'JK' then 'JAMMU AND KASHMIR'
      when 'KA' then 'KARNATAKA'
      when 'KL' then 'KERALA'
      when 'LA' then 'LADAKH'
      when 'LD' then 'LAKSHADWEEP'
      when 'MH' then 'MAHARASHTRA'
      when 'ML' then 'MEGHALAYA'
      when 'MN' then 'MANIPUR'
      when 'MP' then 'MADHYA PRADESH'
      when 'MZ' then 'MIZORAM'
      when 'NL' then 'NAGALAND'
      when 'OD' then 'ODISHA'
      when 'PB' then 'PUNJAB'
      when 'PY' then 'PUDUCHERRY'
      when 'RJ' then 'RAJASTHAN'
      when 'SK' then 'SIKKIM'
      when 'TN' then 'TAMIL NADU'
      when 'TR' then 'TRIPURA'
      when 'TS' then 'TELANGANA'
      when 'UK' then 'UTTARAKHAND'
      when 'UP' then 'UTTAR PRADESH'
      when 'WB' then 'WEST BENGAL'
      else ''
      end                               as RegionCodeDesc,
      _Customer.Country                 as FinalDestinationCountry,
      _Customer.CityName                as FinalDestinationCity,
      _ProductPlant.CountryOfOrigin     as CountryOfOrigin,
      _SalesDoc.ReferenceSDDocument,
      _SalesDoc.IncotermsClassification as Incoterms,
      _SalesDoc.CustomerPaymentTerms    as PaymentTerms,
      cast('' as abap.char( 3 ))        as priview,
      cast('' as abap.char( 3 ))        as ZIP,
      cast('' as abap.char( 3 ))        as createPackingList,
      cast('' as abap.char( 3 ))        as updateHeaderDetails,
      abap.string' '                    as pdf_url,
      abap.string' '                    as status,
      abap.string' '                    as message
}
where
  Item.Batch <> ' '
