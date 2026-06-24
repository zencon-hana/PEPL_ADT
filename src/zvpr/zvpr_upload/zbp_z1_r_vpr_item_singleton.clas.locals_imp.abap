    CLASS lhc_zz1_r_vpr_item_sig DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.

    METHODS check_records FOR VALIDATE ON SAVE
      IMPORTING keys FOR zz1_r_vpr_item_sig~check_records.

ENDCLASS.

CLASS lhc_zz1_r_vpr_item_sig IMPLEMENTATION.

  METHOD check_records.

    READ ENTITIES OF zz1_r_vpr_item_singleton IN LOCAL MODE
    ENTITY zz1_r_vpr_item_sig
    ALL FIELDS WITH CORRESPONDING #( keys )
    RESULT DATA(lt_item).

** Delete all the records where PrID is already generated
    DELETE lt_item WHERE zprid IS NOT INITIAL.

** Do not Check if records as PrID Already generated.
    CHECK lt_item IS NOT INITIAL.

** Read the corresponding data from the Download FIORI Screen ( Step 1 )
    SELECT    _upload~*,
              CASE WHEN _table~zprid IS NOT INITIAL
                                 THEN 'Already Exits Same Combination'

*                            WHEN _download~ebeln IS  NULL
*                                 THEN 'Record Does Not Matches From Downloaded File'

*                            WHEN _upload~Oldcd IS initial
*                                 THEN 'Old condition record missing'

                            WHEN _upload~newfr < _download~conditionvaliditystartdate
                                 THEN 'New From date can not be Less than Old From date'

                            END AS error_message
      FROM @lt_item AS _upload
      LEFT OUTER JOIN zz1_c_purchaseordervpr AS _download
      ON  _download~ebeln = _upload~ebeln
      AND _download~ebelp = _upload~ebelp
      LEFT OUTER JOIN zz1_c_vpr_item AS _table
      ON  _table~ebeln = _upload~ebeln
      AND _table~ebelp = _upload~ebelp
      AND _table~kschl = _upload~kschl
      AND _table~newfr = _upload~newfr
      INTO TABLE @DATA(lt_validated).

    LOOP AT lt_validated INTO DATA(ls_validated).
**
      IF ls_validated-error_message IS NOT INITIAL.
** Report all the error message
        reported-zz1_r_vpr_item_sig = VALUE #( ( %tky = keys[ 1 ]-%tky
                                       %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
                                                                     text     = ls_validated-error_message )  ) ).
** Fail the transaction

        failed-zz1_r_vpr_item_sig = VALUE #( ( %tky = keys[ 1 ]-%tky ) ).
      ELSE.
        APPEND CORRESPONDING #( ls_validated-_upload ) TO zbp_z1_r_vpr_item_singleton=>it_item.
      ENDIF.
    ENDLOOP.


  ENDMETHOD.

ENDCLASS.

CLASS lhc_zz1_r_vpr_item_singleton DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zz1_r_vpr_item_singleton RESULT result.

ENDCLASS.

CLASS lhc_zz1_r_vpr_item_singleton IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

ENDCLASS.

CLASS lsc_zz1_r_vpr_item_singleton DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS adjust_numbers REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

    METHODS save_modified REDEFINITION.

ENDCLASS.

CLASS lsc_zz1_r_vpr_item_singleton IMPLEMENTATION.

  METHOD adjust_numbers.
** Data Declaration
    TYPES: BEGIN OF ty_prid,
             lifnr TYPE lifnr,
             plant TYPE werks_d,
             prid  TYPE zprno,
           END OF ty_prid.

    DATA: lt_zprid TYPE STANDARD TABLE OF ty_prid WITH  KEY lifnr plant.

    LOOP AT mapped-zz1_r_vpr_item_sig REFERENCE INTO DATA(lr_vpr_item) WHERE zprid IS INITIAL.

** Get the Next Number Range
      TRY.
          DATA(ls_item)   = zbp_z1_r_vpr_item_singleton=>it_item[ singleton = lr_vpr_item->%tmp-singleton
                                                                  ebeln     = lr_vpr_item->%tmp-ebeln
                                                                  ebelp     = lr_vpr_item->%tmp-ebelp
                                                                  kschl     = lr_vpr_item->%tmp-kschl
                                                                  newfr     = lr_vpr_item->%tmp-newfr ].

** Check if new number needs to generated or not.
          IF NOT line_exists( lt_zprid[ lifnr = ls_item-lifnr plant = ls_item-plant ] ).

** Generate the Next Number
            cl_numberrange_runtime=>number_get( EXPORTING nr_range_nr   = '01'
                                                          object        = 'ZPRID'
                                                IMPORTING number        = DATA(lv_prid) ).

** Append the Entry for New LIFNR and PLANT Combination with the ZPRID.
            APPEND VALUE #( lifnr = ls_item-lifnr
                            plant = ls_item-plant
                            prid  = |{ lv_prid ALPHA = OUT }| ) TO lt_zprid.
          ELSE.

            lv_prid  = lt_zprid[ lifnr = ls_item-lifnr plant = ls_item-plant ]-prid.

          ENDIF.

** Assign the Number retrieved from the object ZPRID to the VRP->ZPRID
          lr_vpr_item->zprid = |{ lv_prid ALPHA = OUT }|.

** Mapping From the Screen Value
          lr_vpr_item->singleton = lr_vpr_item->%tmp-singleton.
          lr_vpr_item->ebeln = lr_vpr_item->%tmp-ebeln.
          lr_vpr_item->ebelp = lr_vpr_item->%tmp-ebelp.
          lr_vpr_item->kschl = lr_vpr_item->%tmp-kschl.
          lr_vpr_item->newfr = lr_vpr_item->%tmp-newfr.


        CATCH cx_number_ranges INTO DATA(lx_number_ranges).
        DATA(lv_msg) = lx_number_ranges->get_text( ).

*    MESSAGE lv_msg TYPE 'E'.
        CATCH cx_sy_itab_line_not_found.
** Error Message from Exception is mapped to the reported structure Transaction Behavior
          reported-zz1_r_vpr_item_sig = VALUE #( (  %key = lr_vpr_item->%key %msg = lx_number_ranges )  ).

      ENDTRY.
    ENDLOOP.

  ENDMETHOD.

  METHOD cleanup_finalize.
  ENDMETHOD.

  METHOD save_modified.

  ENDMETHOD.

ENDCLASS.
