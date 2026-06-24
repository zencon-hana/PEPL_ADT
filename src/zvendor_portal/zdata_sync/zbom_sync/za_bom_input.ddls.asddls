@EndUserText.label: 'Abstract Entity - VP - BOM Sync'
@Metadata.allowExtensions: true
define abstract entity ZA_BOM_INPUT

{
    fgmaterial : matnr;
    fgplant    : werks_d;
    chbox      : abap_boolean;  
}
