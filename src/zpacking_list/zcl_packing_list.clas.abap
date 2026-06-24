CLASS zcl_packing_list DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    TYPES : tt_read_keys    TYPE TABLE FOR READ IMPORT zi_packing_list_head,
            tt_read_rslt    TYPE TABLE FOR READ RESULT zi_packing_list_head,

            tt_sve_rslt     TYPE TABLE FOR ACTION RESULT zi_packing_list_head~sve,

            tt_sve_keys     TYPE TABLE FOR ACTION IMPORT zi_packing_list_head~sve.

    TYPES : tt_fail_early TYPE RESPONSE FOR FAILED EARLY zi_packing_list_head,
            tt_rept_early TYPE RESPONSE FOR REPORTED EARLY zi_packing_list_head,
            tt_mapp_early TYPE RESPONSE FOR MAPPED EARLY zi_packing_list_head.






    METHODS: read   IMPORTING keys     TYPE tt_read_keys
                    CHANGING  result   TYPE tt_read_rslt
                              failed   TYPE tt_fail_early
                              reported TYPE tt_rept_early,

*      print_doc IMPORTING keys     TYPE tt_print_keys
*                CHANGING  result   TYPE tt_print_rslt
*                          mapped   TYPE tt_mapp_early
*                          failed   TYPE tt_fail_early
*                          reported TYPE tt_rept_early,
*
*      priview1 IMPORTING keys     TYPE tt_priview_keys
*               CHANGING  result   TYPE tt_priview_rslt
*                         mapped   TYPE tt_mapp_early
*                         failed   TYPE tt_fail_early
*                         reported TYPE tt_rept_early   ,

      sve IMPORTING keys     TYPE tt_sve_keys
          CHANGING  result   TYPE tt_sve_rslt
                    mapped   TYPE tt_mapp_early
                    failed   TYPE tt_fail_early
                    reported TYPE tt_rept_early   .
    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_PACKING_LIST IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
  ENDMETHOD.


  METHOD read.
    IF keys IS NOT INITIAL.
      SELECT *
         FROM zi_packing_list_head
          FOR ALL ENTRIES IN @keys
        WHERE deliverydocument EQ @keys-deliverydocument
        INTO TABLE @DATA(lt_read).

      IF lt_read IS NOT INITIAL.
        result = CORRESPONDING #( lt_read ).
      ENDIF.
    ENDIF.
    FREE: lt_read.
  ENDMETHOD.


  METHOD sve.

  ENDMETHOD.
ENDCLASS.
