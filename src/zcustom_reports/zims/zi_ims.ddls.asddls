@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for Inventory Status Rep'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_IMS
  as select from    ZSTOCK_SUM                   as stock
    left outer join I_ProductDescription_2       as prod     on prod.Product = stock.Material
    left outer join I_Supplier                   as supp     on supp.Supplier = stock.Vendor
    left outer join I_ProductPlantSupplyPlanning as maxstock on  maxstock.Product = stock.Material
                                                             and maxstock.Plant   = stock.Plant
    left outer join zjobstock_vend               as job      on  job.lifnr = stock.Vendor
                                                             and job.matnr = stock.Material
                                                             and job.werks = stock.Plant
    left outer join I_Product                    as mat      on mat.Product = stock.Material
  //    inner join      I_MaterialStockTimeSeries(P_PeriodType: 'D',
  //                    P_StartDate: '20000101',
  //                    P_EndDate: $session.system_date ) as matstock on matstock.Material = stock.Material
  //  //                                                                  and matstock.StorageLocation = stock.StorageLocation
{
  key stock.Plant,
  key stock.Material          as Material,
      prod.ProductDescription as MaterialDescription,
      //      matstock.StorageLocation,
      mat.ProductGroup,
      stock.Vendor,
      supp.SupplierName       as Vendorname,
      // cast(stock.MatlWrhsStkQtyInMatlBaseUnit as abap.dec(13,2)) as CurrentStock,
      stock.CurrentStock,
      stock.EndDate           as CurrentDate,
      //      $session.system_date    as CurrentDate,
      case when job.lifnr is not initial
      then job.menge
      else cast(maxstock.MaximumStockQuantity as abap.dec(13,2))
      end                     as Maxstock
}
