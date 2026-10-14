@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption View - Inventory Status Rep'
@Metadata:{allowExtensions: true, ignorePropagatedAnnotations: true}
define root view entity ZC_IMS
  provider contract transactional_query
  as projection on ZI_IMS02
{
  key Plant,
  key Material,
  key CurrentStock,
      MaterialDescription,
      //      StorageLocation,
      ProductGroup,
      Vendor,
      Vendorname,
      CurrentDate,
      Maxstock,
      xicon,
      Percentage,
      StockStatus,
      IMSStatus,
      Criticality,
      Currentstockvalue,
      Maxstockvalue,
      BuyerName
}
