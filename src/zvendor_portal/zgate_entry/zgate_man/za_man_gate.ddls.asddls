@EndUserText.label: 'Abstract Entity - Gate MAN'
@Metadata: { allowExtensions: true }
define root abstract entity ZA_MAN_GATE
{
  key ven_no     : lifnr;
      ven_inv_no : xblnr;
      ven_inv_dt : budat;
      material   : matnr;
      purc_doc_no : ebeln;
      vehicle_no : abap.char(10);
      
//      _itemabs      : composition [1..*] of ZA_MAN_GATE_ITEM;
}
