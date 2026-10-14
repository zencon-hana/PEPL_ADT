CLASS lhc_ZI_PORD_CRET DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zi_pord_cret RESULT result.

    METHODS getprddata FOR MODIFY
      IMPORTING keys FOR ACTION zi_pord_cret~getprddata.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR zi_pord_cret RESULT result.

    METHODS update FOR MODIFY
      IMPORTING entities FOR UPDATE zi_pord_cret.

    METHODS read FOR READ
      IMPORTING keys FOR READ zi_pord_cret RESULT result.

    METHODS lock FOR LOCK
      IMPORTING keys FOR LOCK zi_pord_cret.

    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR zi_pord_cret RESULT result.

    METHODS crtprdord FOR MODIFY
      IMPORTING keys FOR ACTION zi_pord_cret~crtprdord RESULT result.

    METHODS precheck_crtprdord FOR PRECHECK
      IMPORTING keys FOR ACTION zi_pord_cret~crtprdord.

    METHODS precheck_getprddata FOR PRECHECK
      IMPORTING keys FOR ACTION zi_pord_cret~getprddata.

    METHODS getplndata FOR MODIFY
      IMPORTING keys FOR ACTION zi_pord_cret~getplndata.

    METHODS precheck_getplndata FOR PRECHECK
      IMPORTING keys FOR ACTION zi_pord_cret~getplndata.

ENDCLASS.

CLASS lhc_ZI_PORD_CRET IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD getprddata.
    if keys is not initial.
        data(lo_get) = new zcl_pord_cret(  ).

        call method lo_get->getprddata
          EXPORTING
            keys         = keys
          IMPORTING
            ep_data_head = data(lt_head)
            ep_data_bom  = data(lt_item)
          CHANGING
            mapped       = mapped
            failed       = failed
            reported     = reported.

        if lt_head is not initial.
            loop at lt_head into data(ls_head).
                INSERT VALUE #( stats = 'GET' head = CORRESPONDING #( ls_head ) ) INTO TABLE lhc_buffer=>mt_buff_head.
                clear : ls_head.
            endloop.
        endif.

        if lt_item is not initial.
            loop at lt_item into data(ls_item).
                INSERT VALUE #( stats = 'GET' item = CORRESPONDING #( ls_item ) ) INTO TABLE lhc_buffer=>mt_buff_item.
                clear : ls_item.
            endloop.
        endif.
    else.
        APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CRET'
                                            number   = '001'
                                            severity = if_abap_behv_message=>severity-error )   ) TO reported-zi_pord_cret.
    endif.
  ENDMETHOD.

  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD update.

    types : begin of ty_bom_input,
                fgmat type matnr,
                prdvr type verid,
                plant type werks_d,
                fquan type menge_d,
                bomvr type c length 2,
            end of ty_bom_input.

    data : lt_head_data type standard table of zdt_pord_cr_head,
           ls_head_data type zdt_pord_cr_head,
           lt_item_data type standard table of zdt_pord_cr_item,
           ls_item_data type zdt_pord_cr_item,
           ls_bom_inpt  type ty_bom_input.

    if entities is not initial.
        loop at entities into data(ls_enty).
            select
            single *
              from zdt_pord_cr_head
             where sap_uuid eq @ls_enty-%key-Sap_Uuid
               and matnr eq @ls_enty-%key-Matnr
              into @ls_head_data.

*            ls_head_data-strlc = COND #( WHEN ls_enty-%control-Strlc eq '01' THEN ls_enty-Strlc
*                                         ELSE ls_head_data-strlc ).

            ls_head_data-costc = COND #( WHEN ls_enty-%control-Costc eq '01' THEN ls_enty-Costc
                                         ELSE ls_head_data-costc ).

            ls_head_data-menge = COND #( WHEN ls_enty-%control-Menge eq '01' THEN ls_enty-Menge
                                         ELSE ls_head_data-menge ).


            if ls_enty-%control-Refor eq '01'.
                data(lv_aufnr) = zcl_pord_cret=>get_ord( ip_order = ls_enty-Refor ).

                if lv_aufnr is initial.
                    ls_head_data-refor = ls_enty-Refor.
                elseif lv_aufnr is not initial.
                    APPEND VALUE #( %key-Sap_Uuid = ls_enty-%key-Sap_Uuid
                                    %key-Matnr = ls_enty-%key-Matnr  ) to failed-zi_pord_cret.

                    APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CRET'
                                                        number   = '012'
                                                        severity = if_abap_behv_message=>severity-error
                                                        v1       = lv_aufnr
                                                        v2       = ls_enty-Refor
                                           )  ) to reported-zi_pord_cret.
                endif.
            else.
                ls_head_data-refor = ls_head_data-refor.
            endif.

            if ls_enty-%control-Prver eq '01'.
                ls_bom_inpt-fgmat = ls_head_data-matnr.
                ls_bom_inpt-prdvr = ls_enty-Prver.
                ls_bom_inpt-plant = ls_head_data-werks.
                ls_bom_inpt-fquan = ls_head_data-menge.

                call method zcl_pord_cret=>get_bom
                  EXPORTING
                    ip_data = ls_bom_inpt
                  IMPORTING
                    ep_data = data(lt_bom_data)
                    ep_bomn = ls_head_data-bomno.

                append : ls_head_data to lt_head_data.

                if lt_bom_data is not initial.
                    DATA(getprd_uuid) = cl_uuid_factory=>create_system_uuid( ).

                    loop at lt_bom_data into data(ls_bom_data).
                        TRY.
                          ls_item_data-sap_uuid = getprd_uuid->create_uuid_x16( ).
                          CATCH cx_uuid_error into data(lx_uuid) .
                            data(exception_message) = cl_message_helper=>get_latest_t100_exception( lx_uuid )->if_message~get_longtext( ).
                            ##NO_HANDLER
                        ENDTRY.
                        ls_head_data-altbm = ls_bom_data-BillOfMaterialRootVariant.
                        ls_item_data-plnor = ls_head_data-plnor.
                        ls_item_data-prver = ls_bom_data-ProductionVersion.
                        ls_item_data-fg_uuid = ls_head_data-sap_uuid.
                        ls_item_data-matnr = ls_head_data-matnr.
                        ls_item_data-maktx = ls_head_data-maktx.
                        ls_item_data-fquan = ls_bom_data-BOMHeaderQuantityInBaseUnit.
                        ls_item_data-funit = ls_bom_data-BOMHeaderBaseUnit.
                        ls_item_data-compo = ls_bom_data-BillOfMaterialComponent.
                        ls_item_data-cptxt = ls_bom_data-ComponentDescription.
                        ls_item_data-cmpqt = ls_bom_data-BillOfMaterialItemQuantity.
                        ls_item_data-cmput = ls_bom_data-BillOfMaterialItemUnit.
                        ls_item_data-cmclq = ls_bom_data-ComponentQuantityInBaseUoM.
                        ls_item_data-cmclu = ls_bom_data-BillOfMaterialItemUnit.
                        ls_item_data-plant = ls_bom_data-Plant.
                        ls_item_data-stloc = ls_bom_data-ProdOrderIssueLocation.
                        ls_item_data-unrst = zcl_pord_cret=>get_unrs_stk(   ip_matnr = ls_item_data-compo
                                                                            ip_werks = ls_item_data-plant
                                                                            ip_lgort = ls_item_data-stloc ).
                        ls_item_data-stuom = ls_item_data-cmclu.
                        ls_item_data-ernam = CL_ABAP_CONTEXT_INFO=>get_user_technical_name( ).
                        ls_item_data-ortyp = ls_head_data-aucat.
                        ls_item_data-upflg = space.

                        append : ls_item_data to lt_item_data.
                         clear : ls_item_data.
                    endloop.
                endif.
            endif.

            append : ls_head_data to lt_head_data.
             clear : ls_head_data, ls_enty, ls_bom_inpt.

        endloop.

        if lt_head_data is not initial.
            loop at lt_head_data into ls_head_data.
                INSERT VALUE #( stats = 'UPDT' head = CORRESPONDING #( ls_head_data ) ) INTO TABLE lhc_buffer=>mt_buff_head.
                clear : ls_head_data.
            endloop.
        endif.

        if lt_item_data is not initial.
            loop at lt_item_data into ls_item_data.
                INSERT VALUE #( stats = 'UPDT' item = CORRESPONDING #( ls_item_data ) ) INTO TABLE lhc_buffer=>mt_buff_item.
                clear : ls_item_data.
            endloop.
        endif.
    endif.

    free : lt_head_data, ls_head_data, lt_item_data, ls_item_data, ls_bom_inpt.
  ENDMETHOD.

  METHOD read.
  ENDMETHOD.

  METHOD lock.
  ENDMETHOD.

  METHOD get_instance_features.
    if keys is not initial.
        select *
          from zi_pord_cret
           for all entries in @keys
         where Sap_Uuid eq @keys-Sap_Uuid
           and Matnr eq @keys-Matnr
          into table @data(lt_result).

        if lt_result is not initial.
            result = VALUE #( FOR ls_result in lt_result ( %tky-Sap_Uuid = ls_result-Sap_Uuid
                                                           %tky-Matnr = ls_result-Matnr
                                                           %update = COND #( WHEN ls_result-Prdor is not initial or ls_result-Aucat eq 'PLN' THEN if_abap_behv=>fc-o-disabled
                                                                             ELSE if_abap_behv=>fc-o-enabled )
                                                           %action-crtprdord = COND #( WHEN ls_result-Prdor is not initial THEN if_abap_behv=>fc-o-disabled
                                                                                       ELSE if_abap_behv=>fc-o-enabled )
                                                           %field-Costc = COND #( WHEN ls_result-Aucat ne 'NVM' THEN if_abap_behv=>fc-f-read_only
                                                                                  ELSE if_abap_behv=>fc-f-mandatory  )
                                                           %field-Refor = COND #( WHEN ls_result-Aucat eq 'RWK' THEN if_abap_behv=>fc-f-mandatory
                                                                                  ELSE if_abap_behv=>fc-f-read_only  )
                                                           %field-Menge = COND #( WHEN ls_result-Aucat eq 'RWK' THEN if_abap_behv=>fc-f-unrestricted
                                                                                  ELSE if_abap_behv=>fc-f-read_only  )
                                                           %field-Prver = COND #( WHEN ls_result-Aucat eq 'PLN' THEN if_abap_behv=>fc-f-unrestricted
                                                                                  ELSE if_abap_behv=>fc-f-read_only  )  ) ).
        endif.
    endif.

    free : lt_result.
  ENDMETHOD.

  METHOD crtprdord.
    if keys is not initial.
        data(lo_cprd) = new zcl_pord_cret(  ).

        call method lo_cprd->crtprdord
          EXPORTING
            keys     = keys
          IMPORTING
            ep_mapp  = data(lt_mapp)
            ep_eror  = data(lt_eror)
          CHANGING
            result   = result
            mapped   = mapped
            failed   = failed
            reported = reported.

        if lt_eror is not initial.
            loop at keys into data(ls_keys).
                loop at lt_eror into data(ls_eror).

                    APPEND VALUE #(  %tky-Sap_Uuid = ls_keys-Sap_Uuid
                                     %tky-Matnr = ls_keys-Matnr ) to failed-zi_pord_cret.

                    APPEND VALUE #( %msg = new_message( id       = ls_eror-msgid
                                                        number   = ls_eror-msgno
                                                        severity = COND #( WHEN ls_eror-msgty eq 'E' THEN if_abap_behv_message=>severity-error
                                                                           ELSE COND #( WHEN ls_eror-msgty eq 'S' THEN if_abap_behv_message=>severity-success
                                                                                        ELSE if_abap_behv_message=>severity-none ) )
                                                        v1       = ls_eror-msgv1
                                                        v2       = ls_eror-msgv2
                                                        v3       = ls_eror-msgv3
                                                        v4       = ls_eror-msgv4
                                           ) ) to reported-zi_pord_cret.
                   clear : ls_eror.
                endloop.
            endloop.
        elseif lt_mapp is not initial.
            loop at lt_mapp into data(ls_mapp).
                INSERT VALUE #( stats = 'CRT' mapp = CORRESPONDING #( ls_mapp-mapped ) ckey = CORRESPONDING #( keys ) ) INTO TABLE lhc_buffer=>mt_buff_mapp.
                clear : ls_mapp.
            endloop.
        endif.
    else.
        APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CRET'
                                            number   = '001'
                                            severity = if_abap_behv_message=>severity-error )   ) TO reported-zi_pord_cret.
    endif.

    free : lt_eror.
  ENDMETHOD.

  METHOD precheck_crtprdord.
    if keys is not initial.
        select *
          from zi_pord_cret
           for all entries in @keys
         where Sap_Uuid eq @keys-Sap_Uuid
           and Matnr eq @keys-Matnr
          into table @data(lt_enty).


        if lt_enty is not initial.
            select *
              from zi_pord_bom"#EC CI_ALL_FIELDS_NEEDED
               for all entries in @lt_enty
             where Fg_Uuid eq @lt_enty-Sap_Uuid
               and Matnr eq @lt_enty-Matnr
              into table @data(lt_enty_bom).

            loop at lt_enty into data(ls_enty).
                case ls_enty-Aucat.
                    when 'NVM'.
                       if ls_enty-Costc is initial.
                            APPEND VALUE #(   sap_uuid = ls_enty-sap_uuid
                                              matnr    = ls_enty-matnr  ) to failed-zi_pord_cret.

                            APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CRET'
                                                                number   = '005'
                                                                severity = if_abap_behv_message=>severity-error
                                                   ) ) to reported-zi_pord_cret.
                       endif.
                    when 'RWK'.
                       if ls_enty-Refor is initial.
                            APPEND VALUE #(   sap_uuid = ls_enty-sap_uuid
                                              matnr    = ls_enty-matnr  ) to failed-zi_pord_cret.

                            APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CRET'
                                                                number   = '009'
                                                                severity = if_abap_behv_message=>severity-error
                                                   ) ) to reported-zi_pord_cret.
                       elseif ls_enty-Refor is not initial.
                            data(lv_menge) = zcl_pord_cret=>check_rwkqty( ip_order = ls_enty-Refor ).

                            if lv_menge ne ls_enty-Menge.

                                APPEND VALUE #(   sap_uuid = ls_enty-sap_uuid
                                                  matnr    = ls_enty-matnr  ) to failed-zi_pord_cret.

                                APPEND VALUE #( %key-sap_uuid = ls_enty-sap_uuid
                                                %key-matnr    = ls_enty-matnr

                                                %msg = new_message( id       = 'ZMCL_PORD_CRET'
                                                                    number   = '013'
                                                                    severity = if_abap_behv_message=>severity-error
                                                                    v1       = lv_menge
                                                                    v2       = ls_enty-Refor
                                                                    v3       = ls_enty-Menge
                                                       ) ) to reported-zi_pord_cret.

                            endif.
                       endif.
                    WHEN 'PLN'.
                        select count( * )
                          from zi_pord_cret
                           for all entries in @keys
                         where Sap_Uuid eq @keys-Sap_Uuid
                           and Matnr eq @keys-Matnr
                          into @data(lv_count).

                        if lv_count gt 1.
                            APPEND VALUE #(   sap_uuid = ls_enty-sap_uuid
                                              matnr    = ls_enty-matnr  ) to failed-zi_pord_cret.

                            APPEND VALUE #( %msg = new_message_with_text(
                                                     severity = if_abap_behv_message=>severity-error
                                                     text     = |Please Select only one Planned Order| ) ) to reported-zi_pord_cret  ##NO_TEXT.

                            clear : lv_count.
                        endif.
*                    when 'DIS'.
*                       if ls_enty-Refor is initial.
*                            APPEND VALUE #(   sap_uuid = ls_enty-sap_uuid
*                                              matnr    = ls_enty-matnr  ) to failed-zi_pord_cret.
*
*                            APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CRET'
*                                                                number   = '009'
*                                                                severity = if_abap_behv_message=>severity-error
*                                                   ) ) to reported-zi_pord_cret.
*                       endif.
                endcase.
                data(lt_bkfl) = zcl_pord_cret=>check_bkfls( ip_fgmat = ls_enty-Matnr ).
                if lt_bkfl is not initial.
                    loop at lt_bkfl into data(ls_bkfl).
                        APPEND VALUE #(   sap_uuid = ls_enty-sap_uuid
                                          matnr    = ls_enty-matnr  ) to failed-zi_pord_cret.

                        APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CRET'
                                                            number   = '014'
                                                            severity = if_abap_behv_message=>severity-error
                                                            v1       = ls_bkfl-compo
                                               ) ) to reported-zi_pord_cret.
                    endloop.
                endif.

                if ls_enty-Strlc is initial.
                        APPEND VALUE #(   sap_uuid = ls_enty-sap_uuid
                                          matnr    = ls_enty-matnr  ) to failed-zi_pord_cret.

                        APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CRET'
                                                            number   = '018'
                                                            severity = if_abap_behv_message=>severity-error
                                                            v1       = ls_enty-Matnr
                                               ) ) to reported-zi_pord_cret.
                endif.
                clear : ls_enty.
            endloop.

            loop at lt_enty_bom into data(ls_enty_bom).
                if ls_enty_bom-Stloc is initial.
                        APPEND VALUE #(   sap_uuid = ls_enty-sap_uuid
                                          matnr    = ls_enty-matnr  ) to failed-zi_pord_cret.

                        APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CRET'
                                                            number   = '018'
                                                            severity = if_abap_behv_message=>severity-error
                                                            v1       = ls_enty_bom-Compo
                                               ) ) to reported-zi_pord_cret.
                endif.
                clear : ls_enty_bom.
            endloop.
        endif.
    endif.
    free : lt_enty, ls_enty_bom.
  ENDMETHOD.

  METHOD precheck_getprddata.
    data : lv_uauth type c length 12.

    if keys is not initial.
        data(lv_cuser) = cl_abap_context_info=>get_user_technical_name( ).

        lv_uauth = CONV #( lv_cuser ).

        select
        single *
          from zdt_pord_user"#EC CI_NOORDER
         where userid eq @lv_uauth
          into @data(ls_auth)."#EC WARNOK

        if ls_auth is not initial.
            case keys[ 1 ]-%param-ordtyp.
*                WHEN 'PP01'.
*                    if ls_auth-normord eq space.
*                        APPEND VALUE #( %cid = keys[ 1 ]-%cid
*                                        matnr = keys[ 1 ]-%param-product ) to failed-zi_pord_cret.
*
*                        TRY.
*                            APPEND VALUE #( %cid = keys[ 1 ]-%cid
*                                            matnr = keys[ 1 ]-%param-product
*                                            %msg = new_message( id       = 'ZMCL_PORD_CRET'
*                                                                number   = '015'
*                                                                severity = if_abap_behv_message=>severity-error
*                                                                v1       = cl_abap_context_info=>get_user_formatted_name( iv_buser = lv_uauth )
*                                                                v2       = keys[ 1 ]-%param-ordtyp
*                                                                v3       = |Normal Order| ##NO_TEXT
*                                                   )  ) TO reported-zi_pord_cret.
*                          CATCH cx_abap_context_info_error into data(lx_uauth).
*                            "handle exception
*                        ENDTRY.
*                    endif.
*                WHEN 'ZJBW'.
*                    if ls_auth-nvalord eq space.
*                        APPEND VALUE #( %cid = keys[ 1 ]-%cid
*                                        matnr = keys[ 1 ]-%param-product ) to failed-zi_pord_cret.
*
*                        TRY.
*                            APPEND VALUE #( %cid = keys[ 1 ]-%cid
*                                            matnr = keys[ 1 ]-%param-product
*                                            %msg = new_message( id       = 'ZMCL_PORD_CRET'
*                                                                number   = '015'
*                                                                severity = if_abap_behv_message=>severity-error
*                                                                v1       = cl_abap_context_info=>get_user_formatted_name( iv_buser = lv_uauth )
*                                                                v2       = keys[ 1 ]-%param-ordtyp
*                                                                v3       = |Non Valuated Material Order| ##NO_TEXT
*                                                   )  ) TO reported-zi_pord_cret.
*                          CATCH cx_abap_context_info_error into data(lx_uauth).
*                            "handle exception
*                        ENDTRY.
*                    endif.
                WHEN 'REWK'.
                    if ls_auth-rewkord eq space.
                        APPEND VALUE #( %cid = keys[ 1 ]-%cid
                                        matnr = keys[ 1 ]-%param-product ) to failed-zi_pord_cret.

                        TRY.
                            APPEND VALUE #( %cid = keys[ 1 ]-%cid
                                            matnr = keys[ 1 ]-%param-product
                                            %msg = new_message( id       = 'ZMCL_PORD_CRET'
                                                                number   = '015'
                                                                severity = if_abap_behv_message=>severity-error
                                                                v1       = cl_abap_context_info=>get_user_formatted_name( iv_buser = lv_uauth )
                                                                v2       = keys[ 1 ]-%param-ordtyp
                                                                v3       = |Rework Order| ##NO_TEXT
                                                   )  ) TO reported-zi_pord_cret.
                          CATCH cx_abap_context_info_error into data(lx_uauth) ##NO_HANDLER.
                            "handle exception
                        ENDTRY.
                    endif.
                WHEN 'DISM'.
                    if ls_auth-dismord eq space.
                        APPEND VALUE #( %cid = keys[ 1 ]-%cid
                                        matnr = keys[ 1 ]-%param-product ) to failed-zi_pord_cret.

                        TRY.
                            APPEND VALUE #( %cid = keys[ 1 ]-%cid
                                            matnr = keys[ 1 ]-%param-product
                                            %msg = new_message( id       = 'ZMCL_PORD_CRET'
                                                                number   = '015'
                                                                severity = if_abap_behv_message=>severity-error
                                                                v1       = cl_abap_context_info=>get_user_formatted_name( iv_buser = lv_uauth )
                                                                v2       = keys[ 1 ]-%param-ordtyp
                                                                v3       = |Dismantle Order| ##NO_TEXT
                                                   )  ) TO reported-zi_pord_cret.
                          CATCH cx_abap_context_info_error into lx_uauth ##NO_HANDLER.
                            "handle exception
                        ENDTRY.
                    endif.
                WHEN 'SCRP'.
                    if ls_auth-dismord eq space.
                        APPEND VALUE #( %cid = keys[ 1 ]-%cid
                                        matnr = keys[ 1 ]-%param-product ) to failed-zi_pord_cret.

                        TRY.
                            APPEND VALUE #( %cid = keys[ 1 ]-%cid
                                            matnr = keys[ 1 ]-%param-product
                                            %msg = new_message( id       = 'ZMCL_PORD_CRET'
                                                                number   = '015'
                                                                severity = if_abap_behv_message=>severity-error
                                                                v1       = cl_abap_context_info=>get_user_formatted_name( iv_buser = lv_uauth )
                                                                v2       = keys[ 1 ]-%param-ordtyp
                                                                v3       = |Scrap Order| ##NO_TEXT
                                                   )  ) TO reported-zi_pord_cret.
                          CATCH cx_abap_context_info_error into lx_uauth ##NO_HANDLER.
                            "handle exception
                        ENDTRY.
                    endif.
            endcase.
        else.
            if keys[ 1 ]-%param-ordtyp ne 'SORD'.
                APPEND VALUE #( %cid = keys[ 1 ]-%cid
                                matnr = keys[ 1 ]-%param-product ) to failed-zi_pord_cret.

                TRY.
                    APPEND VALUE #( %cid = keys[ 1 ]-%cid
                                    matnr = keys[ 1 ]-%param-product
                                    %msg = new_message( id       = 'ZMCL_PORD_CRET'
                                                        number   = '015'
                                                        severity = if_abap_behv_message=>severity-error
                                                        v1       = cl_abap_context_info=>get_user_formatted_name( iv_buser = lv_uauth )
                                                        v2       = keys[ 1 ]-%param-ordtyp
                                                        v3       = COND #( WHEN keys[ 1 ]-%param-ordtyp eq 'ZJBW' THEN |Jobwork Order|
                                                                           WHEN keys[ 1 ]-%param-ordtyp eq 'REWK' THEN |Rework Order|
                                                                           WHEN keys[ 1 ]-%param-ordtyp eq 'DISM' THEN |Dismantle Order|
                                                                           WHEN keys[ 1 ]-%param-ordtyp eq 'SCRP' THEN |Scrap Order|
                                                                           ELSE '' )
                                           )  ) TO reported-zi_pord_cret ##NO_TEXT.
                  CATCH cx_abap_context_info_error into lx_uauth ##NO_HANDLER.
                    "handle exception
                ENDTRY.
            endif.
        endif.

        TRY.
            data(lv_sylang) = cl_abap_context_info=>get_user_language_abap_format( ).
            CATCH CX_ABAP_CONTEXT_INFO_ERROR into data(lx_lang) ##NO_HANDLER.
        ENDTRY.

        select *
          from I_Product as a
         inner join I_ProductDescription as b
            on b~Product eq a~Product
           and b~Language eq @lv_sylang
           for all entries in @keys
         where a~Product eq @keys-%param-product
          into table @data(lt_mat).

        select Material,
               Plant,
               ProductionVersion,
               ProductionVersionStatus
          from i_productionversion
           for all entries in @keys
         where Material eq @keys-%param-product
           and ProductionVersionStatus ne ''
          into table @data(lt_pver).

        select *
          from zdt_pord_cr_head
           for all entries in @keys
         where matnr eq @keys-%param-product
          into table @data(lt_head).

        select count(*)
          from zi_pord_pver_f4
           for all entries in @keys
         where Product eq @keys-%param-product
          into @data(lv_vcnt).

        if lt_head is not initial.
            loop at lt_head into data(ls_head).
                read table keys into data(ls_keys) with key %param-product = ls_head-matnr.
                if ls_head-ernam ne lv_cuser.
                    data(lv_flag) = zcl_pord_cret=>time_out( ip_gdate = ls_head-budat ip_gtime = ls_head-ezeit ).

                    if lv_flag eq 'X'.
                        APPEND VALUE #( %cid = ls_keys-%cid
                                        matnr = ls_keys-%param-product ) to failed-zi_pord_cret.

                        TRY.
                            APPEND VALUE #( %cid = ls_keys-%cid
                                            matnr = ls_keys-%param-product
                                            %msg = new_message( id       = 'ZMCL_PORD_CRET'
                                                                number   = '007'
                                                                severity = if_abap_behv_message=>severity-error
                                                                v1       = cl_abap_context_info=>get_user_formatted_name( iv_buser = ls_head-ernam )
                                                                v2       = ls_head-matnr
                                                   )  ) TO reported-zi_pord_cret.
                          CATCH cx_abap_context_info_error into data(lx_context) ##NO_HANDLER.
                            "handle exception
                        ENDTRY.
                    endif.

                    clear : ls_head, ls_keys, lv_flag.
                endif.
            endloop.

        endif.

        if lt_mat is not initial.
            loop at keys into ls_keys.
                loop at lt_mat into data(ls_mat) where a-Product eq ls_keys-%param-product.
                    if ( ls_mat-a-ProductType eq 'ZNFG' or ls_mat-a-ProductType eq 'UNBW' ) and ls_keys-%param-ordtyp ne 'ZJBW'.
                        APPEND VALUE #( %cid = ls_keys-%cid matnr = ls_keys-%param-product ) to failed-zi_pord_cret.

                        APPEND VALUE #( %cid = ls_keys-%cid
                                        matnr = ls_keys-%param-product
                                        %msg = new_message( id       = 'ZMCL_PORD_CRET'
                                                            number   = '008'
                                                            severity = if_abap_behv_message=>severity-error
                                                            v1       = ls_keys-%param-ordtyp
                                                            v2       = ls_keys-%param-product
                                               )  ) TO reported-zi_pord_cret.
                    endif.

                    if ls_keys-%param-ordtyp eq 'SCRP' and ls_mat-a-ProductType ne 'ZSCR'.
                        APPEND VALUE #( %cid = ls_keys-%cid matnr = ls_keys-%param-product ) to failed-zi_pord_cret.

                        APPEND VALUE #( %cid = ls_keys-%cid
                                        matnr = ls_keys-%param-product
                                        %msg = new_message( id       = 'ZMCL_PORD_CRET'
                                                            number   = '023'
                                                            severity = if_abap_behv_message=>severity-error
                                                            v1       = ls_keys-%param-product
                                               )  ) TO reported-zi_pord_cret.
                    endif.
                endloop.

                if lt_pver is not initial.
                    loop at lt_pver into data(ls_pver) where Material eq ls_keys-%param-product.
                        if ls_pver-ProductionVersionStatus eq space.
                            APPEND VALUE #( %cid = ls_keys-%cid matnr = ls_keys-%param-product ) to failed-zi_pord_cret.

                            APPEND VALUE #( %cid = ls_keys-%cid
                                            matnr = ls_keys-%param-product
                                            %msg = new_message( id       = 'ZMCL_PORD_CRET'
                                                                number   = '017'
                                                                severity = if_abap_behv_message=>severity-error
                                                                v1       = ls_pver-ProductionVersion
                                                                v2       = ls_keys-%param-product
                                                   )  ) TO reported-zi_pord_cret.
                        endif.
                    endloop.
                else.
                    APPEND VALUE #( %cid = ls_keys-%cid matnr = ls_keys-%param-product ) to failed-zi_pord_cret.

                    APPEND VALUE #( %cid = ls_keys-%cid
                                    matnr = ls_keys-%param-product
                                    %msg = new_message( id       = 'ZMCL_PORD_CRET'
                                                        number   = '017'
                                                        severity = if_abap_behv_message=>severity-error
                                                        v1       = ls_keys-%param-verid
                                                        v2       = ls_keys-%param-product
                                           )  ) TO reported-zi_pord_cret.
                endif.
            endloop.
        endif.

        if keys[ 1 ]-%param-verid is initial.
            APPEND VALUE #( %cid = keys[ 1 ]-%cid matnr = keys[ 1 ]-%param-product ) to failed-zi_pord_cret.

            APPEND VALUE #( %cid = keys[ 1 ]-%cid
                            matnr = keys[ 1 ]-%param-product
                            %msg = new_message( id       = 'ZMCL_PORD_CRET'
                                                number   = '010'
                                                severity = if_abap_behv_message=>severity-error
                                   )  ) TO reported-zi_pord_cret.
        endif.

        if keys[ 1 ]-%param-quant is initial or keys[ 1 ]-%param-quant eq 0.
            APPEND VALUE #( %cid = keys[ 1 ]-%cid matnr = keys[ 1 ]-%param-product ) to failed-zi_pord_cret.

            APPEND VALUE #( %cid = keys[ 1 ]-%cid
                            matnr = keys[ 1 ]-%param-product
                            %msg = new_message( id       = 'ZMCL_PORD_CRET'
                                                number   = '011'
                                                severity = if_abap_behv_message=>severity-error
                                   )  ) TO reported-zi_pord_cret.
        endif.

        if lv_vcnt gt 1.
            APPEND VALUE #( %cid = keys[ 1 ]-%cid
                            matnr = keys[ 1 ]-%param-product
                            %msg = new_message( id       = 'ZMCL_PORD_CRET'
                                                number   = '016'
                                                severity = if_abap_behv_message=>severity-information
                                                v1 = keys[ 1 ]-%param-product
                                   )  ) TO reported-zi_pord_cret.
        endif.
    endif.

    free : lt_head, lv_cuser, lv_uauth, ls_auth, lt_pver.
  ENDMETHOD.

  METHOD getplndata.
    if keys is not initial.
        data(lo_get_pln) = new zcl_pord_cret(  ).

        call method lo_get_pln->getplndata
          EXPORTING
            keys         = keys
          IMPORTING
            ep_data_head = data(lt_head)
            ep_data_bom  = data(lt_item)
          CHANGING
            mapped       = mapped
            failed       = failed
            reported     = reported.

        if lt_head is not initial.
            loop at lt_head into data(ls_head).
                INSERT VALUE #( stats = 'GET' head = CORRESPONDING #( ls_head ) ) INTO TABLE lhc_buffer=>mt_buff_head.
                clear : ls_head.
            endloop.
        endif.

        if lt_item is not initial.
            loop at lt_item into data(ls_item).
                INSERT VALUE #( stats = 'GET' item = CORRESPONDING #( ls_item ) ) INTO TABLE lhc_buffer=>mt_buff_item.
                clear : ls_item.
            endloop.
        endif.
    else.
        APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CRET'
                                            number   = '001'
                                            severity = if_abap_behv_message=>severity-error )   ) TO reported-zi_pord_cret.
    endif.

  ENDMETHOD.

  METHOD precheck_getplndata.
    if keys is not initial.
        if keys[ 1 ]-%param-plnord is initial.
            APPEND VALUE #( %cid = keys[ 1 ]-%cid ) to failed-zi_pord_cret.

            APPEND VALUE #( %cid = keys[ 1 ]-%cid
                            %msg = new_message_with_text(
                                     severity = if_abap_behv_message=>severity-error
                                     text     = |'Please Select atleast one Planned Order'|
                                   )  ) TO reported-zi_pord_cret  ##NO_TEXT.
        endif.
    endif.
  ENDMETHOD.

ENDCLASS.

CLASS lsc_zi_pord_cret DEFINITION INHERITING FROM cl_abap_behavior_saver.

  PROTECTED SECTION.

    METHODS save REDEFINITION.

    METHODS finalize REDEFINITION.

    METHODS check_before_save REDEFINITION.

    METHODS cleanup REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_zi_pord_cret IMPLEMENTATION.

  METHOD save.

    TYPES : ty_bom_dt_item_table type zdt_pord_cr_item,
            tt_bom_dt_item_table type standard table of zdt_pord_cr_item,
            ty_bom_dt_head_table type zdt_pord_cr_head,
            tt_bom_dt_head_table type standard table of zdt_pord_cr_head.

    data : lt_head_data type tt_bom_dt_head_table,
           ls_head_data type ty_bom_dt_head_table,
           lt_item_data type tt_bom_dt_item_table,
           ls_item_data type ty_bom_dt_item_table,
           ls_data type zi_pord_cret,
           lt_data type standard table of zi_pord_cret.

    if lhc_buffer=>mt_buff_head is not initial.
        loop at lhc_buffer=>mt_buff_head into data(ls_hstat).
            if ls_hstat-stats eq 'GET'.
                call method zcl_table_clear=>clean_pord_head_dt( ).
            endif.
            clear : ls_hstat.
        endloop.

        loop at lhc_buffer=>mt_buff_head into data(ls_head).
            if ls_head-stats eq 'GET'.
                ls_head_data = CORRESPONDING #( ls_head ).
                append : ls_head_data to lt_head_data.
                 clear : ls_head_data.
            endif.
            if ls_head-stats eq 'UPDT'.
*                MODIFY : zdt_pord_cr_head from @ls_head.
                 UPDATE zdt_pord_cr_head
                    set strlc = @ls_head-strlc,
                        costc = @ls_head-costc,
                        refor = @ls_head-refor,
                        menge = @ls_head-menge,
                        prver = @ls_head-prver
                  where sap_uuid eq @ls_head-sap_uuid
                    and matnr eq @ls_head-matnr.
            endif.
            clear : ls_head.
        endloop.

        if lt_head_data is not initial.
            INSERT ZDT_PORD_CR_HEAD from table @lt_head_data.
        endif.
    endif.

    if lhc_buffer=>mt_buff_item is not initial.
        loop at lhc_buffer=>mt_buff_item into data(ls_istat).
            if ls_istat-stats eq 'GET' or ls_istat-stats eq 'UPDT'.
                call method zcl_table_clear=>clean_pord_item_dt( ).
            endif.
            clear : ls_istat.
        endloop.

        loop at lhc_buffer=>mt_buff_item into data(ls_item).
            if ls_item-stats eq 'GET' or ls_item-stats eq 'UPDT'.

                ls_item_data = CORRESPONDING #( ls_item ).

                append : ls_item_data to lt_item_data.
                 clear : ls_item_data.
            endif.
            clear : ls_item.
        endloop.

        if lt_item_data is not initial.
            INSERT zdt_pord_cr_item from table @lt_item_data.
        endif.
    endif.

    if lhc_buffer=>mt_buff_mapp is not initial.
        loop at lhc_buffer=>mt_buff_mapp into data(ls_mapp).
            select *
              from zdt_pord_cr_head"#EC CI_ALL_FIELDS_NEEDED
               for all entries in @ls_mapp-ckey"#EC CI_FAE_LINES_ENSURED #EC CI_FAE_NO_LINES_OKSELECT
             where sap_uuid eq @ls_mapp-ckey-Sap_Uuid
               and matnr eq @ls_mapp-ckey-Matnr
              into table @lt_head_data.

            CONVERT KEY OF i_productionordertp
            FROM TEMPORARY VALUE #( %pid = ls_mapp-mapp-productionorder[ 1 ]-%pid
            %tmp = ls_mapp-mapp-productionorder[ 1 ]-%key )
            TO FINAL(ls_finalkey).

            loop at lt_head_data into ls_head_data.
                update zdt_pord_cr_head
                   set prdor = @ls_finalkey-ProductionOrder
                 where sap_uuid eq @ls_head_data-sap_uuid
                   and matnr eq @ls_head_data-matnr.

                    case ls_head_data-aucat.
                        WHEN 'NRM'.
                            APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CRET'
                                                                number   = '002'
                                                                severity = IF_ABAP_BEHV_MESSAGE=>severity-success
                                                                v1       = |Standard Order| ##NO_TEXT
                                                   ) ) to reported-zi_pord_cret.
                        WHEN 'NVM'.
                            APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CRET'
                                                                number   = '002'
                                                                severity = IF_ABAP_BEHV_MESSAGE=>severity-success
                                                                v1       = |Non Val Mat Order| ##NO_TEXT
                                                   ) ) to reported-zi_pord_cret.

                        WHEN 'RWK'.
                            APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CRET'
                                                                number   = '002'
                                                                severity = IF_ABAP_BEHV_MESSAGE=>severity-success
                                                                v1       = |Rework Order| ##NO_TEXT
                                                   ) ) to reported-zi_pord_cret.

                        WHEN 'DIS'.
                            APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CRET'
                                                                number   = '002'
                                                                severity = IF_ABAP_BEHV_MESSAGE=>severity-success
                                                                v1       = |Dismantle Order| ##NO_TEXT
                                                   ) ) to reported-zi_pord_cret.
                        WHEN 'PLN'.
                                 APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CRET'
                                                                     number   = '019'
                                                                     severity = IF_ABAP_BEHV_MESSAGE=>severity-success
                                                                     v1       = ls_finalkey-ProductionOrder
                                                                     v2       = ls_head_data-plnor
                                                        ) ) to reported-zi_pord_cret.
                    endcase.

                    APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CRET'
                                                        number   = '003'
                                                        severity = IF_ABAP_BEHV_MESSAGE=>severity-success
                                                        v1       = ls_finalkey-ProductionOrder
                                           ) ) to reported-zi_pord_cret.

                clear : ls_head_data.
            endloop.
        endloop.
    endif.



    free : lt_head_data, lt_item_data, ls_item.
  ENDMETHOD.

  METHOD finalize.
    TYPES : tt_map_early type response for mapped early i_productionordertp,
            tt_cret_read type table for action import zi_pord_cret~crtprdord.

    data : lt_mapped type tt_map_early,
           lt_keys type tt_cret_read.

    data(lo_addf) = new zcl_pord_cret(  ).

    if lhc_buffer=>mt_buff_mapp is not initial.
       loop at lhc_buffer=>mt_buff_mapp into data(ls_mapp).
           lt_mapped = CORRESPONDING #( ls_mapp-mapp ).
           lt_keys = CORRESPONDING #( ls_mapp-ckey ).

           if lt_keys is not initial.
                select *
                  from zdt_pord_cr_head
                   for all entries in @lt_keys
                 where sap_uuid eq @lt_keys-Sap_Uuid
                   and matnr eq @lt_keys-Matnr
                   and aucat ne 'PLN'
                  into table @data(lt_enty).

                select *
                  from zdt_pord_cr_head
                   for all entries in @lt_keys
                 where sap_uuid eq @lt_keys-Sap_Uuid
                   and matnr eq @lt_keys-Matnr
                   and aucat eq 'PLN'
                  into table @data(lt_pln_enty).

                data(ls_mapped) = lt_mapped-productionorder[ 1 ]-%key .

                if lt_enty is not initial.
                    loop at lt_enty into data(ls_enty).
                        case ls_enty-Aucat.
                            when 'NVM'.
                                if lt_mapped is not initial.
                                      MODIFY ENTITIES of I_ProductionOrderTP PRIVILEGED  ##EML_IN_LOOP_OK
                                      ENTITY ProductionOrder
                                      CREATE BY \_postingrule
                                      AUTO FILL CID FIELDS (    partnercontrollingobjecttype
                                                                eventbaseddistrrateinpercent
                                                                orderid
                                                                evtbsdpostingrulereceiver
                                                            )
                                      WITH VALUE #( (   %key-productionorder = ls_mapped-ProductionOrder "lt_mapped-productionorder[ 1 ]-ProductionOrder
                                                        %target = VALUE #(  (   %data = VALUE #(    partnercontrollingobjecttype     = 'KS'
                                                                                                    eventbaseddistrrateinpercent     = '100'
                                                                                                    orderid                          = ls_mapped-ProductionOrder
                                                                                                    evtbsdpostingrulereceiver        = ls_enty-costc   )  )   )
                                                 )  )
                                      FAILED FINAL(failed_postingrule)
                                      REPORTED FINAL(reported_postingrule)
                                      MAPPED FINAL(mapped_postingrule).
                                endif.
                            when 'RWK'.
                                 call method lo_addf->addfunc
                                   EXPORTING
                                     ip_mapped = lt_mapped
                                     ip_keys   = lt_keys.
                            when 'DIS'.
                                 call method lo_addf->addfunc
                                   EXPORTING
                                     ip_mapped = lt_mapped
                                     ip_keys   = lt_keys.
                            when 'SCR'.
                                 call method lo_addf->addfunc
                                   EXPORTING
                                     ip_mapped = lt_mapped
                                     ip_keys   = lt_keys.
                        endcase.

                        call method lo_addf->pord_rels
                          EXPORTING
                            ip_mapped = lt_mapped
                            ip_keys   = lt_keys
                          IMPORTING
                            ep_stat   = data(lv_stat)
                            ep_eror   = data(lt_eror).

                        if lv_stat ne 'REL' and lt_eror is not initial.
                            APPEND VALUE #( sap_uuid = ls_enty-sap_uuid
                                            matnr = ls_enty-matnr ) to failed-zi_pord_cret.
                            loop at lt_eror into data(ls_eror).
                                APPEND VALUE #( sap_uuid = ls_enty-sap_uuid
                                                matnr = ls_enty-matnr
                                                %msg = new_message( id       = ls_eror-msgid
                                                                    number   = ls_eror-msgno
                                                                    severity = COND #( WHEN ls_eror-msgty eq 'E' THEN if_abap_behv_message=>severity-error
                                                                                       ELSE if_abap_behv_message=>severity-none )
                                                                    v1       = ls_eror-msgv1
                                                                    v2       = ls_eror-msgv2
                                                                    v3       = ls_eror-msgv3
                                                                    v4       = ls_eror-msgv4
                                                       ) ) to reported-zi_pord_cret.
                            endloop.
                        endif.
                        clear : ls_enty, lv_stat.
                        free : lt_eror.
                    endloop.
                endif.

                if lt_pln_enty is not initial.
                    loop at lt_pln_enty into data(ls_pln_enty).
                        call method lo_addf->pord_rels
                          EXPORTING
                            ip_mapped = lt_mapped
                            ip_keys   = lt_keys
                          IMPORTING
                            ep_stat   = lv_stat
                            ep_eror   = lt_eror.

                        if lv_stat ne 'REL' and lt_eror is not initial.
                            APPEND VALUE #( sap_uuid = ls_enty-sap_uuid
                                            matnr = ls_enty-matnr ) to failed-zi_pord_cret.
                            loop at lt_eror into ls_eror.
                                APPEND VALUE #( sap_uuid = ls_enty-sap_uuid
                                                matnr = ls_enty-matnr
                                                %msg = new_message( id       = ls_eror-msgid
                                                                    number   = ls_eror-msgno
                                                                    severity = COND #( WHEN ls_eror-msgty eq 'E' THEN if_abap_behv_message=>severity-error
                                                                                       ELSE if_abap_behv_message=>severity-none )
                                                                    v1       = ls_eror-msgv1
                                                                    v2       = ls_eror-msgv2
                                                                    v3       = ls_eror-msgv3
                                                                    v4       = ls_eror-msgv4
                                                       ) ) to reported-zi_pord_cret.
                            endloop.
                        endif.
                    endloop.
                endif.
           endif.
           free : lt_mapped, lt_keys, lt_enty, lt_pln_enty, ls_mapped.
       endloop.
    endif.
  ENDMETHOD.

  METHOD check_before_save.
  ENDMETHOD.

  METHOD cleanup.
    free : lhc_buffer=>mt_buff_head,
           lhc_buffer=>mt_buff_item.
  ENDMETHOD.

  METHOD cleanup_finalize.
    free : lhc_buffer=>mt_buff_mapp,
           lhc_buffer=>mt_buff_head,
           lhc_buffer=>mt_buff_item.
  ENDMETHOD.

ENDCLASS.
