@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view for Vend item'
@Metadata: {
    allowExtensions: true,
    ignorePropagatedAnnotations: true
}
define root view entity ZI_VEND_DBCD_ITEM
  as select from    I_SuplrInvcItemPurOrdRefAPI01 as _item

    left outer join I_SupplierInvoiceAPI01        as _sup   on _item.SupplierInvoice = _sup.SupplierInvoice


    left outer join I_MaterialDocumentItem_2      as _matdc on  _item.ReferenceDocument           = _matdc.MaterialDocument
                                                            and _item.ReferenceDocumentFiscalYear = _matdc.MaterialDocumentYear
                                                            and _item.ReferenceDocumentItem       = _matdc.MaterialDocumentItem


  association [0..1] to zz1_tax_code1                  as _tax   on  $projection.TaxCode = _tax.tax_code

  association [0..1] to I_ProductDescription           as _prdct on  $projection.PurchaseOrderItemMaterial = _prdct.Product
                                                                 and _prdct.Language                       = $session.system_language

  association [0..1] to I_ProductPlantBasic            as _hsn   on  $projection.PurchaseOrderItemMaterial = _hsn.Product
                                                                 and $projection.Plant                     = _hsn.Plant

  association [0..1] to I_PurOrdItmPricingElementAPI01 as _charg on  $projection.PurchaseOrder     = _charg.PurchaseOrder
                                                                 and $projection.PurchaseOrderItem = _charg.PurchaseOrderItem
                                                                 and _charg.ConditionType          = 'FVA1'

{
  key _item.SupplierInvoice,
  key _item.FiscalYear,
  key _item.SupplierInvoiceItem,
      _item.PurchaseOrder,
      _item.PurchaseOrderItem,
      _matdc.Batch,
      _item.Plant,
      _item.PurchaseOrderItemMaterial,
      _prdct.ProductDescription,
      _hsn.ConsumptionTaxCtrlCode,
      _item.PurchaseOrderQuantityUnit,
      @Semantics.quantity.unitOfMeasure: 'PurchaseOrderQuantityUnit'
      _item.QuantityInPurchaseOrderUnit,
      _item.TaxCode,
      _item.DocumentCurrency,
      @Semantics.amount.currencyCode: 'DocumentCurrency'
      _item.SupplierInvoiceItemAmount,
      @Semantics.amount.currencyCode: 'DocumentCurrency'
      _charg.ConditionAmount                                      as charg,

      /* Tax % */
      cast(_tax.cgst as abap.dec(16,2))                           as Cgst_per,
      cast(_tax.sgst as abap.dec(16,2))                           as Sgst_per,
      cast(_tax.igst as abap.dec(16,2))                           as Igst_per,

      /* CGST Amount */
      @Semantics.amount.currencyCode: 'DocumentCurrency'
      cast(
        ( cast(_item.SupplierInvoiceItemAmount as abap.dec(23,2))
        * cast(coalesce(_tax.cgst,0) as abap.dec(5,2)) )
        / cast(100 as abap.dec(5,2))
        as abap.dec(23,2)
      )                                                           as Cgst_Amount,

      /* SGST Amount */
      @Semantics.amount.currencyCode: 'DocumentCurrency'
      cast(
        ( cast(_item.SupplierInvoiceItemAmount as abap.dec(23,2))
        * cast(coalesce(_tax.sgst,0) as abap.dec(5,2)) )
        / cast(100 as abap.dec(5,2))
        as abap.dec(23,2)
      )                                                           as Sgst_Amount,

      /* IGST Amount */
      @Semantics.amount.currencyCode: 'DocumentCurrency'
      cast(
        ( cast(_item.SupplierInvoiceItemAmount as abap.dec(23,2))
        * cast(coalesce(_tax.igst,0) as abap.dec(5,2)) )
        / cast(100 as abap.dec(5,2))
        as abap.dec(23,2)
      )                                                           as Igst_Amount,

      /* Total */
      @Semantics.amount.currencyCode: 'DocumentCurrency'
      cast(
          cast(_item.SupplierInvoiceItemAmount as abap.dec(23,2))
        + ( cast(_item.SupplierInvoiceItemAmount as abap.dec(23,2))
            * cast(coalesce(_tax.cgst,0) as abap.dec(5,2)) / 100 )
        + ( cast(_item.SupplierInvoiceItemAmount as abap.dec(23,2))
            * cast(coalesce(_tax.sgst,0) as abap.dec(5,2)) / 100 )
        + ( cast(_item.SupplierInvoiceItemAmount as abap.dec(23,2))
            * cast(coalesce(_tax.igst,0) as abap.dec(5,2)) / 100 )
        as abap.dec(23,2)
      )                                                           as Total,

      /* Tax Type Flags */
      case when coalesce(_tax.cgst,0) > 0 then 'CGST' else '' end as CGST_Type,
      case when coalesce(_tax.sgst,0) > 0 then 'SGST' else '' end as SGST_Type,
      case when coalesce(_tax.igst,0) > 0 then 'IGST' else '' end as IGST_Type

}
where  _item.IsSubsequentDebitCredit = ' '
