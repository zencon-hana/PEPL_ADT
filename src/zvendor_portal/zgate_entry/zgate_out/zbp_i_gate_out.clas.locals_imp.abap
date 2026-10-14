CLASS lhc_ZI_GATE_OUT DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zi_gate_out RESULT result.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR zi_gate_out RESULT result.

    METHODS update FOR MODIFY
      IMPORTING entities FOR UPDATE zi_gate_out.

    METHODS read FOR READ
      IMPORTING keys FOR READ zi_gate_out RESULT result.

    METHODS lock FOR LOCK
      IMPORTING keys FOR LOCK zi_gate_out.

    METHODS getdata FOR MODIFY
      IMPORTING keys FOR ACTION zi_gate_out~getdata.

    METHODS postgateentry FOR MODIFY
      IMPORTING keys FOR ACTION zi_gate_out~postgateentry RESULT result.

    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR zi_gate_out RESULT result.

    METHODS precheck_getdata FOR PRECHECK
      IMPORTING keys FOR ACTION zi_gate_out~getdata.

    METHODS precheck_postgateentry FOR PRECHECK
      IMPORTING keys FOR ACTION zi_gate_out~postgateentry.

ENDCLASS.

CLASS lhc_ZI_GATE_OUT IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD update.
  ENDMETHOD.

  METHOD read.
    if keys is not initial.
        select *
          from zi_gate_out
           for all entries in @keys
         where SapUuid eq @keys-SapUuid
           and BilldocNo eq @keys-BilldocNo
           and BilldocItem eq @keys-BilldocItem
          into table @data(lt_enty).

        if lt_enty is not initial.
           result = CORRESPONDING #( DEEP lt_enty ).
        endif.
    endif.

    free : lt_enty.
  ENDMETHOD.

  METHOD lock.
  ENDMETHOD.

  METHOD getdata.
    if keys is not initial.
        data(lo_gdat) = new zcl_gate_out(  ).

        call method lo_gdat->getdata
          EXPORTING
            keys     = keys
          IMPORTING
            ep_tabl  = data(lt_tabl)
          CHANGING
            mapped   = mapped
            failed   = failed
            reported = reported.

        if lt_tabl is not initial.
            loop at lt_tabl into data(ls_tabl).
                INSERT VALUE #( stats = 'GETDAT' head = CORRESPONDING #( ls_tabl ) ) into table lhc_buffer=>mt_buff.
                clear : ls_tabl.
            endloop.
        endif.
    else.
        APPEND VALUE #( %msg = new_message( id       = 'ZMCL_OUT_GATE'
                                            number   = '001'
                                            severity = if_abap_behv_message=>severity-error ) ) to reported-zi_gate_out.
    endif.

    free : lt_tabl.
  ENDMETHOD.

  METHOD postgateentry.
    if keys is not initial.
        data(lo_gate) = new zcl_gate_out(  ).

        call method lo_gate->postgateentry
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
                INSERT VALUE #( stats = 'POST' head = CORRESPONDING #( ls_tabl ) ) into table lhc_buffer=>mt_buff_gate.
                clear : ls_tabl.
            endloop.
        endif.
    else.
        APPEND VALUE #( %msg = new_message( id       = 'ZMCL_OUT_GATE'
                                            number   = '001'
                                            severity = if_abap_behv_message=>severity-error ) ) to reported-zi_gate_out.
    endif.

    free : lt_tabl.
  ENDMETHOD.

  METHOD get_instance_features.
    if keys is not initial.
        READ ENTITIES OF ZI_GATE_OUT IN LOCAL MODE
        ENTITY zi_gate_out
        ALL FIELDS WITH CORRESPONDING #( keys )
        RESULT DATA(lt_enty).

        if lt_enty is not initial.
            result = VALUE #( for ls_enty in lt_enty ( %key-SapUuid = ls_enty-SapUuid
                                                       %key-BilldocNo = ls_enty-BilldocNo
                                                       %key-BilldocItem = ls_enty-BilldocItem
                                                       %update = COND #( WHEN ls_enty-GateNo is not initial THEN if_abap_behv=>fc-o-disabled
                                                                         ELSE if_abap_behv=>fc-o-enabled )
                                                       %action-postgateentry = COND #( WHEN ls_enty-GateNo is not initial THEN if_abap_behv=>fc-o-disabled
                                                                                       ELSE if_abap_behv=>fc-o-enabled ) ) ).
        endif.
    endif.
    free : lt_enty.
  ENDMETHOD.

  METHOD precheck_getdata.
    types : begin of ty_bdoc,
                invno type xblnr,
            end of ty_bdoc,
            tt_bdoc type standard table of ty_bdoc with default key.

    types : tt_stable type standard table of string.

    data : ls_bdoc type ty_bdoc,
           lt_bdoc type tt_bdoc,
           lt_stab type tt_stable,
           lv_str1 type string,
           lv_str2 type string,
           lv_data_str type string.

    if keys is not initial.
        split keys[ 1 ]-%param-billdoc at ',' into table lt_stab.

        loop at lt_stab into data(ls_stab).
            ls_bdoc-invno = ls_stab(12).
            append : ls_bdoc to lt_bdoc.
             clear : ls_bdoc, ls_stab.
        endloop.

        select *
          from I_BillingDocument
           for all entries in @lt_bdoc
         where DocumentReferenceID eq @lt_bdoc-invno
           and BillingDocumentIsCancelled eq ''
          into table @data(lt_vbrk).

        if lt_vbrk is not initial.
            select *
              from zdt_gate_entry
               for all ENTRIES IN @lt_vbrk "#EC CI_NO_TRANSFORM
             where billdoc_no eq @lt_vbrk-billingdocument
               and stat_ind eq ''
              into table @data(lt_tabl).
        endif.

        if lt_tabl is not initial.
            loop at lt_tabl into data(ls_tabl).
                if ls_tabl-gate_no is not initial.
                    APPEND VALUE #( %cid = keys[ 1 ]-%cid ) to failed-zi_gate_out.

                    APPEND VALUE #( %msg = new_message( id       = 'ZMCL_OUT_GATE'
                                                        number   = '002'
                                                        severity = if_abap_behv_message=>severity-error
                                                        v1       = ls_tabl-gate_no
                                                        v2       = ls_tabl-billdoc_no )  ) to reported-zi_gate_out.
                endif.
                clear : ls_tabl.
            endloop.
        endif.

        if lt_vbrk is not initial.
            loop at lt_vbrk into data(ls_vbrk).
                if ls_vbrk-BillingDocumentIsCancelled is not initial.
                    APPEND VALUE #( %cid = keys[ 1 ]-%cid ) to failed-zi_gate_out.

                    APPEND VALUE #( %msg = new_message( id       = 'ZMCL_OUT_GATE'
                                                        number   = '003'
                                                        severity = if_abap_behv_message=>severity-error
                                                        v1       = ls_vbrk-DocumentReferenceID )  ) to reported-zi_gate_out.
                endif.
                clear : ls_vbrk.
            endloop.
        endif.
    endif.

    free : lt_tabl, lt_stab, lt_vbrk.
  ENDMETHOD.

  METHOD precheck_postgateentry.
    if keys is not initial.
        data(lv_kcnt) = lines( keys ).

        select *
          from zi_gate_out
           for all ENTRIES IN @keys
         where SapUuid eq @keys-SapUuid
           and BilldocNo eq @keys-BilldocNo
           and BilldocItem eq @keys-BilldocItem
          into table @data(lt_enty).

        if lt_enty is not initial.
            select *
              from zdt_out_gate "#EC CI_NO_TRANSFORM
               for all entries in @lt_enty "#EC CI_ALL_FIELDS_NEEDED
             where billdoc_no eq @lt_enty-BilldocNo
              into table @data(lt_tabl).

            data(lv_tcnt) = lines( lt_tabl ).

            if lv_kcnt ne lv_tcnt.
                    APPEND VALUE #( %key = keys[ 1 ]-%key ) to failed-zi_gate_out.

                    APPEND VALUE #( %msg = new_message( id       = 'ZMCL_OUT_GATE'
                                                        number   = '006'
                                                        severity = if_abap_behv_message=>severity-error )  ) to reported-zi_gate_out.
            endif.
        endif.
    endif.
  ENDMETHOD.

ENDCLASS.

CLASS lsc_ZI_GATE_OUT DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS finalize REDEFINITION.

    METHODS check_before_save REDEFINITION.

    METHODS save REDEFINITION.

    METHODS cleanup REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_ZI_GATE_OUT IMPLEMENTATION.

  METHOD finalize.
  ENDMETHOD.

  METHOD check_before_save.
  ENDMETHOD.

  METHOD save.
    types : ty_out_gate type zdt_out_gate,
            tt_out_gate type standard table of zdt_out_gate with default key,
            ty_gate_entry type zdt_gate_entry,
            tt_gate_entry type standard table of zdt_gate_entry with default key.

    data : ls_tabl type ty_out_gate,
           lt_tabl type tt_out_gate,
           ls_gate_entry type ty_gate_entry,
           lt_gate_entry type tt_gate_entry.

    if lhc_buffer=>mt_buff is not initial.
        loop at lhc_buffer=>mt_buff into data(ls_clear).
            if ls_clear-stats eq 'GETDAT'.
                call method zcl_clear_table=>clean_out_gate_dt(  ).
            endif.
            clear : ls_clear.
        endloop.

        loop at lhc_buffer=>mt_buff into data(ls_buff).
            ls_tabl = CORRESPONDING #( DEEP ls_buff ).
            append : ls_tabl to lt_tabl.
             clear : ls_tabl, ls_buff.
        endloop.

        if lt_tabl is not initial.
            insert zdt_out_gate from table @lt_tabl.
        endif.

    endif.

    if lhc_buffer=>mt_buff_gate is not initial.
        data(gate_no) = zcl_num_range=>get_ge_out_num_next( ).

        loop at lhc_buffer=>mt_buff_gate into data(ls_gate).
            if ls_gate-stats eq 'POST'.
                ls_gate_entry = CORRESPONDING #( ls_gate ).
                ls_gate_entry-gate_no = gate_no.

                append : ls_gate_entry to lt_gate_entry.
                 clear : ls_gate_entry.

                update zdt_out_gate
                   set gate_no = @gate_no
                 where sap_uuid = @ls_gate-sap_uuid
                   and billdoc_no = @ls_gate-billdoc_no
                   and billdoc_item = @ls_gate-billdoc_item.

                ls_gate-gate_no = gate_no.
                modify : lhc_buffer=>mt_buff_gate from ls_gate.
            endif.
            clear : ls_gate.
        endloop.

        if lt_gate_entry is not initial.
            insert zdt_gate_entry from table @lt_gate_entry.

            APPEND VALUE #( %msg = new_message(  id          = 'ZMCL_OUT_GATE'
                                                 number      = '004'
                                                 severity    = if_abap_behv_message=>severity-success
                                                 v1          = gate_no ) ) to reported-zi_gate_out.

            loop at lhc_buffer=>mt_buff_gate into data(ls_buff_disp).
                APPEND VALUE #( %msg = new_message( id       = 'ZMCL_OUT_GATE'
                                                    number   = '005'
                                                    severity = if_abap_behv_message=>severity-success
                                                    v1       = ls_buff_disp-billdoc_no
                                                    v2       = ls_buff_disp-billdoc_item ) ) to reported-zi_gate_out.
                clear : ls_buff_disp.
            endloop.
        endif.

    endif.
    free : lt_tabl, lt_gate_entry, gate_no.
  ENDMETHOD.

  METHOD cleanup.
    free : lhc_buffer=>mt_buff.
    free : lhc_buffer=>mt_buff_gate.
  ENDMETHOD.

  METHOD cleanup_finalize.
  ENDMETHOD.

ENDCLASS.
