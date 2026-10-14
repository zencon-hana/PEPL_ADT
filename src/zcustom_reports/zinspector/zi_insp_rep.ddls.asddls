@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - Inspection Lot Report'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_INSP_REP
  as select from I_InspectionLot as _insp
  association [0..1] to I_MaterialDocumentHeader_2 as _matdoc on  _matdoc.MaterialDocument     = $projection.MaterialDocument
                                                              and _matdoc.MaterialDocumentYear = $projection.MaterialDocumentYear

  association [1..1] to I_Supplier                 as _supp   on  _supp.Supplier = $projection.Supplier

  association [1..1] to I_ProductDescription_2     as _prod   on  _prod.Product = $projection.Material
{
  key  _insp.InspectionLot                                 as InspectionLotNumber,
  key  _insp.Material,
  key  _insp.Plant,
  key  _insp.PurchasingDocument,
  key  _insp.PurchasingDocumentItem,
       cast(_insp.InspectionLotQuantity as abap.dec(13,2)) as InspectionlotQty,
       _insp.InspectionLotQuantityUnit                     as BaseUnit,
       cast(_insp.InspLotQtyToBlocked as abap.dec(13,2))   as BlockedStock,
       cast(_insp.InspLotQtyToFree as abap.dec(13,2))      as UnrestrictedUseStock,
       _insp.InspectionLotCreatedOn,
       case _insp.InspectionLotHasUsageDecision
       when 'X' then 'YES'
       else 'NO'
       end                                                 as UsageDecisionMade,
       _insp.YY1_Inspector_ILH                             as InspectorName,
       _matdoc.ReferenceDocument                           as MaterialDocumentHeaderText,
       @UI.hidden: true
       _insp.MaterialDocument,
       @UI.hidden: true
       _insp.MaterialDocumentYear,
       _insp.MatlDocLatestPostgDate                        as PostingDoc,
       _insp.Batch,
       _insp.InspectionLotCreatedBy                        as CreatedBy,
       _insp.InspectionLotChangedBy                        as ChangedBy,
       _insp.InspectionLotChangeDate                       as ChangedOn,
       _insp.Supplier,
       _matdoc.DocumentDate,
       _supp.SupplierName,
       _prod.ProductDescription,
       _matdoc.MaterialDocument                            as GRNNumber
}
