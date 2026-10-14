@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'CDS for MATDOC aganst BIN'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZR_BIN_TRACK_MATDOC
  as select from ZI_BIN_TRACKING

  composition [0..*] of ZI_BIN_RETUN_DETAILS as _RetrunDetails
{
  key BillingDocument,
  key BillingDocumentItem,
      MaterialDocument,
      MaterialDocumentyear,
      refermatc,
      Material,
      MaterialDescription,
      BilledDate,
      @Semantics.quantity.unitOfMeasure: 'BilledQuantityBaseUnit'
      BilledQuantity,
      BilledQuantityBaseUnit,
      PackingMaterial,
      PackingMaterialDescription,
      @Semantics.quantity.unitOfMeasure: 'BinQuantityUnit'
      BinQuantity,
      BinQuantityUnit,
      Customer,
      CustomerName,
      PackingMaterialRequired,
      case when BillingDocumentType = 'F2' then TransporterName else Trans end                                    as TransporterName,
      case when BillingDocumentType = 'F2' then VehicleNumber else Vech end                                       as VehicleNumber,
      //PackagingDetails,
      PackagingMatStoLocation,
      Plant,
      ShipToParty,
      Status,
      case when MaterialDocument is not initial then '3' else '2' end                                             as StatusCriticality,
      @Semantics.quantity.unitOfMeasure: 'BinQuantityUnit'
      get_numeric_value( PackingMaterialRequired ) - coalesce( get_numeric_value ( _retquan.Matdocretquan ) , 0 ) as ReturnRemainingQuan,
      @Semantics.quantity.unitOfMeasure: 'BinQuantityUnit'
      get_numeric_value ( _retquan.Matdocretquan )                                                                as ReturnQuan,
      @Semantics.quantity.unitOfMeasure: 'BinQuantityUnit'
      _stockr.MatlWrhsStkQtyInMatlBaseUnit                                                                        as AvailableStock,

      _RetrunDetails

}
