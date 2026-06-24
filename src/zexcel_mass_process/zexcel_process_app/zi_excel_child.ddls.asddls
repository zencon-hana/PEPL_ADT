@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View For Excel Child'
@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
define view entity ZI_EXCEL_CHILD
  as select from zexcel_child
  association to parent ZI_EXCEL_HEADER as _Header on $projection.Id = _Header.Id
{
  key id       as Id,
  key child_id as ChildId,
      case when type = 'E' then '1'
           when type = 'W' then '2'
           when type = 'I' then '5'
           when type = 'S' then '3'
           else '0' end as MessageCriticality,
      row_no   as RowNo,
      message  as Message,
      _Header
}
