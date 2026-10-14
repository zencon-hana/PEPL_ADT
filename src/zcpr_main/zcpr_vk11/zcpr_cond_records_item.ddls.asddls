@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view for Condition Record data'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZCPR_COND_RECORDS_ITEM
  as select from zcpr_item_db_01
{
  key  amdid                                                                                     as AmendmentID,
  key  amdno                                                                                     as amendmentNo,
       cast(' ' as abap.char( 10 ) )                                                             as CRecord,
       lifnr                                                                                     as vendorNo,
       bstnk                                                                                     as PODocument,
       posex                                                                                     as POItem,
       kdmat                                                                                     as BALPartNo,
       txz01                                                                                     as PartDescription,
       knumh                                                                                     as OldCondition,
       cast( '' as abap.dats )                                                                   as CreatedDate,
       kschl                                                                                     as ConditionType,
       oldfr                                                                                     as ExFrom,
       cast( '' as abap.dats )                                                                   as OldUpto,
       @Semantics.amount.currencyCode : 'Curr'
       oldpr                                                                                     as ExstRate,
       @Semantics.amount.currencyCode : 'Curr'
       newpr                                                                                     as NewRate,
       @Semantics.amount.currencyCode : 'Curr'
       cast( ( get_numeric_value( newpr ) - get_numeric_value( oldpr ) ) as abap.curr( 13, 2 ) ) as rateDiff,
       waers                                                                                     as Curr,
       newfr                                                                                     as NewFrom,
       sdate                                                                                     as SupUpto,
       newto                                                                                     as NewUpto,
       vkorg                                                                                     as SalesOrg,
       vtweg                                                                                     as DChaln,
       spart                                                                                     as Division,
       auart                                                                                     as SalesDocType,
       matnr                                                                                     as Material,
       ablad                                                                                     as UnloadLocn,
       kunnr                                                                                     as Customer,
       kpein                                                                                     as Per,
       kmein                                                                                     as PerUnit,
       nknumh                                                                                    as NewCondRec,
       case when nknumh is initial then '2'
       when ( vkorg is initial 
              or vtweg is initial or spart is initial
              or auart is initial or matnr is initial
              ) then '1' else '3' end                                                            as condreccriticlty,
       cast(' ' as abap.char( 1 ) )                                                              as Status
//knumh is initial or
}

