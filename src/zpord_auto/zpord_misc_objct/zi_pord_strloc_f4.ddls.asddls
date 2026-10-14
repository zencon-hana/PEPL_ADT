@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view of Storage Locaion F4'
@Metadata: { allowExtensions: true, ignorePropagatedAnnotations: true }

define view entity ZI_PORD_STRLOC_F4
  as select from I_ProductStorageLocationBasic
//  association [1..1] to I_StockQuantityValueByType as _item on  $projection.Plant           = _item.Plant
//                                                            and $projection.Product         = _item.Material
//                                                            and $projection.StorageLocation = _item.StorageLocation
{
      @EndUserText: { label: 'Material', quickInfo: 'Material' }
  key cast ( Product as matnr preserving type )                        as Product,
      @EndUserText: { label: 'Plant', quickInfo: 'Plant' }
  key cast ( Plant as werks_d preserving type )                        as Plant,
      @EndUserText: { label: 'Storage Location', quickInfo: 'Storage Location' }
  key cast ( StorageLocation as lgort_d preserving type )              as StorageLocation,
//      @EndUserText: { label: 'Quantity', quickInfo: 'Quantity' }
//      cast ( _item.MatlWrhsStkQtyInMatlBaseUnit as abap.dec( 13, 2 ) ) as Quantity,
      /* Associations */
      _MaterialStock,
      _Plant,
      _Product,
      _StorageLocation
//      _item
}
where
  (
       StorageLocation          = '2601'
    or StorageLocation          = '2602'
    or StorageLocation          = '2603'
    or StorageLocation          = '2604'
    or StorageLocation          = '2605'
    or StorageLocation          = '3601'
    or StorageLocation          = '3602'
    or StorageLocation          = '3603'
    or StorageLocation          = '4601'
    or StorageLocation          = '4602'
    or StorageLocation          = '4603'
    or StorageLocation          = '2701'
    or StorageLocation          = '2702'
    or StorageLocation          = '3701'
    or StorageLocation          = '4701'
  )
//  and  _item.InventoryStockType = '01'
//  and  _item.ValuationAreaType  = '1'
