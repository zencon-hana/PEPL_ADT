@EndUserText.label: 'Custom Entity for VPR History'
@ObjectModel.query.implementedBy: 'ABAP:ZCL_VPR_HISTORY'
define custom entity ZZ1_CE_VPR_HIST_API
{
  key cline : abap.char(4);
 
      
      @UI.lineItem: [ { position: 10 } ]
  key ebeln : ebeln;

      @UI.lineItem: [ { position: 20 } ]
  key ebelp : ebelp;
  
      @UI.lineItem: [ { position: 120 } ]
      @EndUserText.label: 'Condition Record'
 key  knumh : abap.char(10);

     @UI.lineItem: [ { position: 30 } ]
      @UI.selectionField: [{ position : 10 }]
     lifnr : lifnr; 
     
      @UI.lineItem: [ { position: 40 } ]
      name1 : abap.char(30);

      @UI.lineItem: [ { position: 50 } ]
      matnr : matnr;

      @UI.lineItem: [ { position: 60 } ]
      txz01 : txz01;

      @UI.lineItem: [ { position: 70 } ]
      @UI.selectionField: [{ position : 10 }]
      werks : werks_d;

      @UI.lineItem: [ { position: 80 } ]
      bstyp : bstyp;

      @EndUserText.label: 'Order Type'
      @UI.lineItem: [ { position: 90 } ]
      bsart : abap.char(4);



      @UI.lineItem: [ { position: 100 } ]
      kschl : kschl;

//      @UI.lineItem: [ { position: 120 } ]
//      @EndUserText.label: 'Condition Record'
//      knumh : abap.char(10);

      @UI.lineItem: [ { position: 130 } ]
      erdat : erdat;

      @Semantics.amount.currencyCode: 'curr'
      @UI.lineItem: [ { position: 140 , label : 'Old Price'} ]
      oldpr : abap.curr( 11, 2 );

      @UI.lineItem: [ { position: 150 , label : 'Old From'} ]
      oldfr : datab;

      @UI.lineItem: [ { position: 160 ,label : 'Old Upto'} ]
      oldto : datbi;

      @UI.lineItem: [ { position: 170 ,label : 'New Price'} ]
      @Semantics.amount.currencyCode: 'curr'
      newpr : abap.curr( 11, 2 );

      @UI.lineItem: [ { position: 180 ,label :'New From'} ]
      newfr : datab;

      @UI.lineItem: [ { position: 190 ,label : 'New Upto'} ]
      newto : datbi;

      @UI.lineItem: [ { position: 200 , label : 'Org'} ]
      orgpr : abap.char(1);

      @UI.lineItem: [ { position: 210 , label : 'Net Price'} ]
      @Semantics.amount.currencyCode: 'curr'
      netpr : abap.curr( 11, 2 );

//      @UI.lineItem: [ { position: 200  , label : 'Per Unit'} ]
//      @UI.facet: [{hidden: true}]
//      peinh : peinh;

      @UI.lineItem: [ { position: 220, label : 'Cumm Changes' } ]
      @Semantics.amount.currencyCode: 'curr'
      netch : abap.curr( 11, 2 );
//
//      @UI.lineItem: [ { position: 220 } ]
//      loekz : abap_boolean;
//
//      @UI.lineItem: [ { position: 230 } ]
//      frgke : frgke;

      @UI.lineItem: [ { position: 230 } ]
      curr  : abap.cuky( 5 );

}
