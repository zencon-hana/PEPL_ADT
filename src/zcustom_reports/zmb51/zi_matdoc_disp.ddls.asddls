@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for MB51 Report'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_MATDOC_DISP
  as select from    I_MaterialDocumentItem_2   as _matitem
    left outer join I_MaterialDocumentHeader_2 as _mathead   on  _mathead.MaterialDocument     = _matitem.MaterialDocument
                                                             and _mathead.MaterialDocumentYear = _matitem.MaterialDocumentYear
    left outer join I_ProductDescription_2     as _proddesc  on _proddesc.Product = _matitem.Material
    left outer join I_Supplier                 as _supp      on _supp.Supplier = _matitem.Supplier
    left outer join I_Customer                 as _cust      on _cust.Customer = _matitem.Customer
    left outer join I_Product                  as _prod      on _prod.Product = _matitem.Material
    left outer join I_ProductTypeText          as _prodtype  on _prodtype.ProductType = _prod.ProductType
    left outer join I_ProductGroupText_2       as _prodgroup on _prodgroup.ProductGroup = _prod.ProductGroup
    left outer join I_ExtProdGrpText           as _ext       on _ext.ExternalProductGroup = _prod.ExternalProductGroup

{
  key _matitem.MaterialDocument,
  key _matitem.MaterialDocumentItem                             as DocItemNo,
      _matitem.Material,
      _proddesc.ProductDescription,
      _matitem.Supplier,
      _supp.SupplierName,
      _matitem.DocumentDate,
      _matitem.PostingDate,
      _matitem.GoodsMovementType,
      cast(_matitem.QuantityInBaseUnit as abap.dec(13,2))       as Quantity,
      cast(_matitem.TotalGoodsMvtAmtInCCCrcy as abap.dec(13,2)) as Amount,
      _matitem.StorageLocation,
      _matitem.InventorySpecialStockType,
      _matitem.Customer,
      _cust.CustomerName,
      @UI.hidden: true
      _matitem.SalesOrder,
      @UI.hidden: true
      _matitem.SalesOrderItem,
      @UI.hidden: true
      _mathead.AccountingDocumentType,
      _mathead.ReferenceDocument,
      _mathead.CreatedByUser,
      _mathead.CreationDate,
      _prod.ProductType,
      _prodtype.MaterialTypeName,
      _prod.ProductGroup,
      _prodgroup.ProductGroupName,
      _prod.ExternalProductGroup,
      _ext.ExternalProductGroupName,

      case
      when (_matitem.GoodsMovementType = '101' or _matitem.GoodsMovementType = '261') and _mathead.AccountingDocumentType = 'WA'
      then _matitem.OrderID
      else null
      end                                                       as ProductionOrder,

      case
      when (_matitem.GoodsMovementType = '101' or _matitem.GoodsMovementType = '261') and _mathead.AccountingDocumentType = 'WA'
      then _matitem.OrderItem
      else null
      end                                                       as ProductionOrderitem,

      case
      //      when (_matitem.GoodsMovementType = '101' or _matitem.GoodsMovementType = '261') and _mathead.AccountingDocumentType = 'WE'
      when _matitem.GoodsMovementType = '101' and _mathead.AccountingDocumentType = 'WE'
      then _matitem.PurchaseOrder
      else null
      end                                                       as PurchaseOrder,

      case
      //      when (_matitem.GoodsMovementType = '101' or _matitem.GoodsMovementType = '261') and _mathead.AccountingDocumentType = 'WE'
      when _matitem.GoodsMovementType = '101' and _mathead.AccountingDocumentType = 'WE'
      then _matitem.PurchaseOrderItem
      else null
      end                                                       as PurchaseOrderitem
}
