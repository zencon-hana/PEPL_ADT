@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for Inventory Status Rep'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_IMS01
  as select from ZI_IMS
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

      cast( '' as abap.char( 3 )  ) as xicon,
      case when Maxstock > 0
      then
      cast((CurrentStock / Maxstock) * 100 as abap.dec(13,2))
      else 0
      end                           as Percentage,

      CurrentStock * price          as Currentstockvalue,
      Maxstock * price              as Maxstockvalue,
      BuyerName
}
