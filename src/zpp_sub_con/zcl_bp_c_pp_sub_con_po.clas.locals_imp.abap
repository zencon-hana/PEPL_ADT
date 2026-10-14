CLASS lhc_zc_pp_sub_con_po DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zc_pp_sub_con_po RESULT result.

ENDCLASS.

CLASS lhc_zc_pp_sub_con_po IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

ENDCLASS.

CLASS lhc_zi_pp_sub_con_mat_comp DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zi_pp_sub_con_mat_comp RESULT result.

    METHODS createdocs FOR MODIFY
      IMPORTING keys FOR ACTION zi_pp_sub_con_mat_comp~createdocs RESULT result.

    METHODS precheck_createdocs FOR PRECHECK
      IMPORTING keys FOR ACTION zi_pp_sub_con_mat_comp~createdocs.
    METHODS getdefaultsformaterialcomp FOR READ
      IMPORTING keys FOR FUNCTION zi_pp_sub_con_mat_comp~getdefaultsformaterialcomp RESULT result.

ENDCLASS.

CLASS lhc_zi_pp_sub_con_mat_comp IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD createdocs.
    READ ENTITIES OF zc_pp_sub_con_po IN LOCAL MODE
        ENTITY zc_pp_sub_con_po
        ALL FIELDS WITH CORRESPONDING #( keys )
        RESULT DATA(lt_sub_con_po)
        FAILED DATA(lt_failed_po)
        REPORTED DATA(lt_reported_po).

    READ ENTITIES OF zc_pp_sub_con_po IN LOCAL MODE
        ENTITY zi_pp_sub_con_mat_comp
        ALL FIELDS WITH CORRESPONDING #( keys )
        RESULT DATA(lt_material_comp)
        FAILED DATA(lt_failed_comp)
        REPORTED DATA(lt_reported_comp).

    IF lt_sub_con_po IS INITIAL OR lt_material_comp IS INITIAL.
      LOOP AT keys ASSIGNING FIELD-SYMBOL(<ls_key>).
        APPEND VALUE #( %tky = <ls_key>-%tky
                                        %msg = new_message(
                                        id       = 'ZPP_SUB_CON_PO_MSG'
                                        number   = '000'
                                        severity = if_abap_behv_message=>severity-error ) ) TO reported-zi_pp_sub_con_mat_comp.
      ENDLOOP.
    ENDIF.
    DATA:
      l_in_tab TYPE cl_abap_parallel=>t_in_inst_tab,
      l_inst   TYPE REF TO zcl_pp_sub_con_utility.

    IF keys[] IS NOT INITIAL.
      DATA(ls_parameters) = keys[ 1 ]-%param.
    ENDIF.
    APPEND NEW zcl_pp_sub_con_utility( it_sub_con_po = lt_sub_con_po
                                       it_material_comp = lt_material_comp
                                       is_keys = keys
                                       is_parameters = ls_parameters ) TO l_in_tab.
    DATA(l_ref) = NEW cl_abap_parallel( ).
    l_ref->run_inst( EXPORTING p_in_tab = l_in_tab IMPORTING p_out_tab = DATA(l_out_tab) ).

    LOOP AT l_out_tab ASSIGNING FIELD-SYMBOL(<l_out>) WHERE inst IS NOT INITIAL.
      l_inst ?= <l_out>-inst.
      reported = l_inst->mt_pp_sub_con_po_reported.
    ENDLOOP.
    IF reported IS INITIAL.
      LOOP AT keys ASSIGNING <ls_key>.
        APPEND VALUE #( %tky = <ls_key>-%tky
                                        %msg = new_message(
                                        id       = 'ZPP_SUB_CON_PO_MSG'
                                        number   = '001'
                                        severity = if_abap_behv_message=>severity-success ) ) TO reported-zi_pp_sub_con_mat_comp.
      ENDLOOP.
    ENDIF.

  ENDMETHOD.

  METHOD precheck_createdocs.
    IF keys IS NOT INITIAL.

      SELECT *
      FROM zi_pp_sub_con_mat_comp             "#EC CI_ALL_FIELDS_NEEDED
      FOR ALL ENTRIES IN @keys
      WHERE billofmaterialcomponent = @keys-billofmaterialcomponent
        AND plant                   = @keys-plant
        AND purchaseorder           = @keys-purchaseorder
        AND storagelocation         = @keys-storagelocation
        INTO TABLE @DATA(lt_comp).

      LOOP AT lt_comp INTO DATA(wa_comp).
        IF wa_comp-postquantity GT wa_comp-diff.
          APPEND VALUE #( %cid = keys[ 1 ]-%cid_ref ) TO failed-zc_pp_sub_con_po.


          APPEND VALUE #(   %cid = keys[ 1 ]-%cid_ref
                            %msg = new_message(   id       = 'ZPP_SUB_CON_PO_MSG'
                                                  number   = '002'
                                                  severity = if_abap_behv_message=>severity-error
                                                   )
                ) TO reported-zc_pp_sub_con_po.
        ENDIF.
        CLEAR : wa_comp.
      ENDLOOP.
    ENDIF.
  ENDMETHOD.

  METHOD getdefaultsformaterialcomp.
  ENDMETHOD.

ENDCLASS.

CLASS lsc_zc_pp_sub_con_po DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS save_modified REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_zc_pp_sub_con_po IMPLEMENTATION.

  METHOD save_modified.
    DATA lt_zsubcon_mat_comp TYPE STANDARD TABLE OF zsubcon_mat_comp.

    CHECK update-zi_pp_sub_con_mat_comp IS NOT INITIAL.
    SELECT *
     FROM zi_pp_sub_con_mat_comp              "#EC CI_ALL_FIELDS_NEEDED
     FOR ALL ENTRIES IN @update-zi_pp_sub_con_mat_comp
     WHERE purchaseorder = @update-zi_pp_sub_con_mat_comp-%key-purchaseorder
*       AND PurchaseOrderItem = @update-zi_pp_sub_con_mat_comp-%key-PurchaseOrderItem
*       AND Material = @update-zi_pp_sub_con_mat_comp-%key-Material
       AND billofmaterialcomponent = @update-zi_pp_sub_con_mat_comp-%key-billofmaterialcomponent
       INTO TABLE @DATA(lt_mat_comp).

*    SORT update-zi_pp_sub_con_mat_comp DESCENDING BY PostQuantity.

    LOOP AT update-zi_pp_sub_con_mat_comp ASSIGNING FIELD-SYMBOL(<ls_update_sub_con_po>).
      ASSIGN lt_mat_comp[ purchaseorder           = <ls_update_sub_con_po>-%key-purchaseorder
*                          PurchaseOrderItem       = <ls_update_sub_con_po>-%key-PurchaseOrderItem
*                          Material                = <ls_update_sub_con_po>-%key-Material
                          billofmaterialcomponent = <ls_update_sub_con_po>-%key-billofmaterialcomponent ] TO FIELD-SYMBOL(<ls_mat_comp>).
      IF sy-subrc = 0.
        APPEND VALUE #( purchaseorder           = <ls_update_sub_con_po>-purchaseorder
*                        purchaseorderitem       = <ls_update_sub_con_po>-purchaseorderitem
*                        material                = <ls_update_sub_con_po>-material
                        billofmaterialcomponent = <ls_update_sub_con_po>-billofmaterialcomponent
                        post_quantity           = COND #( WHEN <ls_update_sub_con_po>-%control-postquantity = '01'
                                                   THEN <ls_update_sub_con_po>-postquantity ELSE <ls_mat_comp>-postquantity  )
                        matdocitemtext           = COND #( WHEN <ls_update_sub_con_po>-%control-matdocitemtext = '01'
                                                   THEN <ls_update_sub_con_po>-matdocitemtext ELSE <ls_mat_comp>-matdocitemtext )
*                        Charg                   = COND #( WHEN <ls_update_sub_con_po>-%control-Charg = '01'
*                                                   THEN <ls_update_sub_con_po>-Charg ELSE <ls_mat_comp>-Charg  )
                        quantityunit            = <ls_mat_comp>-purchaseorderquantityunit ) TO lt_zsubcon_mat_comp.
      ENDIF.
    ENDLOOP.

*    SORT lt_zsubcon_mat_comp DESCENDING BY post_quantity.

    IF lt_zsubcon_mat_comp IS NOT INITIAL.
*      SORT lt_zsubcon_mat_comp DESCENDING BY post_quantity.
      MODIFY zsubcon_mat_comp FROM TABLE @lt_zsubcon_mat_comp.
    ENDIF.
  ENDMETHOD.

  METHOD cleanup_finalize.
  ENDMETHOD.

ENDCLASS.
