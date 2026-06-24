@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view for Billing List'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZCPR_R_INVL_LIST as select from ZCPR_I_INVL_LIST
{
  key Amdid,
  key BillingDocument                                                                                     as vbeln,
      BillingDocumentItem                                                                                 as posnr,
  
      Amdno,
      BillingDocumentDate                                                                                 as fkdat,
      DocumentReferenceID                                                                                 as xblnr,
      Aubel,
      Aupos,
      Bstnk,
      Posex                                                                                               as posex,
      Kdmat,
      Txz01,
      Matnr,
      BillingDocumentItemText                                                                             as maktx,
      Ablad,
      Pcond,
      Oldfr,
      @Semantics.amount.currencyCode : 'waers'
      Oldpr,
      Newfr,    
      @Semantics.amount.currencyCode : 'waers'
      Newpr,
      @Semantics.amount.currencyCode : 'waers'
      Newpr - Oldpr                                                                                       as netpr,
      Waers,
      @Aggregation.default: #SUM
      BillingQuantity                                                                                     as fkimg,
      @Semantics.quantity.unitOfMeasure: 'meins'
      @Aggregation.default: #SUM
      Rjqty                                                                                               as rtqty, // rejection Quantity ( logic will be driven later )
      @Semantics.quantity.unitOfMeasure: 'meins'
      @Aggregation.default: #SUM
      cast( get_numeric_value( BillingQuantity )  - get_numeric_value( Rjqty ) as abap.quan( 13, 0 )  )    as tlqty, //  Billing Quantity - Rejection Quantity
      meins,
      @Semantics.amount.currencyCode : 'waers'
      @Aggregation.default: #SUM
      cast( ( get_numeric_value( Newpr ) - get_numeric_value( Oldpr ) ) *  ( get_numeric_value( BillingQuantity )  - get_numeric_value( Rjqty ) ) as abap.curr( 13, 2 )  )     as dmbtr, // ( newpr - Oldpr )  * BillingQuantity

      Kunwe,
      Kunnr,
      Lgort,
      Spart,
      Sdate,
      Werks,
      Vkorg,
      Vtweg,
      Grnno                                                                                               as cgrno,
      Grndt                                                                                               as cgrdt,
      @Aggregation.default: #SUM
      Acqty,
      @Aggregation.default: #SUM
      Rjqty,
      BillingDocumentType                                                                                 as fkart,
      exits,
      status,      
      salesdocumenttype,
      postingcriticality,
      cast('' as abap.dats ) as nfrom
}
