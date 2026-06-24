@EndUserText.label: 'Matdoc Material Item Projection'
@AccessControl.authorizationCheck: #NOT_REQUIRED
@Metadata.allowExtensions: true
define view entity ZZ1_C_MATDOC_ITEMS
  as projection on zz1_matdoc_items
{
  key Uuid,
  key MaterialDocumentYear,
  key MaterialDocument,
  key MaterialDocumentItem,
      Material,
      ProductName,
      QuantityInBaseUnit,
      MaterialBaseUnit,
      RemQuantityinbaseunit,
      Batch,
      plant,
      
      
      /* Associations */
      _header : redirected to parent ZZ1_C_MATDOC_DETAILS
}
