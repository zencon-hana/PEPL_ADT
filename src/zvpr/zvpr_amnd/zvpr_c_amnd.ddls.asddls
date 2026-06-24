@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Report Data for form printing'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define root view entity ZVPR_C_AMND
  provider contract transactional_query
  as projection on ZVPR_R_AMND
{
  key zprid,
  key lifnr,
  key ebeln,
  key ebelp,
      matnr,
      maktx,
      meins,
      waers,
      @Semantics.amount.currencyCode: 'waers'
      oldpr,
      oldfr,
      @Semantics.amount.currencyCode: 'waers'
      newpr,
      newfr,
      name1,
      city,
      pincode,
      street,
      AddressID,
      cntry,
      ucname,
      uaddress,
      upostcode,
      ucity,
      ustreet,
      schdt,
      erdat
}
