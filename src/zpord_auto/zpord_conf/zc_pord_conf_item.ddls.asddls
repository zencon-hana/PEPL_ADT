@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption View of Prod Ord Conf Item'
@Metadata: { allowExtensions: true, ignorePropagatedAnnotations: true }
define view entity ZC_PORD_CONF_ITEM as projection on ZI_PORD_CONF_ITEM
association [1..*] to ZC_PORD_CONF_BTCH as _btch on _btch.Orderid = ZI_PORD_CONF_ITEM.Orderid
                                                 and _btch.Orderitem = ZI_PORD_CONF_ITEM.Orderitem 
                                                 and _btch.Material = ZI_PORD_CONF_ITEM.Material
                                                 and _btch.Reservation = ZI_PORD_CONF_ITEM.Reservation 
                                                 and _btch.Reservationitem = ZI_PORD_CONF_ITEM.Reservationitem
{
  key     SapUuid,
  key     SrNo,
  key     Userid,
  key     Orderid,
  key     Orderitem,
  key     Material,
          Description,
          Plant,
          Storagelocation,
          Quantityinentryunit,
          @ObjectModel: { virtualElementCalculatedBy: 'ABAP:ZCL_PORD_CONF' }
  virtual CompQty : abap.dec( 13, 2 ),
          Entryunit,
          Availableqty,
          @ObjectModel: { virtualElementCalculatedBy: 'ABAP:ZCL_PORD_CONF' }
  virtual UnrsQty : abap.dec( 13, 2 ),
          Qtyunit,
          Reservation,
          Reservationitem,
          Batch,
          Inventoryvaluationtype,
          Goodsmovementtype,
          Goodsmovementreasoncode,
          Goodsmovementrefdoctype,
          Inventoryusabilitycode,
          Inventoryspecialstocktype,
          Salesorder,
          Salesorderitem,
          Wbselementexternalid,
          Supplier,
          Customer,
          Reservationisfinallyissued,
          Iscompletelydelivered,
          Shelflifeexpirationdate,
          Manufacturedate,
          Storagetype,
          Storagebin,
          Ewmwarehouse,
          Ewmstoragebin,
          Entryunitisocode,
          Entryunitsapcode,
          Ordertype,
          Confirmationgroup,
          Manufacturingordercategory,
          FgUuid,
          Fgmaterial,
          Xicon,
          Message,
          criticality,
          /*Association*/
          _btch,
          _head : redirected to parent ZC_PORD_CONF
}where Userid = $session.user
