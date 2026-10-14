@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View - Mat - Max Stock Sync'
@Metadata.ignorePropagatedAnnotations: true
/*+[hideWarning] { "IDS" : [ "CARDINALITY_CHECK" ]  } */
define root view entity ZI_MAT_SYNC as select from I_ProductPlantSupplyPlanning
association [1..1] to ZI_MAT_STOCK as _stck on $projection.Product = _stck.Material
                                            and $projection.Plant = _stck.Plant
association [1..1] to zdt_mat_sync as _tabl on $projection.Product = _tabl.product
                                            and $projection.Plant = _tabl.plant
                                            and _tabl.userid = $session.user
association [1..1] to I_ProductDescription as _desc on $projection.Product = _desc.Product
                                                    and _desc.Language = $session.system_language
{
    key Product,
    key Plant,
    //key _tabl.sap_uuid,
    _desc.ProductDescription as Description,
    cast( _stck.TotalStock as abap.dec( 13, 3 )) as TotalStock,
    cast( MaximumStockQuantity as abap.dec( 13, 3 )) as MaximumStockQuantity,
    BaseUnit,
    _tabl.status as Status,
    cast( '' as abap.char(2)) as xicon,
    cast( '' as abap.char(1)) as action,
    case when _tabl.message is not initial then _tabl.message
         when _tabl.status = '' then 'Ready to Sync'
         else 'Ready to Sync'
    end as Message,
    case when _tabl.status = '200' then 3
         when _tabl.status != '200' then 1
         when _tabl.status = '' then 2
         else 2
    end as Criticality,
    /* Associations */
    _Product,
    _desc,
    _stck,
    _tabl
}
