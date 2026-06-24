@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'RETN/NRETN'
@Metadata.ignorePropagatedAnnotations: true
define root view entity zz1_r_ret_nret_report
  as select from ZZ1_RET_NRET_REPORT

{
  key MaterialDocumentYear,
  key MaterialDocument,
  key MaterialDocumentItem,
      GoodsMovementType,
      Material,
      Plant,
      StorageLocation,
      CostCenter,
      PostingDate,
      VechileNumber,
      Employee,
      EmployeeName,
      @Semantics.amount.currencyCode: 'CURRENCY'
      EmployeeLimit,
      Currency,
      Department,
      Remark,
      Supplier,
      @Semantics.quantity.unitOfMeasure: 'MaterialBaseUnit'
      QuantityInBaseUnit,
      MaterialBaseUnit,
      @Semantics.quantity.unitOfMeasure: 'MaterialBaseUnit'
      ReturnQuantity,
      ProductDescription,
      SupplierName,
      //    @Semantics.quantity.unitOfMeasure: 'MaterialBaseUnit'
      case when GoodsMovementType = '951' then 0 else cast (RemainingQuantity as abap.dec(13,2)) end as RemainingQuantity,
      @Semantics.amount.currencyCode: 'CURRENCY'
      TotalAmount,
      @Semantics.amount.currencyCode: 'CURRENCY'
      RetunTotalAmount,
      @Semantics.amount.currencyCode: 'CURRENCY'
      case when GoodsMovementType = '951' then 0 else cast( RemainingAmount as abap.dec(13,2)) end   as RemainingAmount

      //    _association_name // Make association public
}
