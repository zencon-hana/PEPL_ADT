@EndUserText.label: 'Abstract Entity - VP - Gate CNL'
@Metadata: { allowExtensions: true }
define abstract entity ZA_GATE_RCOD
{
    reason_code : abap.numc( 4 );
    reason      : abap.char(30);   
}
