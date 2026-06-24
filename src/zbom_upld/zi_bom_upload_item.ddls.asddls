@AbapCatalog.viewEnhancementCategory: [#NONE]

@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'BOM Upload Item - Interface View'

define root view entity ZI_BOM_UPLOAD_ITEM
  as select from zbom_upload_item
{
  key upload_uuid          as UploadUUID,
  key item_seq             as ItemSeq,

      -- Header fields
      material             as Material,
      plant                as Plant,
      bom_usage            as BomUsage,
      alt_bom              as AltBom,

      @Semantics.quantity.unitOfMeasure: 'BaseUom'
      base_qty             as BaseQty,

      -- @Semantics.unitOfMeasure: true
      base_uom             as BaseUom,

      valid_from           as ValidFrom,
      valid_to             as ValidTo,

      -- Item fields
      item_no              as ItemNo,
      item_category        as ItemCategory,
      component            as Component,

      @Semantics.quantity.unitOfMeasure: 'CompUom'
      comp_qty             as CompQty,

     -- @Semantics.unitOfMeasure: true
      comp_uom             as CompUom,
      sort_string          as SortString,
      item_text            as ItemText,

      -- Status / Log
      upload_status        as UploadStatus,
      msg_text             as MsgText,
      
       cast( case upload_status
              when 'S' then 3
              when 'E' then 1
              else          2
            end as abap.int1 ) as StatusCriticality,
      

      -- Admin
      created_by           as CreatedBy,
      created_at           as CreatedAt,
      last_changed_by      as LastChangedBy,
      last_changed_at      as LastChangedAt,
      local_last_changed_at as LocalLastChangedAt
}
