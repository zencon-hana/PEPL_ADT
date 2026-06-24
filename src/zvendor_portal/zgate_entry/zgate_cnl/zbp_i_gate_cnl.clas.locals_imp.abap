CLASS lhc_ZI_GATE_CNL DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR zi_gate_cnl RESULT result.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zi_gate_cnl RESULT result.

    METHODS update FOR MODIFY
      IMPORTING entities FOR UPDATE zi_gate_cnl.

    METHODS read FOR READ
      IMPORTING keys FOR READ zi_gate_cnl RESULT result.

    METHODS lock FOR LOCK
      IMPORTING keys FOR LOCK zi_gate_cnl.

    METHODS cancelgateentry FOR MODIFY
      IMPORTING keys FOR ACTION zi_gate_cnl~cancelgateentry RESULT result.

    METHODS precheck_cancelgateentry FOR PRECHECK
      IMPORTING keys FOR ACTION zi_gate_cnl~cancelgateentry.

    METHODS invcrecvd FOR MODIFY
      IMPORTING keys FOR ACTION zi_gate_cnl~invcrecvd RESULT result.

    METHODS precheck_invcrecvd FOR PRECHECK
      IMPORTING keys FOR ACTION zi_gate_cnl~invcrecvd.

    METHODS precheck_update FOR PRECHECK
      IMPORTING entities FOR UPDATE zi_gate_cnl.

ENDCLASS.

CLASS lhc_ZI_GATE_CNL IMPLEMENTATION.

  METHOD get_instance_features.
    if keys is not initial.
        select *
          from zi_gate_cnl
           for all entries in @keys
         where SapUuid eq @keys-SapUuid
           and GateNo eq @keys-GateNo
          into table @data(lt_enty).


        if lt_enty is not initial.
            result = VALUE #( for ls_enty in lt_enty ( %key-SapUuid = ls_enty-SapUuid
                                                       %key-GateNo = ls_enty-GateNo
                                                       %update = COND #( WHEN ls_enty-StatInd eq 'X' THEN if_abap_behv=>fc-o-disabled
                                                                         ELSE if_abap_behv=>fc-o-enabled )
                                                       %action-cancelgateentry = COND #( WHEN ls_enty-StatInd eq 'X' THEN if_abap_behv=>fc-o-disabled
                                                                                         ELSE if_abap_behv=>fc-o-enabled )
                                                       %action-invcrecvd = COND #( WHEN ls_enty-InvRecvd eq 'X' or ls_enty-StatInd eq 'X' THEN if_abap_behv=>fc-o-disabled
                                                                                   ELSE if_abap_behv=>fc-o-enabled )  ) ).
        endif.
    endif.
    free : lt_enty.
  ENDMETHOD.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD update.

    if entities is not initial.
        select *
          from zi_gate_cnl
           for all entries in @entities
         where SapUuid = @entities-SapUuid
           and GateNo = @entities-GateNo
          into table @data(lt_enty).

        if lt_enty is not initial.
            select *
              from zdt_gate_entry "#EC CI_NO_TRANSFORM
               for all entries in @lt_enty
             where gate_no eq @lt_enty-GateNo
              into table @data(lt_data).

            loop at entities into data(ls_enty).
                loop at lt_data into data(ls_data) where gate_no = ls_enty-GateNo.

                    ls_data-vend_inv_dt = COND #( WHEN ls_enty-%control-VendInvDt eq '01' THEN ls_enty-VendInvDt
                                                ELSE ls_data-vend_inv_dt ).

                    ls_data-vend_inv_no = COND #( WHEN ls_enty-%control-VendInvNo eq '01' THEN ls_enty-VendInvNo
                                                ELSE ls_data-vend_inv_no ).

                    ls_data-last_changed_by = cl_abap_context_info=>get_user_technical_name(  ).
                    GET TIME STAMP FIELD ls_data-last_changed_at.
                    GET TIME STAMP FIELD ls_data-local_last_changed_at.

                    modify : lt_data from ls_data.
                     clear : ls_data.
                endloop.
                clear : ls_enty.
            endloop.

            if lt_data is not initial.
                loop at lt_data into ls_data.
                    INSERT VALUE #( stats = 'UPDT' head = CORRESPONDING #( ls_data ) ) into table lhc_buffer=>mt_buff.
                    clear : ls_data.
                endloop.
            endif.
        endif.
    endif.

    free : lt_data.

  ENDMETHOD.

  METHOD read.
    if keys is not initial.
        select *
          from zi_gate_cnl
           for all entries in @keys
         where SapUuid eq @keys-SapUuid
           and GateNo eq @keys-GateNo
          into table @data(lt_enty).

        if lt_enty is not initial.
            result = CORRESPONDING #( DEEP lt_enty ).
        else.
             failed-zi_gate_cnl =  VALUE #( for ls_key in keys ( %key = ls_key-%key ) ).
        endif.
    endif.
    free : lt_enty.
  ENDMETHOD.

  METHOD lock.
  ENDMETHOD.

  METHOD cancelgateentry.
    if keys is not initial.
        data(lo_cgnt) = new zcl_gate_cnl(  ).

        call method lo_cgnt->cancelgateentry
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
                INSERT VALUE #( stats = 'CNL' head = CORRESPONDING #( ls_tabl ) ) into table lhc_buffer=>mt_buff.
                clear : ls_tabl.
            endloop.
        endif.
    else.
        APPEND VALUE #( %msg = new_message( id       = 'ZMCL_CNL_GATE'
                                            number   = '001'
                                            severity = if_abap_behv_message=>severity-error ) ) to reported-zi_gate_cnl.
    endif.

    free : lt_tabl.
  ENDMETHOD.

  METHOD precheck_cancelgateentry.
    if keys is not initial.
        select *
          from zi_gate_cnl
           for all entries in @keys
         where SapUuid eq @keys-SapUuid
           and GateNo eq @keys-GateNo
          into table @data(lt_enty).

        if lt_enty is not initial.
            loop at lt_enty into data(ls_enty).
                if ls_enty-MatdocNo is not initial.
                    data(lv_flag) = zcl_gate_cnl=>check_mcnl( ip_mblnr = ls_enty-MatdocNo  ip_mjahr = CONV #( ls_enty-MatdocYr ) ).

                    if lv_flag eq space.
                        APPEND VALUE #( %key-sapuuid = ls_enty-SapUuid
                                        %key-gateno = ls_enty-GateNo ) to failed-zi_gate_cnl.

                        APPEND VALUE #( %msg = new_message( id       = 'ZMCL_CNL_GATE'
                                                            number   = '007'
                                                            severity = if_abap_behv_message=>severity-error
                                                            v1       = ls_enty-MatdocNo ) ) to reported-zi_gate_cnl.
                    endif.
                endif.

                clear : lv_flag, ls_enty.
            endloop.
        endif.
    endif.
    free : lt_enty.
  ENDMETHOD.

  METHOD invcrecvd.
    if keys is not initial.
        data(lo_cgnt) = new zcl_gate_cnl(  ).

        call method lo_cgnt->invcrecvd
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
                INSERT VALUE #( stats = 'IRV' head = CORRESPONDING #( ls_tabl ) ) into table lhc_buffer=>mt_buff.
                clear : ls_tabl.
            endloop.
        endif.
    else.
        APPEND VALUE #( %msg = new_message( id       = 'ZMCL_CNL_GATE'
                                            number   = '001'
                                            severity = if_abap_behv_message=>severity-error ) ) to reported-zi_gate_cnl.
    endif.

    free : lt_tabl.
  ENDMETHOD.

  METHOD precheck_invcrecvd.
  ENDMETHOD.

  METHOD precheck_update.
    if entities is not initial.
        select *
          from zi_gate_cnl "#EC CI_ALL_FIELDS_NEEDED
           for all entries in @entities
         where SapUuid = @entities-SapUuid
           and GateNo = @entities-GateNo
          into table @data(lt_data).

        loop at entities into data(ls_enty).
            loop at lt_data into data(ls_data) where SapUuid = ls_enty-SapUuid
                                                 and GateNo = ls_enty-GateNo.

                if ls_enty-%control-VendInvDt eq '01'.
                    data(lv_budat) = cl_abap_context_info=>get_system_date( ).

                    if ls_enty-VendInvDt gt lv_budat.
                        APPEND VALUE #( %key-sapuuid = ls_data-SapUuid
                                        %key-gateno = ls_data-GateNo ) to failed-zi_gate_cnl.

                        APPEND VALUE #( %msg = new_message( id       = 'ZMCL_CNL_GATE'
                                                            number   = '006'
                                                            severity = if_abap_behv_message=>severity-error
                                                            v1       = ls_enty-VendInvDt ) ) to reported-zi_gate_cnl.

                    endif.
                endif.

                if ls_enty-%control-VendInvNo eq '01'.
                    data(lt_date) = zcl_gate_cnl=>get_fiscal_dates( ip_zxdat = ls_data-VendInvDt ).

                    data(lt_gate) = zcl_gate_cnl=>check_dupl(   ip_ven_no = CONV #( ls_data-VendNo )
                                                                ip_inv_no = ls_enty-VendInvNo
                                                                ip_inv_dt = lt_date ).

                    if lt_gate is not initial.
                        loop at lt_gate into data(ls_gate).
                            APPEND VALUE #( %key-sapuuid = ls_data-SapUuid
                                            %key-gateno = ls_data-GateNo ) to failed-zi_gate_cnl.

                            APPEND VALUE #( %msg = new_message( id       = 'ZMCL_CNL_GATE'
                                                                number   = '005'
                                                                severity = if_abap_behv_message=>severity-error
                                                                v1       = ls_gate-gate_no
                                                                v2       = ls_enty-VendInvNo ) ) to reported-zi_gate_cnl.
                        endloop.
                    endif.
                endif.
                clear : ls_data.
            endloop.
            clear : ls_enty.
        endloop.
    endif.

    free : lt_date, lt_gate, lt_data.
  ENDMETHOD.

ENDCLASS.

CLASS lsc_ZI_GATE_CNL DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS finalize REDEFINITION.

    METHODS check_before_save REDEFINITION.

    METHODS save REDEFINITION.

    METHODS cleanup REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_ZI_GATE_CNL IMPLEMENTATION.

  METHOD finalize.
  ENDMETHOD.

  METHOD check_before_save.
  ENDMETHOD.

  METHOD save.
    types : ty_gate_entry type zdt_gate_entry,
            tt_gate_entry type standard table of zdt_gate_entry with default key.

    data : ls_gate_entry type ty_gate_entry,
           lt_gate_entry type tt_gate_entry.

    if lhc_buffer=>mt_buff is not initial.
        loop at lhc_buffer=>mt_buff into data(ls_buff).
            if ls_buff-stats eq 'CNL'.
                update zdt_gate_entry
                   set stat_ind = @ls_buff-stat_ind,
                       reason_code = @ls_buff-reason_code,
                       last_changed_by = @ls_buff-last_changed_by,
                       last_changed_at = @ls_buff-last_changed_at,
                       local_last_changed_at = @ls_buff-local_last_changed_at
                 where sap_uuid = @ls_buff-sap_uuid
                   and gate_no = @ls_buff-gate_no.

                if sy-subrc eq 0.
                    APPEND VALUE #( %msg = new_message( id       = 'ZMCL_CNL_GATE'
                                                        number   = '002'
                                                        severity = if_abap_behv_message=>severity-success
                                                        v1       = ls_buff-gate_no ) ) to reported-zi_gate_cnl.

                    APPEND VALUE #( %msg = new_message( id       = 'ZMCL_CNL_GATE'
                                                        number   = '003'
                                                        severity = if_abap_behv_message=>severity-success ) ) to reported-zi_gate_cnl.
                endif.
            endif.

            if ls_buff-stats eq 'IRV'.

                update zdt_gate_entry
                   set inv_recvd = @ls_buff-inv_recvd,
                       last_changed_by = @ls_buff-last_changed_by,
                       last_changed_at = @ls_buff-last_changed_at,
                       local_last_changed_at = @ls_buff-local_last_changed_at
                 where sap_uuid = @ls_buff-sap_uuid
                   and gate_no = @ls_buff-gate_no.

                if sy-subrc eq 0.
                    APPEND VALUE #( %msg = new_message( id       = 'ZMCL_CNL_GATE'
                                                        number   = '002'
                                                        severity = if_abap_behv_message=>severity-success
                                                        v1       = ls_buff-gate_no ) ) to reported-zi_gate_cnl.

                    APPEND VALUE #( %msg = new_message( id       = 'ZMCL_CNL_GATE'
                                                        number   = '004'
                                                        severity = if_abap_behv_message=>severity-success ) ) to reported-zi_gate_cnl.
                endif.
            endif.

            if ls_buff-stats eq 'UPDT'.
                update zdt_gate_entry
                   set vend_inv_no = @ls_buff-vend_inv_no,
                       vend_inv_dt = @ls_buff-vend_inv_dt,
                       last_changed_by = @ls_buff-last_changed_by,
                       last_changed_at = @ls_buff-last_changed_at,
                       local_last_changed_at = @ls_buff-local_last_changed_at
                 where sap_uuid = @ls_buff-sap_uuid
                   and gate_no = @ls_buff-gate_no.
            endif.

            clear : ls_buff.
        endloop.
    endif.
  ENDMETHOD.

  METHOD cleanup.
    free : lhc_buffer=>mt_buff.
  ENDMETHOD.

  METHOD cleanup_finalize.
  ENDMETHOD.

ENDCLASS.
