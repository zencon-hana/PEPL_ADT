@EndUserText.label: 'Custom Entity for BOM Explosion Report'
@ObjectModel.query.implementedBy: 'ABAP:ZCL_BOM_EXP'
define custom entity ZBOM_EXP
{
  key cline          : abap.char(4);

      @UI.lineItem   : [ { position: 10 } ]
      @UI.selectionField: [{ position : 10 }]
      @EndUserText.label: 'Plant'
  key plant          : werks_d;

      @UI.lineItem   : [ { position: 20 } ]
      @UI.hidden     : true
      @EndUserText.label: 'Material'
  key material       : matnr;

      @UI.lineItem   : [ { position: 30 } ]
      @EndUserText.label: 'Alternative BOM'
  key alterBOM       : abap.char(2);

      @UI.lineItem   : [ { position: 70 } ]
      @UI.selectionField: [{ position : 40 }]
      @EndUserText.label: 'Parent Material'
  key ParentMat      : matnr;

      @UI.lineItem   : [ { position: 230 } ]
      @UI.hidden     : true
      @EndUserText.label: 'Bill of Material Item Number'
  key srnum          : abap.int8;

      @UI.lineItem   : [ { position: 10 } ]
      @EndUserText.label: 'BOM Level'
      Level1         : abap.int1;

      @UI.lineItem   : [ { position: 40 } ]
      @UI.selectionField: [{ position : 20 }]
      @EndUserText.label: 'Production Order'
      prodOrd        : aufnr;

      @UI.lineItem   : [ { position: 50 } ]
      @UI.hidden     : true
      @EndUserText.label: 'Batch'
      batch          : charg_d;

      @UI.lineItem   : [ { position: 60 } ]
      //      @UI.selectionField: [{ position : 30 }]
      @EndUserText.label: 'Production Order Quantity'
      @UI.hidden     : true
      ProdOrdQty     : abap.dec(13,2);

      @UI.lineItem   : [ { position: 80 } ]
      @EndUserText.label: 'Parent Material Description'
      ParentMatDesc  : maktx;

      @UI.lineItem   : [ { position: 90 } ]
      @EndUserText.label: 'Parent Material Type'
      @UI.hidden     : true
      ParentMatType  : mtart;

      @UI.lineItem   : [ { position: 100 } ]
      @EndUserText.label: 'Parent Material Doc No.'
      @UI.hidden     : true
      ParentMatDocNo : mblnr;

      @UI.lineItem   : [ { position: 110 } ]
      @EndUserText.label: 'Parent Material Quantity'
      ParentMatQty   : abap.dec(13,2);

      @UI.lineItem   : [ { position: 120 } ]
      @EndUserText.label: 'Parent Maerial Batch'
      @UI.selectionField: [{ position : 50 }]
      ParentMatbatch : charg_d;

      @UI.lineItem   : [ { position: 130 } ]
      @EndUserText.label: 'Component'
      Componant      : matnr;

      @UI.lineItem   : [ { position: 140 } ]
      @EndUserText.label: 'Component Description'
      ComponantDesc  : maktx;

      @UI.lineItem   : [ { position: 150 } ]
      @EndUserText.label: 'Component Material Doc No.'
      @UI.hidden     : true
      CompMatDocNo   : mblnr;

      @UI.lineItem   : [ { position: 160 } ]
      @EndUserText.label: 'Component Quantity'
      CompQty        : abap.dec(13,2);

      @UI.lineItem   : [ { position: 170 } ]
      //      @UI.selectionField: [{ position : 50 }]
      @EndUserText.label: 'Component Batch'
      Compbatch      : charg_d;

      @UI.lineItem   : [ { position: 180 } ]
      @EndUserText.label: 'Purchase Order'
      @UI.hidden     : true
      PurOrd         : ebeln;

      @UI.lineItem   : [ { position: 190 } ]
      @EndUserText.label: 'Purchase Order Item'
      @UI.hidden     : true
      PurOrditem     : ebelp;

      @UI.lineItem   : [ { position: 190 } ]
      @EndUserText.label: 'Price'
      Price          : abap.dec(13,2);

      @UI.lineItem   : [ { position: 90 } ]
      @UI.hidden     : true
      @EndUserText.label: 'Component Material Type'
      CompMatType    : mtart;


}
