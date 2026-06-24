@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - Mat - Stock'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_MAT_STOCK as select from I_MaterialStock_2
{
    key Material,
    key Plant,
    cast( sum ( MatlWrhsStkQtyInMatlBaseUnit ) as abap.dec( 13, 3 ) ) as TotalStock,
    /* Associations */
    _Material,
    _Plant
} where InventoryStockType = '01' and Supplier is initial
    and (StorageLocation <> '2201')
    and (StorageLocation <> '2202')
    and (StorageLocation <> '2203')
    and (StorageLocation <> '2204')
    and (StorageLocation <> '2205')
    and (StorageLocation <> '2401')
    and (StorageLocation <> '2402')
    and (StorageLocation <> '2403')
    and (StorageLocation <> '2404')
    and (StorageLocation <> '2601')
    and (StorageLocation <> '2602')
    and (StorageLocation <> '2603')
    and (StorageLocation <> '2604')
    and (StorageLocation <> '2605')
    and (StorageLocation <> '2701')
    and (StorageLocation <> '2702')
    and (StorageLocation <> '3201')
    and (StorageLocation <> '3401')
    and (StorageLocation <> '3601')
    and (StorageLocation <> '3602')
    and (StorageLocation <> '3603')
    and (StorageLocation <> '3701')
    and (StorageLocation <> '4101')
    and (StorageLocation <> '4201')
    and (StorageLocation <> '4501')
    and (StorageLocation <> '4601')
    and (StorageLocation <> '4602')
    and (StorageLocation <> '4603')
    and (StorageLocation <> '4701')
    and (StorageLocation <> '4801')
    and (StorageLocation <> '4802')
  group by Material, Plant
