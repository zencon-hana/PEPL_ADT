@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view for Sales Order Data'
@Metadata.ignorePropagatedAnnotations: true
define root view entity Z_I_SALES_DATA
  as select from    I_SalesDocument        as A
    inner join      I_SalesDocumentItem    as B        on A.SalesDocument = B.SalesDocument
    inner join      I_Product              as _product on _product.Product = B.Material
    left outer join I_ProductText          as _text    on _text.Product = _product.Product
    left outer join I_SalesDocumentPartner as c        on  A.SalesDocument   = c.SalesDocument
                                                       and c.PartnerFunction = 'WE'
    left outer join I_CustomerSalesArea    as d        on  A.SalesOrganization    = d.SalesOrganization
                                                       and A.DistributionChannel  = d.DistributionChannel
                                                       and A.OrganizationDivision = d.Division
                                                       and d.AccountByCustomer    is not initial
{
  key cast(' ' as abap.char(2) )                   as srnum,
      cast( ' ' as abap.char(10) )                 as AMDNO,
      A.PurchaseOrderByCustomer                    as bstnk,
      B.UnderlyingPurchaseOrderItem                as posex,
      cast( d.AccountByCustomer as abap.char(10) ) as vendor,
      A.SalesDocument                              as vbeln,
      A.SoldToParty                                as KUNNR,
      B.SalesDocumentItem                          as posnr,

      B.Material                                   as material,
      B.MaterialByCustomer                         as kdmat,
      _text.ProductName                            as arktx,
      B.Plant                                      as plant,
      cast( ' ' as abap.char(4))                   as kschl,
      cast( ' ' as abap.dats )                     as oldfr,
      @Semantics.amount.currencyCode : 'waers'
      cast( 0  as abap.curr( 13 , 2 ) )            as oldpr,
      cast( ' ' as abap.char(8) )                  as newfr,
      @Semantics.amount.currencyCode : 'waers'
      cast( 0  as abap.curr( 13 , 2 ) )            as newpr,
      cast( ' ' as abap.char(1) )                  as etrac,
      cast( ' ' as abap.char(1) )                  as ntrac,
      cast( 'EA' as abap.char(3) )                 as meins,
      //    b.unit            as meins,
//      B.YY1_ablad_SDI                              as ABLAD,
      B.TransactionCurrency                        as waerS,
      A.SalesDocumentType                          as auart,
      A.SalesOrganization                          as VKORG,
      A.DistributionChannel                        as VTWEG,
      A.OrganizationDivision                       as spart


}
where
  A.PurchaseOrderByCustomer is not initial
