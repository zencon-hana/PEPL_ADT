@EndUserText.label: 'Abstract entity for sub con po app'
define root abstract entity zrk_a_sub_con_po
{
  @EndUserText.label   : 'Vehicle Number'
  vehicle_no       : abap.char( 20 );
  @EndUserText.label   : 'Transport Name'
  transporter_name : abap.char(30);
  @EndUserText.label   : 'LR Number'
  lr_number        : abap.char(30);
  @EndUserText.label   : 'Remark'
  remark           : abap.char(30);

}
