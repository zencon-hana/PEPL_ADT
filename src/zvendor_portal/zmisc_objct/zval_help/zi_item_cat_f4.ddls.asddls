@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view - Item Category F4 '
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_ITEM_CAT_F4
  as select distinct from I_PurchaseOrderItemAPI01
{
  key PurchaseOrderItemCategory as ItemCat,
      case PurchaseOrderItemCategory
      when '0' then 'Standard'
      when '3' then 'Sub-Contracting'
      when '7' then 'Stock Transfer'
      else ' '
      end                       as ItemCatDesc
}
union select distinct from I_SchedgAgrmtItmApi01
{
  key YY1_PSTYP2_PDI as ItemCat,
      case YY1_PSTYP2_PDI
      when '0' then 'Standard'
      when '3' then 'Sub-Contracting'
      when '7' then 'Stock Transfer'
      else ' '
      end            as ItemCatDesc
}
