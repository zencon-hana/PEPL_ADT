CLASS lhc_ZI_MBLB_SUBC DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zi_mblb_subc RESULT result.

    METHODS read FOR READ
      IMPORTING keys FOR READ zi_mblb_subc RESULT result.

    METHODS lock FOR LOCK
      IMPORTING keys FOR LOCK zi_mblb_subc.

    METHODS post FOR MODIFY
      IMPORTING keys FOR ACTION zi_mblb_subc~post RESULT result.

ENDCLASS.

CLASS lhc_ZI_MBLB_SUBC IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD read.
   data(lo_read) = new zcl_mblb_subc(  ).

    call method lo_read->read
      EXPORTING
        keys     = keys
      CHANGING
        result   = result
        failed   = failed
        reported = reported.
  ENDMETHOD.

  METHOD lock.
  ENDMETHOD.

  METHOD post.
   TYPES: begin of ty_table,
              product type matnr,
              tablemethod type string,
           end of ty_table,
           tt_table type standard table of ty_table.

    data : ls_table type ty_table,
           lt_table type tt_table,
           lv_matnr type matnr.

    data(lo_post) = new zcl_mblb_subc(  ).

    call method lo_post->post
      EXPORTING
        keys     = keys
      IMPORTING
        resp_tab = data(lt_resp)
        response = data(lv_resp)
      CHANGING
        result   = result
        mapped   = mapped
        failed   = failed
        reported = reported.

    if lv_resp eq 'X'.
        APPEND VALUE #( %msg = new_message(
                                 id       = 'ZMCL_SUBC_RETN'
                                 number   = '002'
                                 severity = if_abap_behv_message=>severity-error
                               ) ) to reported-zi_mblb_subc.

    elseif lv_resp eq space and lt_resp is not initial.
        APPEND VALUE #( %msg = new_message(
                                 id       = 'ZMCL_SUBC_RETN'
                                 number   = '001'
                                 severity = if_abap_behv_message=>severity-success
                               ) ) to reported-zi_mblb_subc.

        if lt_resp-add_items is not initial.
            delete ADJACENT DUPLICATES FROM lt_resp-add_items COMPARING ALL FIELDS.

            if lt_resp-add_items is not initial.
                loop at lt_resp-add_items into data(ls_resp_add).
                    lv_matnr = ls_resp_add.

                    loop at keys into data(ls_key).
                        if ls_key-Product eq lv_matnr.
                            APPEND VALUE #( %msg = new_message(
                                                         id       = 'ZMCL_SUBC_RETN'
                                                         number   = '003'
                                                         severity = if_abap_behv_message=>severity-success
                                                         v1       = ls_key-Product
                                                         v2       = ls_key-Supplier
                                                       ) ) to reported-zi_mblb_subc.
                        endif.
                        clear : ls_key.
                    endloop.
                    clear : lv_matnr, ls_resp_add.
                endloop.
            endif.
        endif.

        if lt_resp-update_items is not initial.
            delete ADJACENT DUPLICATES FROM lt_resp-update_items COMPARING ALL FIELDS.

            if lt_resp-update_items is not initial.
                loop at lt_resp-update_items into data(ls_resp_updt).
                    lv_matnr = ls_resp_updt.

                    loop at keys into ls_key.
                        if ls_key-Product eq lv_matnr.
                            APPEND VALUE #( %msg = new_message(
                                                         id       = 'ZMCL_SUBC_RETN'
                                                         number   = '004'
                                                         severity = if_abap_behv_message=>severity-success
                                                         v1       = ls_key-Product
                                                         v2       = ls_key-Supplier
                                                       ) ) to reported-zi_mblb_subc.
                        endif.
                        clear : ls_key.
                    endloop.
                    clear : lv_matnr, ls_resp_updt.
                endloop.
            endif.
        endif.
    endif.

  ENDMETHOD.

ENDCLASS.

CLASS lsc_ZI_MBLB_SUBC DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS finalize REDEFINITION.

    METHODS check_before_save REDEFINITION.

    METHODS save REDEFINITION.

    METHODS cleanup REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_ZI_MBLB_SUBC IMPLEMENTATION.

  METHOD finalize.
  ENDMETHOD.

  METHOD check_before_save.
  ENDMETHOD.

  METHOD save.
  ENDMETHOD.

  METHOD cleanup.
  ENDMETHOD.

  METHOD cleanup_finalize.
  ENDMETHOD.

ENDCLASS.
