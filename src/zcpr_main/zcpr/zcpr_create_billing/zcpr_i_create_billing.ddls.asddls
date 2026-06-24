@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'View for the Billing Create App'
@Metadata.ignorePropagatedAnnotations: true
define view entity zcpr_i_create_billing
  as select from    ZZ1_R_CPR_XREF               as _xref

    inner join      zcpr_i_cpr_item              as _item        on _xref.AmdID = _item.Amdid

    left outer join I_CreditMemoReqItemPrcgElmnt as _creditcond  on  _creditcond.CreditMemoRequest     = _item.Aubel
                                                                 and _creditcond.CreditMemoRequestItem = _item.Aupos
                                                                 and _creditcond.ConditionType         = 'JOCG'

    left outer join I_CreditMemoReqItemPrcgElmnt as _creditcond2 on  _creditcond2.CreditMemoRequest     = _item.Aubel
                                                                 and _creditcond2.CreditMemoRequestItem = _item.Aupos
                                                                 and _creditcond2.ConditionType         = 'JOSG'

    left outer join I_CreditMemoReqItemPrcgElmnt as _creditcond3 on  _creditcond3.CreditMemoRequest     = _item.Aubel
                                                                 and _creditcond3.CreditMemoRequestItem = _item.Aupos
                                                                 and _creditcond3.ConditionType         = 'JOIG'

    left outer join I_DebitMemoReqItemPrcgElmnt  as _debit_cond  on  _debit_cond.DebitMemoRequest     = _item.Aubel
                                                                 and _debit_cond.DebitMemoRequestItem = _item.Aupos
                                                                 and _debit_cond.ConditionType        = 'JOCG'

    left outer join I_DebitMemoReqItemPrcgElmnt  as _debit_cond2 on  _debit_cond2.DebitMemoRequest     = _item.Aubel
                                                                 and _debit_cond2.DebitMemoRequestItem = _item.Aupos
                                                                 and _debit_cond2.ConditionType        = 'JOSG'

    left outer join I_DebitMemoReqItemPrcgElmnt  as _debit_cond3 on  _debit_cond3.DebitMemoRequest     = _item.Aubel
                                                                 and _debit_cond3.DebitMemoRequestItem = _item.Aupos
                                                                 and _debit_cond3.ConditionType        = 'JOIG'

    inner join      ZZ1_I_SALESDOC_DETAILS       as _sales       on  _sales.SalesDocument     = _item.Aubel
                                                                 and _sales.SalesDocumentItem = _item.Aupos

    inner join      ZZ1_I_BILLING_DETAILS        as _billing     on  _billing.BillingDocument     = _xref.Vgbel
                                                                 and _billing.BillingDocumentItem = _xref.Vgpos

    inner join      zgrn_upld                    as _grn         on _grn.vbeln = _billing.DocumentReferenceID

    left outer join I_BillingDocument            as _cbil        on  _cbil.BillingDocument            = _xref.Vbeln
                                                                 and _cbil.BillingDocumentIsCancelled = 'X'


  association [1..1] to I_ProductText as _matxt on  _matxt.Product  = $projection.Matnr
                                                and _matxt.Language = $session.system_language

{
  key _item.Amdid,
  key _item.Amdno,
  key _billing.BillingDocument                                                                                                                          as vgbel,
  key _billing.BillingDocumentItem                                                                                                                      as vgpos,
      _item.Aubel,
      _item.Aupos,
      _xref.xblnr, // Need to be inserted in XREF table
      _xref.fkdat, // Need to be inserted in XREF table
      _xref.Vbeln, //
      _xref.Posnr,
      _billing.DocumentReferenceID                                                                                                                      as vgref,
      _billing.BillingDocumentDate                                                                                                                      as vgdat,
      _item.Lifnr,
      _item.Bstnk,
      _item.Posex,
      _item.Kdmat,
      _item.Txz01,
      _item.Matnr,
      _matxt.ProductName                                                                                                                                as maktx,
      _item.Ablad,
      _item.Oldfr,
      @Semantics.amount.currencyCode: 'waers'
      _item.Oldpr,
      _item.Newfr,
      cast ( '99991231' as abap.dats )                                                                                                                  as tdate, // To be implemented Logic - Trupti
      @Semantics.amount.currencyCode: 'waers'
      _item.Newpr,
      @Semantics.amount.currencyCode: 'waers'
      cast( ( get_numeric_value( _item.Newpr ) - get_numeric_value( _item.Oldpr ) ) as abap.curr( 13, 2 ) )                                             as srate, // newpr - oldpr
      _item.Waers,
      @Semantics.amount.currencyCode: 'waers'
      case when _creditcond.ConditionRateRatio is null then _debit_cond.ConditionRateRatio else _creditcond.ConditionRateRatio    end                   as rcgst,
      @Semantics.amount.currencyCode: 'waers'
      case when _creditcond2.ConditionRateRatio is null then _debit_cond2.ConditionRateRatio else _creditcond2.ConditionRateRatio end                   as rsgst,
      @Semantics.amount.currencyCode: 'waers'
      case when _creditcond3.ConditionRateRatio is null then _debit_cond3.ConditionRateRatio else _creditcond3.ConditionRateRatio end                   as rigst,
      _billing.BillingQuantityUnit,
      @Semantics.quantity.unitOfMeasure: 'BillingQuantityUnit'
      _xref.Fkimg                                                                                                                                       as fkimg,
      _item.Meins,
      @Semantics.amount.currencyCode: 'waers'
      cast( ( get_numeric_value( _item.Newpr ) - get_numeric_value( _item.Oldpr ) ) *  ( get_numeric_value( _xref.Fkimg )  ) as abap.curr( 13, 2 )  )   as netwr, // Quantity * rate difference
      @Semantics.amount.currencyCode: 'waers'
      case when _creditcond.ConditionRateRatio / 100   is null then _debit_cond.ConditionRateRatio / 100  else _creditcond.ConditionRateRatio / 100 end as acgst_p,
      @Semantics.amount.currencyCode: 'waers'
      case when _creditcond2.ConditionRateRatio / 100 is null then _debit_cond2.ConditionRateRatio / 100 else _creditcond2.ConditionRateRatio / 100 end as asgst_p,
      @Semantics.amount.currencyCode: 'waers'
      case when _creditcond3.ConditionRateRatio / 100 is null then _debit_cond3.ConditionRateRatio / 100 else _creditcond3.ConditionRateRatio / 100 end as aigst_p,
      @Semantics.amount.currencyCode: 'waers'
      cast( ( get_numeric_value( _item.Newpr ) - get_numeric_value( _item.Oldpr ) ) *  ( get_numeric_value( _xref.Fkimg )  ) as abap.curr( 13, 2 )  )   as total, // fkimg * Srate
      _item.Kunwe,
      cast(' ' as abap.char( 1 ) )                                                                                                                      as bstdk, // Sales Document header - PO date
      _item.Kunnr,
      _item.Lgort,
      _item.Spart,
      _item.Sdate,
      _item.Werks,
      _item.Vkorg,
      _item.Vtweg,
      _grn.grnno                                                                                                                                        as cgrno,
      _grn.grndt                                                                                                                                        as cgrdt,
      _grn.acqty                                                                                                                                        as acqty,
      _grn.rjqty                                                                                                                                        as rjqty,
      _item.Mwskz,
      _cbil.BillingDocumentIsCancelled                                                                                                                  as cancel
}
