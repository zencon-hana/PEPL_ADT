@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view of Comp Plant F4'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define view entity ZI_PORD_BOM_PLNT_F4
  as select from I_ProductStorageLocationBasic
{
  key cast ( Product as matnr preserving type )           as Product,
  key cast ( Plant as werks_d preserving type )           as Plant,
  key cast ( StorageLocation as lgort_d preserving type ) as StorageLocation,
      WarehouseStorageBin,
      IsMarkedForDeletion,
      /* Associations */
      _MaterialStock,
      _Plant,
      _Product,
      _StorageLocation
}
where
  (
       StorageLocation = '2601'
    or StorageLocation = '2602'
    or StorageLocation = '2603'
    or StorageLocation = '2604'
    or StorageLocation = '2605'
    or StorageLocation = '3601'
    or StorageLocation = '3602'
    or StorageLocation = '3603'
    or StorageLocation = '4601'
    or StorageLocation = '4602'
    or StorageLocation = '4603'
    or StorageLocation = '2701'
    or StorageLocation = '2702'
    or StorageLocation = '3701'
    or StorageLocation = '4701'
  )
