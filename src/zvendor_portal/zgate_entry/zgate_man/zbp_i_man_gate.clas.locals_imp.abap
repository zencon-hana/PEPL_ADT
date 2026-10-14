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
            tt_buff_item TYPE TABLE OF ty_buff_item WITH DEFAULT KEY,
            tt_buff_gate TYPE TABLE OF ty_buff_gate WITH DEFAULT KEY.

    TYPES : ty_lifnr TYPE n LENGTH 10.

    CLASS-DATA : mt_buff_head TYPE tt_buff_head,
                 mt_buff_item TYPE tt_buff_item,
                 mt_buff_gate TYPE tt_buff_gate.

ENDCLASS.

CLASS lhc_zi_man_gate DEFINITION INHERITING FROM cl_abap_behavior_handler.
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

    METHODS rba_item FOR READ
      IMPORTING keys_rba FOR READ zi_man_gate\_item FULL result_requested RESULT result LINK association_links.

    METHODS cba_item FOR MODIFY
      IMPORTING entities_cba FOR CREATE zi_man_gate\_item.

    METHODS crtgateentry FOR MODIFY
      IMPORTING keys FOR ACTION zi_man_gate~crtgateentry RESULT result.

    METHODS precheck_crtgateentry FOR PRECHECK
      IMPORTING keys FOR ACTION zi_man_gate~crtgateentry.

    METHODS getdata FOR MODIFY
      IMPORTING keys FOR ACTION zi_man_gate~getdata.

    METHODS precheck_getdata FOR PRECHECK
      IMPORTING keys FOR ACTION zi_man_gate~getdata.


ENDCLASS.

CLASS lhc_zi_man_gate IMPLEMENTATION.

  METHOD get_instance_features.
    IF keys IS NOT INITIAL.
      READ ENTITIES OF zi_man_gate IN LOCAL MODE
      ENTITY zi_man_gate
      ALL FIELDS WITH CORRESPONDING #( keys )
      RESULT DATA(lt_enty).

      result = VALUE #( FOR ls_enty IN lt_enty ( %key-sapuuid = ls_enty-sapuuid
                                                 %key-purordno = ls_enty-purordno
                                                 %update = COND #( WHEN ls_enty-gateno IS NOT INITIAL THEN if_abap_behv=>fc-o-disabled
                                                                   ELSE if_abap_behv=>fc-o-enabled )
                                                 %action-crtgateentry = COND #( WHEN ls_enty-gateno IS NOT INITIAL THEN if_abap_behv=>fc-o-disabled
                                                                                ELSE if_abap_behv=>fc-o-enabled ) ) ).

    ENDIF.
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
    IF keys IS NOT INITIAL.
      SELECT *
        FROM zc_man_gate
         FOR ALL ENTRIES IN @keys
       WHERE sapuuid EQ @keys-sapuuid
         AND purordno EQ @keys-purordno
        INTO TABLE @DATA(lt_enty).

      IF lt_enty IS NOT INITIAL.
        result = CORRESPONDING #( DEEP lt_enty ).
      ENDIF.
    ENDIF.
    FREE : lt_enty.
  ENDMETHOD.

  METHOD lock.
  ENDMETHOD.

  METHOD rba_item.
    IF keys_rba IS NOT INITIAL.
      SELECT *
        FROM zc_man_gate_item
         FOR ALL ENTRIES IN @keys_rba
       WHERE headuuid EQ @keys_rba-sapuuid
         AND purordno EQ @keys_rba-purordno
        INTO TABLE @DATA(lt_item).

      IF result_requested EQ abap_true.
        result = CORRESPONDING #( DEEP lt_item ).
      ENDIF.

      association_links = VALUE #( FOR ls_item IN lt_item ( source-sapuuid = ls_item-headuuid
                                                            source-purordno = ls_item-purordno
                                                            target-sapuuid = ls_item-sapuuid
                                                            target-headuuid = ls_item-headuuid
                                                            target-purordno = ls_item-purordno
                                                            target-purorditem = ls_item-purorditem ) ).
    ENDIF.
  ENDMETHOD.

  METHOD cba_item.

  ENDMETHOD.

  METHOD crtgateentry.
    DATA(lo_cret) = NEW zcl_man_gate(  ).
    LOOP AT keys INTO DATA(ls_keys). "ADDED BY AMRUT ON 07.08.2026
      SELECT SINGLE
             purchaseordertype
         FROM i_purchaseorderapi01
          WHERE purchaseorder = @ls_keys-purordno
         INTO (@DATA(lv_potype)).

    ENDLOOP.

    IF lv_potype <> 'ZIMP' .
      IF keys IS NOT INITIAL.
        CALL METHOD lo_cret->crtgateentry
          EXPORTING
            keys     = keys
          IMPORTING
            ep_head  = DATA(lt_head)
            ep_gate  = DATA(lt_gate)
          CHANGING
            result   = result
            mapped   = mapped
            failed   = failed
            reported = reported.

        IF lt_gate IS NOT INITIAL.
          LOOP AT lt_gate INTO DATA(ls_gate).
            INSERT VALUE #( stats = 'CRTDAT' gate = CORRESPONDING #( ls_gate ) ) INTO TABLE lhc_buffer=>mt_buff_gate.
            CLEAR : ls_gate.
          ENDLOOP.
          LOOP AT lt_head INTO DATA(ls_head).
            INSERT VALUE #( stats = 'CRTDAT' head = CORRESPONDING #( ls_head ) ) INTO TABLE lhc_buffer=>mt_buff_head.
            CLEAR : ls_head.
          ENDLOOP.
        ENDIF.
      ENDIF.

      FREE : lt_gate.
    ELSE.

      APPEND VALUE #(
             %msg = new_message_with_text(
                    severity = if_abap_behv_message=>severity-error  ##NO_TEXT
                    text     = 'You Cant Create Manual Gate Entry for Import PO '
                  )
        ) TO reported-zi_man_gate.


    ENDIF.


  ENDMETHOD.

  METHOD precheck_crtgateentry.
  ENDMETHOD.

  METHOD getdata.
    DATA(lo_gdat) = NEW zcl_man_gate(  ).
    DATA : lv_idefn TYPE i_bupaidentification-bpidentificationnumber.
    LOOP AT keys INTO DATA(ls_keys). "ADDED BY AMRUT ON 22.09.2026
      SELECT SINGLE
             purchaseordertype,
             supplier
         FROM i_purchaseorderapi01
          WHERE purchaseorder = @ls_keys-%param-purc_doc_no
         INTO (@DATA(lv_potype), @DATA(lv_supplier)).


      SELECT SINGLE bpidentificationnumber
        FROM i_bupaidentification
    WHERE businesspartner = @lv_supplier
     AND bpidentificationtype = 'ZVP_OB'
   INTO @lv_idefn.
*
IF LV_SUPPLIER IS INITIAL.
      SELECT SINGLE
         supplier
      FROM i_schedgagrmthdrtp_2
      WHERE schedulingagreement = @ls_keys-%param-purc_doc_no
      INTO @DATA(lv_scheSUPP).

         SELECT SINGLE bpidentificationnumber
        FROM i_bupaidentification
    WHERE businesspartner = @lv_scheSUPP
     AND bpidentificationtype = 'ZVP_OB'
   INTO @lv_idefn.
ENDIF.



    ENDLOOP.
    IF  lv_idefn EQ ' '  .
      IF keys IS NOT INITIAL.
        CALL METHOD lo_gdat->getdata
          EXPORTING
            keys     = keys
          IMPORTING
            ep_head  = DATA(lt_head)
            ep_item  = DATA(lt_item)
          CHANGING
            mapped   = mapped
            failed   = failed
            reported = reported.

        IF lt_head IS NOT INITIAL.
          LOOP AT lt_head INTO DATA(ls_head).
            INSERT VALUE #( stats = 'GETDAT' head = CORRESPONDING #( ls_head ) ) INTO TABLE lhc_buffer=>mt_buff_head.
            CLEAR : ls_head.
          ENDLOOP.
        ENDIF.

        IF lt_item IS NOT INITIAL.
          LOOP AT lt_item INTO DATA(ls_item).
            INSERT VALUE #( stats = 'GETDAT' item = CORRESPONDING #( ls_item ) ) INTO TABLE lhc_buffer=>mt_buff_item.
            CLEAR : ls_item.
          ENDLOOP.
        ENDIF.
      ENDIF.
    ELSE.
      APPEND VALUE #(
           %msg = new_message_with_text(
                    severity = if_abap_behv_message=>severity-error  ##NO_TEXT
                    text     = 'Manual gate entry is not allowed, Create MDN Doc.'
                  )
        ) TO reported-zi_man_gate.
    ENDIF.
  ENDMETHOD.

  METHOD precheck_getdata.
    TYPES : ty_keys_chld TYPE za_man_gate_item,
            tt_keys_chld TYPE STANDARD TABLE OF za_man_gate_item WITH EMPTY KEY.

    TYPES : ty_lifnr TYPE n LENGTH 10.

    DATA : lt_keys_chld TYPE tt_keys_chld,
           ls_keys_chld TYPE ty_keys_chld.

    DATA : lv_fchar      TYPE string,
           lv_lchar      TYPE string,
           lv_xblnr      TYPE string,
           lv_zcarr      TYPE string,
           lv_strln      TYPE i,
           lv_budat      TYPE budat,
           lv_keys_lifnr TYPE ty_lifnr,
           lv_lifnr      TYPE string,
           lv_zxdat      TYPE budat,
           lv_msg        TYPE string,
           lv_rels       TYPE c LENGTH 1,
           lv_flag       TYPE c LENGTH 1.

    DATA(lv_user) = cl_abap_context_info=>get_user_technical_name( ).

    IF keys IS NOT INITIAL.

      FREE : lt_keys_chld.

*        lt_keys_chld = VALUE #( FOR ls_key IN keys ( LINES OF CORRESPONDING tt_keys_chld( ls_key-%param-_itemabs ) ) ).

      CLEAR : lv_keys_lifnr.

      READ TABLE keys INTO DATA(ls_get_keys) INDEX 1.

*        lv_keys_lifnr = ls_get_keys-%param-ven_no.

      SELECT purchaseorder,
             releaseisnotcompleted,
             supplier
        FROM i_purchaseorderapi01
         FOR ALL ENTRIES IN @keys "lt_keys_chld
       WHERE purchaseorder EQ @keys-%param-purc_doc_no "lt_keys_chld-purc_doc_no
        INTO TABLE @DATA(lt_prel).

      SELECT schedulingagreement,
             releaseisnotcompleted,
             supplier
        FROM i_schedgagrmthdrtp_2
         FOR ALL ENTRIES IN @keys "#EC CI_FAE_LINES_ENSURED "lt_keys_chld
       WHERE schedulingagreement EQ @keys-%param-purc_doc_no"lt_keys_chld-purc_doc_no
        INTO TABLE @DATA(lt_srel).            "#EC CI_ALL_FIELDS_NEEDED

      IF lt_prel IS NOT INITIAL.
        SELECT *
          FROM zi_man_gate
           FOR ALL ENTRIES IN @lt_prel
         WHERE venno EQ @lt_prel-supplier
           AND veninvno EQ @ls_get_keys-%param-ven_inv_no
          INTO TABLE @DATA(it_dupl).

        IF it_dupl IS NOT INITIAL.
          LOOP AT it_dupl INTO DATA(wa_dupl).
            IF wa_dupl-createdby NE lv_user.

              failed-zi_man_gate = VALUE #( FOR ls_keys IN keys ( %cid = ls_keys-%cid ) ).

              APPEND VALUE #( %msg = new_message(
                                       id       = 'ZMCL_MAN_GATE'
                                       number   = '001'
                                       severity = if_abap_behv_message=>severity-error
                                       v1       = wa_dupl-createdby
                                       v2       = wa_dupl-veninvno
                                     )
                            ) TO reported-zi_man_gate.
            ENDIF.
            CLEAR : wa_dupl.
          ENDLOOP.
        ENDIF.

        LOOP AT lt_prel INTO DATA(ls_prel).
          IF ls_prel-releaseisnotcompleted NE space.
            failed-zi_man_gate = VALUE #( FOR ls_keys IN keys ( %cid = ls_keys-%cid ) ).

            APPEND VALUE #( %msg = new_message( id       = 'ZMCL_MAN_GATE'
                                                number   = '002'
                                                severity = if_abap_behv_message=>severity-error
                                                v1       = ls_prel-purchaseorder )   ) TO reported-zi_man_gate.

          ENDIF.

          DATA(lt_gate) = zcl_man_gate=>check_dupl(   ip_ven_no = CONV #( ls_prel-supplier )
                                                      ip_inv_no = keys[ 1 ]-%param-ven_inv_no
                                                      ip_inv_dt = keys[ 1 ]-%param-ven_inv_dt ).

          IF lt_gate IS NOT INITIAL.
            LOOP AT lt_gate INTO DATA(ls_gate).
              failed-zi_man_gate = VALUE #( FOR ls_keys IN keys ( %cid = ls_keys-%cid ) ).

              APPEND VALUE #( %msg = new_message( id       = 'ZMCL_MAN_GATE'
                                                  number   = '003'
                                                  severity = if_abap_behv_message=>severity-error
                                                  v1       = ls_gate-gate_no
                                                  v2       = ls_gate-vend_inv_no
                                                  v3       = ls_gate-vend_no )   ) TO reported-zi_man_gate.
              CLEAR : ls_gate.
            ENDLOOP.
          ENDIF.
          CLEAR : ls_prel, ls_gate.
          FREE : lt_gate.
        ENDLOOP.

        FREE : it_dupl.
      ENDIF.

      IF lt_srel IS NOT INITIAL.
        SELECT *
          FROM zi_man_gate
           FOR ALL ENTRIES IN @lt_srel
         WHERE venno EQ @lt_srel-supplier
           AND veninvno EQ @ls_get_keys-%param-ven_inv_no
          INTO TABLE @it_dupl.

        IF it_dupl IS NOT INITIAL.
          LOOP AT it_dupl INTO wa_dupl.
            IF wa_dupl-createdby NE lv_user.

              failed-zi_man_gate = VALUE #( FOR ls_keys IN keys ( %cid = ls_keys-%cid ) ).

              APPEND VALUE #( %msg = new_message(
                                       id       = 'ZMCL_MAN_GATE'
                                       number   = '001'
                                       severity = if_abap_behv_message=>severity-error
                                       v1       = wa_dupl-createdby
                                       v2       = wa_dupl-veninvno
                                     )
                            ) TO reported-zi_man_gate.
            ENDIF.
            CLEAR : wa_dupl.
          ENDLOOP.
        ENDIF.

        LOOP AT lt_srel INTO DATA(ls_srel).
          IF ls_srel-releaseisnotcompleted NE space.
            failed-zi_man_gate = VALUE #( FOR ls_keys IN keys ( %cid = ls_keys-%cid ) ).

            APPEND VALUE #( %msg = new_message( id       = 'ZMCL_MAN_GATE'
                                                number   = '002'
                                                severity = if_abap_behv_message=>severity-error
                                                v1       = ls_srel-schedulingagreement )   ) TO reported-zi_man_gate.
          ENDIF.

          lt_gate = zcl_man_gate=>check_dupl(   ip_ven_no = CONV #( ls_srel-supplier )
                                                ip_inv_no = keys[ 1 ]-%param-ven_inv_no
                                                ip_inv_dt = keys[ 1 ]-%param-ven_inv_dt ).

          IF lt_gate IS NOT INITIAL.
            LOOP AT lt_gate INTO ls_gate.
              failed-zi_man_gate = VALUE #( FOR ls_keys IN keys ( %cid = ls_keys-%cid ) ).

              APPEND VALUE #( %msg = new_message( id       = 'ZMCL_MAN_GATE'
                                                  number   = '003'
                                                  severity = if_abap_behv_message=>severity-error
                                                  v1       = ls_gate-gate_no
                                                  v2       = ls_gate-vend_inv_no
                                                  v3       = ls_gate-vend_no )   ) TO reported-zi_man_gate.
              CLEAR : ls_gate.
            ENDLOOP.
          ENDIF.
          CLEAR : ls_srel, ls_gate.
          FREE : lt_gate.
        ENDLOOP.

        FREE : it_dupl.
      ENDIF.

      IF keys[ 1 ]-%param-ven_inv_no IS NOT INITIAL.
        lv_strln = strlen( keys[ 1 ]-%param-ven_inv_no ).
        lv_fchar = keys[ 1 ]-%param-ven_inv_no(1).
        lv_strln = lv_strln - 1.
        lv_lchar = keys[ 1 ]-%param-ven_inv_no+lv_strln(1).

        IF lv_fchar CA ',./;:|!@#$%^&*_+=~|\[{]}()"'.
          failed-zi_man_gate = VALUE #( FOR ls_keys IN keys ( %cid = ls_keys-%cid ) ).

          APPEND VALUE #( %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error ##NO_TEXT
                                                        text     = 'Spl Char : ,./;:|!@#$%^&*_+=~|\[{]}()"' )
                        ) TO reported-zi_man_gate.
          APPEND VALUE #( %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error ##NO_TEXT
                                                        text     = 'Spl Char Not Allowed before Inv.' )
                        ) TO reported-zi_man_gate.
        ENDIF.
        IF lv_lchar CA ',./;:|!@#$%^&*_+=~|\[{]}()'.
          failed-zi_man_gate = VALUE #( FOR ls_keys IN keys ( %cid = ls_keys-%cid ) ).

          APPEND VALUE #( %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error ##NO_TEXT
                                                        text     = 'Spl Char : ,./;:|!@#$%^&*_+=~|\[{]}()"' )
                        ) TO reported-zi_man_gate.
          APPEND VALUE #( %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error ##NO_TEXT
                                                        text     = 'Spl Char Not Allowed After Inv.' )
                        ) TO reported-zi_man_gate.
        ENDIF.
      ELSE.
        failed-zi_man_gate = VALUE #( FOR ls_keys IN keys ( %cid = ls_keys-%cid ) ).

        APPEND VALUE #( %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error ##NO_TEXT
                                                      text     = 'Please Enter / Re-enter the Inv No' )
                      ) TO reported-zi_man_gate.
        APPEND VALUE #( %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error ##NO_TEXT
                                                      text     = 'Inv No is Mandatory' )
                      ) TO reported-zi_man_gate.
      ENDIF.

      IF keys[ 1 ]-%param-ven_inv_dt IS NOT INITIAL.
        lv_budat = cl_abap_context_info=>get_system_date( ).

        IF keys[ 1 ]-%param-ven_inv_dt GT lv_budat.
          failed-zi_man_gate = VALUE #( FOR ls_keys IN keys ( %cid = ls_keys-%cid ) ).

          APPEND VALUE #( %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error ##NO_TEXT
                                                        text     = 'Inv Date cannot be in Future.' )
                        ) TO reported-zi_man_gate.
        ENDIF.
      ELSE.
        failed-zi_man_gate = VALUE #( FOR ls_keys IN keys ( %cid = ls_keys-%cid ) ).

        APPEND VALUE #( %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error ##NO_TEXT
                                                      text     = 'Please Enter / Re-enter the Inv Date' )
                        ) TO reported-zi_man_gate.
        APPEND VALUE #( %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error ##NO_TEXT
                                                      text     = 'Inv Date is Mandatory' )
                        ) TO reported-zi_man_gate.
      ENDIF.
    ENDIF.

    CLEAR : lv_strln, lv_fchar, lv_lchar, lv_budat.

    FREE : lt_srel, lt_prel, it_dupl, lt_keys_chld, lt_gate.
  ENDMETHOD.


ENDCLASS.

CLASS lhc_zi_man_gate_item DEFINITION INHERITING FROM cl_abap_behavior_handler.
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

CLASS lhc_zi_man_gate_item IMPLEMENTATION.

  METHOD get_instance_features.
  ENDMETHOD.

  METHOD update.
    DATA : lt_updt_item TYPE TABLE FOR UPDATE zi_man_gate_item.

    IF entities IS NOT INITIAL.
*        select *
*          from zi_man_gate_item
*           for all entries in @entities
*         where SapUuid eq @entities-SapUuid
*           and VendNo eq @entities-VendNo
*           and PurordNo eq @entities-PurordNo
*           and PurordItem eq @entities-PurordItem
*          into table @data(lt_enty).

      READ ENTITIES OF zi_man_gate IN LOCAL MODE
      ENTITY zi_man_gate_item
      ALL FIELDS WITH CORRESPONDING #( DEEP entities )
      RESULT DATA(lt_enty).

      IF lt_enty IS NOT INITIAL.
        SELECT *
          FROM zdt_man_gate_i
           FOR ALL ENTRIES IN @lt_enty
         WHERE sap_uuid EQ @lt_enty-sapuuid
*               and vend_no eq @lt_enty-VendNo
           AND purord_no EQ @lt_enty-purordno
           AND purord_item EQ @lt_enty-purorditem
          INTO TABLE @DATA(lt_tabl).
      ENDIF.

      LOOP AT entities INTO DATA(ls_edata).
        LOOP AT lt_tabl INTO DATA(ls_tabl) WHERE sap_uuid EQ ls_edata-sapuuid
*                                                 and vend_no eq ls_edata-VendNo
                                             AND purord_no EQ ls_edata-purordno
                                             AND purord_item EQ ls_edata-purorditem.

          ls_tabl-del_note_qty = COND #( WHEN ls_edata-%control-delnoteqty EQ '01' THEN ls_edata-delnoteqty
                                         ELSE ls_tabl-del_note_qty ).

          ls_tabl-total_amount = ( ( ls_tabl-del_note_qty * ls_tabl-net_amount ) / ls_tabl-qty_per ).
          MODIFY : lt_tabl FROM ls_tabl.
          CLEAR : ls_tabl.
        ENDLOOP.
      ENDLOOP.

      IF lt_tabl IS NOT INITIAL.
        LOOP AT lt_tabl INTO ls_tabl.
          INSERT VALUE #( stats = 'UPDT' item = CORRESPONDING #( ls_tabl ) ) INTO TABLE lhc_buffer=>mt_buff_item.
          CLEAR : ls_tabl.
        ENDLOOP.
      ENDIF.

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
    ENDIF.

    FREE : lt_tabl, lt_enty, lt_updt_item.
  ENDMETHOD.

  METHOD precheck_update.

    DATA: lv_mat_otol TYPE p LENGTH 3 DECIMALS 1,
          lv_mat_utol TYPE p LENGTH 3 DECIMALS 1,
          lv_mat_mgrp TYPE matkl.

    IF entities IS NOT INITIAL.
      READ ENTITIES OF zi_man_gate IN LOCAL MODE
      ENTITY zi_man_gate_item
      ALL FIELDS WITH CORRESPONDING #( DEEP entities )
      RESULT DATA(lt_enty).

      IF lt_enty IS NOT INITIAL.
        SELECT *
          FROM zdt_man_gate_i                 "#EC CI_ALL_FIELDS_NEEDED
           FOR ALL ENTRIES IN @lt_enty
         WHERE sap_uuid EQ @lt_enty-sapuuid
*               and vend_no eq @lt_enty-VendNo
           AND purord_no EQ @lt_enty-purordno
           AND purord_item EQ @lt_enty-purorditem
          INTO TABLE @DATA(lt_data).

        IF lt_data IS NOT INITIAL.
          SELECT a~purchaseorder,
                 a~purchaseorderitem,
                 a~materialgroup,
                 b~externalproductgroup,
                 a~overdelivtolrtdlmtratioinpct,
                 a~underdelivtolrtdlmtratioinpct
            FROM i_purchaseorderitemapi01 AS a
           INNER JOIN i_product AS b
              ON b~product EQ a~material           "#EC CI_NO_TRANSFORM
             FOR ALL ENTRIES IN @lt_data
           WHERE a~purchaseorder EQ @lt_data-purord_no
             AND a~purchaseorderitem EQ @lt_data-purord_item
            INTO TABLE @DATA(lt_pord_tol).

          IF lt_pord_tol IS INITIAL.
            SELECT  a~schedulingagreement,
                    a~schedulingagreementitem,
                    a~materialgroup,
                    b~externalproductgroup,
                    a~underdelivtolrtdlmtratioinpct,
                    a~overdelivtolrtdlmtratioinpct
              FROM i_schedgagrmtitmapi01 AS a
             INNER JOIN i_product AS b
                ON b~product EQ a~material         "#EC CI_NO_TRANSFORM
               FOR ALL ENTRIES IN @lt_data
             WHERE a~schedulingagreement EQ @lt_data-purord_no
               AND a~schedulingagreementitem EQ @lt_data-purord_item
              INTO TABLE @DATA(lt_schd_tol).
          ENDIF.


          LOOP AT entities INTO DATA(ls_enty).
            LOOP AT lt_data INTO DATA(ls_data) WHERE sap_uuid = ls_enty-sapuuid
*                                                                   vend_no = ls_enty-VendNo
                                                 AND purord_no = ls_enty-purordno
                                                 AND purord_item = ls_enty-purorditem.

              READ TABLE lt_pord_tol INTO DATA(ls_pord_tol) WITH KEY purchaseorder = ls_data-purord_no
                                                                     purchaseorderitem = ls_data-purord_item.

              IF ls_pord_tol IS INITIAL.
                READ TABLE lt_schd_tol INTO DATA(ls_schd_tol) WITH KEY schedulingagreement = ls_data-purord_no
                                                                       schedulingagreementitem = ls_data-purord_item.
                lv_mat_otol = ls_schd_tol-overdelivtolrtdlmtratioinpct.
                lv_mat_utol = ls_schd_tol-underdelivtolrtdlmtratioinpct.
                lv_mat_mgrp = ls_schd_tol-externalproductgroup.
              ELSEIF ls_pord_tol IS NOT INITIAL.
                lv_mat_otol = ls_pord_tol-overdelivtolrtdlmtratioinpct.
                lv_mat_utol = ls_pord_tol-underdelivtolrtdlmtratioinpct.
                lv_mat_mgrp = ls_pord_tol-externalproductgroup.
              ENDIF.

              IF ls_enty-%control-delnoteqty EQ '01'.
                IF ( lv_mat_mgrp NE '55002' AND lv_mat_mgrp NE '55003' ) AND ls_enty-delnoteqty GT ls_data-sch_open_qty.
                  failed-zi_man_gate = VALUE #( ( %key-sapuuid = ls_data-head_uuid
                                                  %key-purordno = ls_data-purord_no ) ).

                  APPEND VALUE #( %msg = new_message( id       = 'ZMCL_MAN_GATE'
                                                      number   = '004'
                                                      severity = if_abap_behv_message=>severity-error
                                                      v1       = ls_enty-delnoteqty
                                                      v2       = ls_data-sch_open_qty )   ) TO reported-zi_man_gate.
                ENDIF.
              ENDIF.

              CLEAR : ls_data, lv_mat_otol, lv_mat_utol, ls_pord_tol, ls_schd_tol.
            ENDLOOP.
            CLEAR : ls_enty.
          ENDLOOP.
        ENDIF.
      ENDIF.
    ENDIF.

    FREE : lt_data, lt_pord_tol, lt_schd_tol.
  ENDMETHOD.

  METHOD read.
    IF keys IS NOT INITIAL.
      SELECT *
        FROM zi_man_gate_item
         FOR ALL ENTRIES IN @keys
       WHERE sapuuid EQ @keys-sapuuid
         AND headuuid EQ @keys-headuuid
         AND purordno EQ @keys-purordno
         AND purorditem EQ @keys-purorditem
        INTO TABLE @DATA(lt_enty).

      IF lt_enty IS NOT INITIAL.
        result = CORRESPONDING #( DEEP lt_enty ).
      ENDIF.
    ENDIF.
  ENDMETHOD.

  METHOD rba__head.
  ENDMETHOD.

ENDCLASS.

CLASS lsc_zi_man_gate DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS finalize REDEFINITION.

    METHODS check_before_save REDEFINITION.

    METHODS save REDEFINITION.

    METHODS cleanup REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_zi_man_gate IMPLEMENTATION.

  METHOD finalize.
  ENDMETHOD.

  METHOD check_before_save.
  ENDMETHOD.

  METHOD save.
    DATA : ls_gate_h TYPE zdt_man_gate_h,
           lt_gate_h TYPE STANDARD TABLE OF zdt_man_gate_h,
           ls_gate_i TYPE zdt_man_gate_i,
           lt_gate_i TYPE STANDARD TABLE OF zdt_man_gate_i,
           ls_gate   TYPE zdt_gate_entry,
           lt_gate   TYPE STANDARD TABLE OF zdt_gate_entry.

    DATA : lt_head_update TYPE STANDARD TABLE OF zdt_man_gate_h,
           lt_item_update TYPE STANDARD TABLE OF zdt_man_gate_i.

    IF lhc_buffer=>mt_buff_head IS NOT INITIAL.
      LOOP AT lhc_buffer=>mt_buff_head INTO DATA(ls_buff_head).
        IF ls_buff_head-stats EQ 'GETDAT'.
          CALL METHOD zcl_clear_table=>clean_man_gate_h_dt( ).
        ENDIF.
      ENDLOOP.

      LOOP AT lhc_buffer=>mt_buff_head INTO ls_buff_head.
        IF ls_buff_head-stats EQ 'GETDAT'.
          ls_gate_h = CORRESPONDING #( DEEP ls_buff_head-head ).

          APPEND : ls_gate_h TO lt_gate_h.
          CLEAR : ls_gate_h, ls_buff_head.
        ENDIF.
      ENDLOOP.

      IF lt_gate_h IS NOT INITIAL.
        INSERT zdt_man_gate_h FROM TABLE @lt_gate_h.
      ENDIF.
    ENDIF.

    IF lhc_buffer=>mt_buff_item IS NOT INITIAL.
      LOOP AT lhc_buffer=>mt_buff_item INTO DATA(ls_buff_item).
        IF ls_buff_item-stats EQ 'GETDAT'.
          CALL METHOD zcl_clear_table=>clean_man_gate_i_dt( ).
        ENDIF.
      ENDLOOP.

      LOOP AT lhc_buffer=>mt_buff_item INTO ls_buff_item.
        IF ls_buff_item-stats EQ 'GETDAT'.
          ls_gate_i = CORRESPONDING #( DEEP ls_buff_item-item ).

          APPEND : ls_gate_i TO lt_gate_i.
          CLEAR : ls_gate_i, ls_buff_item.
        ENDIF.

        IF ls_buff_item-stats EQ 'UPDT'.
          UPDATE zdt_man_gate_i
             SET del_note_qty = @ls_buff_item-del_note_qty,
                 total_amount = @ls_buff_item-total_amount
           WHERE sap_uuid = @ls_buff_item-sap_uuid
             AND vend_no = @ls_buff_item-vend_no
             AND purord_no = @ls_buff_item-purord_no
             AND purord_item = @ls_buff_item-purord_item.
        ENDIF.
        CLEAR : ls_buff_item.
      ENDLOOP.

      IF lt_gate_i IS NOT INITIAL.
        INSERT zdt_man_gate_i FROM TABLE @lt_gate_i.
      ENDIF.
    ENDIF.

    IF lhc_buffer=>mt_buff_gate IS NOT INITIAL.
      DATA(gate_no) = zcl_num_range=>get_ge_in_num_next( ).

      LOOP AT lhc_buffer=>mt_buff_gate INTO DATA(ls_buff_gate).
        IF ls_buff_gate-stats EQ 'CRTDAT'.
          ls_gate = CORRESPONDING #( DEEP ls_buff_gate-gate ).
          ls_gate-gate_no = gate_no.
          ls_gate-inv_recvd = 'X'.
          APPEND : ls_gate TO lt_gate.
          CLEAR : ls_gate.
        ENDIF.
      ENDLOOP.

      LOOP AT lhc_buffer=>mt_buff_head INTO ls_buff_head.
        IF ls_buff_head-stats EQ 'CRTDAT'.
          ls_buff_head-gate_no = gate_no.

          UPDATE zdt_man_gate_h
             SET gate_no = @ls_buff_head-gate_no
           WHERE sap_uuid = @ls_buff_head-sap_uuid
             AND ven_no = @ls_buff_head-ven_no.

        ENDIF.
        CLEAR : ls_buff_head.
      ENDLOOP.

      IF lt_gate IS NOT INITIAL.
        INSERT zdt_gate_entry FROM TABLE @lt_gate.

        APPEND VALUE #( %msg = new_message(  id          = 'ZMCL_MAN_GATE'
                                             number      = '005'
                                             severity    = if_abap_behv_message=>severity-success
                                             v1          = gate_no ) ) TO reported-zi_man_gate.

        LOOP AT lhc_buffer=>mt_buff_gate INTO DATA(ls_buff_disp).
          APPEND VALUE #( %msg = new_message( id       = 'ZMCL_MAN_GATE'
                                              number   = '006'
                                              severity = if_abap_behv_message=>severity-success
                                              v1       = ls_buff_disp-purord_no
                                              v2       = ls_buff_disp-purord_item ) ) TO reported-zi_man_gate.
          CLEAR : ls_buff_disp.
        ENDLOOP.
      ENDIF.
    ENDIF.

    FREE : lt_gate_h, lt_gate_i, lt_gate, gate_no.
  ENDMETHOD.

  METHOD cleanup.
    FREE : lhc_buffer=>mt_buff_head,
           lhc_buffer=>mt_buff_item,
           lhc_buffer=>mt_buff_gate.
  ENDMETHOD.

  METHOD cleanup_finalize.
    FREE : lhc_buffer=>mt_buff_head,
           lhc_buffer=>mt_buff_item,
           lhc_buffer=>mt_buff_gate.
  ENDMETHOD.

ENDCLASS.
