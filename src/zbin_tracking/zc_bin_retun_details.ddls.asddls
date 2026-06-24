@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Return Projection'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZC_BIN_RETUN_DETAILS
  as projection on ZI_BIN_RETUN_DETAILS
{
      @UI.hidden: true
  key Billingdocument,
      @UI.hidden: true
  key Billingdocumentitem,
      @UI.hidden: true
  key Materialdocumentyear,
      @UI.lineItem: [{ position: 10 , label : 'Return Document'  }]
  key Materialdocument,
      @UI.lineItem: [{ position: 20 , label : 'Return FG Material'  }]
      Fgmaterial,
      @UI.lineItem: [{ position: 30 , label : 'Return Packed Material'  }]
      Packmaterial,
      @UI.lineItem: [{ position: 40 , label : 'Return Quantity'  }]
      @Semantics.quantity.unitOfMeasure : 'Matdocquanunit'
      Matdocquan,
      @UI.hidden: true
      Matdocquanunit
      /* Associations */
//      _BinMatdoc : redirected to parent ZC_BIN_TRACK_MATDOC_RETURN
}
