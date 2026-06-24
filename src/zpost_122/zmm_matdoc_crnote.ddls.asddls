@EndUserText.label: 'Abstract Entity to post Credit Note'
define root abstract entity ZMM_MATDOC_CRNOTE

{

  @EndUserText.label: 'Quantity'
  menge : abap.dec( 13, 3 );
  @EndUserText.label: 'Remark'
  bktxt : bktxt;
}
