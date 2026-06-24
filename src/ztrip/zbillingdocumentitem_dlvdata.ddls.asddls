@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'GET DELIVERY FROM BILLING ITEM'
@Metadata.ignorePropagatedAnnotations: false
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZBILLINGDOCUMENTITEM_DLVDATA
  as select from ZBILLINGDOCUMENTITEM_DELIVERY
  association [0..1] to I_DeliveryDocument as _Delivery on $projection.DeliveryDocument = _Delivery.DeliveryDocument
{
  key BillingDocument,
      ReferenceSDDocument               as DeliveryDocument,
      _Delivery.YY1_VehicleNumber_DLH as dlvrVehicalNumber,
      _Delivery.YY1_TransporterName_DLH as dlvrTransporterName,
      _Delivery.YY1_DriverName_DLH      as dlvrDriverName
}
