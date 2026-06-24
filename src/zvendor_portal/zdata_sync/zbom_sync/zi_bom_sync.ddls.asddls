@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view for BOM sync to VP.'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_BOM_SYNC
  as select from zdt_bom_sync
  
{
  key sap_uuid                        as Uuid,
  key fgmat                           as Fgmat,
  key plant                           as Plant,
  key bomno                           as Bomno,
  key compo                           as Compo,
      fmaktx                          as Fmaktx,
      cmaktx                          as Cmaktx,
      busage                          as Busage,
      altbom                          as Altbom,
      itnode                          as Itnode,
      counter                         as Counter,
      unit                            as Unit,
      quantity                        as Quantity,
      itcat                           as Itcat,
      cunit                           as Cunit,
      cqty                            as Cqty,
      erdat                           as Erdat,
      cast( '' as abap.char(3) )      as Action,
      cast( '' as abap.char(3) )      as Xicon,
      status                          as status,
      created_by                      as CreatedBy,
      created_at                      as CreatedAt,
      //      message     as message,
      case when status = '200' then 3
           when status = '400' then 1
           when status = '500' then 1
           when status = ''    then 2
           else 2                 end as criticality,
      case when message is not initial then message
           when status = ''    then 'Ready to sync'
           else 'Ready to sync'
      end                             as mstxt

}
