@EndUserText.label: 'Abstract Entity - Gate MAN Item'
@Metadata: { allowExtensions: true }
define abstract entity ZA_MAN_GATE_ITEM
{
  key purc_doc_no : ebeln;
  key purc_doc_it : ebelp;
      ven_no      : lifnr;
//      _parentabs     : association to parent ZA_MAN_GATE on $projection.ven_no = _parentabs.ven_no;
}
