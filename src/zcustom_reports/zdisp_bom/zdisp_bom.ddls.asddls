@EndUserText.label: 'Custom Entity for Display BOM Details'
@ObjectModel.query.implementedBy: 'ABAP:ZCL_DISP_BOM'
define custom entity ZDISP_BOM
{
  key cline   : abap.char(4);

      @UI.lineItem: [ { position: 10 } ]
      @UI.selectionField: [{ position : 10 }]
      @EndUserText.label: 'Plant'
  key WERKS   : werks_d;

      @UI.lineItem: [ { position: 20 } ]
      @UI.selectionField: [{ position : 20 }]
      @EndUserText.label: 'Material'
  key matnr   : matnr;

      @UI.lineItem: [ { position: 90 } ]
      @EndUserText.label: 'Component'
  key IDNRK   : matnr;

      @UI.lineItem: [ { position: 300 } ]
      @EndUserText.label: 'Alternative BOM'
      @UI.selectionField: [{ position : 30 }]
  key STLAL   : abap.char(2);

      @UI.lineItem: [ { position: 100 } ]
      @EndUserText.label: 'Bill of Material Item Number'
  key posnr   : abap.char( 4 );

      @UI.lineItem: [ { position: 230 } ]
      @UI.hidden: true
      @EndUserText.label: 'Bill of Material Item Number'
  key srnum   : abap.int8;

      @UI.lineItem: [ { position: 30 } ]
      @EndUserText.label: 'Material Description'
      MAKTX   : maktx;

      @UI.lineItem: [ { position: 40 } ]
      @EndUserText.label: 'Base Quantity'
      MENGE1  : abap.dec( 13, 3 );

      @UI.lineItem: [ { position: 50 } ]
      @EndUserText.label: 'Base Quantity Unit'
      MEINS11 : meins;

      @UI.lineItem: [ { position: 110 } ]
      @EndUserText.label: 'Component Description'
      OJTXP   : abap.char(100);

      @UI.lineItem: [ { position: 140 } ]
      @EndUserText.label: 'Component Quantity'
      MENGE   : abap.dec( 13, 3 );

      @UI.lineItem: [ { position: 150 } ]
      @EndUserText.label: 'Component Quantity Unit'
      MEINS   : meins;

      @UI.lineItem: [ { position: 300 } ]
      @EndUserText.label: 'BOM Status'
      stlst   : abap.numc( 2 );

      @UI.lineItem: [ { position: 260 } ]
      @UI.hidden: true
      @EndUserText.label: 'BOM Usage'
      stlan   : abap.char(1);
}
