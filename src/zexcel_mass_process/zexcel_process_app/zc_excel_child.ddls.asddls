@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection View for Item'
@Metadata.ignorePropagatedAnnotations: true
@Metadata.allowExtensions: true
define view entity ZC_EXCEL_CHILD
  as projection on ZI_EXCEL_CHILD
{
      @UI.hidden : true
  key Id,
      @UI.hidden : true
  key ChildId,
      RowNo,
      Message,
      MessageCriticality,
      /* Associations */
      _Header : redirected to parent ZC_EXCEL_HEADER
}
