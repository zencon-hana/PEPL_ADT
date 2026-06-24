@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Display Details'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
@ObjectModel.query.implementedBy: 'ABAP:ZCPR_READ_API1'
define root view entity ZDISP_DATA
  provider contract transactional_query
  as projection on Z_I_SALES_DATA

{
  key srnum,
      AMDNO,
      vendor,
      bstnk,
      posex,
      kdmat,
      arktx,
      //      ABLAD,
      kschl,
      oldfr,
      @Semantics.amount.currencyCode : 'waers'
      oldpr,
      newfr,
      @Semantics.amount.currencyCode : 'waers'
      newpr,
      waerS,
      meins,
      etrac,
      ntrac,

      material,
      KUNNR,
      VKORG,
      VTWEG,
      spart,
      auart
}
