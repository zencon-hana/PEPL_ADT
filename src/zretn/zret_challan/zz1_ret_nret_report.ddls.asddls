@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Return/Non-Returnable Report'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZZ1_RET_NRET_REPORT
  as select from    zmatdoc_ret_nret         as _ret
    inner join      I_MaterialDocumentItem_2 as _matdocitem   on  _ret.matdoc = _matdocitem.MaterialDocument
                                                              and _ret.mjahr  = _matdocitem.MaterialDocumentYear
                                                              and _ret.mtype  = _matdocitem.GoodsMovementType
    left outer join zz1_i_productvaluation   as _valuation    on  _valuation.Product       = _matdocitem.Material
                                                              and _valuation.ValuationArea = _ret.werks
    left outer join ZR_EMP_MASTER            as _emp          on _ret.employee = _emp.Empid
    left outer join Zmatdoc_ref_mat_item     as _matdocreturn on  _matdocreturn.RefMatdoc = _ret.matdoc
                                                              and _matdocreturn.Material  = _matdocitem.Material
    left outer join I_ProductDescription     as _proddesc     on _matdocitem.Material = _proddesc.Product

    left outer join I_Supplier               as _supp         on _matdocitem.Supplier = _supp.Supplier


{
  key _matdocitem.MaterialDocumentYear,
  key _matdocitem.MaterialDocument,
  key _matdocitem.MaterialDocumentItem,
      _matdocitem.GoodsMovementType,
      _matdocitem.Material,
      _matdocitem.Plant,
      _matdocitem.StorageLocation,
      _matdocitem.CostCenter,
      _matdocitem.PostingDate,
      _ret.vehno                                                                                                                                as VechileNumber,
      _ret.employee                                                                                                                             as Employee,
      _emp.Empnm                                                                                                                                as EmployeeName,
      @Semantics.amount.currencyCode: 'Currency'
      _emp.Vlimit                                                                                                                               as EmployeeLimit,
      _emp.Waers                                                                                                                                as Currency,
      _emp.Deptid                                                                                                                               as Department,
      _ret.remrk                                                                                                                                as Remark,
      _matdocitem.Supplier,
      @Semantics.quantity.unitOfMeasure: 'MaterialBaseUnit'
      _matdocitem.QuantityInBaseUnit,
      _matdocitem.MaterialBaseUnit,
      @Semantics.quantity.unitOfMeasure: 'MaterialBaseUnit'
      _matdocreturn.QuantityInBaseUnit                                                                                                          as ReturnQuantity,
      _proddesc.ProductDescription,
      _supp.SupplierName,
      //      @Semantics.quantity.unitOfMeasure: 'MaterialBaseUnit'
      cast(coalesce( ( _matdocitem.QuantityInBaseUnit - _matdocreturn.QuantityInBaseUnit ), _matdocitem.QuantityInBaseUnit ) as abap.dec(13,6)) as RemainingQuantity,
      @Semantics.amount.currencyCode: 'Currency'
      cast( ( get_numeric_value( _matdocitem.QuantityInBaseUnit ) * get_numeric_value( _valuation.Price ) ) as abap.curr( 11, 2 )    )          as TotalAmount,
      @Semantics.amount.currencyCode: 'Currency'
      cast( get_numeric_value( _matdocreturn.QuantityInBaseUnit ) * get_numeric_value( _valuation.Price )  as abap.curr( 11, 2 )    )           as RetunTotalAmount,
      @Semantics.amount.currencyCode: 'Currency'
      cast( coalesce( ( get_numeric_value( _matdocitem.QuantityInBaseUnit ) -  get_numeric_value( _matdocreturn.QuantityInBaseUnit ) ) , get_numeric_value( _matdocitem.QuantityInBaseUnit ) )
      * get_numeric_value( _valuation.Price ) as abap.curr( 11, 2 )    )                                                                        as RemainingAmount

}
where
       _matdocitem.IsAutomaticallyCreated <> 'X'
  and(
       _ret.mtype                         =  '941'
    or _ret.mtype                         =  '951'
  )
