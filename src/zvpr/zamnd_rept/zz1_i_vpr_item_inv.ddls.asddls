@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Item and Invoice View'
@Metadata.ignorePropagatedAnnotations: true
define view entity zz1_i_vpr_item_inv
  as select from    ZZ1_R_VPR_ITEM        as _vpritem

    inner join      zz1_i_invoice_list    as _VPRInv  on  _VPRInv.ebeln  =  _vpritem.Ebeln
                                                      and _VPRInv.ebelp  =  _vpritem.Ebelp
                                                      and _vpritem.Newcd is not initial
                                                      and _VPRInv.budat  >= _vpritem.Newfr
                                                      and _VPRInv.budat  <= _vpritem.Sdate

    inner join      I_SchedgAgrmtItmApi01 as _schAgre on  _vpritem.Ebeln = _schAgre.SchedulingAgreement
                                                      and _vpritem.Ebelp = _schAgre.SchedulingAgreementItem

    left outer join zvpr_xref             as _xref    on  _vpritem.Zprid = _xref.zprid
                                                      and _VPRInv.belnr  = _xref.belnr
                                                      and _VPRInv.buzei  = _xref.buzei
                                                      and _VPRInv.gjahr  = _xref.gjahr


{
  key _vpritem.Zprid                                                             as Zprid,
  key _vpritem.Ebeln                                                             as ebeln,
  key _vpritem.Ebelp                                                             as ebelp,
  key _VPRInv.belnr                                                              as belnr,
  key _VPRInv.buzei                                                              as buzei,
  key _VPRInv.gjahr                                                              as gjahr,
      _VPRInv.tbtkz                                                              as tbtkz,
      _VPRInv.xrech                                                              as xrech,
      _VPRInv.Mwskz                                                              as mwskz,
      _VPRInv.xblnr                                                              as xblnr,
      _VPRInv.bldat                                                              as bldat,
      _VPRInv.shkzg                                                              as shkzg,
      _VPRInv.matnr                                                              as matnr,
      _VPRInv.lfbnr                                                              as lfbnr,
      _VPRInv.lfpos                                                              as lfpos,
      _VPRInv.lfgja                                                              as lfgja,
      _VPRInv.plant                                                              as plant,
      _VPRInv.quan                                                               as quan,
      _VPRInv.budat                                                              as budat,
      _VPRInv.Name1                                                              as Name1,
      @Semantics.quantity.unitOfMeasure: 'quan'
      _VPRInv.menge                                                              as menge,
      _xref.refno                                                                as refno,
      _xref.refdt                                                                as refdt,
      @Semantics.amount.currencyCode: 'Currency'
      _vpritem.Oldpr                                                             as oldpr,
      @Semantics.amount.currencyCode: 'Currency'
      _vpritem.Newpr                                                             as newpr,
      _vpritem.Curr                                                              as Currency,
      get_numeric_value ( _vpritem.Newpr ) - get_numeric_value( _vpritem.Oldpr ) as netpr,
      _vpritem.Newfr                                                             as newfr,
      _VPRInv.Cgst,
      _VPRInv.Sgst,
      _VPRInv.Igst,

      @Semantics.amount.currencyCode: 'Currency'
      cast(
      ( ( get_numeric_value ( _vpritem.Newpr ) - get_numeric_value( _vpritem.Oldpr ) ) *
              ( get_numeric_value(  _VPRInv.menge  ) / get_numeric_value( _schAgre.NetPriceQuantity ) ) )
              as abap.curr( 13, 2 ) )                                            as netwr,
      _VPRInv.lfbnr                                                              as blnre, /// Rseg belnr
      _VPRInv.lfgja                                                              as rfyr1,
      _VPRInv.lifnr                                                              as lifnr,
      _VPRInv.maktx                                                              as maktx,
      _xref.supiv                                                                as supiv,
      _xref.supyr                                                                as supyr,
      _schAgre.NetPriceQuantity                                                  as peinh,
      _schAgre.CompanyCode                                                       as bukrs,
      _vpritem.CreatedAt                                                         as erdat
}
