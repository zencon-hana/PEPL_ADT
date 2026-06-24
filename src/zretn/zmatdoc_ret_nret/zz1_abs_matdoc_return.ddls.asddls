@EndUserText.label: 'Parameter for return'
define abstract entity zz1_abs_matdoc_return
{
  DocumentDate : bldat;
  @EndUserText.label: 'Challan Number'
  ChallanNum   : abap.char( 25 );
  vehno        : zvehno;
  @UI.multiLineText: true
  remrk        : zremrk;

}
