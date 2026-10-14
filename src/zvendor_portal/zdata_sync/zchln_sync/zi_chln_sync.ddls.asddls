@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view for Subcon chln sync'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.usageType:{
    serviceQuality: #X,
    sizeCategory: #S,
    dataClass: #MIXED
}
define root view entity ZI_CHLN_SYNC as select from I_MaterialDocumentItem_2 as mItem
  association [1..1] to I_MaterialDocumentHeader_2 as mHead on  $projection.MaterialDocument     = mHead.MaterialDocument
                                                            and $projection.MaterialDocumentYear = mHead.MaterialDocumentYear

  association [1..*] to I_BillingDocumentItem      as bItem on  $projection.MaterialDocument      =  bItem.ReferenceSDDocument
                                                            and bItem.ReferenceSDDocumentCategory =  '2'
                                                            and bItem.ReferenceSDDocument         != ''
  association [1..*] to zdt_gr_sync                as tabl  on  tabl.materialdocument     = mItem.MaterialDocument
                                                            and tabl.materialdocumentyear = mItem.MaterialDocumentYear
                                                            and tabl.materialdocumentyear = mItem.MaterialDocumentYear
                                                            and tabl.userid = $session.user
                                                            //and $projection.sap_uuid = tabl.sap_uuid
  association [1..1] to I_ProductText              as prod  on $projection.Material  = prod.Product
{
    
     key mItem.MaterialDocument,
  key mItem.MaterialDocumentYear,
  key mItem.MaterialDocumentItem,
  //key tabl.sap_uuid,
      mItem.GoodsMovementType,
      mItem.Material,
      prod.ProductName,
      //mItem.MaterialDocumentItemText,
      mItem.Plant,
      mItem.StorageLocation,
      mItem.Batch,
      mItem.InventoryStockType,
      mItem.InventorySpecialStockType,
      mItem.Supplier,
      mItem.Customer,
      mItem.CompanyCodeCurrency,
      @Semantics.amount.currencyCode: 'CompanyCodeCurrency'
      mItem.TotalGoodsMvtAmtInCCCrcy,
      mItem.MaterialBaseUnit,
      @Semantics.quantity.unitOfMeasure: 'MaterialBaseUnit'
      mItem.QuantityInBaseUnit,
      mItem.EntryUnit,
      @Semantics.quantity.unitOfMeasure: 'EntryUnit'
      mItem.QuantityInEntryUnit,
      mItem.PurchaseOrder,
      mItem.PurchaseOrderItem,
      mHead.ReferenceDocument,
      mItem.ReversedMaterialDocument,
      mItem.ReversedMaterialDocumentYear,
      mItem.CompanyCode,
      mItem.DeliveryDocument,
      mItem.DeliveryDocumentItem,
      mHead.InventoryTransactionType,
      mItem.ReservationItem,
      mHead.AccountingDocumentType,
      mItem.DocumentDate,
      mItem.PostingDate,
      mItem.DebitCreditCode,
      mHead.CreatedByUser,
      mHead.CreationDate,
      mHead.CreationTime,
      mHead.BillOfLading,
      mHead.VersionForPrintingSlip,
      mHead.ManualPrintIsTriggered,
      mHead.CtrlPostgForExtWhseMgmtSyst,
      bItem.BillingDocument,
      bItem.BillingDocumentItem,
      bItem.BillingQuantityUnit,
      @Semantics.quantity.unitOfMeasure: 'BillingQuantityUnit'
      bItem.BillingQuantity,
      bItem.BillingDocumentItemText,
      tabl.status                 as status,
      case when tabl.message = '' then 'Ready to Sync'
           when tabl.message != '' then tabl.message
           else 'Ready to Sync'
      end                         as message,
      cast ( '' as abap.char(3) ) as xicon,
      case when tabl.status = '200' then 3
           when tabl.status = '400' then 1
           when tabl.status = '' then 0
           else 2
      end                         as criticality,
      cast ( '' as abap.char(3) ) as action,

      /* Associations */
      mHead,
      bItem
}
where
   mItem.InventorySpecialStockType = 'O'
  and ( GoodsMovementType   = '541' or  GoodsMovementType   = '542' or  GoodsMovementType   = '543' or  GoodsMovementType   = '544' )
