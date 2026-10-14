@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view for Goods Recpt sync'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
/*+[hideWarning] { "IDS" : [ "CARDINALITY_CHECK" ]  } */
define root view entity ZI_MDOC_SYNC
  as select from I_MaterialDocumentItem_2 as grItem
  association [1..1] to I_MaterialDocumentHeader_2 as grHead on  $projection.MaterialDocument     = grHead.MaterialDocument
                                                             and $projection.MaterialDocumentYear = grHead.MaterialDocumentYear
  association [1..1] to zdt_gr_sync                as tabl   on  $projection.MaterialDocument     = tabl.materialdocument
                                                             and $projection.MaterialDocumentItem = tabl.materialdocumentitem
                                                             and $projection.MaterialDocumentYear = tabl.materialdocumentyear
                                                             and tabl.userid = $session.user
  association [1..1] to I_ProductDescription       as desc   on  $projection.Material = desc.Product
{
  key grItem.MaterialDocument,
  key grItem.MaterialDocumentYear,
  key grItem.MaterialDocumentItem,
// key tabl.sap_uuid,
      grHead.InventoryTransactionType,
      grItem.GoodsMovementType,
      grItem.Material,
      desc.ProductDescription                                 as MaterialDocumentItemText,
      //grItem.MaterialDocumentItemText,
      grHead.MaterialDocumentHeaderText,
      grItem.Plant,
      grItem.StorageLocation,
      grItem.Supplier,
      grItem.CompanyCodeCurrency,
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      grItem.TotalGoodsMvtAmtInCCCrcy,
      grItem.MaterialBaseUnit,
      cast (grItem.QuantityInBaseUnit as abap.dec( 13, 2 ) )  as QuantityInBaseUnit,
      grItem.EntryUnit,
      cast (grItem.QuantityInEntryUnit as abap.dec( 13, 2 ) ) as QuantityInEntryUnit,
      //grItem.YY1_DEL_NOTE_QTY_MMIU as DelNoteQtyUnit,
      //cast (grItem.YY1_DEL_NOTE_QTY_MMI as abap.dec( 13, 2 ) ) as DelNoteQty,
      grItem.PurchaseOrder,
      grItem.PurchaseOrderItem,
      grHead.ReferenceDocument,
      grItem.CompanyCode,
      grItem.DocumentDate,
      grItem.PostingDate,
      grHead.CreatedByUser,
      grHead.CreationDate,
      grHead.CreationTime,
      tabl.status                                             as status,
      case when tabl.message = '' then 'Ready to Sync'
           when tabl.message != '' then tabl.message
           else 'Ready to Sync'
      end                                                     as message,
      cast ( '' as abap.char(3) )                             as xicon,
      case when tabl.status = '200' then 3
           when tabl.status = '400' then 1
           when tabl.status = '' then 0
           else 2
      end                                                     as criticality,
      cast ( '' as abap.char(3) )                             as action,
      /* Associations */
      grHead
}
