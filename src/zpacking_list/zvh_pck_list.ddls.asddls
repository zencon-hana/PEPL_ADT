@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Value Help for Pack List'
@Metadata.ignorePropagatedAnnotations: true
define view entity zvh_pck_list as select distinct from zpacking_list


{ 
   @EndUserText.label: 'Packing List No'
    key packinglistno
}
