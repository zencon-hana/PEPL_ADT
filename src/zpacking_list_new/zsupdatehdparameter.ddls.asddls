@EndUserText.label: 'Update Header Parameter'
define abstract entity zsupdatehdparameter
  {
  @Consumption.valueHelpDefinition: [{
  entity: {
    name:    'ZVH_PACKING_LIST_NO1',
    element: 'PackingListNo'
  }
}]
  packinglistno : zpackinglistno;

 @Consumption.valueHelpDefinition: [{
  entity: {
    name:    'I_SalesDocumentStdVH',
    element: 'SalesDocument'
  }
}]
  salesdocument : vbeln_va;

  buyorderno    : zbuyerorder;
  buyerdate     : zbuyerorddate;

  @Consumption.valueHelpDefinition: [{
    entity: {
      name:    'I_Customer',
      element: 'Customer'
    }
  }]
  soldtoparty   : kunnr;

  @Consumption.valueHelpDefinition: [{
    entity: {
      name:    'I_Supplier',
      element: 'Supplier'
    }
  }]
  shiptoparty   : lifnr;

  precarriageby : zprecarriageby;
  customsealno  : zcustomsealno;
  portsealno    : zportsealno;
  @UI.multiLineText: true
  notifyto      : znotifyto;
  portofloading : zportofloading;
  containerno   : zcontainerno;
}
