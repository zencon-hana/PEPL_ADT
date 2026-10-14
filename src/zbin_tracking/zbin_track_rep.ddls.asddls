@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Bin Tracking Report'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZBIN_TRACK_REP as select from ZBIN_TRACK_REP01 as _bin
{
  key _bin.Material,
  key _bin.materialdocument,
  key _bin.PostingDate,
  key _bin.referencmatdoc,
      _bin.packmaterial,
      _bin.matdocquan,
      _bin.BillingQuantity,
      _bin.ShipToParty,
      _bin.Plant,
      _bin.ProductDescription,
      _bin.packdesc,
      _bin.CustomerName,
      _bin.YY1_TransporterName_DLH,
      _bin.YY1_VehicleNumber_DLH,
      //_bin.YY1_PackingDetails_DLH,
      _bin.Received,
      _bin.ReceivedQty,
      _bin.DocumentReferenceID,
      cast(_bin.matdocquan - coalesce(_bin.ReceivedQty, 0) as abap.dec(16,3)) as RemaningQty
}
