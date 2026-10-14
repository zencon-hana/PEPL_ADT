@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view for Quality Info Sync'

/*+[hideWarning] { "IDS" : [ "CARDINALITY_CHECK" ]  } */
define root view entity ZI_QLTY_SYNC
  as select from I_QualityInProcurement
    association [1..1] to I_ProductDescription as _desc   on  $projection.Material = _desc.Product
  
    association [0..1] to zdt_quality_info     as _idtqly on  $projection.Material          = _idtqly.material
                                                          and $projection.Qltyinprocmtintid = _idtqly.qltyinprocmtintid
                                                          and $projection.Supplier          = _idtqly.supplier
                                                          and _idtqly.userid = $session.user
{
  key cast( Material as matnr preserving type ) as Material,
  key QltyInProcmtIntID                           as Qltyinprocmtintid,
  key cast( Supplier as lifnr preserving type )   as Supplier,
      CreationDate                                as CreationDate,
      QltyInProcmtReleaseValidTo                  as Qltyinprocmtreleasevalidto,
      _desc.ProductDescription                    as Description,
      cast( Plant as werks_d preserving type )    as Plant,
      MaterialRevisionLevel                       as Materialrevisionlevel,
      cast( ProcurementBlock as abap.char( 2 )  ) as Procurementblock,
      _idtqly.status,
      cast ( '' as abap.char(3) )                 as xicon,
      cast ( '' as abap.char(3) )                 as action,
      case when _idtqly.status = '200' then 3
           when _idtqly.status = '400' then 1
           when _idtqly.status = '' then 0
           else 2
      end                                         as criticality,
      case when _idtqly.message is initial then 'Ready to Sync'
           when _idtqly.message is not initial then _idtqly.message
           else 'Ready to Sync'
      end                                         as message,
      /* Association */
      _idtqly,
      _desc

}
