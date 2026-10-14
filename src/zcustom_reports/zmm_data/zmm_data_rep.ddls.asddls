@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Material Master Report'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZMM_DATA_REP
  as select from    I_Product                     as a
    left outer join I_ProductPlantBasic           as b         on a.Product = b.Product

    left outer join I_ProductStorageLocationBasic as _stor     on  _stor.Product = a.Product
                                                               and _stor.Plant   = b.Plant

    left outer join I_ProductSales                as c         on a.Product = c.Product

    left outer join I_ProductValuationBasic       as d         on  a.Product = d.Product
                                                               and b.Plant   = d.ValuationArea

    left outer join I_ProductDescription          as e         on a.Product = e.Product

    left outer join I_ProductionVersion           as f         on  f.Material = a.Product
                                                               and f.Plant    = b.Plant

    left outer join I_Productplantqtmanagement    as g         on  a.Product = g.Product
                                                               and b.Plant   = g.Plant

    left outer join I_Productplantprocurement     as i         on  a.Product = i.Product
                                                               and i.Plant   = b.Plant

    left outer join I_ProductSupplyPlanning       as j         on  j.Product = a.Product
                                                               and j.Plant   = b.Plant

    left outer join I_ProductGroupText_2          as k         on a.ProductGroup = k.ProductGroup

    left outer join I_ExtProdGrpText              as l         on a.ExternalProductGroup = l.ExternalProductGroup

    left outer join I_DivisionText                as m         on a.Division = m.Division

    left outer join I_Prodvaluationclasstxt       as n         on d.ValuationClass = n.ValuationClass

    left outer join I_ProductStorage_2            as o         on a.Product = o.Product

    left outer join I_StorageLocation             as p         on  p.StorageLocation = _stor.StorageLocation //b.ProductionInvtryManagedLoc = p.StorageLocation
                                                               and p.Plant           = _stor.Plant

    left outer join ZMM_DATA_REP_01               as q         on a.Product = q.Product

    left outer join I_ProductTypeText             as _prod     on _prod.ProductType = a.ProductType

    left outer join I_ProductSalesDelivery        as _prodsale on  _prodsale.Product                 = a.Product
                                                               and _prodsale.AccountDetnProductGroup is not initial

    left outer join I_SalesSpcfcProductGroup1Text as _prodgrp1 on _prodgrp1.SalesSpcfcProductGroup1 = _prodsale.FirstSalesSpecProductGroup

    left outer join I_SalesSpcfcProductGroup2Text as _prodgrp2 on _prodgrp2.SalesSpcfcProductGroup2 = _prodsale.SecondSalesSpecProductGroup

{
  key a.Product                                            as Material,
  key b.Plant                                              as Plant,
  key d.ValuationArea                                      as ValuationArea,
  key _prodsale.ProductDistributionChnl                    as ProductDistributionChnl,
  key _stor.StorageLocation                                as StorageLocation,
      a.ProductType                                        as ProductType,
      a.CreationDate                                       as CreatedOn,
      a.ProductOldID                                       as OldProductNumber,
      @Semantics.quantity.unitOfMeasure: 'meins'
      a.GrossWeight                                        as GrossWeight,
      a.IsMarkedForDeletion                                as MarkedforDeletion,
      a.ProductGroup                                       as ProductGroup,
      a.BaseUnit                                           as meins,
      a.ItemCategoryGroup                                  as ItemCategoryGroup,
      a.WeightUnit                                         as WeightUnit,
      @Semantics.quantity.unitOfMeasure: 'meins'
      a.NetWeight                                          as NetWeight,
      a.Division                                           as Division,
      a.ExternalProductGroup                               as ExternalProductGroup,
      a.PurchaseOrderQuantityUnit                          as OrderUnit,
      b.ProfitCenter                                       as ProfitCenter,
      b.GoodsReceiptDuration                               as GRprocessingtime,
      b.MRPType                                            as MRPType,
      b.ABCIndicator                                       as ABCIndicator,
      @Semantics.quantity.unitOfMeasure: 'meins'
      b.MinimumLotSizeQuantity                             as MinimumLotSize,
      @Semantics.quantity.unitOfMeasure: 'meins'
      b.MaximumLotSizeQuantity                             as MaximumLotSize,
      b.ProcurementType                                    as ProcurementType,
      b.SpecialProcurementType                             as SpecialProcurement,
      b.AvailabilityCheckType                              as AvailabilityCheck,
      b.PeriodType                                         as PeriodIndicator,
      b.ProductionSchedulingProfile                        as ProductionSchedulingProfile,
      b.ProductionSupervisor                               as ProductionSupervisor,
      b.MRPResponsible                                     as MRPController,
      //b.ProductionInvtryManagedLoc                         as StorageLocation,
      @Semantics.quantity.unitOfMeasure: 'meins'
      b.SafetyStockQuantity                                as SafetyStock,
      b.ConsumptionTaxCtrlCode                             as ControlCode,
      c.TaxClassification                                  as TaxClassification,
      c.TransportationGroup                                as TransportationGroup,
      d.ValuationType                                      as ValuationType,
      d.ValuationClass                                     as ValuationClass,
      d.InventoryValuationProcedure                        as PriceControl,
      d.Currency                                           as waers,
      @Semantics.amount.currencyCode: 'waers'
      d.MovingAveragePrice                                 as MovingAveragePrice,
      @Semantics.amount.currencyCode: 'waers'
      d.StandardPrice                                      as StandardPrice,
      e.ProductDescription                                 as ProductDescription,
      f.ProductionVersionStatus                            as VersionIndicator,
      f.ProductionVersion                                  as ProductionVersion,
      f.ProductionVersionText                              as ProductionVersionText,
      g.ProductPlantHasInspectionSetup                     as InspectionSetup,
      g.HasPostToInspectionStock                           as Posttoinspstock,
      i.IsSourceListRequired                               as Sourcelist,
      i.PurchasingGroup                                    as PurchasingGroup,
      i.IsAutoPurOrdCreationAllowed                        as AutomaticPO,
      i.ItmIsRlvtToJITDelivSchedules                       as JITDelivery,
      j.RoundingProfile                                    as RoundingProfile,
      j.MRPGroup                                           as MRPGroup,
      @Semantics.quantity.unitOfMeasure: 'meins'
      j.ReorderThresholdQuantity                           as ReorderPoint,
      k.ProductGroupName                                   as ProductGroupName,
      l.ExternalProductGroupName                           as ExternalProductGroupName,
      m.DivisionName                                       as DivisionName,
      n.ValuationClassDescription                          as ValuationClassDescription,
      o.StorageConditions                                  as StorageConditions,
      p.StorageLocationName                                as StorageLocationName,
      q.AdditionalMaterialGroup                            as Product,
      q.AdditionalMaterialGroupDesc                        as ProductDesc,
      _prod.MaterialTypeName                               as ProductTypeDes,
      j.LotSizingProcedure                                 as LOTSIZE,
      j.DependentRequirementsType,
      j.PlanningStrategyGroup,
      cast(j.MinimumSafetyStockQuantity as abap.dec(13,2)) as MinimumSafetyStockQuantity,
      j.InHouseProductionTime,
      j.PlannedDeliveryDurationInDays,
      a.AuthorizationGroup,
      _prodsale.AccountDetnProductGroup,
      _prodsale.FirstSalesSpecProductGroup                 as Make1,
      _prodgrp1.SalesSpcfcProductGroup1Name                as MakeDesc,
      _prodsale.SecondSalesSpecProductGroup                as ProdGroup2,
      _prodgrp2.SalesSpcfcProductGroup2Name                as ProdDesc
}
