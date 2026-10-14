define abstract entity zabstract_remark
{
 @UI.hidden: true
  accodocument : abap.char( 10);
  @UI.hidden: true
  fiscyear         : abap.char( 4);
  @UI.hidden: true
  compcode        : abap.char( 4);
  @UI.multiLineText  : true
  remark             : abap.string(2000);
}
