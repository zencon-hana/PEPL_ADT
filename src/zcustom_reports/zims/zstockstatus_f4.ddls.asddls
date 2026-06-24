@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'F4 for Sock Status'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZSTOCKSTATUS_F4
  as select distinct from ZI_IMS02
{
  key StockStatus as StockStaus,
      IMSStatus   as IMSStatus
}
