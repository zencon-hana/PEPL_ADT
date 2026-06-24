@EndUserText.label: 'Entity for ZCL_RET_NRET_REP'
@ObjectModel.query.implementedBy: 'ABAP:ZCL_RET_NRET_REP'
define custom entity ZRET_NRET_REP
{
  key cline                : abap.char(4);

      @UI.lineItem         : [ { position: 230 } ]
      @UI.hidden           : true
      @EndUserText.label   : 'Bill of Material Item Number'
  key srnum                : abap.int8;

      @UI.selectionField   : [{ position: 10 }]
      @UI.lineItem         : [{ position: 10  }]
  key MaterialDocumentYear : gjahr;

      @UI.lineItem         : [{ position: 20  }]
      @UI.selectionField   : [{ position: 20 }]
  key MaterialDocument     : mblnr;

      @UI.lineItem         : [{ position: 30  }]
  key MaterialDocumentItem : ebelp;

      @UI.lineItem         : [{ position: 40  }]
      GoodsMovementType    : bwart;

      @UI.lineItem         : [{ position: 50  }]
      @UI.selectionField   : [{ position: 30 }]
      Material             : matnr;

      @UI.lineItem         : [{ position: 60 , label: 'Material Description'  }]
      ProductDescription   : maktx;

      @UI.selectionField   : [{ position: 40 }]
      @UI.lineItem         : [{ position: 70  }]
      Plant                : werks_d;

      @UI.lineItem         : [{ position: 80  }]
      StorageLocation      : lgort_d;

      @UI.lineItem         : [{ position: 90  }]
      CostCenter           : ktosl;

      @UI.selectionField   : [{ position: 50 }]
      @UI.lineItem         : [{ position: 100  }]
      PostingDate          : budat;

      @UI.lineItem         : [{ position: 110  }]
      VechileNumber        : zvehno;

      @UI.selectionField   : [{ position: 50 }]
      @UI.lineItem         : [{ position: 120  }]
      Employee             : zempid;

      @UI.lineItem         : [{ position: 130  }]
      EmployeeName         : abap.char(30);

      @UI.lineItem         : [{ position: 140  }]
      @Semantics.amount.currencyCode: 'Currency'
      EmployeeLimit        : zlimit;

      @UI.lineItem         : [{ position: 150  }]
      Currency             : waers;

      @UI.lineItem         : [{ position: 160  }]
      Department           : zdept;

      @UI.lineItem         : [{ position: 170  }]
      Remark               : zremrk;

      @UI.lineItem         : [{ position: 180  }]
      Supplier             : lifnr;

      @UI.lineItem         : [{ position: 190 , label: 'Supplier Name'  }]
      SupplierName         : arktx;

      @UI.lineItem         : [{ position: 200 , label: 'Quantity' }]
      QuantityInBaseUnit   : abap.dec(13,2);

      @UI.lineItem         : [{ position: 210 ,label: 'Return Quantity' }]
      ReturnQuantity       : abap.dec(13,2);

      @UI.lineItem         : [{ position: 220 ,label: 'Remaining Quantity' }]
      @UI.selectionField   : [{ position: 70 }]
      @Consumption.filter  : { selectionType: #RANGE }
      RemainingQuantity    : abap.dec(13,2); 

      @UI.lineItem         : [{ position: 230 ,label: 'Unit' }]
      MaterialBaseUnit     : meins;

      @UI.lineItem         : [{ position: 200 , label: 'Total Quantity' }]
      @Semantics.quantity.unitOfMeasure: 'MaterialBaseUnit'
      @UI.hidden           : true
      TotalQuantity        : menge_d;

      @UI.lineItem         : [{ position: 240 ,label: 'Total Amount' }]
      TotalAmount          : abap.dec(13,2);

      @UI.lineItem         : [{ position: 250,label: 'Total Return Amount'  }]
      RetunTotalAmount     : abap.dec(13,2); 

      @UI.lineItem         : [{ position: 260  ,label: 'Remaining Amount'}]
      RemainingAmount      : abap.dec(13,2); 

      @UI.lineItem         : [{ position: 260  ,label: 'Price'}]
      @UI.hidden           : true
      price                : abap.dec(13,2);

      @UI.lineItem         : [ { position: 270 } ]
      @EndUserText.label   : '000-030'
      @Semantics.amount.currencyCode: 'Currency'
      AG030                : abap.dec(13,2);//salk3;

      @UI.lineItem         : [ { position: 280 } ]
      @EndUserText.label   : '031-060'
      @Semantics.amount.currencyCode: 'Currency'
      AG060                : abap.dec(13,2);//salk3;

      @UI.lineItem         : [ { position: 290 } ]
      @EndUserText.label   : '061-090'
      @Semantics.amount.currencyCode: 'Currency'
      AG090                : abap.dec(13,2);//salk3;

      @UI.lineItem         : [ { position: 300 } ]
      @EndUserText.label   : '091-120'
      @Semantics.amount.currencyCode: 'Currency'
      AG0120               : abap.dec(13,2);//salk3;

      @UI.lineItem         : [ { position: 310 } ]
      @EndUserText.label   : '121-150'
      @Semantics.amount.currencyCode: 'Currency'
      AG0150               : abap.dec(13,2);//salk3;

      @UI.lineItem         : [ { position: 320 } ]
      @EndUserText.label   : '151-180'
      @Semantics.amount.currencyCode: 'Currency'
      AG0180               : abap.dec(13,2);//salk3;

      @UI.lineItem         : [ { position: 330 } ]
      @EndUserText.label   : '181-999'
      @Semantics.amount.currencyCode: 'Currency'
      AG0999               : abap.dec(13,2);//salk3;

      @UI.lineItem         : [ { position: 340 } ]
      @Consumption.filter.mandatory: true
      @UI.selectionField   : [{ position : 50 }]
      @EndUserText.label   : 'Key Date'
      KEYDATE              : abap.datn;

      @UI.lineItem         : [ { position: 350 } ]
      @UI.hidden           : true
      @EndUserText.label   : 'Base Unit'
      tnage                : abap.int4;
 
      @UI.lineItem         : [{ position: 20  }]
      @UI.hidden: true
      RefMaterialDocument     : xblnr;
  
}
