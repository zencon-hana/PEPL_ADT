@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption View - Mat - Max Stock Sync'
@Metadata: { allowExtensions: true, ignorePropagatedAnnotations: true }
define root view entity ZC_MAT_SYNC
  provider contract transactional_query as projection on ZI_MAT_SYNC
{
    key Product,
    key Plant,
   // key sap_uuid,
    Description,
    TotalStock,
    MaximumStockQuantity,
    BaseUnit,
    xicon,
    Message,
    Criticality,
    action,
    /* Associations */
    _desc,
    _Product,
    _stck,
    _tabl
}
