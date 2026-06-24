@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'View for Summary Report'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZCPR_I_SUMM
  as select from    ZCPR_OINV_MAX_MIN              as _maxinv
    inner join      zcpr_i_cpr_item                as _item     on _maxinv.amdid = _item.Amdid

    inner join      ZZ1_I_BILLING_DETAILS          as _sinv     on  _sinv.BillingDocument     = _maxinv.supinv
                                                                and _sinv.BillingDocumentItem = _maxinv.supitm

    inner join      ZZ1_I_BILLING_DETAILS          as _oinvfrom on _oinvfrom.DocumentReferenceID = _maxinv.orinv_from

    inner join      ZZ1_I_BILLING_DETAILS          as _oinvto   on _oinvto.DocumentReferenceID = _maxinv.orinv_to
    left outer join I_BillingDocItemPrcgElmntBasic as _prcd     on  _prcd.BillingDocument     = _maxinv.supinv
                                                                and _prcd.BillingDocumentItem = _maxinv.supitm
                                                                and _prcd.ConditionType       = 'JOCG'

    left outer join I_BillingDocItemPrcgElmntBasic as _prcd2    on  _prcd2.BillingDocument     = _maxinv.supinv
                                                                and _prcd2.BillingDocumentItem = _maxinv.supitm
                                                                and _prcd2.ConditionType       = 'JOSG'

    left outer join I_BillingDocItemPrcgElmntBasic as _prcd3    on  _prcd3.BillingDocument     = _maxinv.supinv
                                                                and _prcd3.BillingDocumentItem = _maxinv.supitm
                                                                and _prcd3.ConditionType       = 'JOIG'

    left outer join I_ProductPlantBasic            as _hsn      on  _hsn.Product = _sinv.material
                                                                and _hsn.Plant   = _sinv.Plant
    left outer join zgrn_upld                      as _grnfrom  on _grnfrom.vbeln = _maxinv.orinv_from
    left outer join zgrn_upld                      as _grnto    on _grnto.vbeln = _maxinv.orinv_to
{

  _item.Amdno                                                                                                                                               as amdno,
  _item.Lifnr                                                                                                                                               as lifnr,
  _item.Bstnk                                                                                                                                               as bstnk,
  _item.Posex                                                                                                                                               as posex,
  _item.Mwskz                                                                                                                                               as mwskz,
  _sinv.DocumentReferenceID                                                                                                                                 as xblnr,
  _sinv.BillingDocumentDate                                                                                                                                 as fkdat,
  _sinv.BillingQuantityUnit                                                                                                                                 as meins,
  @Semantics.quantity.unitOfMeasure: 'meins'
  _sinv.BillingQuantity                                                                                                                                     as fkimg,
  _hsn.ConsumptionTaxCtrlCode                                                                                                                               as steuc,
  @Semantics.amount.currencyCode: 'waers'
  _item.Newpr - _item.Oldpr                                                                                                                                 as netpr,
  _item.Waers                                                                                                                                               as waers,
  _maxinv.orinv_from                                                                                                                                        as frominv,
  _maxinv.orinv_to                                                                                                                                          as toinv,
  _oinvfrom.BillingDocumentDate                                                                                                                             as fromdt,
  _oinvto.BillingDocumentDate                                                                                                                               as todate,
  _grnfrom.grndt                                                                                                                                            as fgrdt,
  _grnto.grndt                                                                                                                                              as tgrdt,
  @Semantics.amount.currencyCode: 'waers'
  _prcd.ConditionRateRatio                                                                                                                                  as rcgst,
  @Semantics.amount.currencyCode: 'waers'
  _prcd2.ConditionRateRatio                                                                                                                                 as rsgst,
  @Semantics.amount.currencyCode: 'waers'
  _prcd3.ConditionRateRatio                                                                                                                                 as rigst,
  @Semantics.amount.currencyCode: 'waers'
  cast( ( get_numeric_value( _item.Newpr ) - get_numeric_value( _item.Oldpr ) ) *  ( get_numeric_value( _sinv.BillingQuantity )  ) as abap.curr( 11, 2 )  ) as netwr, // Quantity * rate difference
  @Semantics.amount.currencyCode: 'waers'
  _prcd.ConditionRateRatio / 100                                                                                                                            as acgst_p,
  @Semantics.amount.currencyCode: 'waers'
  _prcd2.ConditionRateRatio / 100                                                                                                                           as asgst_p,
  @Semantics.amount.currencyCode: 'waers'
  _prcd3.ConditionRateRatio / 100                                                                                                                           as aigst_p,
  @Semantics.amount.currencyCode: 'waers'
  cast( ( get_numeric_value( _item.Newpr ) - get_numeric_value( _item.Oldpr ) ) *  ( get_numeric_value( _sinv.BillingQuantity )  ) as abap.curr( 11, 2 )  ) as total // fkimg * Srate


}
