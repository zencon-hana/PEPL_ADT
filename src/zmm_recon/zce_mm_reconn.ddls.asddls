@EndUserText.label: 'Entity for MM Reconsilation Report'
@ObjectModel.query.implementedBy: 'ABAP:ZCL_ZMM_RECONN'
@UI.headerInfo: { typeName: 'Records Found',
                  typeNamePlural: 'Reconciliation Report' }

define custom entity ZCE_MM_RECONN 
{
    key cline   : abap.char(4);

      @UI.lineItem    : [ { position: 10 } ]
      @EndUserText.label: 'Material'
  key matnr   : matnr;

      @UI.lineItem    : [ { position: 140 } ]
      @EndUserText.label: 'Billing Document'
  key vbeln   : abap.char(10);

      @UI.lineItem    : [ { position: 60 } ]
      @EndUserText.label: 'Material Document Item'
      @UI.hidden: true
  key ZEILE   : abap.numc( 4 );

      @UI.lineItem    : [ { position: 50 } ]
      @UI.selectionField: [{ position : 40 }]
      @EndUserText.label: 'Material Document'
  key MBLNR   : mblnr;

      @UI.lineItem: [ { position: 230 } ]
      @UI.hidden: true
      @EndUserText.label: 'Bill of Material Item Number'
      srnum   : abap.int8;

      @UI.lineItem    : [ { position: 20 } ]
      @EndUserText.label: 'Material Description'
      maktx   : abap.char( 40 );

      @UI.lineItem    : [ { position: 30 } ]
      @EndUserText.label: 'Supplier'
      lifnr1  : lifnr;

      @UI.lineItem    : [ { position: 40 } ]
      @EndUserText.label: 'Supplier Name'
      Name1   : abap.char( 40 );

      @UI.lineItem    : [ { position: 70 } ]
      @UI.selectionField: [{ position : 30 }]
      @Consumption.filter.mandatory: true
      @EndUserText.label: 'Posting Date'
      budat   : budat;

      @UI.lineItem    : [ { position: 80 } ]
      @EndUserText.label: 'Reference Document '
      XBLNR   : xblnr1;

      @UI.lineItem    : [ { position: 90 } ]
      @EndUserText.label: 'Document Date '
      bldat   : budat;

      @UI.lineItem    : [ { position: 100 } ]
      @EndUserText.label: 'Material Document Header Text '
      bktxt   : abap.char(40);

      @UI.lineItem    : [ { position: 110 } ]
      @UI.selectionField: [{ position : 10 }]
      @Consumption.filter.mandatory: true
      @EndUserText.label: 'Receiving Supplier'
      LIFNR   : lifnr;

      @UI.lineItem    : [ { position: 120 } ]
      @UI.selectionField: [{ position : 20 }]
      @Consumption.filter.mandatory: true
      @EndUserText.label: 'Plant'
      werks   : werks_d;

      @UI.lineItem    : [ { position: 130 } ]
      @EndUserText.label: 'Storage Location'
      @UI.hidden: true
      LGORT   : lgort_d;
      
      @UI.lineItem    : [ { position: 150 } ]
      @EndUserText.label: 'ODN Number'
      vbeln1  : abap.char(20);
      
      @UI.lineItem    : [ { position: 160 } ]
      @EndUserText.label: 'Challan Date'
      billdate  : abap.datn;

      @UI.lineItem    : [ { position: 170 } ]
      @EndUserText.label: 'Challan Value'
      value  : abap.dec( 16, 2 );

      @UI.lineItem    : [ { position: 160 } ]
      @EndUserText.label: 'FG Number'
      matnr1  : matnr;

      @UI.lineItem    : [ { position: 170 } ]
      @EndUserText.label: 'FG No. Description'
      maktx1  : abap.char(40);

      @UI.lineItem    : [ { position: 180 } ]
      @EndUserText.label: 'MovementType'
      BWART   : bwart;

      @UI.lineItem    : [ { position: 190 } ]
      @EndUserText.label: 'Quantity'
      meins   : abap.dec( 13, 2 );

      @UI.lineItem    : [ { position: 200 } ]
      @EndUserText.label: 'Quantity(101/102/105/106/122/161)'
      meins11 : abap.dec( 13, 2 );

      @UI.lineItem    : [ { position: 210 } ]
      @EndUserText.label: 'Unit (101/102/105/106/122/161)'
      Unit11  : meins;

      @UI.lineItem    : [ { position: 220 } ]
      @EndUserText.label: 'Quantity 101O'
      meins1  : abap.dec( 13, 2 );

      @UI.lineItem    : [ { position: 230 } ]
      @EndUserText.label: 'Unit 101O'
      Unit1   : meins;

      @UI.lineItem    : [ { position: 240 } ]
      @EndUserText.label: 'Quantity 102O'
      meins2  : abap.dec( 13, 2 );

      @UI.lineItem    : [ { position: 250 } ]
      @EndUserText.label: 'Unit 102O'
      Unit2   : meins;

      @UI.lineItem    : [ { position: 260 } ]
      @EndUserText.label: 'Quantity 122O'
      meins3  : abap.dec( 13, 2 );

      @UI.lineItem    : [ { position: 270 } ]
      @EndUserText.label: 'Unit 122O'
      Unit3   : meins;

      @UI.lineItem    : [ { position: 280 } ]
      @EndUserText.label: 'Quantity 123O'
      meins4  : abap.dec( 13, 2 );

      @UI.lineItem    : [ { position: 290 } ]
      @EndUserText.label: 'Unit 123O'
      Unit4   : meins;

      @UI.lineItem    : [ { position: 300 } ]
      @EndUserText.label: 'Quantity 541O'
      meins5  : abap.dec( 13, 2 );

      @UI.lineItem    : [ { position: 310 } ]
      @EndUserText.label: 'Unit 541O'
      Unit5   : meins;

      @UI.lineItem    : [ { position: 320 } ]
      @EndUserText.label: 'Quantity 542O'
      meins6  : abap.dec( 13, 2 );

      @UI.lineItem    : [ { position: 330 } ]
      @EndUserText.label: 'Unit 542O'
      Unit6   : meins;

      @UI.lineItem    : [ { position: 340 } ]
      @EndUserText.label: 'Quantity 543O'
      meins7  : abap.dec( 13, 2 );

      @UI.lineItem    : [ { position: 350 } ]
      @EndUserText.label: 'Unit 543O'
      Unit7   : meins;

      @UI.lineItem    : [ { position: 360 } ]
      @EndUserText.label: 'Quantity 544O'
      meins8  : abap.dec( 13, 2 );

      @UI.lineItem    : [ { position: 370 } ]
      @EndUserText.label: 'Unit 544O'
      Unit8   : meins;

      @UI.lineItem    : [ { position: 380 } ]
      @EndUserText.label: 'Quantity 701O'
      meins9  : abap.dec( 13, 2 );

      @UI.lineItem    : [ { position: 390 } ]
      @EndUserText.label: 'Unit 701O'
      Unit9   : meins;

      @UI.lineItem    : [ { position: 400 } ]
      @EndUserText.label: 'Quantity 702O'
      meins10 : abap.dec( 13, 2 );

      @UI.lineItem    : [ { position: 410 } ]
      @EndUserText.label: 'Unit 702O'
      Unit10  : meins;
      
      @UI.lineItem    : [ { position: 420 } ]
      @EndUserText.label: 'Quantity 941O'
      meins12 : abap.dec( 13, 2 );

      @UI.lineItem    : [ { position: 430 } ]
      @EndUserText.label: 'Unit 941O'
      Unit12  : meins;
      
      @UI.lineItem    : [ { position: 440 } ]
      @EndUserText.label: 'Quantity 942O'
      meins13 : abap.dec( 13, 2 );

      @UI.lineItem    : [ { position: 450 } ]
      @EndUserText.label: 'Unit 942O'
      Unit13  : meins;
      
      @UI.lineItem    : [ { position: 450 } ]
      @EndUserText.label: 'GSTIN'
      gstin : abap.char(20);
      
      @UI.lineItem    : [ { position: 460 } ]
      @EndUserText.label: 'Opening Stock'
      Openstock : abap.dec(16,3);
      
      @UI.lineItem    : [ { position: 470 } ]
      @EndUserText.label: 'Closing Stock'
      Closestock : abap.dec(16,3);
      
}
