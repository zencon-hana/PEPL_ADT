@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Tax Code - taxes mapping Inteface'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZZ1_C_TAX_CODE
  provider contract transactional_query
  as projection on zz1_r_tax_code
{
      @UI.facet: [ { label: 'Tax Code', id: 'TaxCode',purpose: #STANDARD, position: 10 , type: #IDENTIFICATION_REFERENCE } ]
      @UI.lineItem: [{ position: 10 , label: 'Tax Code' }]
      @UI.identification: [{ position: 10 , label: 'Tax Code' }]
  key TaxCode,
      @UI.lineItem: [{ position: 20 , label: 'CGST' }]
      @UI.identification: [{ position: 20 , label: 'CGST' }]
      Cgst,
      @UI.lineItem: [{ position: 30 , label: 'SGST' }]
      @UI.identification: [{ position: 30 , label: 'SGST' }]
      Sgst,
      @UI.lineItem: [{ position: 40 , label: 'IGST' }]
      @UI.identification: [{ position: 40 , label: 'IGST' }]
      Igst
}
