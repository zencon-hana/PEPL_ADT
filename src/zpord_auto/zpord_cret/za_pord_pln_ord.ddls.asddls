@EndUserText.label: 'Abstract Entity - Plan Order'
@Metadata: {    allowExtensions: true   }
define root abstract entity ZA_PORD_PLN_ORD
  //  with parameters parameter_name : parameter_type
{
  product   : matnr;
  plant     : werks_d;
  createdon : budat;
  plnord    : abap.char(10);
}
