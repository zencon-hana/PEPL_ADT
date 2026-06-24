@EndUserText.label: 'Abstract Entity for Prod Order Create'
@Metadata: { allowExtensions: true }
define abstract entity ZA_PORD_CRET
  //  with parameters parameter_name : parameter_type
{
  product : matnr;
  plant   : werks_d;
  ordtyp  : aufart;
  verid   : verid;
  quant   : abap.dec( 13, 2 );
  qunit   : abap.unit( 3 );

}
