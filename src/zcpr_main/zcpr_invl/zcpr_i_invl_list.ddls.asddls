@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'List of Billing Documents'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZCPR_I_INVL_LIST
  as select from    ZZ1_I_BILLING_DETAILS  as _billing
    inner join      ZZ1_I_SALESDOC_DETAILS as _sales on  _sales.SalesDocument     = _billing.SalesDocument
                                                     and _sales.SalesDocumentItem = _billing.SalesDocumentItem

    inner join      zcpr_i_item            as _upld  on  _upld.Bstnk = _sales.purchaseorderbycustomer
                                                     and _upld.Posex = _sales.UnderlyingPurchaseOrderItem
                                                     and _upld.Kdmat = _sales.MaterialByCustomer
    inner join      zgrn_upld              as _grn   on _grn.vbeln = _billing.DocumentReferenceID
    left outer join ZZ1_R_CPR_XREF         as _xref  on  _xref.AmdID = _upld.Amdid
                                                     and _xref.Vgbel = _billing.BillingDocument

{

  key _billing.BillingDocument                                    as BillingDocument,
  key _billing.BillingDocumentItem                                as BillingDocumentItem,
      _billing.BillingDocumentItemText                            as BillingDocumentItemText,
      _upld.Amdid                                                 as Amdid,
      _upld.Amdno                                                 as Amdno,
      _upld.Id                                                    as Id,
      _upld.Lifnr                                                 as Lifnr,
      _upld.Bstnk                                                 as Bstnk,
      _upld.Posex                                                 as Posex,
      _upld.Kdmat                                                 as Kdmat,
      _upld.Txz01                                                 as Txz01,
      _upld.Ablad                                                 as Ablad,
      _upld.Pcond                                                 as Pcond,
      _upld.Oldfr                                                 as Oldfr,
      @Semantics.amount.currencyCode : 'waers'
      _upld.Oldpr                                                 as Oldpr,
      _upld.Newfr                                                 as Newfr,
      @Semantics.amount.currencyCode : 'waers'
      _upld.Newpr                                                 as Newpr,
      _upld.Waers                                                 as Waers,
      _upld.Etrac                                                 as Etrac,
      _upld.Ntrac                                                 as Ntrac,
      _upld.Newto                                                 as Newto,
      _upld.Knumh                                                 as Knumh,
      //      _sales.SalesDocument                                   as Refno,
      //      _sales.SalesDocumentItem                               as Ritem,
      _upld.Refno                                                 as Refno,
      _upld.Ritem                                                 as Ritem,
      _upld.Aubel                                                 as Aubel,
      _upld.Aupos                                                 as Aupos,
      _upld.Vkorg                                                 as Vkorg,
      _upld.Vtweg                                                 as Vtweg,
      _upld.Spart                                                 as Spart,
      _upld.Kunnr                                                 as Kunnr,
      _sales.Material                                             as Matnr,
      _upld.Werks                                                 as Werks,
      _upld.Lgort                                                 as Lgort,
      _upld.Vstel                                                 as Vstel,
      _upld.Kmein                                                 as Kmein,
      _upld.Kunwe                                                 as Kunwe,
      _upld.Kpein                                                 as Kpein,
      _upld.Kschl                                                 as Kschl,
      _upld.Sdate                                                 as Sdate,
      _upld.Auart                                                 as Auart,
      _upld.Usnam                                                 as Usnam,
      _upld.Cngdt                                                 as Cngdt,
      _upld.Chusr                                                 as Chusr,
      _upld.Mwskz                                                 as Mwskz,
      _upld.Cpudt                                                 as Cpudt,
      _upld.Cputm                                                 as Cputm,
      _upld.Chuser                                                as Chuser,
      _upld.Cngtm                                                 as Cngtm,
      _upld.LastChangedBy                                         as LastChangedBy,
      _upld.LastChangedAt                                         as LastChangedAt,
      _upld.LocalLastChangedAt                                    as LocalLastChangedAt,
      _billing.SalesDocument                                      as SalesDocument,
      _billing.SalesDocumentItem                                  as SalesDocumentItem,
      _billing.BillingQuantityUnit                                as meins,
      @Semantics.quantity.unitOfMeasure: 'meins'
      cast( _billing.BillingQuantity as abap.int4 )               as BillingQuantity,
      _billing.BillingDocumentDate                                as BillingDocumentDate,
      _billing.DocumentReferenceID                                as DocumentReferenceID,
      _billing.BillingDocumentType                                as BillingDocumentType,
      _billing.AssignmentReference                                as AssignmentReference,
      _sales.MaterialByCustomer                                   as MaterialByCustomer,
      _sales.UnderlyingPurchaseOrderItem                          as UnderlyingPurchaseOrderItem,
      _sales.Material                                             as Material,
      _sales.SoldToParty                                          as SoldToParty,
      _sales.purchaseorderbycustomer                              as purchaseorderbycustomer,
      _sales.purchaseorderbyshiptoparty                           as purchaseorderbyshiptoparty,
      _sales.salesdocumenttype                                    as salesdocumenttype,
      _grn.vbeln                                                  as Vbeln,
      _grn.grnno                                                  as Grnno,
      _grn.grndt                                                  as Grndt,
      _grn.mjahr                                                  as Mjahr,
      _grn.grqty                                                  as Grqty,
      _grn.acqty                                                  as Acqty,
      _grn.rjqty                                                  as Rjqty,
      case when _xref.Vgbel is not initial then 'E' else 'NE' end as exits,
      cast(' ' as abap.char( 1 ) )                                as status,
      case when _xref.AmdID is not initial then 3 else 2 end      as postingcriticality

}
