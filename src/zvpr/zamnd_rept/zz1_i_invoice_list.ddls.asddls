@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'VPR Invoice List'
@Metadata.ignorePropagatedAnnotations: true
define view entity zz1_i_invoice_list
  as select from    I_SuplrInvcItemPurOrdRefAPI01 as _Inv


    inner join      I_MaterialDocumentItem_2      as _matdoc  on  _matdoc.MaterialDocument     = _Inv.ReferenceDocument
                                                              and _matdoc.MaterialDocumentItem = _Inv.ReferenceDocumentItem
                                                              and _matdoc.MaterialDocumentYear = _Inv.ReferenceDocumentFiscalYear



    inner join      I_ProductText                 as _makt    on  _matdoc.Material = _makt.Product
                                                              and _makt.Language   = $session.system_language

    left outer join zz1_i_debit_invoice           as _debit   on  _debit.ReferenceDocument           = _Inv.ReferenceDocument
                                                              and _debit.ReferenceDocumentItem       = _Inv.ReferenceDocumentItem
                                                              and _debit.ReferenceDocumentFiscalYear = _Inv.ReferenceDocumentFiscalYear
                                                              and _debit.PurchaseOrder               = _Inv.PurchaseOrder
                                                              and _debit.PurchaseOrderItem           = _Inv.PurchaseOrderItem

    left outer join zz1_r_tax_code                as _taxcode on _Inv.TaxCode = _taxcode.TaxCode

{
  key _Inv.SupplierInvoice                                                                                         as belnr,
  key _Inv.SupplierInvoiceItem                                                                                     as buzei,
  key _Inv.FiscalYear                                                                                              as gjahr,
  key _Inv.PurchaseOrder                                                                                           as ebeln,
  key _Inv.PurchaseOrderItem                                                                                       as ebelp,
      _Inv.IsSubsequentDebitCredit                                                                                 as tbtkz,
      _Inv._SupplierInvoiceAPI01.IsInvoice                                                                         as xrech,
      _Inv.TaxCode                                                                                                 as Mwskz,
      _Inv._SupplierInvoiceAPI01.SupplierInvoiceIDByInvcgParty                                                     as xblnr,
      _Inv._SupplierInvoiceAPI01.DocumentDate                                                                      as bldat,
      _Inv.DebitCreditCode                                                                                         as shkzg,
      _matdoc.Material                                                                                             as matnr,
      _makt.ProductName                                                                                            as maktx,
      _matdoc.MaterialDocument                                                                                     as lfbnr,
      _matdoc.MaterialDocumentItem                                                                                 as lfpos,
      _matdoc.MaterialDocumentYear                                                                                 as lfgja,
      _Inv.Plant                                                                                                   as plant,
      _matdoc.MaterialBaseUnit                                                                                     as quan,
      _matdoc.PostingDate                                                                                          as budat,
      _matdoc.Supplier                                                                                             as lifnr,
      _matdoc._Supplier.SupplierName                                                                               as Name1,
      _taxcode.Cgst,
      _taxcode.Sgst,
      _taxcode.Igst,
      @Semantics.quantity.unitOfMeasure: 'quan'
      cast(_Inv.QuantityInPurchaseOrderUnit  - coalesce( _debit.QuantityInPurchaseOrderUnit  , 0 )    as menge_d ) as menge


}
where
      _matdoc.GoodsMovementType                        = '101'
  and _Inv.IsSubsequentDebitCredit                     = ' '
  and _Inv._SupplierInvoiceAPI01.IsInvoice             = 'X'
  and _Inv._SupplierInvoiceAPI01.ReverseDocument       = ' '
  and _Inv._SupplierInvoiceAPI01.SupplierInvoiceStatus = '5'
