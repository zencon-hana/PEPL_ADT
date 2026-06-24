CLASS zcl_tax_amount DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES:
      if_amdp_marker_hdb.
    CLASS-METHODS:
      get_tax_amount FOR SCALAR FUNCTION zz1_tax_amount .

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_TAX_AMOUNT IMPLEMENTATION.


  METHOD get_tax_amount  BY DATABASE FUNCTION
                   FOR HDB
                   LANGUAGE SQLSCRIPT
                   OPTIONS READ-ONLY .
    IF tax_per <> 0.
    then result = amount * (  tax_per  / 100 );
    ELSE result = 0;
    END if;
  ENDMETHOD.
ENDCLASS.
