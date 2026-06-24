@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - Pln Ord - F4'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_PORD_PLN_ORD_F4
  as select from I_PlannedOrder
{
  key PlannedOrder,
      PlannedOrderType,
      PlannedOrderCategory,
      cast( Material as matnr preserving type ) as Material,
      cast( Product as matnr preserving type ) as Product,
      cast( MRPPlant as werks_d preserving type ) as MRPPlant,
      cast( StorageLocation as lgort_d preserving type ) as StorageLocation,
      BillOfMaterialVariant,
      BillOfMaterialVariantUsage,
      cast( BillOfMaterialStatus as abap.char(2) ) as BillOfMaterialStatus,
      BillOfMaterialVersion,
      cast( ProductionPlant as werks_d preserving type ) as ProductionPlant,
      cast( ProductionVersion as verid preserving type ) as ProductionVersion,
      cast( BaseUnit as meins preserving type ) as BaseUnit,
      /* Associations */
      _BaseUnit,
      _Material,
      _MaterialText,
      _MRPPlant,
      _MRPPlantText,
      _PlannedOrderCapacity,
      _PlannedOrderCategory,
      _PlannedOrderType,
      _Product,
      _ProductionPlant,
      _ProductionVersionText,
      _ProductionVersion_2,
      _ProductPlant2,
      _ProductStorageLocation2,
      _ProductSupplyPlanning,
      _ProductText,
      _ProductUnitsOfMeasure,
      _StorageLocation,
      _StorageLocationText

}
