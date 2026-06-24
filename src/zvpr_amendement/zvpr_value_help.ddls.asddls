@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Value Help For VPR'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZVPR_VALUE_HELP
  as select from    zvpr_item_new             as _ITEM
  
{
  key _ITEM.zprid                     as zprid,
   _ITEM.ebeln                     as ebeln,
   
   _ITEM.ebelp                     as ebelp,
   @UI.hidden: true
   _ITEM.lifnr,
   @UI.hidden: true
   _ITEM.kschl,
   @UI.hidden: true
   _ITEM.newfr,
  
      @UI.hidden: true
      _ITEM.del_flg
}
where
      _ITEM.del_flg != 'X'
 
