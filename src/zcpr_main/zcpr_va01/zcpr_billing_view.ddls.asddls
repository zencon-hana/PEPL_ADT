@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view for Sales Create App'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZCPR_BILLING_VIEW
  as select distinct from zcpr_item_db_01         as _item
    inner join            zcpr_billing_xref_group as _xref    on _item.amdid = _xref.Amdid
    inner join            zcpr_billing_Quantity   as _billing on _billing.Amdid = _item.amdid

{

  key   _item.amdid               as amdid,
  key   _item.amdno               as amdno,
        _item.lifnr               as lifnr,
        _item.bstnk               as bstnk,
        _item.posex               as posex,
        _item.kdmat               as kdmat,
        _item.txz01               as txz01,
        _item.matnr               as matnr,
        _item.ablad               as ablad,
        _item.pcond               as pcond,
        _item.oldfr               as oldfr,
        _item.aubel               as aubel,
        _item.aupos               as aupos,
        @Semantics.amount.currencyCode: 'waers'
        _item.oldpr               as oldpr,
        _item.newfr               as newfr,
        @Semantics.amount.currencyCode: 'waers'
        _item.newpr               as newpr,
        @Semantics.amount.currencyCode: 'waers'
        _item.newpr - _item.oldpr as netpr,
        _item.waers               as waers,
        _item.meins               as meins,
        _item.kunwe               as kunwe,
        _item.ntrac               as ntrac,
        _item.kunnr               as kunnr,
        _item.lgort               as lgort,
        _item.spart               as spart,
        _item.sdate               as sdate,
        _item.werks               as werks,
        _item.vkorg               as vkorg,
        _item. vtweg              as vtweg,
        _xref.Fkimg               as fking, // What should be the UOM against this Quantity
        _billing.rmein            as rmein,
        @Semantics.quantity.unitOfMeasure: 'rmein'
        _billing.rfimg            as rfimg
        //     maktx as maktx,
        //     fkimg = Summation of billed quantity from billing CDS
        //     rfimg = Summation of XREF quantity from XREF CDS
}
