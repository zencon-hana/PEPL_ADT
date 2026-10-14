@EndUserText.label: 'Abstract Entity for Update'
define abstract entity zsupdatehdparameter1

{
  @Consumption.valueHelpDefinition: [{
  entity        : {
  name          :    'zvh_pck_list',
  element       : 'packinglistno'
  }
  }]
  packinglistno : zpackinglistno;

//  @Consumption.valueHelpDefinition: [{
//  entity        : {
//  name          : 'zvh_sales_document',
//  element       : 'SalesDocument'
//  }
// 
//  }]
//  salesdocument : vbeln_va;
   //@UI.multiLineText: true
 // buyorderno    : abap.char( 255 );
 // buyerdate     : zbuyerorddate;

//  @Consumption.valueHelpDefinition: [{
//    entity      : {
//      name      :    'I_Customer',
//      element   : 'Customer'
//    }
//  }]
//  @EndUserText.label: 'Sold To Party'
//  soldtoparty   : kunnr;
//
//  @Consumption.valueHelpDefinition: [{
//    entity      : {
//      name      :    'I_Customer',
//      element   : 'Customer'
//    }
//  }]
//  @EndUserText.label: 'Ship To Party'
//  shiptoparty   : lifnr;

//  precarriageby : abap.char( 80 );
//  customsealno  : abap.char( 80 );
//  portsealno    : abap.char( 80 );
  @UI.multiLineText: true
  notifyto      : abap.char( 1333 );
  @UI.multiLineText: true
  remark :abap.char( 1333 );
  //@Consumption.valueHelpDefinition: [{
 //   entity      : {
   //   name      :    'zvh_sales_document',
   //   element   : 'YY1_PortofLoading_SDH'
   // }
 // }]
  //portofloading : zportofloading;
//  containerno   : abap.char( 80 );
//  @EndUserText.label: 'No of Container'
//  noofcontainer : abap.char( 80 );
}
