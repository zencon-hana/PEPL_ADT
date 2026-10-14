@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for Inventory Status Rep'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_IMS
  as select from    ZSTOCK_SUM                                                      as stock
    left outer join I_ProductDescription_2                                          as prod     on prod.Product = stock.Material
    left outer join I_Supplier                                                      as supp     on supp.Supplier = stock.Vendor
    left outer join I_ProductPlantSupplyPlanning                                    as maxstock on  maxstock.Product = stock.Material
                                                                                                and maxstock.Plant   = stock.Plant
    left outer join zjobstock_vend                                                  as job      on  job.lifnr = stock.Vendor
                                                                                                and job.matnr = stock.Material
                                                                                                and job.werks = stock.Plant
    left outer join I_Product                                                       as mat      on mat.Product = stock.Material

    left outer join I_InventoryPriceByKeyDate(P_CalendarDate: $session.system_date) as inve     on  inve.Material      = stock.Material //Added by Sukhwinder on 21.08.2026
                                                                                                and inve.ValuationArea = stock.Plant
                                                                                                and inve.LedgerValnCrcyRoleIsUsedInLogs = 'X'

{
  key stock.Plant,
  key stock.Material           as Material,
      prod.ProductDescription  as MaterialDescription,
      mat.ProductGroup,
      stock.Vendor,
      supp.SupplierName        as Vendorname,
      stock.CurrentStock,
      stock.EndDate            as CurrentDate,
      case when job.lifnr is not initial
      then job.menge
      else cast(maxstock.MaximumStockQuantity as abap.dec(13,2))
      end                      as Maxstock,

      case inve.MaterialPriceControl  //Added by Sukhwinder on 21.08.2026
      when 'V' then cast(inve.InventoryPrice as abap.dec(13,2))
      else cast(inve.StandardPrice as abap.dec(13,2))
      end                      as price,

      mat.IndustryStandardName as BuyerName //Added by Sukhwinder on 21.08.2026
}
