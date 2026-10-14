CLASS lhc_buffer DEFINITION.
  PUBLIC SECTION.

    TYPES : BEGIN OF ty_buff.
              INCLUDE TYPE zdt_gr_cret AS data.
    TYPES :   stats TYPE c LENGTH 6,
            END OF ty_buff.

    TYPES : BEGIN OF ty_buff_bom.
              INCLUDE TYPE zdt_gr_bom AS data.
    TYPES :   stats TYPE c LENGTH 6,
            END OF ty_buff_bom.

    TYPES : tt_buff TYPE TABLE OF ty_buff WITH DEFAULT KEY,
            tt_buff_bom type table of ty_buff_bom with default key.

    CLASS-DATA :    mt_buff TYPE tt_buff,
                    mt_buff_bom type tt_buff_bom.

ENDCLASS.


CLASS lhc_ZI_MDOC_CRET DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR zi_mdoc_cret RESULT result.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zi_mdoc_cret RESULT result.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR zi_mdoc_cret RESULT result.

    METHODS update FOR MODIFY
      IMPORTING entities FOR UPDATE zi_mdoc_cret.

    METHODS precheck_update FOR PRECHECK
      IMPORTING entities FOR UPDATE zi_mdoc_cret.

    METHODS read FOR READ
      IMPORTING keys FOR READ zi_mdoc_cret RESULT result.

    METHODS lock FOR LOCK
      IMPORTING keys FOR LOCK zi_mdoc_cret.

    METHODS getmdn FOR MODIFY
      IMPORTING keys FOR ACTION zi_mdoc_cret~getmdn.

    METHODS postgr FOR MODIFY
      IMPORTING keys FOR ACTION zi_mdoc_cret~postgr RESULT result.

    METHODS precheck_postgr FOR PRECHECK
      IMPORTING keys FOR ACTION zi_mdoc_cret~postgr.

    METHODS precheck_getmdn FOR PRECHECK
      IMPORTING keys FOR ACTION zi_mdoc_cret~getmdn.

    METHODS recalculatebom FOR MODIFY
      IMPORTING keys FOR ACTION zi_mdoc_cret~recalculatebom.

ENDCLASS.

CLASS lhc_ZI_MDOC_CRET IMPLEMENTATION.

  METHOD get_instance_features.
    if keys is not initial.
        READ ENTITIES OF ZI_MDOC_CRET IN LOCAL MODE
        ENTITY zi_mdoc_cret
        ALL FIELDS WITH CORRESPONDING #( keys )
        RESULT DATA(lt_enty).

        if lt_enty is not initial.
            result = VALUE #( for ls_enty in lt_enty ( %key-SapUuid = ls_enty-SapUuid
                                                       %key-GateNo = ls_enty-GateNo
                                                       %update = COND #( WHEN ls_enty-MatdocNo is not initial THEN if_abap_behv=>fc-o-disabled
                                                                         ELSE if_abap_behv=>fc-o-enabled )
                                                       %action-postgr = COND #( WHEN ls_enty-MatdocNo is not initial THEN if_abap_behv=>fc-o-disabled
                                                                                ELSE if_abap_behv=>fc-o-enabled )
                                                       %field-QtyAltUnit = COND #( WHEN ls_enty-MatGrp eq '55002' and ls_enty-Unit ne ls_enty-AltUnit THEN if_abap_behv=>fc-f-unrestricted
                                                                                   ELSE if_abap_behv=>fc-f-read_only ) ) ).
        endif.
    endif.
  ENDMETHOD.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD update.
    types : tt_action type table for action import zi_mdoc_bom~recalculatebom,
            ty_action type line of tt_action.

    data : lt_action type tt_action,
           ls_action type ty_action.

    if entities is not initial.
         select *
           from zdt_gr_cret
            for ALL ENTRIES IN @entities
          where sap_uuid = @entities-SapUuid
            and gate_no  = @entities-GateNo
           into table @data(lt_data).

          if lt_data is not initial.

              loop at entities into data(ls_enty).
                loop at lt_data into data(ls_data) where sap_uuid = ls_enty-SapUuid
                                                     and gate_no  = ls_enty-GateNo.

                       ls_data-actual_qty = COND #( WHEN ls_enty-%control-ActualQty = '01' THEN  ls_enty-ActualQty
                                                    ELSE ls_data-actual_qty ).

                       ls_data-qty_alt_unit = COND #( WHEN ls_enty-%control-QtyAltUnit = '01' THEN ls_enty-QtyAltUnit
                                                      ELSE COND #( WHEN ls_enty-%control-ActualQty = '01' and ls_data-unit ne ls_data-alt_unit THEN ( ls_enty-ActualQty * ls_data-factor )
                                                                   ELSE ls_data-qty_alt_unit ) ).

                       ls_data-qty_alt_unit = CEIL( ls_data-qty_alt_unit ).

                       ls_data-total_amount = ( ls_data-actual_qty * ls_data-net_amount ).

                       modify : lt_data from ls_data.

                       INSERT VALUE #( stats = 'UPDT' data = CORRESPONDING #( ls_data ) ) INTO TABLE lhc_buffer=>mt_buff.

                       ls_action-%param = CORRESPONDING #( ls_data ).
                       ls_action-%param-bm_material = ls_data-material.

                       append : ls_action to lt_action.
                        clear : ls_action.

*                      MODIFY ENTITIES OF ZI_MDOC_BOM
*                      ENTITY zi_mdoc_bom
*                      EXECUTE recalculateBom
*                      FROM VALUE #( ( %param = CORRESPONDING #( ls_data ) ) ).

                    clear : ls_data.
                endloop.
                clear : ls_enty.
              endloop.

              MODIFY ENTITIES OF ZI_MDOC_BOM
              ENTITY zi_mdoc_bom
              EXECUTE recalculateBom
              FROM lt_action
              MAPPED DATA(lt_mapped)
              FAILED DATA(lt_failed)
              REPORTED DATA(lt_reported).
          endif.
      endif.

      free : lt_action, lt_mapped, lt_failed, lt_reported, lt_data.
  ENDMETHOD.

  METHOD precheck_update.
    data : lv_up_lim type p length 13 decimals 3,
           lv_low_lim type p length 13 decimals 3,
           lv_tole_f type p length 13 decimals 3,
           lv_qty_alt type p length 13 decimals 3.

  if entities is not initial.
     select *
       from zi_mdoc_cret "#EC CI_ALL_FIELDS_NEEDED
        for ALL ENTRIES IN @entities
      where SapUuid = @entities-SapUuid
        and GateNo  = @entities-GateNo
       into table @data(lt_data).

      loop at entities into data(ls_enty).
        loop at lt_data into data(ls_data) where SapUuid = ls_enty-SapUuid
                                             and GateNo  = ls_enty-GateNo.
            if ls_enty-%control-ActualQty = '01'.
               if ls_enty-ActualQty gt ls_data-SchOpenQty.
                  failed-zi_mdoc_cret = VALUE #( ( %key = ls_enty-%key ) ).

                  reported-zi_mdoc_cret = VALUE #( ( %msg = new_message(
                                                              id       = 'ZMCL_MDOC_CRET'
                                                              number   = '012'
                                                              severity = if_abap_behv_message=>severity-error
                                                              v1       = ls_enty-GateNo
                                                              v2       = ls_data-Material
*                                                              v3       =
*                                                              v4       =
                                                            ) ) ).
               endif.

               if ls_enty-ActualQty gt ls_data-DelNoteQty.
                  failed-zi_mdoc_cret = VALUE #( ( %key = ls_enty-%key ) ).

                  reported-zi_mdoc_cret = VALUE #( ( %msg = new_message(
                                                              id       = 'ZMCL_MDOC_CRET'
                                                              number   = '014'
                                                              severity = if_abap_behv_message=>severity-error
                                                              v1       = ls_enty-GateNo
                                                              v2       = ls_data-Material
*                                                              v3       =
*                                                              v4       =
                                                            ) ) ).
               endif.
            endif.

            if ls_enty-%control-ActualQty eq '01' and
               ls_enty-%control-QtyAltUnit eq '01'.
                if ls_data-MatGrp eq '55002'.
                    select
                    single *
                      from zmat_tole
                     where matnr eq @ls_data-Material
                      into @data(ls_tole).

                    if ls_tole is not initial.
                        lv_qty_alt = ls_enty-ActualQty * ls_data-Factor.

                        lv_tole_f = lv_qty_alt * ( ls_tole-menge_nos / 100 ).

*                        lv_up_lim = ls_data-QtyAltUnit + ls_data-QtyAltUnit * lv_tole_f.
*                        lv_low_lim = ls_data-QtyAltUnit - ls_data-QtyAltUnit * lv_tole_f.

                        lv_up_lim = CEIL( lv_qty_alt + lv_tole_f ).
                        lv_low_lim = CEIL( lv_qty_alt - lv_tole_f ).

                        if ls_enty-QtyAltUnit lt lv_low_lim or ls_enty-QtyAltUnit gt lv_up_lim.
                          failed-zi_mdoc_cret = VALUE #( ( %key = ls_enty-%key ) ).

                          reported-zi_mdoc_cret = VALUE #( ( %msg = new_message(    id       = 'ZMCL_MDOC_CRET'
                                                                                    number   = '016'
                                                                                    severity = if_abap_behv_message=>severity-error
                                                                                    v1       = ls_data-Material
                                                                                    v2       = lv_low_lim
                                                                                    v3       = lv_up_lim  ) ) ).
                        endif.

                    elseif ls_tole is initial.
                          failed-zi_mdoc_cret = VALUE #( ( %key = ls_enty-%key ) ).

                          reported-zi_mdoc_cret = VALUE #( ( %msg = new_message(    id       = 'ZMCL_MDOC_CRET'
                                                                                    number   = '017'
                                                                                    severity = if_abap_behv_message=>severity-error
                                                                                    v1       = ls_data-Material ) ) ).
                    endif.
                endif.
            elseif ls_enty-%control-QtyAltUnit eq '01'.
                if ls_data-MatGrp eq '55002'.
                    select
                    single *
                      from zmat_tole
                     where matnr eq @ls_data-Material
                      into @ls_tole.

                    if ls_tole is not initial.
*                        lv_tole_f = ls_data-QtyAltUnit * CEIL( ls_tole-menge_nos / 100 ). "Ceiling Round Up

                        lv_tole_f = ls_data-QtyAltUnit * ( ls_tole-menge_nos / 100 ).

*                        lv_up_lim = ls_data-QtyAltUnit + ls_data-QtyAltUnit * lv_tole_f.
*                        lv_low_lim = ls_data-QtyAltUnit - ls_data-QtyAltUnit * lv_tole_f.

                        lv_up_lim = CEIL( ls_data-QtyAltUnit + lv_tole_f ).
                        lv_low_lim = CEIL( ls_data-QtyAltUnit - lv_tole_f ).

                        if ls_enty-QtyAltUnit lt lv_low_lim or ls_enty-QtyAltUnit gt lv_up_lim.
                          failed-zi_mdoc_cret = VALUE #( ( %key = ls_enty-%key ) ).

                          reported-zi_mdoc_cret = VALUE #( ( %msg = new_message(    id       = 'ZMCL_MDOC_CRET'
                                                                                    number   = '016'
                                                                                    severity = if_abap_behv_message=>severity-error
                                                                                    v1       = ls_data-Material
                                                                                    v2       = lv_low_lim
                                                                                    v3       = lv_up_lim  ) ) ).
                        endif.
                    elseif ls_tole is initial.
                          failed-zi_mdoc_cret = VALUE #( ( %key = ls_enty-%key ) ).

                          reported-zi_mdoc_cret = VALUE #( ( %msg = new_message(    id       = 'ZMCL_MDOC_CRET'
                                                                                    number   = '017'
                                                                                    severity = if_abap_behv_message=>severity-error
                                                                                    v1       = ls_data-Material ) ) ).
                    endif.
                endif.

                clear : ls_tole, lv_up_lim, lv_low_lim, lv_tole_f, lv_qty_alt.
            endif.
            clear : ls_data.
        endloop.
        clear : ls_enty.
      endloop.
  endif.
  Free : lt_data.

  ENDMETHOD.

  METHOD read.
    if keys is not initial.
       select *
         from zi_mdoc_cret
          for ALL ENTRIES IN @keys
        where SapUuid = @keys-SapUuid
          and GateNo  = @keys-GateNo
         into table @data(lt_read).

       if lt_read is not initial.
          result = CORRESPONDING #( DEEP lt_read ).
       endif.
    endif.

    FREE : lt_read.

  ENDMETHOD.

  METHOD lock.
  ENDMETHOD.

  METHOD getmdn.
    if keys is not initial.
        data(lo_get) = new zcl_mdoc_cret(  ).

        call method lo_get->getmdn
          EXPORTING
            keys     = keys
          IMPORTING
            ep_tabl  = data(lt_tabl)
            ep_bom   = data(lt_bom)
          CHANGING
            mapped   = mapped
            failed   = failed
            reported = reported.

         if lt_tabl is not initial.
            loop at lt_tabl into data(ls_tabl).
             INSERT VALUE #( stats = 'GETDAT' data = CORRESPONDING #( ls_tabl ) ) INTO TABLE lhc_buffer=>mt_buff.
             clear : ls_tabl.
            endloop.
         endif.

         if lt_bom is not initial.
            loop at lt_bom into data(ls_bom).
                INSERT VALUE #( stats = 'GETDAT' data = CORRESPONDING #( ls_bom ) ) INTO TABLE lhc_buffer=>mt_buff_bom.
                clear : ls_tabl.
            endloop.
         endif.
    endif.
    free : lt_tabl.
  ENDMETHOD.

  METHOD postgr.

    DATA(lo_post) = NEW zcl_mdoc_cret(  ).

    IF keys IS NOT INITIAL.

      CALL METHOD lo_post->postgr
        EXPORTING
          keys     = keys
        IMPORTING
          ep_tabl  = data(record)
          error    = data(lt_error)
          err_tab  = data(lt_err_tab)
        CHANGING
          result   = result
          mapped   = mapped
          failed   = failed
          reported = reported .

      if lt_error is initial and lt_err_tab is initial.
          IF record IS NOT INITIAL.
            LOOP AT record INTO DATA(wa_creat).
                INSERT VALUE #( stats = 'POSTGR' data = CORRESPONDING #( wa_creat ) ) INTO TABLE lhc_buffer=>mt_buff.
            ENDLOOP.
          ENDIF.
      elseif lt_error is not initial or lt_err_tab is not initial.
            loop at lt_err_tab into data(ls_err_tab).
                APPEND VALUE #( %msg = new_message( id       = ls_err_tab-msgid
                                                    number   = ls_err_tab-msgno
                                                    severity = if_abap_behv_message=>severity-error
                                                    v1       = ls_err_tab-msgv1
                                                    v2       = ls_err_tab-msgv2
                                                    v3       = ls_err_tab-msgv3
                                                    v4       = ls_err_tab-msgv4 ) ) to reported-zi_mdoc_cret.
                clear : ls_err_tab.
            endloop.
      endif.
    ELSE.
      IF keys IS INITIAL.
        APPEND VALUE #( %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error ##NO_TEXT
                                               text     = |Please Select atleast 1 Line| )
                     ) TO reported-zi_mdoc_cret.
      ENDIF.
    ENDIF.

    free : lt_error, lt_err_tab, record.
  ENDMETHOD.

  METHOD precheck_postgr.

    types : begin of ty_bom_input,
                fgmat type matnr,
                plant type werks_d,
            end of ty_bom_input,
            tt_bom_input type standard table of ty_bom_input with default key.

    data : it_tabl type standard table of zi_mdoc_cret with default key,
           lv_kcnt type i,
           lv_gcnt type i,
           lt_eror type string_table,
           lt_temp type stANDARD TABLE OF zdt_gate_entry,
           lt_gdat type staNDARD TABLE OF zdt_gate_entry,
           lt_keys type table for action import zi_mdoc_cret~postgr,
           ls_bom_inpt type ty_bom_input,
           lt_bom_inpt type tt_bom_input.

    data : lv_bquan type menge_d,
           lv_blqty type menge_d,
           lv_compo type matnr,
           lv_ebeln type ebeln,
           lv_ebelp type ebelp,
           lv_mat_otol type p length 3 decimals 1,
           lv_mat_utol type p length 3 decimals 1.

    data : lv_up_lim type p length 13 decimals 3,
           lv_low_lim type p length 13 decimals 3,
           lv_tole_f type p length 13 decimals 3,
           lv_qty_alt type p length 13 decimals 3.

    data(lv_user) = cl_abap_context_info=>get_user_technical_name( ).

    if keys is not initial.
       select *
         from zi_mdoc_cret
          for all entries in @keys
        where GateNo    eq @keys-GateNo
          and SapUuid   eq @keys-SapUuid
          and DisplayBy eq @lv_user
         into table @it_tabl.

       if it_tabl is not initial.
            select *
              from zdt_gr_cret
               for all entries in @it_tabl
             where sap_uuid eq @it_tabl-SapUuid
               and gate_no eq @it_tabl-GateNo
              into table @data(it_dtab).

            select *
              from zi_mdoc_bom
               for all entries in @it_tabl
             where FgUuid eq @it_tabl-SapUuid
               and Fgmaterial eq @it_tabl-Material
              into table @data(lt_bom_tabl).

            select PurchaseOrder,
                   PurchaseOrderItem,
                   OverdelivTolrtdLmtRatioInPct,
                   UnderdelivTolrtdLmtRatioInPct
              from I_PURCHASEORDERITEMAPI01
               for all entries in @it_tabl
             where PurchaseOrder eq @it_tabl-PurordNo
               and PurchaseOrderItem eq @it_tabl-PurordItem
              into table @data(lt_pord_tol).

            if lt_pord_tol is initial.
                select  SchedulingAgreement,
                        SchedulingAgreementItem,
                        UnderdelivTolrtdLmtRatioInPct,
                        OverdelivTolrtdLmtRatioInPct
                  from I_SCHEDGAGRMTITMAPI01
                   for all entries in @it_tabl
                 where SchedulingAgreement eq @it_tabl-PurordNo
                   and SchedulingAgreementItem eq @it_tabl-PurordItem
                  into table @data(lt_schd_tol).
            endif.
       endif.

       lv_kcnt = lines( keys ).

       insert lines of keys into table lt_keys.

       if lt_keys is not initial.
          delete ADJACENT DUPLICATES FROM lt_keys COMPARING GateNo.
       endif.

       loop at lt_keys into data(ls_key).

            select *
              from zdt_gate_entry
             where gate_no = @ls_key-GateNo
              into table @lt_temp.

            if lt_gdat is initial.
               insert lines of lt_temp into table lt_gdat.
            elseif lt_gdat is not initial.
               append lines of lt_temp to lt_gdat.
            endif.

            clear : ls_key.
           free : lt_temp.
       endloop.

        if lt_gdat is not initial.
           lv_gcnt = lines( lt_gdat ).

           if lv_kcnt eq lv_gcnt.
               if it_tabl is not initial.
                  loop at it_tabl into data(wa_tabl).
                    read table lt_gdat into data(ls_gdat) with key gate_no = wa_tabl-GateNo
                                                                   purord_no = wa_tabl-PurordNo
                                                                   purord_item = wa_tabl-PurordItem.

                    read table lt_pord_tol into data(ls_pord_tol) with key PurchaseOrder = wa_tabl-PurordNo
                                                                           PurchaseOrderItem = wa_tabl-PurordItem.

                    if ls_pord_tol is initial.
                        read table lt_schd_tol into data(ls_schd_tol) with key SchedulingAgreement = wa_tabl-PurordNo
                                                                               SchedulingAgreementItem = wa_tabl-PurordItem.
                        lv_mat_otol = ls_schd_tol-OverdelivTolrtdLmtRatioInPct.
                        lv_mat_utol = ls_schd_tol-UnderdelivTolrtdLmtRatioInPct.
                    elseif ls_pord_tol is not initial.
                        lv_mat_otol = ls_pord_tol-OverdelivTolrtdLmtRatioInPct.
                        lv_mat_utol = ls_pord_tol-UnderdelivTolrtdLmtRatioInPct.
                    endif.

                    read table keys into data(ls_keys) with key GateNo = wa_tabl-GateNo.

                    if lv_mat_otol eq 0.
                        if wa_tabl-DelNoteQty gt wa_tabl-SchOpenQty.

                              APPEND VALUE #( %key = ls_keys-%key ) to failed-zi_mdoc_cret.
                              APPEND VALUE #( %msg = new_message(   id       = 'ZMCL_MDOC_CRET'
                                                                    number   = '002'
                                                                    severity = if_abap_behv_message=>severity-error
                                                                    v1       = wa_tabl-GateNo
                                                                    v2       = wa_tabl-material )
                                    ) TO reported-zi_mdoc_cret.
                        endif.
                    elseif lv_mat_otol gt 0.
                        if wa_tabl-MatGrp ne '55002' and wa_tabl-MatGrp ne '55003'.
                            if wa_tabl-DelNoteQty gt wa_tabl-SchOpenQty.

                                  APPEND VALUE #( %key = ls_keys-%key ) to failed-zi_mdoc_cret.
                                  APPEND VALUE #( %msg = new_message(   id       = 'ZMCL_MDOC_CRET'
                                                                        number   = '002'
                                                                        severity = if_abap_behv_message=>severity-error
                                                                        v1       = wa_tabl-GateNo
                                                                        v2       = wa_tabl-material )
                                        ) TO reported-zi_mdoc_cret.
                            endif.
                        endif.
                    endif.

                    if wa_tabl-ActualQty gt wa_tabl-DelNoteQty.
                          APPEND VALUE #( %key = ls_keys-%key ) to failed-zi_mdoc_cret.
                          APPEND VALUE #( %msg = new_message(   id       = 'ZMCL_MDOC_CRET'
                                                                number   = '014'
                                                                severity = if_abap_behv_message=>severity-error
                                                                v1       = wa_tabl-GateNo
                                                                v2       = wa_tabl-material )
                                ) TO reported-zi_mdoc_cret.
                    endif.

                    data(lv_bom_flag) = zcl_mdoc_cret=>check_bom( ip_tabl = wa_tabl ).

                    if lv_bom_flag eq 'X'.
                          APPEND VALUE #( %key = ls_keys-%key ) to failed-zi_mdoc_cret.

                          APPEND VALUE #(
                                            %key = ls_keys-%key
                                            %msg = new_message(   id       = 'ZMCL_MDOC_CRET'
                                                                  number   = '011'
                                                                  severity = if_abap_behv_message=>severity-error
                                                                  v1       = wa_tabl-PurordNo
                                                                  v2       = wa_tabl-PurordItem )
                                ) TO reported-zi_mdoc_cret.
                    endif.

                    if wa_tabl-StatInd eq 'X' or ls_gdat-stat_ind eq 'X'.

                          APPEND VALUE #( %key = ls_keys-%key ) to failed-zi_mdoc_cret.

                          APPEND VALUE #(
                                            %key = ls_keys-%key
                                            %msg = new_message(   id       = 'ZMCL_MDOC_CRET'
                                                                  number   = '003'
                                                                  severity = if_abap_behv_message=>severity-error
                                                                  v1       = wa_tabl-gateno )
                                ) TO reported-zi_mdoc_cret.


                    endif.
                    if ls_gdat is not initial.
                        if ls_gdat-matdoc_no is not initial.
                          data(lv_flag) = zcl_mdoc_cret=>check_mcnl( ip_mblnr = ls_gdat-matdoc_no ip_mjahr = CONV #( ls_gdat-matdoc_yr ) ).

                          if lv_flag eq space.
                              APPEND VALUE #( %key = ls_keys-%key ) to failed-zi_mdoc_cret.

                              APPEND VALUE #( %msg = new_message(   id       = 'ZMCL_MDOC_CRET'
                                                                    number   = '004'
                                                                    severity = if_abap_behv_message=>severity-error
                                                                    v1       = ls_gdat-matdoc_no
                                                                    v2       = ls_gdat-gate_no )
                                    ) TO reported-zi_mdoc_cret.
                          endif.

                          clear : lv_flag.
                        endif.
                    endif.

                    if lt_bom_tabl is not initial.
                        ls_bom_inpt-fgmat = wa_tabl-Material.
                        ls_bom_inpt-plant = wa_tabl-Plant.

                        data(lt_bom_data) = zcl_mdoc_cret=>get_bom_data( ip_data = ls_bom_inpt ).

                        loop at lt_bom_data into data(ls_bom_data) where BOMHdrRootMatlHierNode = wa_tabl-Material.
                            lv_bquan = wa_tabl-ActualQty * ls_bom_data-ComponentQuantityInCompUoM. "ls_bom_data-BillOfMaterialItemQuantity.

                            if lv_bquan gt 0 .
                                loop at lt_bom_tabl into data(ls_bom_tabl) where Material eq ls_bom_data-BillOfMaterialComponent
                                                                             and Fgmaterial eq ls_bom_data-BOMHdrRootMatlHierNode
                                                                             and PurordNo eq wa_tabl-PurordNo
                                                                             and PurordItem eq wa_tabl-PurordItem.
                                    lv_blqty = lv_blqty + ls_bom_tabl-BomQty.
                                    lv_compo = ls_bom_tabl-Material.
                                    clear : ls_bom_tabl.
                                endloop.
                            elseif lv_bquan lt 0.
                                loop at lt_bom_tabl into ls_bom_tabl where Material eq ls_bom_data-BillOfMaterialComponent
                                                                       and Fgmaterial eq ls_bom_data-BOMHdrRootMatlHierNode.
                                    lv_blqty = lv_blqty + ls_bom_tabl-BomQty.
                                    lv_compo = ls_bom_tabl-Material.
                                    clear : ls_bom_tabl.
                                endloop.
                            endif.

                            if lv_bquan ne lv_blqty.
                              APPEND VALUE #( %key = ls_keys-%key ) to failed-zi_mdoc_cret.

                              APPEND VALUE #( %msg = new_message(   id       = 'ZMCL_MDOC_CRET'
                                                                    number   = '013'
                                                                    severity = if_abap_behv_message=>severity-error
                                                                    v1       = lv_bquan
                                                                    v2       = lv_compo
                                                                    v3       = lv_blqty
                                                                    v4       = |{ wa_tabl-PurordNo } - { wa_tabl-PurordItem }| )   ) TO reported-zi_mdoc_cret.
                            endif.
                            clear : lv_bquan, lv_blqty, ls_bom_data, lv_compo.
                        endloop.
                    endif.

                    if wa_tabl-MatGrp eq '55002'.
                        if  wa_tabl-Unit ne wa_tabl-AltUnit and
                            wa_tabl-QtyAltUnit eq 0 or wa_tabl-QtyAltUnit is initial.
                            APPEND VALUE #( %key = ls_keys-%key ) to failed-zi_mdoc_cret.

                            APPEND VALUE #( %msg = new_message(     id       = 'ZMCL_MDOC_CRET'
                                                                    number   = '015'
                                                                    severity = if_abap_behv_message=>severity-error )   ) TO reported-zi_mdoc_cret.
                        endif.
                    endif.

                    if wa_tabl-MatGrp eq '55002'.
                        if wa_tabl-Unit ne wa_tabl-AltUnit.

                            read table it_dtab into data(wa_dtab) with key sap_uuid = wa_tabl-SapUuid
                                                                           gate_no  = wa_tabl-GateNo.

                            if wa_dtab is not initial.
                                select
                                single *
                                  from zmat_tole
                                 where matnr eq @wa_dtab-material
                                  into @data(ls_tole).

                                if ls_tole is not initial.

                                    lv_tole_f = wa_dtab-qty_alt_unit * ( ls_tole-menge_nos / 100 ).

*                                    lv_up_lim = ls_data-QtyAltUnit + ls_data-QtyAltUnit * lv_tole_f.
*                                    lv_low_lim = ls_data-QtyAltUnit - ls_data-QtyAltUnit * lv_tole_f.

                                    lv_up_lim = CEIL( wa_dtab-qty_alt_unit + lv_tole_f ).
                                    lv_low_lim = CEIL( wa_dtab-qty_alt_unit - lv_tole_f ).

                                    if wa_dtab-qty_alt_unit lt lv_low_lim or wa_dtab-qty_alt_unit gt lv_up_lim.
                                      APPEND VALUE #( %key = ls_keys-%key ) to failed-zi_mdoc_cret.

                                      reported-zi_mdoc_cret = VALUE #( ( %msg = new_message(    id       = 'ZMCL_MDOC_CRET'
                                                                                                number   = '016'
                                                                                                severity = if_abap_behv_message=>severity-error
                                                                                                v1       = wa_dtab-Material
                                                                                                v2       = lv_low_lim
                                                                                                v3       = lv_up_lim  ) ) ).
                                    endif.

                                elseif ls_tole is initial.
                                      APPEND VALUE #( %key = ls_keys-%key ) to failed-zi_mdoc_cret.

                                      reported-zi_mdoc_cret = VALUE #( ( %msg = new_message(    id       = 'ZMCL_MDOC_CRET'
                                                                                                number   = '017'
                                                                                                severity = if_abap_behv_message=>severity-error
                                                                                                v1       = wa_dtab-Material ) ) ).
                                endif.
                            endif.
                        endif.
                    endif.
                    clear : ls_gdat, wa_tabl, lv_bom_flag, ls_bom_inpt.
                     free : lt_bom_data.
                  endloop.
               endif.
           elseif lv_kcnt ne lv_gcnt.
                      APPEND VALUE #( %key = ls_keys-%key ) to failed-zi_mdoc_cret.

                      APPEND VALUE #( %msg = new_message(   id       = 'ZMCL_MDOC_CRET'
                                                            number   = '005'
                                                            severity = if_abap_behv_message=>severity-error )
                            ) TO reported-zi_mdoc_cret.
           endif.
         endif.

    else.

          APPEND VALUE #( %msg = new_message(   id       = 'ZMCL_MDOC_CRET'
                                                number   = '006'
                                                severity = if_abap_behv_message=>severity-error )
                ) TO reported-zi_mdoc_cret.
    endif.
    Free : it_tabl, lt_gdat, lt_eror, lt_keys, lt_bom_data, lt_bom_tabl.
    clear : lv_kcnt, lv_gcnt, lv_user.

  ENDMETHOD.

  METHOD precheck_getmdn.

  TYPES : BEGIN OF ty_keys,
              mdnno TYPE c LENGTH 10,
              gatno TYPE c LENGTH 10,
            END OF ty_keys.

    DATA : wa_keys TYPE ty_keys,
           it_keys TYPE STANDARD TABLE OF ty_keys.

    data(lv_user) = cl_abap_context_info=>get_user_technical_name( ).

    free : it_keys.

    IF keys IS NOT INITIAL.
      loop at keys into data(ls_keys).
        wa_keys-gatno = ls_keys-%param-gatno.
        wa_keys-mdnno = ls_keys-%param-mdnno.

        append : wa_keys to it_keys.
         clear : ls_keys, wa_keys.
      endloop.

      read table it_keys into wa_keys index 1.

      if wa_keys-gatno is not initial.
          select *
            from zdt_gr_cret
           where gate_no eq @wa_keys-gatno
             and stat_ind eq ''
            into table @data(lt_gate).

      elseif wa_keys-mdnno is not initial.
          select *
            from zdt_gr_cret
           where mdn_no  eq @wa_keys-mdnno
             and stat_ind eq ''
            into table @lt_gate.
      endif.

      clear : wa_keys.

      if lt_gate is not initial.
         read table lt_gate into data(ls_gate) index 1."#EC CI_NOORDER
        if ls_gate-gate_no eq keys[ 1 ]-%param-gatno or ls_gate-mdn_no eq keys[ 1 ]-%param-mdnno.
            if ls_gate-matdoc_no is initial and ls_gate-created_by ne lv_user.
                TRY.
                    data(lv_gate_uname) = cl_abap_context_info=>get_user_formatted_name( iv_buser = ls_gate-created_by ).
                  CATCH cx_abap_context_info_error into data(lx_context_error).
                    data(exception_message) = cl_message_helper=>get_latest_t100_exception( lx_context_error )->if_message~get_longtext( ).
                    "handle exception
                ENDTRY.

                data(lv_flag) = zcl_mdoc_cret=>time_out( ip_gtime = ls_gate-created_at ).

                if lv_flag eq 'X'.

                      read table it_keys into wa_keys index 1.

                      if wa_keys-gatno is not initial.
                          select *
                            from zdt_gate_entry
                           where gate_no eq @wa_keys-gatno
                             and stat_ind eq ''
                            into table @data(lt_gdat).

                      elseif wa_keys-mdnno is not initial.
                          select *
                            from zdt_gate_entry
                           where mdn_no  eq @wa_keys-mdnno
                             and stat_ind eq ''
                            into table @lt_gdat.
                      endif.

                      clear : wa_keys.

                    if lt_gdat is not initial.
                        loop at lt_gdat into data(ls_gdat).
                            if ls_gdat-matdoc_no is initial.
                             APPEND VALUE #( %cid = keys[ 1 ]-%cid ) to failed-zi_mdoc_cret.

                              APPEND VALUE #(   %cid = keys[ 1 ]-%cid
                                                %msg = new_message(   id       = 'ZMCL_MDOC_CRET'
                                                                      number   = '007'
                                                                      severity = if_abap_behv_message=>severity-error
                                                                      v1       = lv_gate_uname "ls_gate-ernam
                                                                      v2       = ls_gdat-gate_no )
                                    ) TO reported-zi_mdoc_cret.


                            endif.
                            clear : ls_gdat.
                        endloop.
                    elseif lt_gdat is initial.
                              APPEND VALUE #( %cid = keys[ 1 ]-%cid ) to failed-zi_mdoc_cret.

                              APPEND VALUE #( %cid = keys[ 1 ]-%cid
                                              %msg = new_message(   id       = 'ZMCL_MDOC_CRET'
                                                                    number   = '007'
                                                                    severity = if_abap_behv_message=>severity-error
                                                                    v1       = lv_gate_uname "ls_gate-ernam
                                                                    v2       = ls_gate-gate_no )
                                    ) TO reported-zi_mdoc_cret.

                    endif.
                endif.
*             elseif ls_gate-matdoc_no is not initial.
*                data(lv_flag_mcnl) = zcl_mdoc_cret=>check_mcnl( ip_mblnr = ls_gate-matdoc_no ip_mjahr = CONV #( ls_gate-matdoc_yr ) ).
*
*                if lv_flag_mcnl eq space.
*
*                      APPEND VALUE #( %cid = keys[ 1 ]-%cid ) to failed-zi_mdoc_cret.
*
*                      APPEND VALUE #( %cid = keys[ 1 ]-%cid
*                                      %msg = new_message(   id       = 'ZMCL_MDOC_CRET'
*                                                            number   = '004'
*                                                            severity = if_abap_behv_message=>severity-error
*                                                            v1       = ls_gate-matdoc_no "ls_gate-ernam
*                                                            v2       = ls_gate-gate_no )
*                            ) TO reported-zi_mdoc_cret.
*
*                endif.
            endif.
         endif.
*      elseif lt_gate is initial.
*          APPEND VALUE #( %cid = keys[ 1 ]-%cid ) to failed-zi_mdoc_cret.
*
*          APPEND VALUE #( %cid = keys[ 1 ]-%cid
*                          %msg = new_message(   id       = 'ZMCL_MDOC_CRET'
*                                                number   = '003'
*                                                severity = if_abap_behv_message=>severity-error
*                                                v1       = COND #( WHEN keys[ 1 ]-%param-gatno is not initial THEN keys[ 1 ]-%param-gatno
*                                                                   ELSE keys[ 1 ]-%param-mdnno  ) ) ) TO reported-zi_mdoc_cret.
      endif.
    endif.
    clear : ls_gate, wa_keys,lv_flag, lv_gate_uname.
    FREE : lt_gdat,lt_gate.
  ENDMETHOD.

  METHOD recalculateBom.
    if keys is not initial.
        data(lo_rbom) = new zcl_mdoc_cret(  ).

        call method lo_rbom->recalculatebom
          EXPORTING
            keys     = keys
          IMPORTING
            ep_tabl  = data(lt_tabl)
          CHANGING
            mapped   = mapped
            failed   = failed
            reported = reported .
    endif.
  ENDMETHOD.

ENDCLASS.

CLASS lsc_ZI_MDOC_CRET DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS finalize REDEFINITION.

    METHODS check_before_save REDEFINITION.

    METHODS save REDEFINITION.

    METHODS cleanup REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_ZI_MDOC_CRET IMPLEMENTATION.

  METHOD finalize.
  ENDMETHOD.

  METHOD check_before_save.
  ENDMETHOD.

  METHOD save.
    types : ty_gr_cret type zdt_gr_cret,
            tt_gr_cret type standard table of zdt_gr_cret with default key,
            ty_gr_bom type zdt_gr_bom,
            tt_gr_bom type standard table of zdt_gr_bom with default key.

    TYPES: BEGIN OF ty_mdoc,
             mblnr TYPE I_MaterialDocumentHeader_2-MaterialDocument,
             mjahr TYPE I_MaterialDocumentHeader_2-MaterialDocumentYear,
           END OF ty_mdoc.

    data : ls_tabl type ty_gr_cret,
           lt_tabl type tt_gr_cret,
           ls_bom_tabl type ty_gr_bom,
           lt_bom_tabl type tt_gr_bom,
           wa_mdoc  type ty_mdoc,
           it_mdoc  type STANDARD TABLE OF ty_mdoc with default key.

    if lhc_buffer=>mt_buff is not initial.
        loop at lhc_buffer=>mt_buff into data(ls_clean).
            if ls_clean-stats = 'GETDAT'.
              call method zcl_clear_table=>clean_gr_cret_dt(  ).
            endif.
            clear : ls_clean.
        endloop.

        loop at lhc_buffer=>mt_buff into data(ls_buff).
            if ls_buff-stats = 'GETDAT'.
               ls_tabl = ls_buff.
               append : ls_tabl to lt_tabl.
                clear : ls_tabl,ls_buff.
            endif.

            if ls_buff-stats = 'UPDT'.
                UPDATE zdt_gr_cret
                   SET actual_qty = @ls_buff-actual_qty,
                       qty_alt_unit = @ls_buff-qty_alt_unit
                 WHERE sap_uuid = @ls_buff-sap_uuid
                   AND gate_no  = @ls_buff-gate_no.
            endif.

        endloop.

        if lt_tabl is not initial.
           insert zdt_gr_cret from table @lt_tabl.
        endif.

        Loop at lhc_buffer=>mt_buff into ls_buff.
            if ls_buff-stats = 'POSTGR'.

               GET TIME STAMP FIELD ls_buff-created_at.

               select
               single *
                 from zdt_gate_entry "#EC CI_ALL_FIELDS_NEEDED
                where gate_no     = @ls_buff-gate_no
                  and purord_no   = @ls_buff-purord_no
                  and purord_item = @ls_buff-purord_item
                 into @data(ls_gate)."#EC WARNOK

                 update zdt_gate_entry
                    set matdoc_no   = @ls_buff-matdoc_no,
                        matdoc_yr   = @ls_buff-matdoc_yr,
                        matdoc_item = @ls_buff-matdoc_item,
                        quantity    = @ls_buff-actual_qty,
                        unit        = @ls_buff-del_note_unit
                  where sap_uuid    = @ls_gate-sap_uuid
                    and gate_no     = @ls_gate-gate_no
                    and purord_no   = @ls_gate-purord_no
                    and purord_item = @ls_gate-purord_item.

                 update zdt_gr_cret
                    set matdoc_no   = @ls_buff-matdoc_no,
                        matdoc_yr   = @ls_buff-matdoc_yr,
                        matdoc_item = @ls_buff-matdoc_item,
                        quantity    = @ls_buff-actual_qty,
                        unit        = @ls_buff-del_note_unit,
                        batch       = @ls_buff-batch,
                        created_at  = @ls_buff-created_at
                  where sap_uuid    = @ls_buff-sap_uuid
                    and gate_no     = @ls_buff-gate_no
                    and purord_no   = @ls_buff-purord_no
                    and purord_item = @ls_buff-purord_item.

*                APPEND VALUE #( %msg = new_message(   id       = 'ZMCL_MDOC_CRET'
*                                                      number   = '001'
*                                                      severity = if_abap_behv_message=>severity-success
*                                                      v1       = ls_buff-matdoc_no
*                                                      v2       = ls_buff-matdoc_yr )
*                      ) TO reported-zi_mdoc_cret.
*
*                APPEND VALUE #( %msg = new_message(   id       = 'ZMCL_MDOC_CRET'
*                                                      number   = '008'
*                                                      severity = if_abap_behv_message=>severity-success
*                                                      v1       = ls_buff-gate_no )
*                      ) TO reported-zi_mdoc_cret.


            Endif.
            clear : ls_buff,ls_gate.
        endloop.

        read table lhc_buffer=>mt_buff into ls_buff index 1.

        if ls_buff-stats = 'POSTGR'.
            APPEND VALUE #( %msg = new_message(   id       = 'ZMCL_MDOC_CRET'
                                                  number   = '001'
                                                  severity = if_abap_behv_message=>severity-success
                                                  v1       = ls_buff-matdoc_no
                                                  v2       = ls_buff-matdoc_yr )
                  ) TO reported-zi_mdoc_cret.

            APPEND VALUE #( %msg = new_message(   id       = 'ZMCL_MDOC_CRET'
                                                  number   = '008'
                                                  severity = if_abap_behv_message=>severity-success
                                                  v1       = ls_buff-gate_no )
                  ) TO reported-zi_mdoc_cret.

            clear : ls_buff.
        endif.

    endif.

    if lhc_buffer=>mt_buff_bom is not initial.
        loop at lhc_buffer=>mt_buff_bom into data(ls_bom_clean).
            if ls_bom_clean-stats = 'GETDAT'.
              call method zcl_clear_table=>clean_gr_bom_dt(  ).
            endif.
            clear : ls_clean.
        endloop.

        loop at lhc_buffer=>mt_buff_bom into data(ls_buff_bom).
            if ls_buff_bom-stats = 'GETDAT'.
               ls_bom_tabl = ls_buff_bom.
               append : ls_bom_tabl to lt_bom_tabl.
                clear : ls_bom_tabl,ls_buff_bom.
            endif.
        endloop.

       if lt_bom_tabl is not initial.
           insert zdt_gr_bom from table @lt_bom_tabl.
       endif.
    endif.
   free : lt_tabl, lt_bom_tabl.
  ENDMETHOD.

  METHOD cleanup.
    free : lhc_buffer=>mt_buff.
    free : lhc_buffer=>mt_buff_bom.
  ENDMETHOD.

  METHOD cleanup_finalize.

  ENDMETHOD.

ENDCLASS.
