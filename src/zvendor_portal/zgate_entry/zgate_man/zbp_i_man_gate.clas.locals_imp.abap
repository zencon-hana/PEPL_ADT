CLASS lhc_buffer DEFINITION.
  PUBLIC SECTION.

    TYPES : BEGIN OF ty_buff_head.
              INCLUDE TYPE zdt_man_gate_h AS head.
    TYPES :   stats TYPE c LENGTH 6,
            END OF ty_buff_head.

    TYPES : BEGIN OF ty_buff_item.
              INCLUDE TYPE zdt_man_gate_i AS item.
    TYPES :   stats TYPE c LENGTH 6,
            END OF ty_buff_item.

    TYPES : BEGIN OF ty_buff_gate.
              INCLUDE TYPE zdt_gate_entry AS gate.
    TYPES :   stats TYPE c LENGTH 6,
            END OF ty_buff_gate.

    TYPES : tt_buff_head TYPE TABLE OF ty_buff_head WITH DEFAULT KEY,
            tt_buff_item type table of ty_buff_item with default key,
            tt_buff_gate type table of ty_buff_gate with default key.

    types : ty_lifnr type n length 10.

    CLASS-DATA : mt_buff_head TYPE tt_buff_head,
                 mt_buff_item type tt_buff_item,
                 mt_buff_gate type tt_buff_gate.

ENDCLASS.

CLASS lhc_ZI_MAN_GATE DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR zi_man_gate RESULT result.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zi_man_gate RESULT result.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR zi_man_gate RESULT result.

    METHODS update FOR MODIFY
      IMPORTING entities FOR UPDATE zi_man_gate.

    METHODS precheck_update FOR PRECHECK
      IMPORTING entities FOR UPDATE zi_man_gate.

    METHODS read FOR READ
      IMPORTING keys FOR READ zi_man_gate RESULT result.

    METHODS lock FOR LOCK
      IMPORTING keys FOR LOCK zi_man_gate.

    METHODS rba_Item FOR READ
      IMPORTING keys_rba FOR READ zi_man_gate\_Item FULL result_requested RESULT result LINK association_links.

    METHODS cba_Item FOR MODIFY
      IMPORTING entities_cba FOR CREATE zi_man_gate\_Item.

    METHODS crtgateentry FOR MODIFY
      IMPORTING keys FOR ACTION zi_man_gate~crtgateentry RESULT result.

    METHODS precheck_crtgateentry FOR PRECHECK
      IMPORTING keys FOR ACTION zi_man_gate~crtgateentry.

    METHODS getdata FOR MODIFY
      IMPORTING keys FOR ACTION zi_man_gate~getdata.

    METHODS precheck_getdata FOR PRECHECK
      IMPORTING keys FOR ACTION zi_man_gate~getdata.


ENDCLASS.

CLASS lhc_ZI_MAN_GATE IMPLEMENTATION.

  METHOD get_instance_features.
     if keys is not initial.
        READ ENTITIES OF ZI_MAN_GATE IN LOCAL MODE
        ENTITY zi_man_gate
        ALL FIELDS WITH CORRESPONDING #( keys )
        RESULT DATA(lt_enty).

        result = VALUE #( for ls_enty in lt_enty ( %key-SapUuid = ls_enty-SapUuid
                                                   %key-PurordNo = ls_enty-PurordNo
                                                   %update = COND #( WHEN ls_enty-GateNo is not initial THEN if_abap_behv=>fc-o-disabled
                                                                     ELSE if_abap_behv=>fc-o-enabled )
                                                   %action-crtgateentry = COND #( WHEN ls_enty-GateNo is not initial THEN if_abap_behv=>fc-o-disabled
                                                                                  ELSE if_abap_behv=>fc-o-enabled ) ) ).

     endif.
  ENDMETHOD.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD update.
  ENDMETHOD.

  METHOD precheck_update.

  ENDMETHOD.

  METHOD read.
    if keys is not initial.
        select *
          from zc_man_gate
           for all entries in @keys
         where SapUuid eq @keys-SapUuid
           and PurordNo eq @keys-PurordNo
          into table @data(lt_enty).

        if lt_enty is not initial.
            result = CORRESPONDING #( DEEP lt_enty ).
        endif.
    endif.
    free : lt_enty.
  ENDMETHOD.

  METHOD lock.
  ENDMETHOD.

  METHOD rba_Item.
    if keys_rba is not initial.
        select *
          from zc_man_gate_item
           for all entries in @keys_rba
         where HeadUuid eq @keys_rba-SapUuid
           and PurordNo eq @keys_rba-PurordNo
          into table @data(lt_item).

        if result_requested eq abap_true.
            result = CORRESPONDING #( DEEP lt_item ).
        endif.

        association_links = VALUE #( FOR ls_item in lt_item ( source-SapUuid = ls_item-HeadUuid
                                                              source-PurordNo = ls_item-PurordNo
                                                              target-SapUuid = ls_item-SapUuid
                                                              target-HeadUuid = ls_item-HeadUuid
                                                              target-PurordNo = ls_item-PurordNo
                                                              target-PurordItem = ls_item-PurordItem ) ).
    endif.
  ENDMETHOD.

  METHOD cba_Item.

  ENDMETHOD.

  METHOD crtgateentry.
    data(lo_cret) = new zcl_man_gate(  ).

    if keys is not initial.
        call method lo_cret->crtgateentry
          EXPORTING
            keys     = keys
          IMPORTING
            ep_head  = data(lt_head)
            ep_gate  = data(lt_gate)
          CHANGING
            result   = result
            mapped   = mapped
            failed   = failed
            reported = reported.

        if lt_gate is not initial.
            loop at lt_gate into data(ls_gate).
                INSERT VALUE #( stats = 'CRTDAT' gate = CORRESPONDING #( ls_gate ) ) INTO TABLE lhc_buffer=>mt_buff_gate.
                clear : ls_gate.
            endloop.
            loop at lt_head into data(ls_head).
                INSERT VALUE #( stats = 'CRTDAT' head = CORRESPONDING #( ls_head ) ) INTO TABLE lhc_buffer=>mt_buff_head.
                clear : ls_head.
            endloop.
        endif.
    endif.

    free : lt_gate.
  ENDMETHOD.

  METHOD precheck_crtgateentry.
  ENDMETHOD.

  METHOD getdata.
    data(lo_gdat) = new zcl_man_gate(  ).

    if keys is not initial.
        call method lo_gdat->getdata
          EXPORTING
            keys     = keys
          IMPORTING
            ep_head  = data(lt_head)
            ep_item  = data(lt_item)
          CHANGING
            mapped   = mapped
            failed   = failed
            reported = reported.

       if lt_head is not initial.
            loop at lt_head into data(ls_head).
                INSERT VALUE #( stats = 'GETDAT' head = CORRESPONDING #( ls_head ) ) INTO TABLE lhc_buffer=>mt_buff_head.
                clear : ls_head.
            endloop.
       endif.

       if lt_item is not initial.
            loop at lt_item into data(ls_item).
                INSERT VALUE #( stats = 'GETDAT' item = CORRESPONDING #( ls_item ) ) INTO TABLE lhc_buffer=>mt_buff_item.
                clear : ls_item.
            endloop.
       endif.
    endif.
  ENDMETHOD.

  METHOD precheck_getdata.
    types : ty_keys_chld type za_man_gate_item,
            tt_keys_chld type standard table of za_man_gate_item with empty key.

    types : ty_lifnr type n length 10.

    data : lt_keys_chld type tt_keys_chld,
           ls_keys_chld type ty_keys_chld.

    data : lv_fchar type string,
           lv_lchar type string,
           lv_xblnr type string,
           lv_zcarr type string,
           lv_strln type i,
           lv_budat type budat,
           lv_keys_lifnr type ty_lifnr,
           lv_lifnr type string,
           lv_zxdat type budat,
           lv_msg type string,
           lv_rels type c length 1,
           lv_flag type c length 1.

    data(lv_user) = cl_abap_context_info=>get_user_technical_name( ).

    if keys is not initial.

        free : lt_keys_chld.

*        lt_keys_chld = VALUE #( FOR ls_key IN keys ( LINES OF CORRESPONDING tt_keys_chld( ls_key-%param-_itemabs ) ) ).

        clear : lv_keys_lifnr.

        read table keys into data(ls_get_keys) index 1.

*        lv_keys_lifnr = ls_get_keys-%param-ven_no.

        SELECT PurchaseOrder,
               ReleaseIsNotCompleted,
               Supplier
          FROM I_PurchaseOrderAPI01
           FOR ALL ENTRIES IN @keys "lt_keys_chld
         WHERE PurchaseOrder EQ @keys-%param-purc_doc_no "lt_keys_chld-purc_doc_no
          INTO TABLE @DATA(lt_prel).

        select SchedulingAgreement,
               ReleaseIsNotCompleted,
               Supplier
          from I_SchedgAgrmtHdrTP_2
           for all entries in @keys "#EC CI_FAE_LINES_ENSURED "lt_keys_chld
         where SchedulingAgreement eq @keys-%param-purc_doc_no"lt_keys_chld-purc_doc_no
          into table @data(lt_srel)."#EC CI_ALL_FIELDS_NEEDED

        if lt_prel is not initial.
            select *
              from zi_man_gate
               for all entries in @lt_prel
             where VenNo eq @lt_prel-Supplier
               and VeninvNo eq @ls_get_keys-%param-ven_inv_no
              into table @data(it_dupl).

            if it_dupl is not initial.
                loop at it_dupl into data(wa_dupl).
                    if wa_dupl-CreatedBy ne lv_user.

                          failed-zi_man_gate = VALUE #( for ls_keys in keys ( %cid = ls_keys-%cid ) ).

                          APPEND VALUE #( %msg = new_message(
                                                   id       = 'ZMCL_MAN_GATE'
                                                   number   = '001'
                                                   severity = IF_ABAP_BEHV_MESSAGE=>severity-error
                                                   v1       = wa_dupl-CreatedBy
                                                   v2       = wa_dupl-VeninvNo
                                                 )
                                        ) TO reported-zi_man_gate.
                    endif.
                    clear : wa_dupl.
                endloop.
            endif.

            loop at lt_prel into data(ls_prel).
                if ls_prel-ReleaseIsNotCompleted ne space.
                    failed-zi_man_gate = VALUE #( for ls_keys in keys ( %cid = ls_keys-%cid ) ).

                    APPEND VALUE #( %msg = new_message( id       = 'ZMCL_MAN_GATE'
                                                        number   = '002'
                                                        severity = IF_ABAP_BEHV_MESSAGE=>severity-error
                                                        v1       = ls_prel-PurchaseOrder )   ) TO reported-zi_man_gate.

                endif.

                data(lt_gate) = zcl_man_gate=>check_dupl(   ip_ven_no = CONV #( ls_prel-Supplier )
                                                            ip_inv_no = keys[ 1 ]-%param-ven_inv_no
                                                            ip_inv_dt = keys[ 1 ]-%param-ven_inv_dt ).

                if lt_gate is not initial.
                    loop at lt_gate into data(ls_gate).
                        failed-zi_man_gate = VALUE #( for ls_keys in keys ( %cid = ls_keys-%cid ) ).

                        APPEND VALUE #( %msg = new_message( id       = 'ZMCL_MAN_GATE'
                                                            number   = '003'
                                                            severity = IF_ABAP_BEHV_MESSAGE=>severity-error
                                                            v1       = ls_gate-gate_no
                                                            v2       = ls_gate-vend_inv_no
                                                            v3       = ls_gate-vend_no )   ) TO reported-zi_man_gate.
                        clear : ls_gate.
                    endloop.
                endif.
                clear : ls_prel, ls_gate.
                free : lt_gate.
            endloop.

            free : it_dupl.
        endif.

        if lt_srel is not initial.
            select *
              from zi_man_gate
               for all entries in @lt_srel
             where VenNo eq @lt_srel-Supplier
               and VeninvNo eq @ls_get_keys-%param-ven_inv_no
              into table @it_dupl.

            if it_dupl is not initial.
                loop at it_dupl into wa_dupl.
                    if wa_dupl-CreatedBy ne lv_user.

                          failed-zi_man_gate = VALUE #( for ls_keys in keys ( %cid = ls_keys-%cid ) ).

                          APPEND VALUE #( %msg = new_message(
                                                   id       = 'ZMCL_MAN_GATE'
                                                   number   = '001'
                                                   severity = IF_ABAP_BEHV_MESSAGE=>severity-error
                                                   v1       = wa_dupl-CreatedBy
                                                   v2       = wa_dupl-VeninvNo
                                                 )
                                        ) TO reported-zi_man_gate.
                    endif.
                    clear : wa_dupl.
                endloop.
            endif.

            loop at lt_srel into data(ls_srel).
                if ls_srel-ReleaseIsNotCompleted ne space.
                    failed-zi_man_gate = VALUE #( for ls_keys in keys ( %cid = ls_keys-%cid ) ).

                    APPEND VALUE #( %msg = new_message( id       = 'ZMCL_MAN_GATE'
                                                        number   = '002'
                                                        severity = IF_ABAP_BEHV_MESSAGE=>severity-error
                                                        v1       = ls_srel-SchedulingAgreement )   ) TO reported-zi_man_gate.
                endif.

                lt_gate = zcl_man_gate=>check_dupl(   ip_ven_no = CONV #( ls_srel-Supplier )
                                                      ip_inv_no = keys[ 1 ]-%param-ven_inv_no
                                                      ip_inv_dt = keys[ 1 ]-%param-ven_inv_dt ).

                if lt_gate is not initial.
                    loop at lt_gate into ls_gate.
                        failed-zi_man_gate = VALUE #( for ls_keys in keys ( %cid = ls_keys-%cid ) ).

                        APPEND VALUE #( %msg = new_message( id       = 'ZMCL_MAN_GATE'
                                                            number   = '003'
                                                            severity = IF_ABAP_BEHV_MESSAGE=>severity-error
                                                            v1       = ls_gate-gate_no
                                                            v2       = ls_gate-vend_inv_no
                                                            v3       = ls_gate-vend_no )   ) TO reported-zi_man_gate.
                        clear : ls_gate.
                    endloop.
                endif.
                clear : ls_srel, ls_gate.
                free : lt_gate.
            endloop.

            free : it_dupl.
        endif.

        if keys[ 1 ]-%param-ven_inv_no is not initial.
            lv_strln = strlen( keys[ 1 ]-%param-ven_inv_no ).
            lv_fchar = keys[ 1 ]-%param-ven_inv_no(1).
            lv_strln = lv_strln - 1.
            lv_lchar = keys[ 1 ]-%param-ven_inv_no+lv_strln(1).

            if lv_fchar ca ',./;:|!@#$%^&*_+=~|\[{]}()"'.
              failed-zi_man_gate = VALUE #( for ls_keys in keys ( %cid = ls_keys-%cid ) ).

              APPEND VALUE #( %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error ##NO_TEXT
                                                            text     = 'Spl Char : ,./;:|!@#$%^&*_+=~|\[{]}()"' )
                            ) TO reported-zi_man_gate.
              APPEND VALUE #( %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error ##NO_TEXT
                                                            text     = 'Spl Char Not Allowed before Inv.' )
                            ) TO reported-zi_man_gate.
            endif.
            if lv_lchar ca ',./;:|!@#$%^&*_+=~|\[{]}()'.
              failed-zi_man_gate = VALUE #( for ls_keys in keys ( %cid = ls_keys-%cid ) ).

              APPEND VALUE #( %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error ##NO_TEXT
                                                            text     = 'Spl Char : ,./;:|!@#$%^&*_+=~|\[{]}()"' )
                            ) TO reported-zi_man_gate.
              APPEND VALUE #( %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error ##NO_TEXT
                                                            text     = 'Spl Char Not Allowed After Inv.' )
                            ) TO reported-zi_man_gate.
            endif.
        else.
              failed-zi_man_gate = VALUE #( for ls_keys in keys ( %cid = ls_keys-%cid ) ).

              APPEND VALUE #( %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error ##NO_TEXT
                                                            text     = 'Please Enter / Re-enter the Inv No' )
                            ) TO reported-zi_man_gate.
              APPEND VALUE #( %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error ##NO_TEXT
                                                            text     = 'Inv No is Mandatory' )
                            ) TO reported-zi_man_gate.
        endif.

        if keys[ 1 ]-%param-ven_inv_dt is not initial.
            lv_budat = cl_abap_context_info=>get_system_date( ).

            if keys[ 1 ]-%param-ven_inv_dt gt lv_budat.
              failed-zi_man_gate = VALUE #( for ls_keys in keys ( %cid = ls_keys-%cid ) ).

              APPEND VALUE #( %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error ##NO_TEXT
                                                            text     = 'Inv Date cannot be in Future.' )
                            ) TO reported-zi_man_gate.
            endif.
        else.
            failed-zi_man_gate = VALUE #( for ls_keys in keys ( %cid = ls_keys-%cid ) ).

            APPEND VALUE #( %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error ##NO_TEXT
                                                          text     = 'Please Enter / Re-enter the Inv Date' )
                            ) TO reported-zi_man_gate.
            APPEND VALUE #( %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error ##NO_TEXT
                                                          text     = 'Inv Date is Mandatory' )
                            ) TO reported-zi_man_gate.
        endif.
    endif.

    clear : lv_strln, lv_fchar, lv_lchar, lv_budat.

    free : lt_srel, lt_prel, it_dupl, lt_keys_chld, lt_gate.
  ENDMETHOD.


ENDCLASS.

CLASS lhc_ZI_MAN_GATE_ITEM DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR zi_man_gate_item RESULT result.

    METHODS update FOR MODIFY
      IMPORTING entities FOR UPDATE zi_man_gate_item.

    METHODS precheck_update FOR PRECHECK
      IMPORTING entities FOR UPDATE zi_man_gate_item.

    METHODS read FOR READ
      IMPORTING keys FOR READ zi_man_gate_item RESULT result.

    METHODS rba__head FOR READ
      IMPORTING keys_rba FOR READ zi_man_gate_item\__head FULL result_requested RESULT result LINK association_links.

ENDCLASS.

CLASS lhc_ZI_MAN_GATE_ITEM IMPLEMENTATION.

  METHOD get_instance_features.
  ENDMETHOD.

  METHOD update.
    data : lt_updt_item type table for update zi_man_gate_item.

    if entities is not initial.
*        select *
*          from zi_man_gate_item
*           for all entries in @entities
*         where SapUuid eq @entities-SapUuid
*           and VendNo eq @entities-VendNo
*           and PurordNo eq @entities-PurordNo
*           and PurordItem eq @entities-PurordItem
*          into table @data(lt_enty).

        READ ENTITIES OF ZI_MAN_GATE IN LOCAL MODE
        ENTITY zi_man_gate_item
        ALL FIELDS WITH CORRESPONDING #( DEEP entities )
        RESULT DATA(lt_enty).

        if lt_enty is not initial.
            select *
              from zdt_man_gate_i
               for all entries in @lt_enty
             where sap_uuid eq @lt_enty-SapUuid
*               and vend_no eq @lt_enty-VendNo
               and purord_no eq @lt_enty-PurordNo
               and purord_item eq @lt_enty-PurordItem
              into table @data(lt_tabl).
        endif.

        loop at entities into data(ls_edata).
            loop at lt_tabl into data(ls_tabl) where sap_uuid eq ls_edata-SapUuid
*                                                 and vend_no eq ls_edata-VendNo
                                                 and purord_no eq ls_edata-PurordNo
                                                 and purord_item eq ls_edata-PurordItem.

                ls_tabl-del_note_qty = COND #( WHEN ls_edata-%control-DelNoteQty eq '01' THEN ls_edata-DelNoteQty
                                               ELSE ls_tabl-del_note_qty ).

                ls_tabl-total_amount = ( ls_tabl-del_note_qty * ls_tabl-net_amount ).
                modify : lt_tabl from ls_tabl.
                 clear : ls_tabl.
            endloop.
        endloop.

        if lt_tabl is not initial.
            loop at lt_tabl into ls_tabl.
                INSERT VALUE #( stats = 'UPDT' item = CORRESPONDING #( ls_tabl ) ) INTO TABLE lhc_buffer=>mt_buff_item.
                clear : ls_tabl.
            endloop.
        endif.

*        lt_updt_item = VALUE #( for ls_tdat in lt_tabl ( %tky-SapUuid = ls_tdat-sap_uuid
*                                                         %tky-VendNo = ls_tdat-vend_no
*                                                         %tky-PurordNo = ls_tdat-purord_no
*                                                         %tky-PurordItem = ls_tdat-purord_item
*
*                                                         TotalAmount = ls_tdat-total_amount
*
*                                                         %control-TotalAmount = if_abap_behv=>mk-on ) ).

*        MODIFY ENTITIES OF ZI_MAN_GATE IN LOCAL MODE
*        ENTITY zi_man_gate_item
*        UPDATE FIELDS ( TotalAmount )
*        WITH lt_updt_item
*        REPORTED DATA(ls_reported).
*
*        reported-zi_man_gate_item = CORRESPONDING #( DEEP ls_reported-zi_man_gate_item ).
    endif.

    free : lt_tabl, lt_enty, lt_updt_item.
  ENDMETHOD.

  METHOD precheck_update.

    data: lv_mat_otol type p length 3 decimals 1,
          lv_mat_utol type p length 3 decimals 1,
          lv_mat_mgrp type matkl.

    if entities is not initial.
        READ ENTITIES OF ZI_MAN_GATE IN LOCAL MODE
        ENTITY zi_man_gate_item
        ALL FIELDS WITH CORRESPONDING #( DEEP entities )
        RESULT DATA(lt_enty).

        if lt_enty is not initial.
            select *
              from zdt_man_gate_i "#EC CI_ALL_FIELDS_NEEDED
               for all entries in @lt_enty
             where sap_uuid eq @lt_enty-SapUuid
*               and vend_no eq @lt_enty-VendNo
               and purord_no eq @lt_enty-PurordNo
               and purord_item eq @lt_enty-PurordItem
              into table @data(lt_data).

            if lt_data is not initial.
                select PurchaseOrder,
                       PurchaseOrderItem,
                       MaterialGroup,
                       OverdelivTolrtdLmtRatioInPct,
                       UnderdelivTolrtdLmtRatioInPct
                  from I_PURCHASEORDERITEMAPI01 "#EC CI_NO_TRANSFORM
                   for all entries in @lt_data
                 where PurchaseOrder eq @lt_data-purord_no
                   and PurchaseOrderItem eq @lt_data-purord_item
                  into table @data(lt_pord_tol).

                if lt_pord_tol is initial.
                    select  SchedulingAgreement,
                            SchedulingAgreementItem,
                            MaterialGroup,
                            UnderdelivTolrtdLmtRatioInPct,
                            OverdelivTolrtdLmtRatioInPct
                      from I_SCHEDGAGRMTITMAPI01 "#EC CI_NO_TRANSFORM
                       for all entries in @lt_data
                     where SchedulingAgreement eq @lt_data-purord_no
                       and SchedulingAgreementItem eq @lt_data-purord_item
                      into table @data(lt_schd_tol).
                endif.


                loop at entities into data(ls_enty).
                    loop at lt_data into data(ls_data) where sap_uuid = ls_enty-SapUuid
*                                                                   vend_no = ls_enty-VendNo
                                                         and purord_no = ls_enty-PurordNo
                                                         and purord_item = ls_enty-PurordItem.

                        read table lt_pord_tol into data(ls_pord_tol) with key PurchaseOrder = ls_data-purord_no
                                                                               PurchaseOrderItem = ls_data-purord_item.

                        if ls_pord_tol is initial.
                            read table lt_schd_tol into data(ls_schd_tol) with key SchedulingAgreement = ls_data-purord_no
                                                                                   SchedulingAgreementItem = ls_data-purord_item.
                            lv_mat_otol = ls_schd_tol-OverdelivTolrtdLmtRatioInPct.
                            lv_mat_utol = ls_schd_tol-UnderdelivTolrtdLmtRatioInPct.
                            lv_mat_mgrp = ls_schd_tol-MaterialGroup.
                        elseif ls_pord_tol is not initial.
                            lv_mat_otol = ls_pord_tol-OverdelivTolrtdLmtRatioInPct.
                            lv_mat_utol = ls_pord_tol-UnderdelivTolrtdLmtRatioInPct.
                            lv_mat_mgrp = ls_pord_tol-MaterialGroup.
                        endif.

                        if ls_enty-%control-DelNoteQty eq '01'.
                            if lv_mat_mgrp ne '55002' and ls_enty-DelNoteQty gt ls_data-sch_open_qty.
                                failed-zi_man_gate = VALUE #( ( %key-SapUuid = ls_data-head_uuid
                                                                %key-PurordNo = ls_data-purord_no ) ).

                                APPEND VALUE #( %msg = new_message( id       = 'ZMCL_MAN_GATE'
                                                                    number   = '004'
                                                                    severity = IF_ABAP_BEHV_MESSAGE=>severity-error
                                                                    v1       = ls_enty-DelNoteQty
                                                                    v2       = ls_data-sch_open_qty )   ) TO reported-zi_man_gate.
                            endif.
                        endif.

                        clear : ls_data, lv_mat_otol, lv_mat_utol, ls_pord_tol, ls_schd_tol.
                    endloop.
                    clear : ls_enty.
                endloop.
            endif.
        endif.
    endif.

    free : lt_data, lt_pord_tol, lt_schd_tol.
  ENDMETHOD.

  METHOD read.
     if keys is not initial.
        select *
          from zi_man_gate_item
           for all entries in @keys
         where SapUuid eq @keys-SapUuid
           and HeadUuid eq @keys-HeadUuid
           and PurordNo eq @keys-PurordNo
           and PurordItem eq @keys-PurordItem
          into table @data(lt_enty).

        if lt_enty is not initial.
            result = CORRESPONDING #( DEEP lt_enty ).
        endif.
     endif.
  ENDMETHOD.

  METHOD rba__head.
  ENDMETHOD.

ENDCLASS.

CLASS lsc_ZI_MAN_GATE DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS finalize REDEFINITION.

    METHODS check_before_save REDEFINITION.

    METHODS save REDEFINITION.

    METHODS cleanup REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_ZI_MAN_GATE IMPLEMENTATION.

  METHOD finalize.
  ENDMETHOD.

  METHOD check_before_save.
  ENDMETHOD.

  METHOD save.
    data : ls_gate_h type zdt_man_gate_h,
           lt_gate_h type standard table of zdt_man_gate_h,
           ls_gate_i type zdt_man_gate_i,
           lt_gate_i type standard table of zdt_man_gate_i,
           ls_gate   type zdt_gate_entry,
           lt_gate   type standard table of zdt_gate_entry.

    DATA : lt_head_update TYPE STANDARD TABLE OF zdt_man_gate_h,
           lt_item_update TYPE STANDARD TABLE OF zdt_man_gate_i.

    if lhc_buffer=>mt_buff_head is not initial.
        loop at lhc_buffer=>mt_buff_head into data(ls_buff_head).
            if ls_buff_head-stats eq 'GETDAT'.
                call method zcl_clear_table=>clean_man_gate_h_dt( ).
            endif.
        endloop.

        loop at lhc_buffer=>mt_buff_head into ls_buff_head.
            if ls_buff_head-stats eq 'GETDAT'.
                ls_gate_h = CORRESPONDING #( DEEP ls_buff_head-head ).

                append : ls_gate_h to lt_gate_h.
                 clear : ls_gate_h, ls_buff_head.
            endif.
        endloop.

        if lt_gate_h is not initial.
            insert zdt_man_gate_h from table @lt_gate_h.
        endif.
    endif.

    if lhc_buffer=>mt_buff_item is not initial.
        loop at lhc_buffer=>mt_buff_item into data(ls_buff_item).
            if ls_buff_item-stats eq 'GETDAT'.
                call method zcl_clear_table=>clean_man_gate_i_dt( ).
            endif.
        endloop.

        loop at lhc_buffer=>mt_buff_item into ls_buff_item.
            if ls_buff_item-stats eq 'GETDAT'.
                ls_gate_i = CORRESPONDING #( DEEP ls_buff_item-item ).

                append : ls_gate_i to lt_gate_i.
                 clear : ls_gate_i, ls_buff_item.
            endif.

            if ls_buff_item-stats eq 'UPDT'.
                update zdt_man_gate_i
                   set del_note_qty = @ls_buff_item-del_note_qty,
                       total_amount = @ls_buff_item-total_amount
                 where sap_uuid = @ls_buff_item-sap_uuid
                   and vend_no = @ls_buff_item-vend_no
                   and purord_no = @ls_buff_item-purord_no
                   and purord_item = @ls_buff_item-purord_item.
            endif.
            clear : ls_buff_item.
        endloop.

        if lt_gate_i is not initial.
            insert zdt_man_gate_i from table @lt_gate_i.
        endif.
    endif.

    if lhc_buffer=>mt_buff_gate is not initial.
        data(gate_no) = zcl_num_range=>get_ge_in_num_next( ).

        loop at lhc_buffer=>mt_buff_gate into data(ls_buff_gate).
            if ls_buff_gate-stats eq 'CRTDAT'.
                ls_gate = CORRESPONDING #( DEEP ls_buff_gate-gate ).
                ls_gate-gate_no = gate_no.
                ls_gate-inv_recvd = 'X'.
                append : ls_gate to lt_gate.
                 clear : ls_gate.
            endif.
        endloop.

        loop at lhc_buffer=>mt_buff_head into ls_buff_head.
            if ls_buff_head-stats eq 'CRTDAT'.
                ls_buff_head-gate_no = gate_no.

                update zdt_man_gate_h
                   set gate_no = @ls_buff_head-gate_no
                 where sap_uuid = @ls_buff_head-sap_uuid
                   and ven_no = @ls_buff_head-ven_no.

           endif.
           clear : ls_buff_head.
        endloop.

        if lt_gate is not initial.
            insert zdt_gate_entry from table @lt_gate.

            APPEND VALUE #( %msg = new_message(  id          = 'ZMCL_MAN_GATE'
                                                 number      = '005'
                                                 severity    = if_abap_behv_message=>severity-success
                                                 v1          = gate_no ) ) to reported-zi_man_gate.

            loop at lhc_buffer=>mt_buff_gate into data(ls_buff_disp).
                APPEND VALUE #( %msg = new_message( id       = 'ZMCL_MAN_GATE'
                                                    number   = '006'
                                                    severity = if_abap_behv_message=>severity-success
                                                    v1       = ls_buff_disp-purord_no
                                                    v2       = ls_buff_disp-purord_item ) ) to reported-zi_man_gate.
                clear : ls_buff_disp.
            endloop.
        endif.
    endif.

    free : lt_gate_h, lt_gate_i, lt_gate, gate_no.
  ENDMETHOD.

  METHOD cleanup.
    free : lhc_buffer=>mt_buff_head,
           lhc_buffer=>mt_buff_item,
           lhc_buffer=>mt_buff_gate.
  ENDMETHOD.

  METHOD cleanup_finalize.
    free : lhc_buffer=>mt_buff_head,
           lhc_buffer=>mt_buff_item,
           lhc_buffer=>mt_buff_gate.
  ENDMETHOD.

ENDCLASS.
