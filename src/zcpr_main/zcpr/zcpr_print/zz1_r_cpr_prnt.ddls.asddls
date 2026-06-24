@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Print Supplementary Detail Sheet'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZZ1_R_CPR_PRNT
  as select from    zcpr_xref                      as A
    inner join      zcpr_item_db_01                as b       on A.amdid = b.amdid

    inner join      zgrn_upld                      as c       on c.vbeln = A.xblnr

    left outer join I_BillingDocumentItem          as d       on  d.BillingDocument     = A.vbeln
                                                              and d.BillingDocumentItem = A.posnr
    left outer join I_BillingDocument              as _head   on _head.BillingDocument = A.vbeln
  //
    left outer join I_KR_BusinessPlace             as _bupla  on  _bupla.CompanyCode = d.CompanyCode
                                                              and _bupla.Branch      = d.CompanyCode
    left outer join I_IN_BusinessPlaceTaxDetail    as _taxnum on  _taxnum.CompanyCode   = d.CompanyCode
                                                              and _taxnum.BusinessPlace = d.CompanyCode

    left outer join I_Customer                     as _adr    on _adr.Customer = d.SoldToParty

    left outer join I_BillingDocItemPrcgElmntBasic as _I_CGST on  _I_CGST.BillingDocument     = d.BillingDocument
                                                              and _I_CGST.BillingDocumentItem = d.BillingDocumentItem
                                                              and _I_CGST.ConditionType       = 'JOCG'
    left outer join I_BillingDocItemPrcgElmntBasic as _I_SGST on  _I_SGST.BillingDocument     = d.BillingDocument
                                                              and _I_SGST.BillingDocumentItem = d.BillingDocumentItem
                                                              and _I_SGST.ConditionType       = 'JOSG'
    left outer join I_BillingDocItemPrcgElmntBasic as _I_IGST on  _I_IGST.BillingDocument     = d.BillingDocument
                                                              and _I_IGST.BillingDocumentItem = d.BillingDocumentItem
                                                              and _I_IGST.ConditionType       = 'JOIG'
    left outer join I_ProductPlantBasic            as e       on  e.Product = b.matnr
                                                              and e.Plant   = b.werks
{
  key b.amdno,
  key A.amdid,
  key A.xblnr                                                                                                                                                                  as vgbel,
      _bupla.CompanyName                                                                                                                                                       as ucname,
      _bupla.AddressName                                                                                                                                                       as uaddress,
      _bupla.PostalCode                                                                                                                                                        as upincode,
      _bupla.CityName                                                                                                                                                          as ucity,
      _bupla.StreetName                                                                                                                                                        as ustreet,
      _taxnum.IN_GSTIdentificationNumber                                                                                                                                       as ugstn,
      _adr.Customer                                                                                                                                                            as kunnr,
      _adr.CustomerName                                                                                                                                                        as cname,
      _adr.StreetName                                                                                                                                                          as cstreet,
      _adr.CityName                                                                                                                                                            as city,
      _adr.PostalCode                                                                                                                                                          as pincode,
      _adr.TaxNumber3                                                                                                                                                          as cgstn,
      b.bstnk                                                                                                                                                                  as bstnk,
      b.posex                                                                                                                                                                  as posex,
      b.matnr                                                                                                                                                                  as matnr,
      b.txz01                                                                                                                                                                  as txz01,
      e.ConsumptionTaxCtrlCode                                                                                                                                                 as HSNCODE,
      _head.DocumentReferenceID                                                                                                                                                as vbeln,
      d.BillingDocumentDate                                                                                                                                                    as fkdat,
      //                                                                                                                                                  as vgbel,
      A.fkdat                                                                                                                                                                  as bill_fkdat,
      c.grnno                                                                                                                                                                  as grnno,
      d.BillingQuantityUnit                                                                                                                                                    as meins,
      @Semantics.quantity.unitOfMeasure: 'meins'
      A.fkimg                                                                                                                                                                  as acqty,
      b.waers                                                                                                                                                                  as waers,
      @Semantics.amount.currencyCode: 'waers'
      b.newpr - b.oldpr                                                                                                                                                        as ratediff,
      @Semantics.amount.currencyCode: 'waers'
      cast( get_numeric_value( A.fkimg ) * ( get_numeric_value(b.newpr ) - get_numeric_value( b.oldpr )) as abap.curr( 13 , 2))                                                as basicamt,
      @Semantics.amount.currencyCode: 'waers'
      cast( coalesce(_I_CGST.ConditionRateRatio, 0)  * get_numeric_value( A.fkimg ) * ( get_numeric_value(b.newpr ) - get_numeric_value( b.oldpr )) / 100  as abap.curr(13,2)) as cgst,
      @Semantics.amount.currencyCode: 'waers'
      cast(coalesce(_I_SGST.ConditionRateRatio , 0 )  * get_numeric_value( A.fkimg ) * ( get_numeric_value(b.newpr ) - get_numeric_value( b.oldpr )) / 100 as abap.curr(13,2)) as Sgst,
      @Semantics.amount.currencyCode: 'waers'
      cast(coalesce(_I_IGST.ConditionRateRatio , 0)  * get_numeric_value( A.fkimg ) * ( get_numeric_value(b.newpr ) - get_numeric_value( b.oldpr )) / 100  as abap.curr(13,2)) as Igst

}
