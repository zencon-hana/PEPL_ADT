@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view for Packing List Head'
@Metadata: {
    allowExtensions: true,
    ignorePropagatedAnnotations: true
}
@UI.headerInfo: {
  typeName:       'Packing List',
  typeNamePlural: 'Packing Lists',
  title:          { value: 'PackingListNo' }
}
define root view entity ZC_PACKING_LIST_HED
  as projection on ZI_PACKING_LIST_Hed
{
  key DeliveryDocument,
  DeliveryDocumentItem,
  delv,
  CreationDate,
  buyerno,
  buyerdte,
  exportref,
  termofdelivery,
  termofpaymet,
  delvmde,
  Pre_Carriage,
  packinglistno,
  precarriageby,
  customsealno,
  portsealno,
  notifyto,
  portofloading,
  Byuername,
  buystreet,
  buypostcde,
  byureg,
  buyRegionCodeDesc,
  Product,
  Plant,
  UOM,
  @Semantics.quantity.unitOfMeasure: 'totaluom'
  ActualDeliveryQuantity,
  placeofrecptbypre,
  soldtoparty,
  shiptoparty,
  portofdischarge,
  containerno,
  totaluom,
  @Semantics.quantity.unitOfMeasure: 'totaluom'
  totalquantity,
  @Semantics.quantity.unitOfMeasure: 'totaluom'
  totalnetweight,
  @Semantics.quantity.unitOfMeasure: 'totaluom'
  totalgrossweight,
  remarks,
  created_by,
  created_at,
  last_changed_by,
  last_changed_at,
  DeliveryDocumentBySupplier,
  ConsigneeName,
  StreetName,
  PostalCode,
  Region,
  RegionCodeDesc,
  FinalDestinationCountry,
  FinalDestinationCity,
  CountryOfOrigin,
  ReferenceSDDocument,
  Incoterms,
  PaymentTerms,
  priview,
  ZIP,
  createPackingList,
  updateHeaderDetails,
  pdf_url,
  status,
  message
}
