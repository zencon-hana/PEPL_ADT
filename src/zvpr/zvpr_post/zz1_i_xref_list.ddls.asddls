@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'INTERFACE VIEW FOR INVOICE LIST'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZZ1_I_XREF_LIST
  as select from    zvpr_xref                     as _xref
    inner join      zvpr_item_new                     as _item      on  _item.zprid = _xref.zprid
                                                                and _item.ebeln = _xref.ebeln
                                                                and _item.ebelp = _xref.ebelp
                                                                and _item.newpr = _xref.newpr
                                                                
    inner join      I_SuplrInvcItemPurOrdRefAPI01 as _supinv    on  _supinv.SupplierInvoice     = _xref.belnr
                                                                and _supinv.FiscalYear          = _xref.gjahr
                                                                and _supinv.SupplierInvoiceItem = _xref.buzei
       
    inner join      I_SchedgAgrmtItmApi01         as _schitm    on  _schitm.SchedulingAgreement     = _item.ebeln
                                                                and _schitm.SchedulingAgreementItem = _item.ebelp
                                                                

    left outer join I_SupplierInvoiceAPI01        as _sinv      on  _sinv.SupplierInvoice = _xref.belnr
                                                                and _sinv.FiscalYear      = _xref.gjahr
                                                                
    inner join I_ProductValuationBasic            as _class     on  _class.Product       = _supinv.PurchaseOrderItemMaterial
                                                                and _class.ValuationArea = _item.plant

    left outer join I_Plant                       as _plant     on _plant.Plant = _item.plant

//
//
//  
//                                                                
    left outer join zz1_r_tax_code                as _taxcode   on _supinv.TaxCode = _taxcode.TaxCode

    left outer join I_SupplierWithHoldingTax      as _whtaxsb   on  _whtaxsb.CompanyCode        = _sinv.CompanyCode
                                                                and _whtaxsb.Supplier           = _xref.lifnr
                                                                and _whtaxsb.WithholdingTaxCode = '4Q'
                                                                and _whtaxsb.WithholdingTaxType = '4Q'

//
    left outer join I_SupplierWithHoldingTax      as _whtax     on  _whtax.CompanyCode        =  _sinv.CompanyCode
                                                                and _whtax.Supplier           =  _xref.lifnr
                                                                and _whtax.WithholdingTaxCode != '4Q'
                                                                and _whtax.WithholdingTaxType != '4Q'
//
    left outer join I_Extendedwhldgtaxcode        as _txper     on  _txper.WithholdingTaxCode = '4Q'
                                                                and _txper.WithholdingTaxType = '4Q'

    left outer join I_Extendedwhldgtaxcode        as _txper1    on  _txper.WithholdingTaxCode != '4Q'
                                                                and _txper.WithholdingTaxType != '4Q'
//
    left outer join I_Supplier                    as _supplier  on _supplier.Supplier = _xref.lifnr
    left outer join I_SupplierCompany             as _supplier1 on  _supplier1.Supplier    = _xref.lifnr
                                                                and _supplier1.CompanyCode = _sinv.CompanyCode

//    inner join I_ProductValuationBasic       as _class     on  _class.Product       = _supinv.PurchaseOrderItemMaterial
//                                                                and _class.ValuationArea = _item.plant
    left outer join zgl_acc                       as _glacc     on _glacc.bklas = _class.ValuationClass


{

  key _xref.zprid                                                                                                                     as zprid,
  key _xref.belnr                                                                                                                     as belnr,
  key _xref.gjahr                                                                                                                     as gjahr,
  key _xref.buzei                                                                                                                     as buzei,
  key _xref.refno                                                                                                                     as refno,
      _xref.zline                                                                                                                     as zline,
      _xref.supiv                                                                                                                     as supiv,
      _xref.supyr                                                                                                                     as supyr,
      $session.system_date                                                                                                            as supdt,
      _xref.refdt                                                                                                                     as refdt,
      @Semantics.amount.currencyCode: 'waers'
      _item.oldpr                                                                                                                     as oldpr,
      _item.oldfr                                                                                                                     as oldfr,
      @Semantics.amount.currencyCode: 'waers'
      _item.newpr                                                                                                                     as newpr,
      _item.newfr                                                                                                                     as newfr,
      @Semantics.amount.currencyCode: 'waers'
      _item.newpr - _item.oldpr                                                                                                       as netpr,
      _supinv.DocumentCurrency                                                                                                        as waers,
      _item.plant                                                                                                                     as werks,
      _supinv._SupplierInvoiceAPI01.CompanyCode                                                                                       as bukrs,
      _xref.xblnr                                                                                                                     as xblnr,
      _xref.bldat                                                                                                                     as bldat,
      _supinv._SupplierInvoiceAPI01.PostingDate,
      _supinv.ReferenceDocument,
      _supinv.ReferenceDocumentFiscalYear,
      _supinv.ReferenceDocumentItem,
      cast(' ' as abap.char(1) )                                                                                                      as knttp, // account assignment
      _xref.ebeln                                                                                                                     as ebeln,
      _xref.ebelp                                                                                                                     as ebelp,
      _xref.lifnr                                                                                                                     as lifnr,
      _supplier.SupplierName                                                                                                      as name1,
      @Semantics.quantity.unitOfMeasure: 'meins'
      _xref.menge                                                                                                                     as menge,
      _supinv.PurchaseOrderItemMaterial                                                                                               as matnr,
      _supinv.PurchaseOrderQuantityUnit                                                                                               as meins,
      _schitm.TaxCode                                                                                                                 as mwskz,
      _whtax.WithholdingTaxType                                                                                                       as txtyp,
      _whtax.WithholdingTaxCode                                                                                                       as txcode,
      @Semantics.amount.currencyCode: 'waers'
      cast ( get_numeric_value(_xref.oldpr ) * _xref.menge as abap.curr(13,2 ) )                                                      as oldwr,
      @Semantics.amount.currencyCode: 'waers'
      cast (get_numeric_value(_xref.newpr )  * _xref.menge as abap.curr(13,2) )                                                       as newwr,
      @Semantics.amount.currencyCode: 'waers'
      cast ( (get_numeric_value( _item.newpr ) - get_numeric_value(_item.oldpr) )   * _xref.menge as abap.curr(13,2) )                as dmbtr,
      case when _xref.netwr < 0 then 'S' else 'H' end                                                                                 as shkzg,
      _plant.Plant                                                                                                                    as seccode,
      _plant.BusinessPlace                                                                                                            as bupla,
      _whtaxsb.IsWithholdingTaxSubject                                                                                                as wthsubject,
      //      _whtax.WithholdingTaxCode                                                                                        as wtxcode,
      //      _whtax.WithholdingTaxType                                                                                        as wtxtyp,
      _txper.WithholdingTaxPercent                                                                                                    as txper,
      _txper1.WithholdingTaxPercent                                                                                                   as txper1,
      _taxcode.Cgst,
      _taxcode.Sgst,
      _taxcode.Igst,
      _schitm.YY1_PSTYP2_PDI                                                                                                          as pstyp,
      case when _schitm.YY1_PSTYP2_PDI  = '0' and  _whtaxsb.IsWithholdingTaxSubject = 'X'then '4Q' else _whtax.WithholdingTaxCode end as wtxcode,
      case when _schitm.YY1_PSTYP2_PDI  = '0' and  _whtaxsb.IsWithholdingTaxSubject = 'X'then '4Q' else _whtax.WithholdingTaxType end as wtxtyp,
      _supplier1.ReconciliationAccount                                                                                                as akont,
      _glacc.hkont                                                                                                                    as hkont

}
where _item.del_flg != 'X'

