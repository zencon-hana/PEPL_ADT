@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS for MATDOC aganst BIN'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZC_BIN_TRACK_MATDOC provider contract transactional_query
  as projection on ZR_BIN_TRACK_MATDOC
{

 @UI.lineItem: [{ position: 10, label : 'Invoice Number'  },
                     { type: #FOR_ACTION, dataAction: 'create_madoc' , label: 'Create' ,position: 10 ,invocationGrouping: #CHANGE_SET },
                     { type: #FOR_ACTION, dataAction: 'create_madoc_return' , label: 'Create Return' ,position: 20,invocationGrouping: #CHANGE_SET } ]
      @UI.selectionField: [{ position: 10 }]
  key BillingDocument,
      @UI.lineItem: [{ position: 20, label : 'Line Item'  }]
  key BillingDocumentItem,
      @UI.lineItem: [{ position: 21, label : 'Material Document'  }]
      MaterialDocument,
      @UI.lineItem: [{ position: 30, label : 'FG Material'  }]
      Material,
      @UI.lineItem: [{ position: 40, label : 'FG Material Desc'  }]
      MaterialDescription,      
      @UI.selectionField: [{ position: 20 }]
      @Consumption.filter.mandatory: true
      @UI.lineItem: [{ position: 50, label : 'Date'  }]
      BilledDate,
      @Semantics.quantity.unitOfMeasure: 'BilledQuantityBaseUnit'
      @UI.lineItem: [{ position: 60, label : 'Billed Quantity'  }]
      BilledQuantity,
      @UI.lineItem: [{ position: 70, label : 'Billed Quantity Unit'  }]
      BilledQuantityBaseUnit,
      @UI.lineItem: [{ position: 80, label : 'Paking Material'  }]
      PackingMaterial,
      @UI.lineItem: [{ position: 90, label : 'Packing Material Description'  }]
      PackingMaterialDescription,
      @UI.lineItem: [{ position: 91, label : 'Available Stock'  }]
      @Semantics.quantity.unitOfMeasure: 'BinQuantityUnit'
      AvailableStock,
      @Semantics.quantity.unitOfMeasure: 'BinQuantityUnit'
      @UI.lineItem: [{ position: 100, label : 'Bin Quantity'  }]
      BinQuantity,
      @UI.lineItem: [{ position: 110, label : 'Bin Quantity Unit'  }]
      BinQuantityUnit,
      @UI.lineItem: [{ position: 120, label : 'Customer'  }]
      Customer,
      @UI.lineItem: [{ position: 130, label : 'Customer Name'  }]
      CustomerName,
      @UI.lineItem: [{ position: 140, label : 'Packing Material Required'  }]
      PackingMaterialRequired,
      @UI.lineItem: [{ position: 150, label : 'Transporter Name'  }]
      TransporterName,
      @UI.lineItem: [{ position: 160, label : 'Vechicle Number'  }]
      VehicleNumber,
     // @UI.lineItem: [{ position: 170, label : 'Packaging Details'  }]
     //PackagingDetails,
      @UI.lineItem: [{ position: 180, label : 'Storage Location'  }]
      PackagingMatStoLocation,
      @UI.lineItem: [{ position: 190, label : 'Plant'  }]
      Plant,
      @UI.lineItem: [{ position: 200, label : 'Ship To Party'  }]
      ShipToParty,
      @UI.lineItem: [{ position: 1, label : 'Status',criticality: 'StatusCriticality', criticalityRepresentation: #WITH_ICON }]
      Status,
      @UI.hidden: true
      StatusCriticality

}
where BilledQuantity > 0
