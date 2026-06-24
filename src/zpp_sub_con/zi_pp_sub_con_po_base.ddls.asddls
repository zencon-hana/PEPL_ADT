@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'base view for sub con cds'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_PP_SUB_CON_PO_base
  as select from I_PurchaseOrderItemAPI01
  association [0..1] to zz1_tax_code1 as _tax_code1 on _tax_code1.tax_code = $projection.TaxCode
{
  key  PurchaseOrder,
  key  PurchaseOrderItem,
       Plant,
       Material,
       MaterialGroup,
       MaterialType,
       PurchaseOrderItemCategory,
       TaxCode,
       PurchaseOrderQuantityUnit,
       @Semantics.quantity.unitOfMeasure: 'PurchaseOrderQuantityUnit'
       OrderQuantity,
       DocumentCurrency,
       @Semantics.amount.currencyCode: 'DocumentCurrency'
       NetAmount,
       @Semantics.amount.currencyCode: 'DocumentCurrency'
       GrossAmount,
       _PurchaseOrder.Supplier,
       _PurchaseOrder.CreationDate,
       StorageLocation,

       cast( _tax_code1.cgst as abap.dec(13,2) )                                                           as cgst_rate,
       @Semantics.amount.currencyCode: 'DocumentCurrency'
       cast( division( ( cast( GrossAmount as abap.dec(13, 2) ) *
                 ( fltp_to_dec( _tax_code1.cgst as abap.dec(12, 2) ) ) ), 100, 2 ) as abap.curr( 13, 2 ) ) as cgst_value,
       cast( _tax_code1.sgst as abap.dec(13,2) )                                                           as sgst_rate,
       @Semantics.amount.currencyCode: 'DocumentCurrency'
       cast( division( ( cast( GrossAmount as abap.dec(13, 2) ) *
                 ( fltp_to_dec( _tax_code1.sgst as abap.dec(12, 2) ) ) ), 100, 2 ) as abap.curr( 13, 2 ) ) as sgst_value,
       cast( _tax_code1.igst as abap.dec(13,2) )                                                           as igst_rate,
       @Semantics.amount.currencyCode: 'DocumentCurrency'
       cast( division( ( cast( GrossAmount as abap.dec(13, 2) ) *
                 ( fltp_to_dec( _tax_code1.igst as abap.dec(12, 2) ) ) ), 100, 2 ) as abap.curr( 13, 2 ) ) as igst_value
     
}
where
  PurchaseOrderItemCategory = '3' and PurchasingDocumentDeletionCode <> 'L'

union all select from I_SchedgAgrmtItmApi01
association [0..1] to zz1_tax_code1 as _tax_code1 on _tax_code1.tax_code = $projection.TaxCode
{
  key SchedulingAgreement                                                                                 as PurchaseOrder,
  key SchedulingAgreementItem                                                                             as PurchaseOrderItem,
      Plant,
      Material,
      MaterialGroup,
      MaterialType,
      YY1_PSTYP2_PDI                                                                                      as PurchaseOrderItemCategory,
      TaxCode,
      OrderQuantityUnit                                                                                   as PurchaseOrderQuantityUnit,
      TargetQuantity                                                                                      as OrderQuantity,
      DocumentCurrency,
      NetPriceAmount                                                                                      as NetAmount,
      cast( ( cast( NetPriceAmount as abap.dec(11,2) ) * TargetQuantity ) as abap.curr( 13, 2 ) )         as GrossAmount,
      _SchedgAgrmtHdrAPI01.Supplier,
      _SchedgAgrmtHdrAPI01.CreationDate,
      StorageLocation,
      cast( _tax_code1.cgst as abap.dec(13,2) )                                                           as cgst_rate,
      cast( division( ( cast( ( cast( NetPriceAmount as abap.dec(11,2) ) * TargetQuantity ) as abap.dec(13, 2) ) *
                ( fltp_to_dec( _tax_code1.cgst as abap.dec(12, 2) ) ) ), 100, 2 ) as abap.curr( 13, 2 ) ) as cgst_value,
      cast( _tax_code1.sgst as abap.dec(13,2) )                                                           as sgst_rate,
      cast( division( ( cast( ( cast( NetPriceAmount as abap.dec(11,2) ) * TargetQuantity ) as abap.dec(13, 2) ) *
                ( fltp_to_dec( _tax_code1.sgst as abap.dec(12, 2) ) ) ), 100, 2 ) as abap.curr( 13, 2 ) ) as sgst_value,
      cast( _tax_code1.igst as abap.dec(13,2) )                                                           as igst_rate,
      cast( division( ( cast( ( cast( NetPriceAmount as abap.dec(11,2) ) * TargetQuantity ) as abap.dec(13, 2) ) *
                ( fltp_to_dec( _tax_code1.igst as abap.dec(12, 2) ) ) ), 100, 2 ) as abap.curr( 13, 2 ) ) as igst_value
}
where
  YY1_PSTYP2_PDI = '3' and PurchasingDocumentDeletionCode <> 'L'
