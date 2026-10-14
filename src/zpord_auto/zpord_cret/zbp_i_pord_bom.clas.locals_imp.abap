CLASS lhc_buffer DEFINITION.
  PUBLIC SECTION.

    TYPES : BEGIN OF ty_buff_item.
              INCLUDE TYPE zdt_pord_cr_item AS item.
    TYPES :   stats TYPE c LENGTH 6,
            END OF ty_buff_item.

    TYPES : tt_buff_item type table of ty_buff_item with default key.

    CLASS-DATA : mt_buff_item type tt_buff_item.
ENDCLASS.

CLASS lhc_ZI_PORD_BOM DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    DATA: lv_flag TYPE abp_behv_auth.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zi_pord_bom RESULT result.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR zi_pord_bom RESULT result.

    METHODS lock FOR LOCK
      IMPORTING keys FOR LOCK zi_pord_bom.

    METHODS read FOR READ
      IMPORTING keys FOR READ zi_pord_bom RESULT result.

    METHODS create FOR MODIFY
      IMPORTING entities FOR CREATE zi_pord_bom.

    METHODS update FOR MODIFY
      IMPORTING entities FOR UPDATE zi_pord_bom.

    METHODS delete FOR MODIFY
      IMPORTING keys FOR DELETE zi_pord_bom.

    METHODS createbom FOR MODIFY
      IMPORTING keys FOR ACTION zi_pord_bom~createbom.

    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR zi_pord_bom RESULT result.

    METHODS deletebom FOR MODIFY
      IMPORTING keys FOR ACTION zi_pord_bom~deletebom RESULT result.
    METHODS precheck_createbom FOR PRECHECK
      IMPORTING keys FOR ACTION zi_pord_bom~createbom.

*    METHODS set_crt_flg FOR DETERMINE ON MODIFY
*      IMPORTING keys FOR zi_pord_bom~set_crt_flg.
*
*    METHODS set_updt_flg FOR DETERMINE ON MODIFY
*      IMPORTING keys FOR zi_pord_bom~set_updt_flg.

ENDCLASS.

CLASS lhc_ZI_PORD_BOM IMPLEMENTATION.

  METHOD get_instance_authorizations.
    TYPES : BEGIN OF ty_auth,
              sapid    TYPE sysuuid_x16,
              material TYPE matnr,
              actedt   TYPE abp_behv_auth,
              updt     TYPE abp_behv_auth,
              delt     TYPE abp_behv_auth,
            END OF ty_auth.

    DATA: lv_flag TYPE abp_behv_auth,
          ls_auth TYPE ty_auth,
          lt_auth TYPE STANDARD TABLE OF ty_auth.

    SELECT *
      FROM zdt_pord_cr_item
      INTO TABLE @DATA(lt_item).                        "#EC CI_NOWHERE

    IF lt_item IS NOT INITIAL.

      LOOP AT lt_item INTO DATA(ls_item).
        ls_auth-sapid = ls_item-sap_uuid.
        ls_auth-material = ls_item-compo.

        DATA(lv_action) = COND #( WHEN ls_item-ortyp EQ 'NRM' OR ls_item-ortyp EQ 'NVM' THEN if_abap_behv=>auth-unauthorized
                                                                  ELSE if_abap_behv=>auth-allowed ).
        ls_auth-actedt = lv_action .

        DATA(lv_update) = COND #( WHEN ls_item-ortyp EQ 'NRM' OR ls_item-ortyp EQ 'NVM' THEN if_abap_behv=>auth-unauthorized
                                                                  ELSE if_abap_behv=>auth-allowed ).
        ls_auth-updt = lv_update .

        DATA(lv_delete) = COND #( WHEN ls_item-ortyp EQ 'NRM' OR ls_item-ortyp EQ 'NVM' THEN if_abap_behv=>auth-unauthorized
                                                                  ELSE if_abap_behv=>auth-allowed ).

        ls_auth-delt = lv_delete.

        APPEND : ls_auth TO lt_auth.
        CLEAR : ls_item, lv_action, lv_update, lv_delete.
      ENDLOOP.

      result = VALUE #( FOR ls_data IN lt_item
                           FOR ls_audt IN lt_auth WHERE ( sapid = ls_data-sap_uuid AND material = ls_data-compo )
                           (
                               %tky-Sap_Uuid = ls_item-sap_uuid
                               %tky-Compo = ls_item-compo
                               %action-deletebom = ls_audt-delt
                               %update = ls_audt-updt
                               %delete = ls_audt-delt
                           ) ).
    ENDIF.
  ENDMETHOD.

  METHOD get_global_authorizations.

*    DATA: lv_flag TYPE abp_behv_auth.
*
*    SELECT *
*      FROM zdt_pord_cr_item
*      INTO TABLE @DATA(lt_item).                        "#EC CI_NOWHERE
*
*    IF lt_item IS NOT INITIAL.
*      READ TABLE lt_item INTO DATA(ls_item) INDEX 1.

*      result = VALUE #( %create = if_abap_behv=>auth-unauthorized ) .
*    ENDIF.

*    CLEAR : lv_flag_1, lv_flag.
*
**     data(lv_flg_1) = if_abap_behv=>mk-on.
**
**     lv_flag = CONV #( lv_flg_1 ).
**
**     result = VALUE #( %create = lv_flag ).
  ENDMETHOD.

  METHOD lock.
  ENDMETHOD.

  METHOD read.
    IF keys IS NOT INITIAL.
      DATA(lo_read) = NEW zcl_pord_bom(  ).

      CALL METHOD lo_read->read
        EXPORTING
          keys     = keys
        CHANGING
          result   = result
          failed   = failed
          reported = reported.
    ENDIF.
  ENDMETHOD.

  METHOD create.
    IF entities IS NOT INITIAL.
      DATA(lo_cret) = NEW zcl_pord_bom(  ).

      CALL METHOD lo_cret->create
        EXPORTING
          entities = entities
        IMPORTING
          ep_data  = DATA(lt_item)
        CHANGING
          mapped   = mapped
          failed   = failed
          reported = reported.

      IF lt_item IS NOT INITIAL.
        loop at lt_item into data(ls_item).
            INSERT VALUE #( stats = 'CRT' item = CORRESPONDING #( ls_item ) ) INTO TABLE lhc_buffer=>mt_buff_item.
            clear : ls_item.
        endloop.
      ENDIF.
    ENDIF.

    FREE : lt_item.
  ENDMETHOD.

  METHOD update.
    IF entities IS NOT INITIAL.
      DATA(lo_updt) = NEW zcl_pord_bom(  ).

      CALL METHOD lo_updt->update
        EXPORTING
          entities = entities
        IMPORTING
          ep_data  = DATA(lt_item)
        CHANGING
          mapped   = mapped
          failed   = failed
          reported = reported.

      IF lt_item IS NOT INITIAL.
        loop at lt_item into data(ls_item).
            INSERT VALUE #( stats = 'UPDT' item = CORRESPONDING #( ls_item ) ) INTO TABLE lhc_buffer=>mt_buff_item.
            clear : ls_item.
        endloop.
      ENDIF.

      FREE : lt_item.
    ENDIF.
  ENDMETHOD.

  METHOD delete.
    if keys is not initial.
        select *
          from zdt_pord_cr_item
           for all entries in @keys
         where sap_uuid eq @keys-Sap_Uuid
           and compo eq @keys-Compo
          into table @data(lt_item).

        IF lt_item IS NOT INITIAL.
            loop at lt_item into data(ls_item).
                INSERT VALUE #( stats = 'DEL' item = CORRESPONDING #( ls_item ) ) INTO TABLE lhc_buffer=>mt_buff_item.
                clear : ls_item.
            endloop.
        ENDIF.
        free : lt_item.
    endif.
  ENDMETHOD.

  METHOD createbom.
    if keys is not initial.
        data(lo_cbom) = new zcl_pord_bom(  ).

        call method lo_cbom->createbom
          EXPORTING
            keys     = keys
          CHANGING
            mapped   = mapped
            failed   = failed
            reported = reported.

        if mapped is not initial.
          APPEND VALUE #( %msg = new_message_with_text( severity = if_abap_behv_message=>severity-success
                                                        text     = |Item Added| ##NO_TEXT
                                 ) ) to reported-zi_pord_bom.
        endif.
    endif.
  ENDMETHOD.

  METHOD get_instance_features.
    if keys is not initial.
        READ ENTITIES OF ZI_PORD_BOM IN LOCAL MODE ##EML_READ_IN_LOCAL_MODE_OK
        ENTITY zi_pord_bom
        ALL FIELDS WITH CORRESPONDING #( keys )
        RESULT data(lt_enty).

        if lt_enty is not initial.
           result = VALUE #( for ls_enty in lt_enty (
                                    %tky = ls_enty-%tky
                                    %action-deletebom = COND #( WHEN ls_enty-Ortyp eq 'NRM' or ls_enty-Ortyp eq 'NRV' or ls_enty-Ortyp eq 'DIS' THEN if_abap_behv=>fc-o-disabled
                                                                ELSE COND #( WHEN ls_enty-Dlflg eq 'X' THEN if_abap_behv=>fc-o-disabled
                                                                             ELSE if_abap_behv=>fc-o-enabled )  )
*                                    %action-createbom = COND #( WHEN ls_enty-Ortyp eq 'SCR' THEN if_abap_behv=>fc-o-enabled
*                                                                ELSE if_abap_behv=>fc-o-disabled )
                                    %update = COND #( WHEN ls_enty-Ortyp eq 'NRM' or
                                                           ls_enty-Ortyp eq 'NVM' or
                                                           ls_enty-Ortyp eq 'RWK' or
                                                           ls_enty-Ortyp eq 'DIS' or
                                                           ls_enty-Ortyp eq 'SCR'
                                                      THEN if_abap_behv=>fc-o-disabled
                                                      ELSE if_abap_behv=>fc-o-enabled  )
                               )  ).

        else.
*            result = VALUE #( ( %action-createbom = if_abap_behv=>fc-o-enabled ) ).
        endif.
    endif.
  ENDMETHOD.

  METHOD deletebom.
    data(lo_del) = new zcl_pord_bom(  ).

    if keys is not initial.

        call method lo_del->deletebom
          EXPORTING
            keys     = keys
          CHANGING
            result   = result
            mapped   = mapped
            failed   = failed
            reported = reported.

    endif.
  ENDMETHOD.

  METHOD precheck_createbom.
    data : lt_strloc type string_table.

    if keys is not initial.

        data(lv_user) = cl_abap_context_info=>get_user_technical_name( ).

        lt_strloc = VALUE #( ( CONV string( '2601' ) )
                             ( CONV string( '2602' ) )
                             ( CONV string( '2603' ) )
                             ( CONV string( '2604' ) )
                             ( CONV string( '2605' ) )
                             ( CONV string( '3601' ) )
                             ( CONV string( '3602' ) )
                             ( CONV string( '3603' ) )
                             ( CONV string( '4601' ) )
                             ( CONV string( '4602' ) )
                             ( CONV string( '4603' ) )
                             ( CONV string( '2701' ) )
                             ( CONV string( '3701' ) )
                             ( CONV string( '4701' ) ) ).


        select
        single Prdor,
               Autyp,
               Werks,
               Ernam
          from zi_pord_cret
         where Ernam eq @lv_user
          into @data(ls_ord_typ).

        if ls_ord_typ is not initial and ls_ord_typ-Autyp ne 'SCRP'.
            APPEND VALUE #( %cid = keys[ 1 ]-%cid ) to failed-zi_pord_bom.

            APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CRET'
                                                number   = '020'
                                                severity = if_abap_behv_message=>severity-error
                                                v1 = ls_ord_typ-Autyp
                                   ) ) to reported-zi_pord_bom.

        elseif ls_ord_typ is not initial and ls_ord_typ-Autyp eq 'SCRP' and ls_ord_typ-Prdor is not initial.
            APPEND VALUE #( %cid = keys[ 1 ]-%cid ) to failed-zi_pord_bom.

            APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CRET'
                                                number   = '021'
                                                severity = if_abap_behv_message=>severity-error
                                   ) ) to reported-zi_pord_bom.

        elseif NOT line_exists( lt_strloc[ table_line = keys[ 1 ]-%param-strloc ] ) and ls_ord_typ is not initial and ls_ord_typ-Autyp eq 'SCRP'.
            APPEND VALUE #( %cid = keys[ 1 ]-%cid ) to failed-zi_pord_bom.

            APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CRET'
                                                number   = '022'
                                                severity = if_abap_behv_message=>severity-error
                                                v1 = keys[ 1 ]-%param-strloc
                                   ) ) to reported-zi_pord_bom.

        elseif ls_ord_typ is not initial and ls_ord_typ-Autyp eq 'SCRP' and ls_ord_typ-Werks ne keys[ 1 ]-%param-matplnt.
            APPEND VALUE #( %cid = keys[ 1 ]-%cid ) to failed-zi_pord_bom.

            APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CRET'
                                                number   = '024'
                                                severity = if_abap_behv_message=>severity-error
                                                v1 = keys[ 1 ]-%param-matplnt
                                                v2 = ls_ord_typ-Werks
                                   ) ) to reported-zi_pord_bom.
        endif.
    endif.
    clear : ls_ord_typ.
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

  METHOD check_before_save.

  ENDMETHOD.

  METHOD cleanup.
    free : lhc_buffer=>mt_buff_item.
  ENDMETHOD.

  METHOD cleanup_finalize.

  ENDMETHOD.

  METHOD finalize.

  ENDMETHOD.

  METHOD save.
    data : lt_dt_data type table of ZDT_PORD_CR_ITEM,
           ls_dt_data type zdt_pord_cr_item.

    if lhc_buffer=>mt_buff_item is not initial.
        loop at lhc_buffer=>mt_buff_item into data(ls_item).
            if ls_item-stats eq 'CRT'.
                ls_dt_data = CORRESPONDING #( ls_item ).

                if ls_dt_data is not initial.
                    modify zdt_pord_cr_item from @ls_dt_data.
                endif.
            endif.

            if ls_item-stats eq 'DEL'.
*                ls_dt_data = CORRESPONDING #( ls_item ).
*                ls_dt_data-dlflg = 'X'.
*                if ls_dt_data is not initial.
*                    modify zdt_pord_cr_item from @ls_dt_data.
*                endif.

                UPDATE zdt_pord_cr_item
                   set dlflg = 'X',
                       crflg = '',
                       upflg = ''
                 where sap_uuid eq @ls_item-sap_uuid
                   and compo eq @ls_item-compo
                   and fg_uuid eq @ls_item-fg_uuid
                   and matnr eq @ls_item-matnr.

                APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CRET'
                                                    number   = '006'
                                                    severity = if_abap_behv_message=>severity-information
                                                    v1       = ls_dt_data-compo   )
                               ) to reported-zi_pord_bom.
            endif.

            if ls_item-stats eq 'UPDT'.
*                ls_dt_data = CORRESPONDING #( ls_item ).
*                ls_dt_data-upflg = 'X'.
*                if ls_dt_data is not initial.
*                    modify zdt_pord_cr_item from @ls_dt_data.
*                endif.

                UPDATE zdt_pord_cr_item
                   set dlflg = '',
                       crflg = '',
                       upflg = 'X'
                 where sap_uuid eq @ls_item-sap_uuid
                   and compo eq @ls_item-compo
                   and fg_uuid eq @ls_item-fg_uuid
                   and matnr eq @ls_item-matnr.
            endif.

            clear : ls_dt_data, ls_item.
        endloop.
    endif.

  ENDMETHOD.

ENDCLASS.
