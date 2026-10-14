@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Bin Tracking Report'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZBIN_TRACK_REP01
  as select from    ztb_bin_matdoc             as _binmatdoc
    left outer join I_BillingDocumentItem      as _billdoc    on  _billdoc.BillingDocument     = _binmatdoc.billingdocument
                                                              and _billdoc.BillingDocumentItem = _binmatdoc.billingdocumentitem

    left outer join I_MaterialDocumentHeader_2 as _matdochead on _matdochead.MaterialDocument = _binmatdoc.materialdocument

    left outer join I_ProductDescription       as _proddesc   on _proddesc.Product = _billdoc.Material

    left outer join I_ProductDescription       as _proddesc1  on _proddesc1.Product = _binmatdoc.packmaterial

    left outer join I_Customer                 as _cust       on _cust.Customer = _billdoc.ShipToParty

    left outer join I_DeliveryDocument         as _delidoc    on _delidoc.DeliveryDocument = _billdoc.ReferenceSDDocument

    left outer join ztb_bin_matdoc             as _bin1       on _bin1.referencmatdoc = _binmatdoc.materialdocument

    left outer join ZBIN_TRACK_REP02           as _bin        on _bin.referencmatdoc = _binmatdoc.materialdocument

    left outer join I_BillingDocument          as _bill       on _bill.BillingDocument = _binmatdoc.billingdocument
{
  key _billdoc.Material,
  key _binmatdoc.materialdocument,
  key _bin1.materialdocument                           as referencmatdoc,
      _binmatdoc.packmaterial,
      cast(_binmatdoc.matdocquan as abap.dec(16,3))    as matdocquan,
      cast(_billdoc.BillingQuantity as abap.dec(16,3)) as BillingQuantity,
      _billdoc.ShipToParty,
      _billdoc.Plant,
      _matdochead.PostingDate,
      _proddesc.ProductDescription,
      _proddesc1.ProductDescription                    as packdesc,
      _cust.CustomerName,
      _delidoc.YY1_TransporterName_DLH,
//      _delidoc.YY1_VEHICLE_NUMBER_DLH,
      _delidoc.YY1_VehicleNumber_DLH,
      //_delidoc.YY1_PackingDetails_DLH,
      cast(_bin.total_ref_qty as abap.dec(16,3))       as ReceivedQty,
      cast(_bin1.matdocquan as abap.dec(16,3))         as Received,
      _bill.DocumentReferenceID
}
where
  _binmatdoc.referencmatdoc is initial
