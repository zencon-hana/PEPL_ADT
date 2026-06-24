@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view for Packing List'
@Metadata: {
    allowExtensions: true,
    ignorePropagatedAnnotations: true
}
define root  view entity ZC_PCKING_LIST_HEAD
  provider contract transactional_query
as projection on ZI_PCKING_LIST_head
{
  

  
   key DeliveryDoc,
     @Consumption.valueHelpDefinition: [{
    entity: { name: 'ZVH_PACKING_LIST_NO', element: 'packinglistno' }
  }]
 key packinglistno,

   @Consumption.valueHelpDefinition: [{
    entity: { name: 'ZVH_PCKING_LIST_APP', element: 'SalesDocument' }
  }]
   SalesDocument,
  @Consumption.valueHelpDefinition: [{
    entity: { name: 'I_Customer', element: 'Customer' }
  }]
 
  BuyOrderNo,
  BuyerDate,
   @Consumption.valueHelpDefinition: [{
    entity: { name: 'I_Customer', element: 'Customer' }
  }]
  SoldToParty,
     @Consumption.valueHelpDefinition: [{
        entity: { name: 'I_Supplier', element: 'Supplier' }
      }]
      shiptoparty,
  PreCarriageBy,
  CustomSealNo,
  PortSealNo,
  @UI.multiLineText: true
  NotifyTo,
  PortOfLoading,
  continerno,
  
  /* Associations */
  _Customer,
  _SalesOrder
 
  
}
