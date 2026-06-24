@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Create Condiion Record Mass'
@Metadata.ignorePropagatedAnnotations: true
define root view entity zz1_C_po_condition_records_H
  provider contract transactional_query
  as projection on zz1_r_po_condition_records_H
{
      @UI.facet: [ { label: 'PO Details',            id: 'Items',      purpose: #STANDARD, position: 20 , type: #LINEITEM_REFERENCE, targetElement: '_child'  } ]
      @EndUserText.label: 'Singleton'
      @UI.lineItem: [{ position: 10 , label : 'Singleton' }]
  key Singleton,
      UserID,
      /* Associations */
      _child : redirected to composition child zz1_C_po_condition_records_i
}
