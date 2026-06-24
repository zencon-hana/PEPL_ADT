CLASS zcl_zsubcon_mat_comp_cleanup DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_ZSUBCON_MAT_COMP_CLEANUP IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    DELETE FROM zsubcon_mat_comp.                       "#EC CI_NOWHERE
    out->write( 'done' ).
  ENDMETHOD.
ENDCLASS.
