CLASS zcl_qplan_test DEFINITION
PUBLIC FINAL CREATE PUBLIC.

PUBLIC SECTION.

INTERFACES if_oo_adt_classrun.

ENDCLASS.



CLASS ZCL_QPLAN_TEST IMPLEMENTATION.


METHOD if_oo_adt_classrun~main.

DATA lt_data TYPE zcl_qplan_upload=>tt_quality.

DATA lv_xstr TYPE xstring.

"Excel file content yenar ithun
lt_data = NEW zcl_qplan_upload( )->upload_excel(
iv_xstring = lv_xstr ).

out->write( lt_data ).

ENDMETHOD.
ENDCLASS.
