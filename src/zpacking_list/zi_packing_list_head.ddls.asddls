@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view for packing list head'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_PACKING_LIST_HEAD
  as select  from  I_DeliveryDocumentItem            as Item
    left outer join       I_DeliveryDocument        as  _Delivery      on Item.DeliveryDocument = _Delivery.DeliveryDocument
    left outer join       I_SalesDocument               as _SalesDoc  on Item.ReferenceSDDocument = _SalesDoc.SalesDocument
    left outer join       zpacking_list                 as _zpcking   on Item.DeliveryDocument = _zpcking.deliverydoc
                                                                      and Item.DeliveryDocumentItem = _zpcking.deliverydocumentitem
                                                                      and Item.Material = _zpcking.material
    left outer join       I_ShippingTypeText            as _shiptxt   on _SalesDoc.ShippingType = _shiptxt.ShippingType


    left outer join       I_IncotermsClassificationText as _incoterm  on _SalesDoc.IncotermsClassification = _incoterm.IncotermsClassification


    left outer join       I_BillingDocumentItem         as _billitm   on  _billitm.ReferenceSDDocument     = Item.DeliveryDocument
                                                                      and _billitm.ReferenceSDDocumentItem = Item.DeliveryDocumentItem
                                                                      and Item.Batch                       = _billitm.Batch
    left outer join       I_Customer                    as _Customer  on _billitm.SoldToParty = _Customer.Customer
    left outer join       I_Customer                    as _Customer1 on _billitm.ShipToParty = _Customer1.Customer

    left outer join       I_BillingDocument             as _bill      on _billitm.BillingDocument = _bill.BillingDocument
    left outer join       I_PaymentTermsText            as termspay   on _SalesDoc.CustomerPaymentTerms = termspay.PaymentTerms
  //and  termspay.Language = 'E'

  association [0..1] to I_ProductPlantBasic   as _ProductPlant on  $projection.Product = _ProductPlant.Product
                                                               and $projection.Plant   = _ProductPlant.Plant
  association [0..1] to I_ProductText         as _prdtext      on  $projection.Product = _prdtext.Product


  association [0..1] to ZI_DELIVERY_QTY_TOTAL as _total        on  $projection.DeliveryDocument = _total.DeliveryDocument
                                                                and   $projection.Product = _total.Material
{ 
  key Item.DeliveryDocument,
  key Item.DeliveryDocumentItem,
      Item.CreationDate, 
       
      _zpcking.buyorderno                                                                                                                             as buyerno,
      _zpcking.buyerdate                                                                                                                              as buyerdte,
      Item.ReferenceSDDocument                                                                                                                        as exportref,
      Item.ReferenceSDDocumentItem,
      //_zpcking.salesdocument,
      _billitm.BillingDocument                                                                                                                        as billing,
      _SalesDoc.IncotermsLocation1                                                                                                                    as termofdelivery,
      _incoterm.IncotermsClassificationName,
      _SalesDoc.CustomerPaymentTerms                                                                                                                  as termofpaymet,
      termspay.PaymentTermsName                                                                                                                       as PaymentTermsDescription,

      _bill.DocumentReferenceID                                                                                                                       as BillingDocument,
      _bill.CreationDate                                                                                                                              as invdte,
      case _SalesDoc.YY1_Delivery_Mode_Sale_SDH when '01' then 'Road' when '02' then 'Rail' when '03' then 'Sea'  when '04' then 'Air'   else ' ' end as delvmde,
      //_bill.YY1_container_no_bill_BDH                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             as noofcnts,
      _zpcking.remarks                                                                                                                                as remark,
      _shiptxt.ShippingTypeName                                                                                                                       as Pre_Carriage,
      _zpcking.packinglistno,
      case _bill.YY1_Delivery_Mode_Sale_BDH
        when '01'
         then 'Road'
        when '02'
         then 'Rail'
        when '03'
         then 'Sea'
        when '04'
         then 'Air'
         else ''
         end                                                                                                                                          as precarriageby,
      _bill.YY1_Custom_Seal_No_bil_BDH                                                                                                                as customsealno,
      _bill.YY1_Port_Seal_No_bill_BDH                                                                                                                 as portsealno,
      _bill.YY1_No_of_Packages_BDH                                                                                                                    as noofcontainer,
      _bill.YY1_container_no_bill_BDH                                                                                                                 as containerno,
      _zpcking.notifyto,
      _SalesDoc.YY1_PortofLoading_SDH                                                                                                                 as portofloading,
      case _SalesDoc.YY1_PortofLoading_SDH

        when 'INAMD4' then 'AHMEDABAD AIR PORT'
        when 'INBLR4' then 'Bangalore Air Cargo'
        when 'INBOM4' then 'Air Cargo Complex, Sahar, Andheri, Mumbai'
        when 'INDEL4' then 'DELHI AIR CARGO'
        when 'INDIG6' then 'ICD Dighi, Pune'
        when 'INNSA1' then 'Jawaharlal Nehru Port Trust (JNPT), Uran, Navi Mumbai'
        when 'INSBI6' then 'ICD Sabarmati'

        when 'USNYC'              then 'New York, USA'
        when 'CHICAGO(USA)'               then 'CHICAGO(USA)'
        when 'CNSHG'                   then 'SHANGHAI'
        when 'CNNBG'                     then 'NINGBO'
        when 'CNCTU'                    then 'CHENGDU'
        when 'TWKHH'                  then 'KAOHSIUNG'
        when 'HONG KONG'                  then 'HONG KONG'
        when 'MELBOURNE, AUSTRALIA,'      then 'MELBOURNE, AUSTRALIA'
        when 'MELBOURNE  AUSTRALIA'       then 'MELBOURNE  AUSTRALIA'
        when 'XIAN, THAILAND'             then 'XIAN, THAILAND'
        when 'MANCHESTER UK'              then 'MANCHESTER UK'
        when 'ORF'                    then 'NORFOLK (U.S.A.)'
        when 'Port of Milano'             then 'Port of Milano'
        when 'SEOUL - INCHEON INT'        then 'SEOUL - INCHEON INT'
        when 'Singapore'                  then 'SGSIN'
        when 'KRPUS'               then 'Busan(Korea)'
        when 'LAEM CHABANG'               then 'LAEM CHABANG'
        when 'XINYI CHINA'                then 'XINYI CHINA'
        when 'TAIPEI,TAIWAN'              then 'TAIPEI,TAIWAN'
        when 'UK'                         then 'UNITED KINGDOM'
        when 'GOTHENBURG'                 then 'GOTHENBURG'
        when 'ORD'   then 'O Hare Intl Airport USA'
        when 'O Hare International Airp'  then 'O Hare International Airport USA'
        when 'USLGB'                 then 'Long Beach'
        when 'Los Angeles'                then 'Los Angeles, California, United Sta'
        when 'Paris Charles de Gaulle-'   then 'France'
        when 'Nairobi- Kenya'             then 'Nairobi- Kenya'
        when 'USGBO'  then 'Greensboro, North Carolina'
        when 'USLAX'                      then 'Los Angeles'
        when 'Genoa'                      then 'Genoa, Italy'
        when 'BANGKOK'                    then 'BANGKOK'
        when 'USBOS'                      then 'Bostan, USA'
        when 'USCHI'                      then 'Chicago, USA'
        when 'USORF'                      then 'NORFOLK SEA'

        else ''

      end                                                                                                                                             as PortOfLoadingDescription,
      _Customer1.CustomerName                                                                                                                         as Byuername,
      _Customer1.StreetName                                                                                                                           as buystreet,
      _Customer1.PostalCode                                                                                                                           as buypostcde,
      //cast( _Customer1.Region as abap.char(3) ) as byureg,
      case _Customer1.Region   when 'AN' then 'ANDAMAN AND NICOBAR ISLANDS'
      when 'AP' then 'ANDHRA PRADESH'
      when 'AR' then 'ARUNACHAL PRADESH'
      when 'AS' then 'ASSAM'
      when 'BR' then 'BIHAR'
      when 'CG' then 'CHHATTISGARH'
      when 'CH' then 'CHANDIGARH'
      when 'DH' then 'DADRA AND NAGAR HAVELI AND DAMAN AND DIU'
      when 'DL' then 'DELHI'
      when 'GA' then 'GOA'
      when 'GJ' then 'GUJARAT'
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
      when 'IN'  then 'Indiana'
      when 'TX'  then 'Texas'
      when 'NC'  then 'North Carolina'
      when 'WA'  then 'Washington'
      when 'CA'  then 'California'
      when 'IL'  then 'Illinois'
      when 'OH'  then 'Ohio'


      when 'AH'  then 'Anhui'
      when 'ZJ'  then 'Zhejiang'
      when 'LN'  then 'Liaoning'
      when 'SC'  then 'Sichuan'
      when 'HN'  then 'Hunan'
      when 'GD'  then 'Guangdong'
      when 'SH'  then 'Shanghai'
      when 'JS'  then 'Jiangsu'


      when '11'  then 'Seoul'
      when '28'  then 'Incheon'
      when '41'  then 'Gyeonggi-do'


      when 'VE'  then 'Veneto'
      when 'FI'  then 'Florence'
      when 'BS'  then 'Brescia'


      when '14'  then 'Calvados'


      when 'P2'  then 'Madhesh Province'


      when 'VIC' then 'Victoria'


      when 'CAY' then 'Caerphilly'
      when 'DEV' then 'Devon'


      when '30'  then 'Nairobi'


      when 'S'   then 'Varmland County'


      when 'HSQ' then 'Hsinchu County'
      when 'NWT' then 'New Taipei City'
      when 'TPE' then 'Taipei City'


      when 'HK'  then 'Hong Kong'


      when 'SG'  then 'Singapore'

      else '' end                                                                                                                                     as buyRegionCodeDesc,
      case _Customer1.Country   when 'US' then 'UNITED STATES'
      when 'TW' then 'TAIWAN'
      when 'SG' then 'SINGAPORE'
      when 'SE' then 'SWEDEN'
      when 'NP' then 'NEPAL'
      when 'KR' then 'SOUTH KOREA'
      when 'KE' then 'KENYA'
      when 'IT' then 'ITALY'
      when 'IN' then 'INDIA'
      when 'HK' then 'HONG KONG'
      when 'GB' then 'UNITED KINGDOM'
      when 'FR' then 'FRANCE'
      when 'CN' then 'CHINA'
      when 'AU' then 'AUSTRALIA'
      else ' ' end                                                                                                                                    as Suppliercountry,
      Item.Material as Product,
      Item.Plant,
      Item.DeliveryQuantityUnit                                                                                                                       as UOM,
      @Semantics.quantity.unitOfMeasure: 'UOM'
      _total.TotalDeliveryQty                                                                                                                         as ActualDeliveryQuantity,
      ' '                                                                                                                                             as placeofrecptbypre,
      _billitm.SoldToParty                                                                                                                            as soldtoparty,
      _billitm.ShipToParty                                                                                                                            as shiptoparty,
      _Delivery.DeliveryDocumentBySupplier,
      _bill.YY1_ShippingMark_BDH                                                                                                                   as marksid,
      _Customer.CustomerName                                                                                                                          as ConsigneeName,
      _Customer.StreetName,
      _Customer.PostalCode,
      //  cast( _Customer.Region as abap.char(3) ) as region,
      case _Customer.Region   when 'AN' then 'ANDAMAN AND NICOBAR ISLANDS'
      when 'AP' then 'ANDHRA PRADESH'
      when 'AR' then 'ARUNACHAL PRADESH'
      when 'AS' then 'ASSAM'
      when 'BR' then 'BIHAR'
      when 'CG' then 'CHHATTISGARH'
      when 'CH' then 'CHANDIGARH'
      when 'DH' then 'DADRA AND NAGAR HAVELI AND DAMAN AND DIU'
      when 'DL' then 'DELHI'
      when 'GA' then 'GOA'
      when 'GJ' then 'GUJARAT'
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
      when 'AH'  then 'Anhui'
      when 'ZJ'  then 'Zhejiang'
      when 'LN'  then 'Liaoning'
      when 'SC'  then 'Sichuan'
      when 'HN'  then 'Hunan'
      when 'GD'  then 'Guangdong'
      when 'SH'  then 'Shanghai'
      when 'JS'  then 'Jiangsu'


      when '11'  then 'Seoul'
      when '28'  then 'Incheon'
      when '41'  then 'Gyeonggi-do'


      when 'VE'  then 'Veneto'
      when 'FI'  then 'Florence'
      when 'BS'  then 'Brescia'


      when '14'  then 'Calvados'


      when 'P2'  then 'Madhesh Province'


      when 'VIC' then 'Victoria'


      when 'CAY' then 'Caerphilly'
      when 'DEV' then 'Devon'


      when '30'  then 'Nairobi'


      when 'S'   then 'Varmland County'


      when 'HSQ' then 'Hsinchu County'
      when 'NWT' then 'New Taipei City'
      when 'TPE' then 'Taipei City'


      when 'HK'  then 'Hong Kong'


      when 'SG'  then 'Singapore'



      else '' end                                                                                                                                     as RegionCodeDesc,
      case _Customer.Country   when 'US' then 'UNITED STATES'
      when 'TW' then 'TAIWAN'
      when 'SG' then 'SINGAPORE'
      when 'SE' then 'SWEDEN'
      when 'NP' then 'NEPAL'
      when 'KR' then 'SOUTH KOREA'
      when 'KE' then 'KENYA'
      when 'IT' then 'ITALY'
      when 'IN' then 'INDIA'
      when 'HK' then 'HONG KONG'
      when 'GB' then 'UNITED KINGDOM'
      when 'FR' then 'FRANCE'
      when 'CN' then 'CHINA'
      when 'AU' then 'AUSTRALIA'
      else ' ' end                                                                                                                                    as FinalDestinationCountry,
      _Customer.CityName                                                                                                                              as FinalDestinationCity,
      'India'                                                                                                                                         as CountryOfOrigin,
      ' '                                                                                                                                             as ReferenceSDDocument,
      _SalesDoc.IncotermsClassification                                                                                                               as Incoterms,

      _SalesDoc.YY1_PortofDischarge_SDH,
      case _SalesDoc.YY1_PortofDischarge_SDH
      when 'USBOS' then 'Boston, USA'
      when 'USCHI' then 'Chicago, USA'
      when 'USNYC' then 'New York, USA'
      when 'INAMD4' then 'AHMEDABAD AIR PORT'
      when 'INBLR4' then 'Bangalore Air Cargo'
      when 'INBOM4' then 'Air Cargo Complex, Sahar, Andheri, Mumbai'
      when 'INDEL4' then 'DELHI AIR CARGO'
      when 'INDIG6' then 'ICD Dighi, Pune'
      when 'INNSA1' then 'Jawaharlal Nehru Port Trust (JNPT), Uran, Navi Mumbai'
      when 'INSBI6' then 'ICD Sabarmati'

      when 'INAMD4' then 'AHMEDABAD AIR PORT'
      when 'INBLR4' then 'Bangalore Air Cargo'
      when 'INBOM4' then 'Air Cargo Complex, Sahar, Andheri, Mumbai'
      when 'INDEL4' then 'DELHI AIR CARGO'
      when 'INDIG6' then 'ICD Dighi, Pune'
      when 'INNSA1' then 'Jawaharlal Nehru Port Trust (JNPT), Uran, Navi Mumbai'
      when 'INSBI6' then 'ICD Sabarmati'


      when 'CHICAGO(USA)'               then 'CHICAGO(USA)'
      when 'CNSHG'                   then 'SHANGHAI'
      when 'CNNBG'                     then 'NINGBO'
      when 'CNCTU'                    then 'CHENGDU'
      when 'TWKHH'                  then 'KAOHSIUNG'
      when 'HONG KONG'                  then 'HONG KONG'
      when 'MELBOURNE, AUSTRALIA,'      then 'MELBOURNE, AUSTRALIA'
      when 'MELBOURNE  AUSTRALIA'       then 'MELBOURNE  AUSTRALIA'
      when 'XIAN, THAILAND'             then 'XIAN, THAILAND'
      when 'MANCHESTER UK'              then 'MANCHESTER UK'
      when 'ORF'                    then 'NORFOLK (U.S.A.)'
      when 'Port of Milano'             then 'Port of Milano'
      when 'SEOUL - INCHEON INT'        then 'SEOUL - INCHEON INT'
      when 'Singapore'                  then 'SGSIN'
      when 'KRPUS'               then 'Busan(Korea)'
      when 'LAEM CHABANG'               then 'LAEM CHABANG'
      when 'XINYI CHINA'                then 'XINYI CHINA'
      when 'TAIPEI,TAIWAN'              then 'TAIPEI,TAIWAN'
      when 'UK'                         then 'UNITED KINGDOM'
      when 'GOTHENBURG'                 then 'GOTHENBURG'
      when 'ORD'   then 'O Hare Intl Airport USA'
      when 'O Hare International Airp'  then 'O Hare International Airport USA'
      when 'USLGB'                 then 'Long Beach'
      when 'Los Angeles'                then 'Los Angeles, California, United Sta'
      when 'Paris Charles de Gaulle-'   then 'France'
      when 'Nairobi- Kenya'             then 'Nairobi- Kenya'
      when 'USGBO'  then 'Greensboro, North Carolina'
      when 'USLAX'                      then 'Los Angeles'
      when 'Genoa'                      then 'Genoa, Italy'
      when 'BANGKOK'                    then 'BANGKOK'

      when 'USORF'                      then 'NORFOLK SEA'


      else ''
      end                                                                                                                                             as PortOfDischargeDescription,
      Item.ItemWeightUnit as WEIGHT,
      @Semantics.quantity.unitOfMeasure: 'WEIGHT'
      
      _total.netweight as ItemNetWeight,
      @Semantics.quantity.unitOfMeasure: 'WEIGHT'
      _total.grossweight as ItemGrossWeight,
      _prdtext.ProductName,
      '0388009411'                                                                                                                                    as IMPORTEXPORTCODE,
      cast('' as abap.char( 3 ))                                                                                                                      as priview,
      cast('' as abap.char( 3 ))                                                                                                                      as ZIP,
      cast('' as abap.char( 3 ))                                                                                                                      as SVE,
      cast('' as abap.char( 3 ))                                                                                                                      as updateHeaderDetails
}
where
      Item.DeliveryDocumentItemCategory  = 'TAN'
  //and Item.DeliveryDocumentItem      =  '900001'
  and _Delivery.DeliveryDocumentType =  'LF'
