@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Return/Non-Returnable Report'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZZ1_C_RET_NRET_REPORT
  as projection on zz1_r_ret_nret_report
{
      @UI.selectionField: [{ position: 10 }]
      @UI.lineItem: [{ position: 10  }]
  key MaterialDocumentYear,
      @UI.lineItem: [{ position: 20  }]
      @UI.selectionField: [{ position: 20 }]
  key MaterialDocument,
      @UI.lineItem: [{ position: 30  }]
  key MaterialDocumentItem,
      @UI.lineItem: [{ position: 40  }]
      GoodsMovementType,
      @UI.lineItem: [{ position: 50  }]
      @UI.selectionField: [{ position: 30 }]
      Material,
      @UI.lineItem: [{ position: 60 , label: 'Material Description'  }]
      ProductDescription,
      @UI.selectionField: [{ position: 40 }]
      @UI.lineItem: [{ position: 70  }]
      Plant,
      @UI.lineItem: [{ position: 80  }]
      StorageLocation,
      @UI.lineItem: [{ position: 90  }]
      CostCenter,
      @UI.selectionField: [{ position: 50 }]
      @UI.lineItem: [{ position: 100  }]
      PostingDate,
      @UI.lineItem: [{ position: 110  }]
      VechileNumber,
      @UI.selectionField: [{ position: 50 }]
      @UI.lineItem: [{ position: 120  }]
      Employee,
      @UI.lineItem: [{ position: 130  }]
      EmployeeName,
      @UI.lineItem: [{ position: 140  }]
      @Semantics.amount.currencyCode: 'CURRENCY'
      EmployeeLimit,
      @UI.lineItem: [{ position: 150  }]
      Currency,
      @UI.lineItem: [{ position: 160  }]
      Department,
      @UI.lineItem: [{ position: 170  }]
      Remark,
      @UI.lineItem: [{ position: 180  }]
      Supplier,
      @UI.lineItem: [{ position: 190 , label: 'Supplier Name'  }]
      SupplierName,
      @DefaultAggregation: #SUM
      @UI.lineItem: [{ position: 200 , label: 'Total Quantity' }]
      @Semantics.quantity.unitOfMeasure: 'MaterialBaseUnit'
      QuantityInBaseUnit,
      //
      //      @UI.hidden: true
      //      @UI.lineItem: [{ position: 180 ,label: 'Base Unit' }]
      //      MaterialBaseUnit,
      //
      @DefaultAggregation: #SUM
      @UI.lineItem: [{ position: 210 ,label: 'Return Quantity' }]
      @Semantics.quantity.unitOfMeasure: 'MaterialBaseUnit'
      ReturnQuantity,

      @DefaultAggregation: #SUM
      @UI.lineItem: [{ position: 220 ,label: 'Remaining Quantity' }]
      @UI.selectionField: [{ position: 70 }]
      @Consumption.filter: { selectionType: #RANGE }
      RemainingQuantity,

      @UI.lineItem: [{ position: 230 ,label: 'Unit' }]
      MaterialBaseUnit,

      @DefaultAggregation: #SUM
      @UI.lineItem: [{ position: 240 ,label: 'Total Amount' }]
      @Semantics.amount.currencyCode: 'CURRENCY'
      TotalAmount,

      @DefaultAggregation: #SUM
      @UI.lineItem: [{ position: 250,label: 'Total Return Amount'  }]
      @Semantics.amount.currencyCode: 'CURRENCY'
      RetunTotalAmount,

      @DefaultAggregation: #SUM
      @UI.lineItem: [{ position: 260  ,label: 'Remaining Amount'}]
      RemainingAmount
}
