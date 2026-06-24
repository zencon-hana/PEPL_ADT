@EndUserText.label: 'Abstract Entity for BOM Addition'
@Metadata: { allowExtensions: true }
define abstract entity ZA_PORD_BOM_ADD
  //  with parameters parameter_name : parameter_type
{
  product : matnr;
  matplnt : werks_d;
  strloc  : lgort_d;
  quant   : abap.dec( 13, 2 );
  qunit   : abap.unit( 3 );

}
