@EndUserText.label: 'Abstract Entity to Return Delivery'
define root abstract entity ZMM_ReturnDelivery

{
  @EndUserText.label: 'Reason for Movement'
  @Consumption.valueHelpDefinition: [{
      entity: {
          name: 'ZMM_GoodsMovementReasonCode_VH',
          element: 'GoodsMovementReasonCode'
      },
      distinctValues: true,
      useForValidation: true
  }]

  MvmtRsn : abap.numc( 4 );
  @EndUserText.label: 'Storage location'
  @Consumption.valueHelpDefinition: [{
      entity: {
          name: 'ZMM_LGORT_VH',
          element: 'Lgort'
      },
      distinctValues: true,
      useForValidation: true
  }]
  lgort   : lgort_d;
//  trid    : ztrid;
//  tnam    : ztnam;
//  lrnum   : zlrno;
//  @EndUserText.label: 'Transporter Document Date'
//  lrdate  : datum;
//  vehno   : zrgno;
//  //  @Semantics.quantity.unitOfMeasure: 'meins'
//  //  @EndUserText.label: 'Quantity'
//  //  menge   : abap.dec( 13, 3 );
//  //  @UI.hidden: true
//  //  meins   : meins;
}
