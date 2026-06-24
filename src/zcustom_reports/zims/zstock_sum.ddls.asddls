@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Stock Sum'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZSTOCK_SUM
  as select from I_MaterialStockTimeSeries(P_PeriodType: 'D',
                                              P_StartDate: '20000101',
                                              P_EndDate: $session.system_date )
{
  key Material                                                  as Material,
  key Supplier                                                  as Vendor,
  key Plant,
      //      $session.system_date                                      as EndDate,
      EndDate,
      //      StorageLocation,
      cast(sum(MatlWrhsStkQtyInMatlBaseUnit) as abap.dec(16,3)) as CurrentStock
}
where
           not(

             (
               Plant                = '1002'
               and(
                    StorageLocation = '2201'
                 or StorageLocation = '2202'
                 or StorageLocation = '2203'
                 or StorageLocation = '2204'
                 or StorageLocation = '2205'
                 or StorageLocation = '2401'
                 or StorageLocation = '2402'
                 or StorageLocation = '2403'
                 or StorageLocation = '2404'
                 or StorageLocation = '2601'
                 or StorageLocation = '2602'
                 or StorageLocation = '2603'
                 or StorageLocation = '2604'
                 or StorageLocation = '2605'
                 or StorageLocation = '2701'
                 or StorageLocation = '2702'
               )
             )

             or(
                    Plant           = '1003'
               and(
                    StorageLocation = '3201'
                 or StorageLocation = '3401'
                 or StorageLocation = '3601'
                 or StorageLocation = '3602'
                 or StorageLocation = '3603'
                 or StorageLocation = '3701'
               )
             )

             or(
                    Plant           = '1004'
               and(
                    StorageLocation = '4101'
                 or StorageLocation = '4201'
                 or StorageLocation = '4501'
                 or StorageLocation = '4601'
                 or StorageLocation = '4602'
                 or StorageLocation = '4603'
                 or StorageLocation = '4701'
                 or StorageLocation = '4801'
                 or StorageLocation = '4802'
               )
             )

           )
  and      InventoryStockType       = '01'
group by
  Material,
  Supplier,
  Plant,
  EndDate
//  StorageLocation
