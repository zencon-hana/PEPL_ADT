@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view for Packing List'
@Metadata: {
    allowExtensions: true,
    ignorePropagatedAnnotations: true
}
define root view entity ZC_PACKING_LIST_HEAD
  provider contract transactional_query
  as projection on ZI_PACKING_LIST_HEAD

{
  key DeliveryDocument,
      CreationDate,
      buyerno,
      buyerdte,
      exportref,
      termofdelivery,
      IncotermsClassificationName,
      termofpaymet,
      PaymentTermsDescription,
      delvmde,
      Pre_Carriage,
    
      packinglistno,
      precarriageby,
      customsealno,
      portsealno,
      BillingDocument,
      invdte,
      containerno,
      notifyto,
      portofloading,
      PortOfLoadingDescription,
      Byuername,
      buystreet,
      buypostcde,
      //byureg,
      buyRegionCodeDesc,
      //Suppliercountry,
      Product,
      Plant,
      UOM,
      @Semantics.quantity.unitOfMeasure: 'UOM'
      ActualDeliveryQuantity,
      placeofrecptbypre,
      soldtoparty,
      shiptoparty,
      DeliveryDocumentBySupplier,
      ConsigneeName,
      StreetName,
      PostalCode,
     // region,
      RegionCodeDesc,
      FinalDestinationCountry,
      FinalDestinationCity,
      CountryOfOrigin,
      ReferenceSDDocument,
      Incoterms,
      YY1_PortofDischarge_SDH,
      PortOfDischargeDescription,
      @Semantics.quantity.unitOfMeasure: 'UOM'
      ItemNetWeight,
      @Semantics.quantity.unitOfMeasure: 'UOM'
      ItemGrossWeight,
      ProductName,
      remark,
      priview,
      ZIP,
      SVE,
      updateHeaderDetails

}
