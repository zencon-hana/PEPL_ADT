@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View of Prod Order Conf Item'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_PORD_CONF_ITEM
  as select from zdt_pord_cf_item
 association to parent ZI_PORD_CONF as _head on  $projection.FgUuid = _head.SapUuid
                                             and $projection.Orderid = _head.Orderid
{
  key sap_uuid                   as SapUuid,
  key sr_no                      as SrNo,
  key userid                     as Userid,
  key orderid                    as Orderid,
  key orderitem                  as Orderitem,
  key material                   as Material,
      description                as Description,
      plant                      as Plant,
      storagelocation            as Storagelocation,
      quantityinentryunit        as Quantityinentryunit,
      entryunit                  as Entryunit,
      availableqty               as Availableqty,
      qtyunit                    as Qtyunit,
      reservation                as Reservation,
      reservationitem            as Reservationitem,
      batch                      as Batch,
      inventoryvaluationtype     as Inventoryvaluationtype,
      goodsmovementtype          as Goodsmovementtype,
      goodsmovementreasoncode    as Goodsmovementreasoncode,
      goodsmovementrefdoctype    as Goodsmovementrefdoctype,
      inventoryusabilitycode     as Inventoryusabilitycode,
      inventoryspecialstocktype  as Inventoryspecialstocktype,
      salesorder                 as Salesorder,
      salesorderitem             as Salesorderitem,
      wbselementexternalid       as Wbselementexternalid,
      supplier                   as Supplier,
      customer                   as Customer,
      reservationisfinallyissued as Reservationisfinallyissued,
      iscompletelydelivered      as Iscompletelydelivered,
      shelflifeexpirationdate    as Shelflifeexpirationdate,
      manufacturedate            as Manufacturedate,
      storagetype                as Storagetype,
      storagebin                 as Storagebin,
      ewmwarehouse               as Ewmwarehouse,
      ewmstoragebin              as Ewmstoragebin,
      entryunitisocode           as Entryunitisocode,
      entryunitsapcode           as Entryunitsapcode,
      ordertype                  as Ordertype,
      confirmationgroup          as Confirmationgroup,
      manufacturingordercategory as Manufacturingordercategory,
      fg_uuid                    as FgUuid,
      fgmaterial                 as Fgmaterial,
      cast ( ''  as abap.char( 3 ) ) as Xicon,
      case when ( goodsmovementtype = '261' and quantityinentryunit > availableqty ) then 'Order Qty > Available Qty'
           when ( goodsmovementtype = '261' and quantityinentryunit < availableqty ) then 'Qty available'
           when ( goodsmovementtype = '261' and quantityinentryunit = availableqty ) then 'Qty available'
           when ( goodsmovementtype = '101' or goodsmovementtype = '531' ) then 'Qty Allowed'
           else ''
       end                           as Message,
      case when ( goodsmovementtype = '261' and quantityinentryunit > availableqty ) then 1
           when ( goodsmovementtype = '261' and quantityinentryunit > 0 and quantityinentryunit < availableqty ) then 3
           when ( goodsmovementtype = '261' and quantityinentryunit < 0 and availableqty = 0 ) then 1
           when ( goodsmovementtype = '261' and quantityinentryunit < 0 and availableqty > 0 and ( ( quantityinentryunit * -1 ) <= availableqty ) ) then 3
           when ( goodsmovementtype = '261' and quantityinentryunit < 0 and availableqty > 0 and ( ( quantityinentryunit * -1 ) > availableqty ) ) then 1
           when ( goodsmovementtype = '261' and quantityinentryunit = availableqty ) then 3
           when ( goodsmovementtype = '101' or goodsmovementtype = '531' ) then 3
           else 0
       end                           as criticality,
       
       /* Associations*/
       _head
}
