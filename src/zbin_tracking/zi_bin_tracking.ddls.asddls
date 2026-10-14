@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Bin Tracking View'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_BIN_TRACKING
  as select from I_BillingDocumentItem
  association of one to one ZI_BIN_RETUN_STOCK         as _stockr    on  _stockr.Plant           = $projection.Plant
                                                                     and _stockr.Product         = $projection.PackingMaterial
                                                                     and _stockr.StorageLocation = $projection.PackagingMatStoLocation
  //                                                                    and _stockr.Customer = $projection.Customer
  //                                                                    and _stockr.MaterialBaseUnit = $projection.binquantityunit
  association of one to one ztb_bin_matdoc             as _BinMatdoc on  _BinMatdoc.billingdocument     = $projection.BillingDocument
                                                                     and _BinMatdoc.billingdocumentitem = $projection.BillingDocumentItem
                                                                     and _BinMatdoc.referencmatdoc      is initial
  association of one to one ZR_BIN_TRACKING            as _Bin       on  _Bin.Matnr = $projection.Material
  association of one to one ZI_BILLING_DELIVERY_QUERY  as _CustFld   on  _CustFld.BillingDocument     = I_BillingDocumentItem.BillingDocument
                                                                     and _CustFld.BillingDocumentItem = I_BillingDocumentItem.BillingDocumentItem
  association of one to one I_MaterialDocumentHeader_2 as _VehTrans  on  _VehTrans.MaterialDocument = $projection.ReferenceSDDocument

  association of one to one ZI_BIN_RETUN_QUAN          as _retquan   on  _retquan.Billingdocument     = $projection.BillingDocument
                                                                     and _retquan.Billingdocumentitem = $projection.BillingDocumentItem
                                                                     and _retquan.referencmatdoc      = $projection.MaterialDocument
                                                                     and _retquan.fgmaterial          = $projection.Material
                                                                     and _retquan.packmaterial        = $projection.PackingMaterial
{

  key BillingDocument,
  key BillingDocumentItem,
      _BinMatdoc.materialdocument                                                                   as MaterialDocument,

      _BinMatdoc.materialdocumentyear                                                               as MaterialDocumentyear,
      _BinMatdoc.referencmatdoc                                                                     as refermatc,
      Product                                                                                       as Material,
      _Product._Text[ Language = $session.system_language ].ProductName                             as MaterialDescription,
      CreationDate                                                                                  as BilledDate,
      @Semantics.quantity.unitOfMeasure: 'BilledQuantityBaseUnit'
      BillingQuantity                                                                               as BilledQuantity,
      BillingQuantityUnit                                                                           as BilledQuantityBaseUnit,
      _Bin.BMatnr                                                                                   as PackingMaterial,
      _Bin[inner]._BinMaterial.ProductName                                                          as PackingMaterialDescription,

      @Semantics.quantity.unitOfMeasure: 'BinQuantityUnit'
      _Bin.BinQuantity,
      _Bin.BinQuantityUnit,
      SoldToParty                                                                                   as Customer,
      _SoldToParty.CustomerName                                                                     as CustomerName,
      ShipToParty                                                                                   as ShipToParty,
      case when _Bin.BinQuantity is initial then 0 else
      ceil( ( get_numeric_value( BillingQuantity )  / get_numeric_value( _Bin.BinQuantity ) ) ) end as PackingMaterialRequired,
      _CustFld.YY1_TransporterName_DLH                                                              as TransporterName,
      _CustFld.YY1_VehicleNumber_DLH                                                                as VehicleNumber,
      substring( _VehTrans.MaterialDocumentHeaderText ,1 , 10 )                                     as Vech,
      substring( _VehTrans.MaterialDocumentHeaderText ,11 , 15 )                                    as Trans,
     // _CustFld.YY1_PackingDetails_DLH                                                               as PackagingDetails,

      _Bin.Lgort                                                                                    as PackagingMatStoLocation,
      Plant,
      cast( ' ' as abap.char( 1 ) )                                                                 as Status,
      ReferenceSDDocument,
      BillingDocumentType,
      _stockr,

      _retquan


}
where
       _BillingDocument.CancelledBillingDocument   = ''
  and  _BillingDocument.BillingDocumentIsCancelled = ''
  and(
       BillingDocumentType                         = 'F2'
    or BillingDocumentType                         = 'JSN'
  )
