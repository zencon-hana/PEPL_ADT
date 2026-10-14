CLASS zcl_pord_bom DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
  TYPES : tt_cret_enty TYPE TABLE FOR CREATE zi_pord_bom,
            tt_updt_enty TYPE TABLE FOR UPDATE zi_pord_bom,
            tt_delt_keys TYPE TABLE FOR DELETE zi_pord_bom,
            tt_read_keys TYPE TABLE FOR READ IMPORT zi_pord_bom,
            tt_read_rslt TYPE TABLE FOR READ RESULT zi_pord_bom,
            tt_cbom_keys TYPE TABLE FOR ACTION IMPORT zi_pord_bom~createbom,
            tt_dbom_keys TYPE TABLE FOR ACTION IMPORT zi_pord_bom~deletebom,
            tt_dbom_rslt TYPE TABLE FOR ACTION RESULT zi_pord_bom~deletebom.

    TYPES : tt_map_early  TYPE RESPONSE FOR MAPPED EARLY zi_pord_bom,
            tt_fail_early TYPE RESPONSE FOR FAILED EARLY zi_pord_bom,
            tt_rept_early TYPE RESPONSE FOR REPORTED EARLY zi_pord_bom.

    TYPES : ty_item TYPE zdt_pord_cr_item,
            tt_item TYPE STANDARD TABLE OF zdt_pord_cr_item.

    METHODS :   create  IMPORTING entities TYPE tt_cret_enty
                        EXPORTING ep_data  TYPE tt_item
                        CHANGING  mapped   TYPE tt_map_early
                                  failed   TYPE tt_fail_early
                                  reported TYPE tt_rept_early,

      update  IMPORTING entities TYPE tt_updt_enty
              EXPORTING ep_data  TYPE tt_item
              CHANGING  mapped   TYPE tt_map_early
                        failed   TYPE tt_fail_early
                        reported TYPE tt_rept_early,

      delete  IMPORTING keys     TYPE tt_delt_keys
              CHANGING  mapped   TYPE tt_map_early
                        failed   TYPE tt_fail_early
                        reported TYPE tt_rept_early,

      read    IMPORTING keys     TYPE tt_read_keys
              CHANGING  result   TYPE tt_read_rslt
                        failed   TYPE tt_fail_early
                        reported TYPE tt_rept_early,

      createbom   IMPORTING keys     TYPE   tt_cbom_keys
                  CHANGING  mapped   TYPE   tt_map_early
                            failed   TYPE   tt_fail_early
                            reported TYPE   tt_rept_early,

      deletebom     IMPORTING keys     TYPE tt_dbom_keys
                    CHANGING  result   TYPE tt_dbom_rslt
                              mapped   TYPE tt_map_early
                              failed   TYPE tt_fail_early
                              reported TYPE tt_rept_early.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_PORD_BOM IMPLEMENTATION.


METHOD if_oo_adt_classrun~main.
  ENDMETHOD.


  METHOD create.
    DATA : ls_item   TYPE ty_item,
           lt_item   TYPE tt_item,
           lt_mapped TYPE tt_map_early.

    DATA(getprd_uuid) = cl_uuid_factory=>create_system_uuid( ).

    IF entities IS NOT INITIAL.
*      SELECT *
*        FROM zi_pord_bom
*        INTO TABLE @DATA(lt_tabl).                      "#EC CI_NOWHERE
*
*      IF lt_tabl IS NOT INITIAL.
*        READ TABLE lt_tabl INTO DATA(ls_tabl) INDEX 1.
        LOOP AT entities INTO DATA(ls_enty).
*          ls_item = CORRESPONDING #( ls_enty ).
*          TRY.
*              ls_item-sap_uuid    = getprd_uuid->create_uuid_x16( ).
*            CATCH cx_uuid_error INTO DATA(lx_uuid) .
*              DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( lx_uuid )->if_message~get_longtext( ).
*              ##NO_HANDLER
*          ENDTRY.
*          ls_item-crflg = 'X'.
*          ls_item-matnr = ls_tabl-Matnr.
*          ls_item-maktx = ls_tabl-Maktx.
*          ls_item-fquan = ls_tabl-Fquan.
*          ls_item-funit = ls_tabl-Funit.
*          ls_item-ortyp = ls_tabl-Ortyp.
*          ls_item-prver = ls_tabl-Prver.
*          ls_item-ernam = cl_abap_context_info=>get_user_technical_name( ).

          ls_item = CORRESPONDING #( ls_enty ).

          APPEND : ls_item TO lt_item.
          CLEAR : ls_item.
        ENDLOOP.

        IF lt_item IS NOT INITIAL.
          ep_data = CORRESPONDING #( lt_item ).
          lt_mapped = VALUE #( zi_pord_bom = CORRESPONDING #( lt_item ) ).
          mapped = CORRESPONDING #( lt_mapped ).
        ENDIF.
*      ENDIF.
    ENDIF.

    FREE : lt_item. "lt_tabl, ls_tabl.
  ENDMETHOD.


  METHOD update.
    DATA : ls_item TYPE zdt_pord_cr_item,
           lt_item TYPE STANDARD TABLE OF zdt_pord_cr_item.

    IF entities IS NOT INITIAL.
      LOOP AT entities INTO DATA(ls_enty).
        SELECT
        SINGLE *
          FROM zdt_pord_cr_item
         WHERE sap_uuid EQ @ls_enty-%key-Sap_Uuid
           AND compo EQ @ls_enty-%key-Compo
           and fg_uuid eq @ls_enty-%key-Fg_Uuid
           and matnr eq @ls_enty-%key-Matnr
          INTO @DATA(ls_tabl).

        IF ls_tabl IS NOT INITIAL.
          ls_item = CORRESPONDING #( ls_tabl ).

          ls_item-stloc = COND #( WHEN ls_enty-%control-Stloc EQ '01' THEN ls_enty-Stloc
                                  ELSE ls_tabl-stloc ).
          ls_item-upflg = 'X'.

          APPEND : ls_item TO lt_item.
          CLEAR : ls_item, ls_tabl, ls_enty.
        ENDIF.
      ENDLOOP.

      IF lt_item IS NOT INITIAL.
        ep_data = CORRESPONDING #( lt_item ).
      ENDIF.
    ENDIF.

  ENDMETHOD.


  METHOD delete.

  ENDMETHOD.


  METHOD read.
    IF keys IS NOT INITIAL.
      SELECT *
        FROM zi_pord_bom
         FOR ALL ENTRIES IN @keys
       WHERE Sap_Uuid EQ @keys-Sap_Uuid
         AND Compo    EQ @keys-Compo
         AND Fg_Uuid  eq @keys-Fg_Uuid
         and Matnr    eq @keys-Matnr
        INTO TABLE @DATA(lt_item).

      IF lt_item IS NOT INITIAL.
        result = CORRESPONDING #( lt_item ).
      ENDIF.
    ENDIF.
    FREE : lt_item.
  ENDMETHOD.


  METHOD createbom.
    DATA : lt_enty      TYPE TABLE FOR CREATE zi_pord_bom,
           ls_enty_bom  TYPE zi_pord_bom,
           lt_enty_bom  TYPE STANDARD TABLE OF zi_pord_bom,
           lt_read_keys TYPE tt_read_keys.

    IF keys IS NOT INITIAL.
      READ TABLE keys INTO DATA(ls_keys) INDEX 1.

      TRY.
          DATA(lv_sylang) = cl_abap_context_info=>get_user_language_abap_format( ).
        CATCH cx_abap_context_info_error INTO DATA(lx_lang).
            DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( lx_lang )->if_message~get_longtext( ).
      ENDTRY.

      data(lv_user) = cl_abap_context_info=>get_user_technical_name( ).

      select *
        from zi_pord_cret
       where Ernam eq @lv_user
         and Autyp eq 'SCRP'
        into table @data(lt_table). "#EC CI_NOWHERE

      SELECT
      SINGLE *
        FROM I_Product AS a
       INNER JOIN I_ProductDescription AS b
          ON b~Product EQ a~Product
         AND b~Language EQ @lv_sylang
       WHERE a~Product EQ @ls_keys-%param-product
        INTO @DATA(ls_mat).

      IF ls_keys-%param-matplnt IS NOT INITIAL.
        SELECT
        SINGLE *
          FROM I_plant "#EC CI_ALL_FIELDS_NEEDED
         WHERE Plant = @ls_keys-%param-matplnt
          INTO @DATA(ls_plnt).
      ENDIF.

      if ls_mat is not initial.
         select
         single Material,
                Plant,
                StorageLocation,
                sum( MatlWrhsStkQtyInMatlBaseUnit ) as TotalStock
           from I_MaterialStock_2
          where Material eq @ls_keys-%param-product
            and Plant eq @ls_keys-%param-matplnt
            and StorageLocation eq @ls_keys-%param-strloc
          group by Material,
                   Plant,
                   StorageLocation
           into @data(ls_unrs_stk).
      endif.

      read table lt_table into data(ls_table) index 1."#EC CI_NOORDER

      ls_enty_bom-Compo = ls_keys-%param-product.
      ls_enty_bom-Cptxt = ls_mat-b-ProductDescription.
      ls_enty_bom-Cmclq = ls_keys-%param-quant.
      ls_enty_bom-Cmclu = ls_keys-%param-qunit.
      ls_enty_bom-Stloc = ls_keys-%param-strloc.
      ls_enty_bom-Plant = ls_keys-%param-matplnt.
      ls_enty_bom-Cmpqt = ls_keys-%param-quant.
      ls_enty_bom-Cmput = ls_keys-%param-qunit.
      ls_enty_bom-Fg_Uuid = ls_table-Sap_Uuid.
      ls_enty_bom-Matnr = ls_table-Matnr.
      ls_enty_bom-Maktx = ls_table-Maktx.
      ls_enty_bom-Prver = ls_table-Prver.
      ls_enty_bom-Fquan = ls_table-Menge.
      ls_enty_bom-Funit = ls_table-meins.
      ls_enty_bom-Ernam = ls_table-Ernam.
      ls_enty_bom-Ortyp = ls_table-Autyp.
      ls_enty_bom-Unrst = ls_unrs_stk-totalstock.
      ls_enty_bom-Stuom = ls_keys-%param-qunit.
      ls_enty_bom-Crflg = 'X'.

      DATA(getprd_uuid) = cl_uuid_factory=>create_system_uuid( ).

      TRY.
          ls_enty_bom-Sap_Uuid = getprd_uuid->create_uuid_x16( ).
        CATCH cx_uuid_error INTO DATA(lx_uuid) .
          exception_message = cl_message_helper=>get_latest_t100_exception( lx_uuid )->if_message~get_longtext( ).
          ##NO_HANDLER
      ENDTRY.


      APPEND : ls_enty_bom TO lt_enty_bom.
      CLEAR : ls_enty_bom.

      IF lt_enty_bom IS NOT INITIAL.
        lt_enty = CORRESPONDING #( lt_enty_bom ).
      ENDIF.

      MODIFY ENTITIES OF zi_pord_bom
      ENTITY zi_pord_bom
      CREATE FIELDS ( Sap_Uuid Compo Cptxt Cmpqt Cmput Cmclq
                      Cmclu Unrst Stuom Fg_Uuid Matnr Maktx Plant Stloc Prver
                      Fquan Funit  Crflg Upflg Dlflg Ernam Ortyp   )
      AUTO FILL CID WITH VALUE #( FOR ls_enty_b IN lt_enty_bom (  Sap_Uuid = ls_enty_b-Sap_Uuid
                                                                  Compo = ls_enty_b-Compo
                                                                  Cptxt = ls_enty_b-Cptxt
                                                                  Cmpqt = ls_enty_b-Cmpqt
                                                                  Cmput = ls_enty_b-Cmput
                                                                  Cmclq = ls_enty_b-Cmclq
                                                                  Cmclu = ls_enty_b-Cmclu
                                                                  Unrst = ls_enty_b-Unrst
                                                                  Stuom = ls_enty_b-Stuom
                                                                  Fg_Uuid = ls_enty_b-Fg_Uuid
                                                                  Matnr = ls_enty_b-Matnr
                                                                  Maktx = ls_enty_b-Maktx
                                                                  Plant = ls_enty_b-Plant
                                                                  Stloc = ls_enty_b-Stloc
                                                                  Prver = ls_enty_b-Prver
                                                                  Fquan = ls_enty_b-Fquan
                                                                  Funit = ls_enty_b-Funit
                                                                  Crflg = ls_enty_b-Crflg
                                                                  Upflg = ls_enty_b-Upflg
                                                                  Dlflg = ls_enty_b-Dlflg
                                                                  Ernam = ls_enty_b-Ernam
                                                                  Ortyp = ls_enty_b-Ortyp

                                                                  %control-Sap_Uuid = if_abap_behv=>mk-on
                                                                  %control-Fg_Uuid = if_abap_behv=>mk-on
                                                                  %control-Matnr = if_abap_behv=>mk-on
                                                                  %control-Maktx = if_abap_behv=>mk-on
                                                                  %control-Plant = if_abap_behv=>mk-on
                                                                  %control-Stloc = if_abap_behv=>mk-on
                                                                  %control-Prver = if_abap_behv=>mk-on
                                                                  %control-Fquan = if_abap_behv=>mk-on
                                                                  %control-Funit = if_abap_behv=>mk-on
                                                                  %control-Compo = if_abap_behv=>mk-on
                                                                  %control-Cptxt = if_abap_behv=>mk-on
                                                                  %control-Cmpqt = if_abap_behv=>mk-on
                                                                  %control-Cmput = if_abap_behv=>mk-on
                                                                  %control-Cmclq = if_abap_behv=>mk-on
                                                                  %control-Cmclu = if_abap_behv=>mk-on
                                                                  %control-Unrst = if_abap_behv=>mk-on
                                                                  %control-Stuom = if_abap_behv=>mk-on
                                                                  %control-Crflg = if_abap_behv=>mk-on
                                                                  %control-Upflg = if_abap_behv=>mk-off
                                                                  %control-Dlflg = if_abap_behv=>mk-off
                                                                  %control-Ernam = if_abap_behv=>mk-on
                                                                  %control-Ortyp = if_abap_behv=>mk-on )  )
      MAPPED DATA(lt_mapped)
      FAILED DATA(lt_failed)
      REPORTED DATA(lt_reported).


    ENDIF.
    clear : ls_plnt, ls_mat.
    free : lt_enty_bom, lt_table, lt_enty, lv_sylang.
  ENDMETHOD.


  METHOD deletebom.
    types : tt_keys_del type table for delete zi_pord_bom.

    data : lt_keys type tt_keys_del.



    if keys is not initial.
        lt_keys = VALUE #( for ls_keys in keys ( %tky-Sap_Uuid = ls_keys-Sap_Uuid
                                                 %tky-Compo = ls_keys-Compo ) ).

        MODIFY ENTITIES OF ZI_PORD_BOM
        ENTITY zi_pord_bom
        DELETE FROM lt_keys
        MAPPED data(lt_del_mapped)
        FAILED data(lt_del_failed)
        REPORTED data(lt_del_reported).

        READ ENTITIES OF ZI_PORD_BOM
        ENTITY zi_pord_bom
        ALL FIELDS WITH CORRESPONDING #( keys )
        RESULT data(lt_read_result).

        result = VALUE #( for ls_read_result in lt_read_result ( %key = ls_read_result-%key
                                                                 %param = CORRESPONDING #( ls_read_result ) ) ).

    endif.

  ENDMETHOD.
ENDCLASS.
