@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view for  Purchase Order sync'
@Metadata.ignorePropagatedAnnotations: true
/*+[hideWarning] { "IDS" : [ "CARDINALITY_CHECK" ]  } */
define root view entity ZI_PURC_SYNC
  as select from I_PurchaseOrderAPI01 as Head
  association [1..1] to I_PurchaseOrderItemAPI01 as _Item on Head.PurchaseOrder = _Item.PurchaseOrder
  association [1..1] to I_Supplier               as _Bill on Head.Supplier = _Bill.Supplier
  association [1..1] to zdt_purc_sync            as _tabl on Head.PurchaseOrder = _tabl.purchaseorder
                                                           and _tabl.userid = $session.user
{

  key Head.PurchaseOrder                                              as ebeln,
  key _Item.PurchaseOrderItem                                         as ebelp,
  //key _tabl.sap_uuid ,
      cast(Head.CompanyCode as bukrs preserving type )                as bukrs,
      Head.CreatedByUser                                              as ernam,
      Head.CreationDate                                               as erdat,
      cast(_Item.StorageLocation as lgort_d preserving type )         as lgort,
      cast(_Item.Plant as werks_d preserving type )                   as werks,
      _Item.PurchaseOrderItemText                                     as txz01,
      cast(_Item.PurchaseOrderQuantityUnit as meins preserving type ) as meins,
      _Item.SupplierMaterialNumber                                    as ematn,
      cast(_Item.Material as matnr preserving type )                  as matnr,
      Head.PurchaseOrderType                                          as bsart,
      cast(Head.Supplier as lifnr preserving type )                   as lifnr,
      _Bill.SupplierName                                              as lifnr_n,
      cast(_Item.Subcontractor as lifnr preserving type )             as emlif,
      cast('' as abap.char(3) )                                       as xicon,
      _tabl.status                                                    as status,
      case when _tabl.status = '200'  then 3
           when _tabl.status = '400'  then 1
           when _tabl.status = '500'  then 1
           when _tabl.status = ''then 2
           else 2
      end                                                             as criticality,
      case when _tabl.message = '' then 'Ready to Sync'
           when _tabl.message != '' then _tabl.message
           else 'Ready to Sync'
      end                                                             as message,
      cast('' as abap.char(3) )                                       as action,

      /*Associations*/

      _Item,
      _Bill,
      _tabl
}
where
      _Item.Material                       is not initial
  and _Item.PurchasingDocumentDeletionCode = ''
