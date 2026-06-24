@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Packing List - Interface View'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
  serviceQuality: #X,
  sizeCategory: #S,
  dataClass: #MIXED
}
define root view entity ZI_PCKING_LIST_head
  as select from zpacking_list
  association [0..1] to I_SalesOrder as _SalesOrder on $projection.SalesDocument = _SalesOrder.SalesOrder
  association [0..1] to I_Customer   as _Customer   on $projection.SoldToParty = _Customer.Customer
{

 
   
  key deliverydoc   as DeliveryDoc,
     @Consumption.valueHelpDefinition: [{
      entity: { name: 'ZVH_PACKING_LIST_NO', element: 'packinglistno' }
      }]
    key  packinglistno,
  salesdocument as SalesDocument,
      @Consumption.valueHelpDefinition: [{
        entity: { name: 'ZVH_PCKING_LIST_APP', element: 'SalesDocument' }
      }]
      buyorderno    as BuyOrderNo,
   
      buyerdate     as BuyerDate,

      @Consumption.valueHelpDefinition: [{
        entity: { name: 'I_Customer', element: 'Customer' }
      }]
      soldtoparty   as SoldToParty,
       @Consumption.valueHelpDefinition: [{
        entity: { name: 'I_Supplier', element: 'Supplier' }
      }]
      shiptoparty,
      precarriageby as PreCarriageBy,
      customsealno  as CustomSealNo,
      portsealno    as PortSealNo,
      notifyto      as NotifyTo,
      portofloading as PortOfLoading,
      containerno   as continerno,


      /* Associations */
      _SalesOrder,
      _Customer
}
