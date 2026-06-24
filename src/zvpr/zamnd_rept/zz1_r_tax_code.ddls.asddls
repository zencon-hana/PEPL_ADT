@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Tax Code - taxes mapping Inteface'
@Metadata.ignorePropagatedAnnotations: true
define root view entity zz1_r_tax_code
  as select from zz1_tax_code1
{
  key tax_code as TaxCode,
      cgst     as Cgst,
      sgst     as Sgst,
      igst     as Igst

}
