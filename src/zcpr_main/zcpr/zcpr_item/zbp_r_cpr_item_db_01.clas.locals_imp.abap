CLASS lsc_zr_cpr_item_db_01 DEFINITION INHERITING FROM cl_abap_behavior_saver.

  PROTECTED SECTION.

    METHODS adjust_numbers REDEFINITION.

ENDCLASS.

CLASS lsc_zr_cpr_item_db_01 IMPLEMENTATION.

  METHOD adjust_numbers.
** Generate the PR-ID
    LOOP AT mapped-zr_cpr_item_db_01 REFERENCE INTO DATA(lr_cpr_item) WHERE  AMDID IS INITIAL.

** Get the Next Number Range
      TRY.

          cl_numberrange_runtime=>number_get( EXPORTING nr_range_nr   = '01'
                                                        object        = 'ZCUST_AMND'
                                              IMPORTING number        = DATA(lv_amdid) ).

** Assign the Number retrieved from the object ZPRID to the VRP->ZPRID
          lr_cpr_item->amdid = |{ lv_amdid ALPHA = OUT }|.

** Mapping From the Screen Value

          lr_cpr_item->amdno = lr_cpr_item->%tmp-amdno.

        CATCH cx_number_ranges INTO DATA(lx_number_ranges).
** Error Message from Exception is mapped to the reported structure Transaction Behavior
          reported-zr_cpr_item_db_01 = VALUE #( (  %key = lr_cpr_item->%key %msg = lx_number_ranges )  ).

      ENDTRY.
    ENDLOOP.

  ENDMETHOD.

ENDCLASS.

CLASS LHC_ZR_CPR_ITEM_DB_01 DEFINITION INHERITING FROM CL_ABAP_BEHAVIOR_HANDLER.
  PRIVATE SECTION.
    METHODS:
      GET_GLOBAL_AUTHORIZATIONS FOR GLOBAL AUTHORIZATION
        IMPORTING
           REQUEST requested_authorizations FOR ZR_CPR_ITEM_DB_01
        RESULT result.
ENDCLASS.

CLASS LHC_ZR_CPR_ITEM_DB_01 IMPLEMENTATION.
  METHOD GET_GLOBAL_AUTHORIZATIONS.
  ENDMETHOD.
ENDCLASS.
