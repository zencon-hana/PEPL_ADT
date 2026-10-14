@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption View Of Schd Line Sync'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZC_SCHL_SYNC provider contract transactional_query
  as projection on ZI_SCHL_SYNC
{
   key ebeln,
  key ebelp,
  key etenr,
  //key sap_uuid,
      DelivDateCategory,
      ScheduleLineDeliveryDate,
      SchedLineStscDeliveryDate,
      ScheduleLineDeliveryTime,
      OrderQuantityUnit,
      ScheduleLineOrderQuantity,
      RoughGoodsReceiptQty,
      xicon,
      status,
      message,
      criticality,
      action,
      /* Associations */
      _SchedgagrmthdrApi01,
      _SchedgAgrmtItmApi01
   // _association_name // Make association public
}
