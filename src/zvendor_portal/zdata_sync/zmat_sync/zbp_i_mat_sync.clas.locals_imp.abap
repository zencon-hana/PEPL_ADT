CLASS lhc_zi_mat_sync DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zi_mat_sync RESULT result.

    METHODS read FOR READ
      IMPORTING keys FOR READ zi_mat_sync RESULT result.

    METHODS lock FOR LOCK
      IMPORTING keys FOR LOCK zi_mat_sync.

    METHODS syncdata FOR MODIFY
      IMPORTING keys FOR ACTION zi_mat_sync~syncdata RESULT result.
    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR zi_mat_sync RESULT result.

ENDCLASS.

CLASS lhc_zi_mat_sync IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD read.
    if keys is not initial.
        select *
          from zi_mat_sync
           for all entries in @keys
         where Product eq @keys-Product
           and Plant eq @keys-Plant
          into table @data(lt_enty).

        if lt_enty is not initial.
            result = CORRESPONDING #( lt_enty ).
        endif.
    endif.
  ENDMETHOD.

  METHOD lock.
  ENDMETHOD.

  METHOD syncdata.
    if keys is not initial.
        data(lo_sync) = new zcl_mat_sync(  ).

        call method lo_sync->syncdata
          EXPORTING
            keys     = keys
          IMPORTING
            ep_tabl  = data(lt_tabl)
          CHANGING
            result   = result
            mapped   = mapped
            failed   = failed
            reported = reported.

        if lt_tabl is not initial.
            loop at lt_tabl into data(ls_tabl).
                INSERT VALUE #( stats = 'POST' data = CORRESPONDING #( ls_tabl ) ) INTO TABLE lhc_buffer=>mt_buff.
                clear : ls_tabl.
            endloop.
        endif.
    endif.
    free : lt_tabl.
  ENDMETHOD.

  METHOD get_instance_features.
  ENDMETHOD.

ENDCLASS.

CLASS lsc_zi_mat_sync DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS finalize REDEFINITION.

    METHODS check_before_save REDEFINITION.

    METHODS save REDEFINITION.

    METHODS cleanup REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_zi_mat_sync IMPLEMENTATION.

  METHOD finalize.
  ENDMETHOD.

  METHOD check_before_save.
  ENDMETHOD.

  METHOD save.
    types: ty_tabl type zdt_mat_sync,
           tt_tabl type standard table of zdt_mat_sync with default key.

    data : ls_tabl type ty_tabl,
           lt_tabl type tt_tabl.

    if lhc_buffer=>mt_buff is not initial.
        loop at lhc_buffer=>mt_buff into data(ls_clean).
            if ls_clean-stats eq 'POST'.
                data(lv_resp) =  zcl_clear_table=>clean_mat_sync_dt(  ).

                if lv_resp eq 'NA'.
                    exit.
                else.
                    continue.
                endif.
                clear : ls_clean.
            endif.
        endloop.

        loop at lhc_buffer=>mt_buff into data(ls_buff).
            if ls_buff-stats eq 'POST'.
                ls_tabl = CORRESPONDING #( ls_buff-data ).
                ls_tabl-sap_uuid = zcl_mat_sync=>get_uuid( ).
                ls_tabl-userid = cl_abap_context_info=>get_user_technical_name(  ).
                append : ls_tabl to lt_tabl.
                 clear : ls_tabl.
            endif.
        endloop.

        if lt_tabl is not initial.
            insert zdt_mat_sync from table @lt_tabl.
        endif.
    endif.

    free : lt_tabl.
  ENDMETHOD.

  METHOD cleanup.
    free : lhc_buffer=>mt_buff.
  ENDMETHOD.

  METHOD cleanup_finalize.
  ENDMETHOD.

ENDCLASS.
