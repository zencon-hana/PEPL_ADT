CLASS zcl_mdn_gate DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    TYPES : BEGIN OF ty_exist,
              gate_no  TYPE n LENGTH 10,
              mdn_no   TYPE n LENGTH 10,
              supplier TYPE lifnr,
              inv_no   TYPE xblnr,
            END OF ty_exist,
            tt_exist type standard table of ty_exist with default key.

    TYPES : BEGIN OF ty_data,
              asndocid TYPE c LENGTH 10,
            END OF ty_data,
            gt_data TYPE STANDARD TABLE OF ty_data WITH DEFAULT KEY.

    TYPES : BEGIN OF ty_mdet,
              id             TYPE string,
              asndocid       TYPE string,
              itemid         type string,
              ditemqty       TYPE string,
              deldocno       TYPE string,
              asndocdt       TYPE string,
              deldocdt       TYPE string,
              delvehno       TYPE string,
              material       TYPE string,
              itemdesc       TYPE string,
              purordno       TYPE string,
              poitemno       TYPE string,
              delplant       TYPE string,
              delstloc       TYPE string,
              vendorno       TYPE string,
              bsvendor       TYPE string,
              inmatamt       TYPE string,
              inwardno       TYPE string,
              inwarddt       TYPE string,
              dconfqty       TYPE string,
              delcnfid       TYPE string,
              delcnfdt       TYPE string,
              asdocind       TYPE string,
              asnconf        TYPE string,
              sch_qty        TYPE string,
              sch_date       TYPE string,
              taxable_amount TYPE string,
              gst_amount     TYPE string,
              gross_amount   TYPE string,
              is_disable     TYPE string,
              etenr          type string,
              remark         type string,
              drwngno        type string,
              ewaybillno     type string,
              modeoftransport type string,
            END OF ty_mdet.

    TYPES : BEGIN OF ty_resp,
              status   TYPE string,
              asn_data TYPE TABLE OF ty_mdet WITH DEFAULT KEY,
            END OF ty_resp.

    TYPES : BEGIN OF ty_sync,
              token TYPE string,
              data  TYPE TABLE OF ty_data WITH DEFAULT KEY,
            END OF ty_sync.

    TYPES : BEGIN OF ty_ekpo,
              ebeln TYPE c LENGTH 10,
              ebelp TYPE n LENGTH 5,
              lifnr TYPE lifnr,
            END OF ty_ekpo.

    TYPES : BEGIN OF ty_item,
              ebeln TYPE ebeln,
              ebelp TYPE ebelp,
              bukrs TYPE bukrs,
              werks TYPE werks_d,
              lgort TYPE lgort_d,
              lifnr TYPE lifnr,
              matnr TYPE matnr,
              maktx TYPE string,
              meins TYPE meins,
              netpr type p length 13 decimals 2,
              peinh type p length 5 decimals 0,
            END OF ty_item.

    TYPES : BEGIN OF ty_shto,
              lifnr TYPE n LENGTH 10,
            END OF ty_shto.

    TYPES : ty_tabl TYPE zdt_mdn_gate,
            gt_tabl TYPE STANDARD TABLE OF ty_tabl WITH DEFAULT KEY,
            ty_num  TYPE c LENGTH 10,
            ty_gate type zdt_gate_entry,
            tt_gate type standard table of zdt_gate_entry with default key.

    TYPES : tt_map_early  TYPE RESPONSE FOR MAPPED EARLY zi_mdn_gate,
            tt_fail_early TYPE RESPONSE FOR FAILED EARLY zi_mdn_gate,
            tt_rept_early TYPE RESPONSE FOR REPORTED EARLY zi_mdn_gate.

    TYPES : tt_read_keys TYPE TABLE FOR READ IMPORT zi_mdn_gate,
            tt_read_rslt TYPE TABLE FOR READ RESULT zi_mdn_gate,
            tt_gmdn_keys TYPE TABLE FOR ACTION IMPORT zi_mdn_gate~getmdn,
            tt_cgat_keys TYPE TABLE FOR ACTION IMPORT zi_mdn_gate~cretgate,
            tt_cgat_rslt TYPE TABLE FOR ACTION RESULT zi_mdn_gate~cretgate,
            tt_ainv_keys TYPE TABLE FOR ACTION IMPORT zi_mdn_gate~addinv,
            tt_ainv_rslt TYPE TABLE FOR ACTION RESULT zi_mdn_gate~addinv,
            tt_updt_enty TYPE TABLE FOR UPDATE zi_mdn_gate.

    TYPES : BEGIN OF ty_line.
              INCLUDE TYPE I_SchedglineApi01.
    TYPES :   srnum TYPE i,
            END OF ty_line.

    TYPES : tt_line TYPE STANDARD TABLE OF ty_line WITH DEFAULT KEY.

    TYPES : tt_range_month TYPE RANGE OF budat.

    CLASS-DATA : lv_count TYPE i,
                 lv_cdate TYPE d,
                 lv_ndate TYPE d,
                 wa_cline TYPE ty_line,
                 it_cline TYPE tt_line,
                 wa_nline TYPE ty_line,
                 it_nline TYPE tt_line,
                 it_line  TYPE tt_line.

    CLASS-DATA : wa_data TYPE ty_data,
                 it_data TYPE gt_data,
                 wa_resp TYPE ty_resp,
                 wa_sync TYPE ty_sync,
                 wa_json TYPE string,
                 wa_item TYPE ty_item,
                 it_item TYPE STANDARD TABLE OF ty_item WITH DEFAULT KEY,
                 wa_tabl TYPE ty_tabl,
                 it_tabl TYPE STANDARD TABLE OF ty_tabl WITH DEFAULT KEY,
                 wa_ekpo TYPE ty_ekpo,
                 it_ekpo TYPE STANDARD TABLE OF ty_ekpo WITH DEFAULT KEY,
                 wa_shto TYPE ty_shto,
                 it_shto TYPE STANDARD TABLE OF ty_shto WITH DEFAULT KEY.

    METHODS:    read    IMPORTING keys     TYPE tt_read_keys
                        CHANGING  result   TYPE tt_read_rslt
                                  failed   TYPE tt_fail_early
                                  reported TYPE tt_rept_early,

      getmdn  IMPORTING keys     TYPE tt_gmdn_keys
              EXPORTING record   TYPE gt_tabl
              CHANGING  mapped   TYPE tt_map_early
                        failed   TYPE tt_fail_early
                        reported TYPE tt_rept_early,

      update  IMPORTING entities TYPE tt_updt_enty
              CHANGING  mapped   TYPE tt_map_early
                        failed   TYPE tt_fail_early
                        reported TYPE tt_rept_early,

      cretgate    IMPORTING keys     TYPE tt_cgat_keys
                  EXPORTING record   TYPE gt_tabl
                            exist    TYPE tt_exist
                  CHANGING  result   TYPE tt_cgat_rslt
                            mapped   TYPE tt_map_early
                            failed   TYPE tt_fail_early
                            reported TYPE tt_rept_early,

      addinv  IMPORTING keys     TYPE tt_ainv_keys
              EXPORTING record   TYPE gt_tabl
              CHANGING  result   TYPE tt_ainv_rslt
                        mapped   TYPE tt_map_early
                        failed   TYPE tt_fail_early
                        reported TYPE tt_rept_early.

    CLASS-METHODS : get_fiscal_dates   IMPORTING ip_zxdat TYPE budat
                                       EXPORTING ep_fdate TYPE budat
                                                 ep_ldate TYPE budat,
                    check_dupl importing ip_ven_no type lifnr
                                         ip_inv_no type xblnr
                                         ip_inv_dt type budat
                               returning value(rt_dupl) type tt_gate.

      interfaces : zif_cons_var,
      if_sadl_exit_calc_element_read.
    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
    CLASS-METHODS :   data_json IMPORTING ip_data        TYPE ty_sync
                                RETURNING VALUE(rt_json) TYPE string,
      json_data   IMPORTING ip_json TYPE string
                  CHANGING  ep_data TYPE ty_resp,
      get_unit        IMPORTING ip_unit        TYPE meins
                      RETURNING VALUE(rt_unit) TYPE string,
      get_month_dates IMPORTING ip_sydate      TYPE d
                      RETURNING VALUE(rt_date) TYPE tt_range_month,
      get_soqty IMPORTING ip_ponum       TYPE ebeln
                          ip_poitm       TYPE ebelp
                RETURNING VALUE(rt_oqty) TYPE menge_d.
ENDCLASS.



CLASS ZCL_MDN_GATE IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  ENDMETHOD.


  METHOD addinv.
    DATA : wa_data  TYPE zdt_gate_entry,
           it_data  TYPE TABLE OF zdt_gate_entry,
           lv_resp  TYPE string,
           lv_gnum  TYPE c LENGTH 10,
           lv_lifnr TYPE string,
           lv_zxdat TYPE budat,
           lv_xblnr TYPE string.

    IF keys IS NOT INITIAL.

      DATA(lv_user) = cl_abap_context_info=>get_user_technical_name( ).

      SELECT *
        FROM zdt_gate_entry
         FOR ALL ENTRIES IN @keys
       WHERE mdn_no EQ @keys-MdnNo
         AND sap_uuid EQ @keys-SapUuid
         AND created_by EQ @lv_user
        INTO TABLE @DATA(it_temp).                      "#EC CI_NOWHERE

      IF it_temp IS NOT INITIAL.
        LOOP AT it_temp INTO DATA(wa_temp).
          wa_data = CORRESPONDING #( DEEP wa_temp ).
          wa_data-inv_recvd = 'X'.
          wa_data-last_changed_by = lv_user.
          GET TIME STAMP FIELD wa_data-last_changed_at.

          APPEND : wa_data TO it_data.
          CLEAR : wa_data.
        ENDLOOP.

        IF it_data IS NOT INITIAL.
          record = CORRESPONDING #( DEEP it_data ).
        ENDIF.

        READ ENTITIES OF zi_mdn_gate
        ENTITY zi_mdn_gate
        ALL FIELDS WITH CORRESPONDING #( keys )
        RESULT DATA(lt_result).

        IF lt_result IS NOT INITIAL.
          result = VALUE #( FOR ls_result IN lt_result (  %key = ls_result-%key
                                                          %param = CORRESPONDING #( ls_result ) ) ).
        ENDIF.
      ENDIF.
    ENDIF.
    CLEAR : lv_user.

  ENDMETHOD.


  METHOD if_sadl_exit_calc_element_read~calculate.

  ENDMETHOD.


  METHOD cretgate.
    data : ls_data type zdt_mdn_gate,
           lt_data type standard table of zdt_mdn_gate,
           ls_exist type ty_exist,
           lt_exist type standard table of ty_exist,
           lv_gate_no type zdt_gate_entry-gate_no.

    data : rg_budat type range of budat.

    if keys is not initial.
        select *
          from zdt_mdn_gate
           for all entries in @keys
         where sap_uuid eq @keys-SapUuid
           and mdn_no eq @keys-MdnNo
          into table @data(lt_enty).

        if lt_enty is not initial.
            loop at lt_enty into data(ls_enty).

                call method zcl_mdn_gate=>get_fiscal_dates
                  EXPORTING
                    ip_zxdat = ls_enty-vend_inv_dt
                  IMPORTING
                    ep_fdate = data(lv_fdate)
                    ep_ldate = data(lv_ldate).

                rg_budat = VALUE #( (   sign = 'I'
                                        option = 'BT'
                                        low = lv_fdate
                                        high = lv_ldate ) ).

                select *
                  from zdt_gate_entry
                 where mdn_no eq @ls_enty-mdn_no
                   and stat_ind eq ''
                  into table @data(lt_dupl).

                if lt_dupl is initial.
                    select *
                      from zdt_gate_entry
                     where vend_no eq @ls_enty-vend_no
                       and vend_inv_no eq @ls_enty-vend_inv_no
                       and vend_inv_dt in @rg_budat
                       and stat_ind eq ''
                      into table @lt_dupl.
                endif.

                if lt_dupl is initial.
                    ls_data = CORRESPONDING #( DEEP ls_enty ).
*                    if lv_gate_no is initial.
*                        lv_gate_no = zcl_num_range=>get_ge_in_num_next( ).
*                    endif.
*                    ls_data-gate_no = lv_gate_no.
                    ls_data-inv_recvd = 'X'.

                    append : ls_data to lt_data.
                     clear : ls_data, ls_enty.

                elseif lt_dupl is not initial.
                    loop at lt_dupl into data(ls_dupl).
                        ls_exist-gate_no = ls_dupl-gate_no.
                        ls_exist-inv_no = ls_dupl-vend_inv_no.
                        ls_exist-mdn_no = ls_dupl-mdn_no.
                        ls_exist-supplier = ls_dupl-vend_no.

                        append : ls_exist to lt_exist.
                         clear : ls_exist.
                    endloop.
                endif.

                free : lt_dupl.
            endloop.

            if lt_data is not initial.
                record = CORRESPONDING #( DEEP lt_data ).
            endif.

            if lt_exist is not initial.
               exist = CORRESPONDING #( DEEP lt_exist ).
            endif.

        READ ENTITIES OF ZI_MDN_GATE
        ENTITY zi_MDN_gate
        ALL FIELDS WITH CORRESPONDING #( DEEP keys )
        RESULT DATA(lt_result).

        result = VALUE #( for ls_result in lt_result ( %key = ls_result-%key
                                                       %param = CORRESPONDING #( DEEP ls_result ) ) ).

        endif.
    endif.

    free : lt_data, lt_exist.

  ENDMETHOD.


  METHOD getmdn.
    TYPES : BEGIN OF ty_mdn,
              mdnno TYPE c LENGTH 10,
            END OF ty_mdn.

    DATA : lv_temp  TYPE string,
           lv_resp  TYPE string,
           wa_mdno  TYPE ty_mdn,
           it_mdno  TYPE TABLE OF ty_mdn WITH DEFAULT KEY,
           wa_gate  TYPE zdt_mdn_gate,
           it_gate  TYPE STANDARD TABLE OF zdt_mdn_gate WITH DEFAULT KEY,
           ls_exist TYPE ty_exist,
           lt_exist TYPE STANDARD TABLE OF ty_exist WITH DEFAULT KEY.
*           it_cret type table for create zi_mdn_gate.

    DATA : lv_ebeln TYPE c LENGTH 10,
           lv_ebelp TYPE n LENGTH 5,
           lv_lifnr TYPE lifnr,
           lv_zxdat TYPE string,
           lv_nrow  TYPE i,
           lv_url   TYPE string.

    DATA : lv_tdate TYPE budat,
           lv_ttime TYPE string.

    IF keys IS NOT INITIAL.
      LOOP AT keys INTO DATA(key).
        lv_temp = key-%param-mdnno.
        CONDENSE lv_temp NO-GAPS.
        wa_mdno-mdnno = lv_temp.
        APPEND : wa_mdno TO it_mdno.
        CLEAR : wa_mdno, lv_temp.
      ENDLOOP.

      SELECT *
        FROM zdt_gate_entry
         FOR ALL ENTRIES IN @it_mdno
       WHERE mdn_no EQ @it_mdno-mdnno
         and gate_cat eq 'B2S2'
         and stat_ind eq ''
         and matdoc_no is not initial
        INTO TABLE @DATA(lt_entry).                     "#EC CI_NOWHERE

      IF lt_entry IS NOT INITIAL.
        LOOP AT lt_entry INTO DATA(ls_entry).
          wa_gate = CORRESPONDING #( ls_entry ).

          SELECT
          SINGLE *
            FROM i_schedgagrmtitmapi01
           WHERE schedulingagreement EQ @wa_gate-purord_no
             AND schedulingagreementitem EQ @wa_gate-purord_item
             AND Material EQ @wa_gate-material
            INTO @DATA(ls_schd).

          IF ls_schd IS INITIAL.
            SELECT
            SINGLE *
              FROM i_purchaseorderitemapi01 "#EC CI_ALL_FIELDS_NEEDED
             WHERE purchaseorder EQ @wa_gate-purord_no
               AND purchaseorderitem EQ @wa_gate-purord_item
               AND Material EQ @wa_gate-material
              INTO @DATA(ls_pord).

            wa_gate-net_amount = ls_pord-NetPriceAmount.
            wa_gate-qty_per = ls_pord-NetPriceQuantity.
            wa_gate-total_amount = ( ( wa_gate-del_note_qty * wa_gate-net_amount ) / wa_gate-qty_per ).
          ELSE.
            wa_gate-net_amount = ls_schd-NetPriceAmount.
            wa_gate-qty_per = ls_pord-NetPriceQuantity.
            wa_gate-total_amount = ( ( wa_gate-del_note_qty * wa_gate-net_amount ) / wa_gate-qty_per ).
          ENDIF.

          wa_gate-display_by = cl_abap_context_info=>get_user_technical_name( ).
          wa_gate-sch_open_qty = zcl_mdn_gate=>get_soqty( ip_ponum = wa_gate-purord_no ip_poitm = wa_gate-purord_item ).

          APPEND : wa_gate TO it_gate.
          CLEAR : wa_gate, ls_pord, ls_schd.

        ENDLOOP.

        IF it_gate IS NOT INITIAL.
          record = CORRESPONDING #( DEEP it_gate ).
        ENDIF.

      ELSE.
        wa_data-asndocid = it_mdno[ 1 ]-mdnno.
        APPEND : wa_data TO it_data.

        wa_sync-token = zif_cons_var=>portal_tkn.
        wa_sync-data = it_data.

        wa_json = zcl_mdn_gate=>data_json( ip_data = wa_sync ).

        IF wa_json IS NOT INITIAL.
          TRY.

              DATA(lv_cotx_url) = cl_abap_context_info=>get_system_url( ).

              IF lv_cotx_url CS '434367' OR lv_cotx_url CS '437161' .
                lv_url = zif_cons_var=>portal_dev.
              ELSE.
                lv_url = zif_cons_var=>portal_prd.
              ENDIF.

              lv_resp = zcl_api=>call_apip(
                          ip_data     = wa_json
                          ip_url      = lv_url "zif_cons_var=>portal_dev
                          ip_url_path = zif_cons_var=>normge_mdn
                        ).
            CATCH cx_web_http_client_error INTO DATA(lx_clnt).
              DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( lx_clnt )->if_message~get_longtext( ).
              ##NO_HANDLER
            CATCH cx_abap_context_info_error INTO DATA(lx_context).
              exception_message = cl_message_helper=>get_latest_t100_exception( lx_context )->if_message~get_longtext( ).
              ##NO_HANDLER
              "handle exception
          ENDTRY.
        ENDIF.

        IF lv_resp IS NOT INITIAL.
          CALL METHOD zcl_mdn_gate=>json_data
            EXPORTING
              ip_json = lv_resp
            CHANGING
              ep_data = wa_resp.
        ENDIF.

        IF wa_resp IS NOT INITIAL.
          IF wa_resp-status EQ '200'.
            FREE : it_ekpo.

            LOOP AT wa_resp-asn_data ASSIGNING FIELD-SYMBOL(<lfs_ekpo>).
              CONDENSE <lfs_ekpo>-purordno NO-GAPS.
              CONDENSE <lfs_ekpo>-poitemno NO-GAPS.
              CONDENSE <lfs_ekpo>-vendorno NO-GAPS.

              wa_ekpo-ebeln = <lfs_ekpo>-purordno.
              wa_ekpo-ebelp = <lfs_ekpo>-poitemno.
              wa_ekpo-lifnr = <lfs_ekpo>-vendorno.

              APPEND: wa_ekpo TO it_ekpo.
              CLEAR: wa_ekpo.
            ENDLOOP.

            IF it_ekpo IS NOT INITIAL.
              SELECT *
                FROM i_schedgagrmtitmapi01
                 FOR ALL ENTRIES IN @it_ekpo
               WHERE schedulingagreement EQ @it_ekpo-ebeln
                 AND schedulingagreementitem EQ @it_ekpo-ebelp
                 AND Material IS NOT INITIAL
                INTO TABLE @DATA(it_schd).

              IF it_schd IS NOT INITIAL.
                LOOP AT it_schd INTO DATA(wa_schd).
                  wa_item-bukrs = wa_schd-companycode.
                  wa_item-ebeln = wa_schd-schedulingagreement.
                  wa_item-ebelp = wa_schd-schedulingagreementitem.
                  wa_item-lgort = wa_schd-storagelocation.
                  wa_item-matnr = wa_schd-material.
                  wa_item-maktx = wa_schd-purchasingdocumentitemtext.
                  wa_item-werks = wa_schd-plant.
                  IF wa_schd-OrderPriceUnit EQ wa_schd-OrderQuantityUnit.
                    wa_item-meins = zcl_mdn_gate=>get_unit( ip_unit = wa_schd-OrderPriceUnit ).
                  ELSEIF wa_schd-OrderPriceUnit NE wa_schd-OrderQuantityUnit.
                    wa_item-meins = zcl_mdn_gate=>get_unit( ip_unit = wa_schd-OrderQuantityUnit ).
                  ENDIF.
                  wa_item-netpr = wa_schd-NetPriceAmount.
                  wa_item-peinh = wa_schd-NetPriceQuantity.
                  APPEND : wa_item TO it_item.
                  CLEAR : wa_item, wa_schd.
                ENDLOOP.
              ELSE.
                SELECT *
                  FROM i_purchaseorderitemapi01
                   FOR ALL ENTRIES IN @it_ekpo
                 WHERE purchaseorder EQ @it_ekpo-ebeln
                   AND purchaseorderitem EQ @it_ekpo-ebelp
                   AND Material IS NOT INITIAL
                  INTO TABLE @DATA(it_pord).

                IF it_pord IS NOT INITIAL.
                  LOOP AT it_pord INTO DATA(wa_pord).
                    wa_item-bukrs = wa_pord-companycode.
                    wa_item-ebeln = wa_pord-purchaseorder.
                    wa_item-ebelp = wa_pord-purchaseorderitem.
                    wa_item-lgort = wa_pord-storagelocation.
                    wa_item-matnr = wa_pord-material.
                    wa_item-maktx = wa_pord-purchaseorderitemtext.
                    wa_item-werks = wa_pord-plant.
                    IF wa_pord-OrderPriceUnit EQ wa_pord-PurchaseOrderQuantityUnit.
                      wa_item-meins = zcl_mdn_gate=>get_unit( ip_unit = wa_pord-OrderPriceUnit ).
                    ELSEIF wa_pord-OrderPriceUnit NE wa_pord-PurchaseOrderQuantityUnit.
                      wa_item-meins = zcl_mdn_gate=>get_unit( ip_unit = wa_pord-PurchaseOrderQuantityUnit ).
                    ENDIF.
                    wa_item-netpr = wa_pord-NetPriceAmount.
                    wa_item-peinh = wa_pord-NetPriceQuantity.
                    APPEND : wa_item TO it_item.
                    CLEAR : wa_item, wa_pord.
                  ENDLOOP.
                ENDIF.
              ENDIF.

              IF it_item IS NOT INITIAL.
                SELECT *
                  FROM i_supplier
                   FOR ALL ENTRIES IN @it_ekpo
                 WHERE supplier EQ @it_ekpo-lifnr
                  INTO TABLE @DATA(it_lfa1).  "#EC CI_ALL_FIELDS_NEEDED
              ENDIF.
            ENDIF.

            LOOP AT wa_resp-asn_data INTO DATA(wa_mdat).
              CONDENSE wa_mdat-purordno NO-GAPS.
              CONDENSE wa_mdat-poitemno NO-GAPS.
              CONDENSE wa_mdat-vendorno NO-GAPS.

              lv_ebeln = wa_mdat-purordno.
              lv_ebelp = wa_mdat-poitemno.
              lv_lifnr = wa_mdat-vendorno.

              "IF wa_mdat-asdocind EQ 'N' AND wa_mdat-is_disable NE '1'.
              IF wa_mdat-is_disable NE '1'.

                READ TABLE it_item INTO wa_item WITH KEY ebeln = lv_ebeln
                                                         ebelp = lv_ebelp.

                READ TABLE it_lfa1 INTO DATA(wa_lfa1) WITH KEY supplier = lv_lifnr.

                IF wa_item IS NOT INITIAL.
                  DATA(getdat_uuid) = cl_uuid_factory=>create_system_uuid( ).
                  TRY.
                      wa_tabl-sap_uuid    = getdat_uuid->create_uuid_x16( ).
                    CATCH cx_uuid_error INTO DATA(lx_uuid).
                      exception_message = cl_message_helper=>get_latest_t100_exception( lx_uuid )->if_message~get_longtext( ).
                      ##NO_HANDLER
                  ENDTRY.
                  wa_tabl-comp_code = wa_item-bukrs.
                  wa_tabl-purord_no = wa_item-ebeln.
                  wa_tabl-purord_item = wa_item-ebelp.
                  GET TIME STAMP FIELD wa_tabl-created_at.
                  wa_tabl-created_by = cl_abap_context_info=>get_user_technical_name( ).
                  wa_tabl-display_by = cl_abap_context_info=>get_user_technical_name( ).
                  wa_tabl-str_loc = wa_item-lgort.
                  wa_tabl-vend_no = wa_mdat-vendorno.
                  wa_tabl-del_note_unit = zcl_mdn_gate=>get_unit( ip_unit = wa_item-meins )."wa_item-meins.
                  wa_tabl-del_note_qty = wa_mdat-ditemqty.
                  wa_tabl-sch_open_qty = zcl_mdn_gate=>get_soqty( ip_ponum = wa_item-ebeln ip_poitm = wa_item-ebelp ).
                  wa_tabl-sch_oqty_unit = zcl_mdn_gate=>get_unit( ip_unit = wa_item-meins ).
                  wa_tabl-material = wa_mdat-material.
                  wa_tabl-mat_text = wa_item-maktx.
                  wa_tabl-net_amount = wa_item-netpr.
                  wa_tabl-qty_per = wa_item-peinh.
                  wa_tabl-total_amount = ( ( wa_tabl-net_amount * wa_tabl-del_note_qty ) / wa_tabl-qty_per ).
                  wa_tabl-vend_name = wa_lfa1-suppliername.
                  wa_tabl-plant = wa_item-werks.
                  wa_tabl-vend_inv_no = wa_mdat-deldocno.
                  wa_tabl-vehicle_no = wa_mdat-delvehno.
                  wa_tabl-gate_cat = 'MDN'.
                  wa_tabl-dir_ind = '1'.
                  wa_tabl-mdn_no = wa_mdat-asndocid.
                  wa_tabl-mdn_item = wa_mdat-itemid.
                  lv_zxdat = wa_mdat-deldocdt(10).
                  REPLACE ALL OCCURRENCES OF '-' IN lv_zxdat WITH space.
                  CONDENSE lv_zxdat NO-GAPS.
                  wa_tabl-vend_inv_dt = lv_zxdat.
                  wa_tabl-mat_drw_no = wa_mdat-drwngno.
                  wa_tabl-ewb_no = wa_mdat-ewaybillno.
                  wa_tabl-mode_of_trns = wa_mdat-modeoftransport.
                  APPEND : wa_tabl TO it_tabl.
                  CLEAR : wa_tabl, wa_mdat, lv_zxdat, wa_lfa1, wa_item, lv_ebeln, lv_ebelp, lv_lifnr.
                ENDIF.
              ENDIF.
            ENDLOOP.

            IF it_tabl IS NOT INITIAL.
              record = CORRESPONDING #( DEEP it_tabl ).
            ENDIF.
          ENDIF.
        ENDIF.
      ENDIF.
    ENDIF.

  ENDMETHOD.


  METHOD if_sadl_exit_calc_element_read~get_calculation_info.

  ENDMETHOD.


  METHOD read.
    DATA(lv_user) = cl_abap_context_info=>get_user_technical_name( ).

    SELECT *
      FROM zi_mdn_gate  "#EC CI_FAE_LINES_ENSURED
       FOR ALL ENTRIES IN @keys
     WHERE MdnNo EQ @keys-MdnNo
       AND SapUuid EQ @keys-SapUuid
       AND CreatedBy EQ @lv_user
      INTO TABLE @DATA(it_temp).

    IF it_temp IS NOT INITIAL.
      result = CORRESPONDING #( DEEP it_temp ).
    ENDIF.

    FREE : it_temp, lv_user.
  ENDMETHOD.


  METHOD update.

  ENDMETHOD.


  METHOD data_json.
    rt_json = /ui2/cl_json=>serialize(  data = ip_data
                                      compress = abap_false
                                      pretty_name = /ui2/cl_json=>pretty_mode-user_low_case ).
  ENDMETHOD.


  METHOD get_month_dates.
    DATA : lv_first_day TYPE d,
           lv_last_day  TYPE d.

    lv_first_day = ip_sydate.

    lv_first_day+6(2) = '01'.

    lv_last_day = lv_first_day + 31.

    lv_last_day+6(2) = '01'. "forcefully make it one.

    lv_last_day = lv_last_day - 1. "to get the last day of month.

    rt_date = VALUE #( ( sign       = 'I'
                         option     = 'BT'
                         low        = lv_first_day
                         high       = lv_last_day ) ).
  ENDMETHOD.


  METHOD get_unit.
    IF ip_unit IS NOT INITIAL.

      SELECT
      SINGLE UnitOfMeasure,
             UnitOfMeasureISOCode,
             UnitOfMeasure_E
        FROM I_UnitOfMeasure
       WHERE UnitOfMeasure EQ @ip_unit
        INTO @DATA(ls_punit).

      rt_unit = ls_punit-UnitOfMeasure_E.
      CONDENSE rt_unit NO-GAPS.
      CLEAR : ls_punit.

    ENDIF.
  ENDMETHOD.


  METHOD json_data.
    /ui2/cl_json=>deserialize(  EXPORTING   json = ip_json
                                          pretty_name = /ui2/cl_json=>pretty_mode-user_low_case
                              CHANGING    data = ep_data ).
  ENDMETHOD.


  METHOD get_soqty.
    DATA(lt_date) = zcl_mdn_gate=>get_month_dates( ip_sydate = cl_abap_context_info=>get_system_date( ) ).

    SELECT *
      FROM I_PurOrdScheduleLineAPI01
     WHERE PurchaseOrder EQ @ip_ponum
       AND PurchaseOrderItem EQ @ip_poitm
      INTO TABLE @DATA(lt_p_schl).

    IF lt_p_schl IS INITIAL.
      SELECT *
         FROM I_SchedglineApi01
        WHERE SchedulingAgreement EQ @ip_ponum
          AND SchedulingAgreementItem EQ @ip_poitm
          AND ScheduleLineDeliveryDate IN @lt_date
         INTO TABLE @DATA(lt_s_schl).
    ENDIF.

    IF lt_p_schl IS NOT INITIAL.
      LOOP AT lt_p_schl INTO DATA(ls_p_schl) WHERE PurchaseOrder = ip_ponum
                                               AND PurchaseOrderItem = ip_poitm.
        CASE ls_p_schl-DelivDateCategory.
          WHEN '1'.
            IF ls_p_Schl-ScheduleLineOrderQuantity GE ls_p_schl-RoughGoodsReceiptQty.
              rt_oqty = rt_oqty + ( ls_p_Schl-ScheduleLineOrderQuantity - ls_p_schl-RoughGoodsReceiptQty ).
            ENDIF.
          WHEN OTHERS.
            IF ls_p_Schl-ScheduleLineOrderQuantity GE ls_p_schl-RoughGoodsReceiptQty.
              IF rt_oqty GT 0.
                rt_oqty = rt_oqty + ( ls_p_Schl-ScheduleLineOrderQuantity - ls_p_schl-RoughGoodsReceiptQty ).
              ELSE.
                rt_oqty = ls_p_Schl-ScheduleLineOrderQuantity - ls_p_schl-RoughGoodsReceiptQty.
              ENDIF.
            ENDIF.
        ENDCASE.
        CLEAR : ls_p_schl.
      ENDLOOP.
    ENDIF.

    IF lt_s_schl IS NOT INITIAL.
      LOOP AT lt_s_schl INTO DATA(ls_s_schl) WHERE SchedulingAgreement = ip_ponum
                                               AND SchedulingAgreementItem = ip_poitm.
        CASE ls_s_schl-DelivDateCategory.
          WHEN '1'.
            IF ls_s_Schl-ScheduleLineOrderQuantity GE ls_s_schl-RoughGoodsReceiptQty.
              rt_oqty = rt_oqty + ( ls_s_Schl-ScheduleLineOrderQuantity - ls_s_schl-RoughGoodsReceiptQty ).
            ENDIF.
          WHEN OTHERS.
            IF ls_s_Schl-ScheduleLineOrderQuantity GE ls_s_schl-RoughGoodsReceiptQty.
              IF rt_oqty GT 0.
                rt_oqty = rt_oqty + ( ls_s_Schl-ScheduleLineOrderQuantity - ls_s_schl-RoughGoodsReceiptQty ).
              ELSE.
                rt_oqty = ls_s_Schl-ScheduleLineOrderQuantity - ls_s_schl-RoughGoodsReceiptQty.
              ENDIF.
            ENDIF.
        ENDCASE.
        CLEAR : ls_s_schl.
      ENDLOOP.
    ENDIF.

    FREE : lt_s_schl, lt_p_schl, ls_s_schl, ls_p_schl, lt_date.
  ENDMETHOD.


  METHOD get_fiscal_dates.
    DATA : lv_budat    TYPE budat,
           lv_fyear    TYPE n LENGTH 4,
           lv_pfyear   TYPE n LENGTH 4,
           lv_nfyear   TYPE n LENGTH 4,
           lv_chk_fdat TYPE budat,
           lv_chk_ldat TYPE budat.

    IF ip_zxdat IS NOT INITIAL.
      lv_budat = ip_zxdat.
      lv_fyear = lv_budat(4).

      IF lv_budat IS NOT INITIAL.
        CONCATENATE lv_fyear '0101' INTO lv_chk_fdat.
        CONCATENATE lv_fyear '0331' INTO lv_chk_ldat.

        IF lv_budat GE lv_chk_fdat AND lv_budat LE lv_chk_ldat.
          lv_pfyear = lv_fyear - 1.
          CONCATENATE lv_pfyear '0401' INTO ep_fdate.
          CONCATENATE lv_fyear '0331' INTO ep_ldate.
        ELSE.
          IF lv_budat GT lv_chk_ldat.
            lv_nfyear = lv_fyear + 1.
            CONCATENATE lv_fyear '0401' INTO ep_fdate.
            CONCATENATE lv_nfyear '0331' INTO ep_ldate.
          ENDIF.
        ENDIF.
      ENDIF.
    ENDIF.
    CLEAR : lv_budat, lv_fyear, lv_pfyear, lv_nfyear, lv_chk_fdat, lv_chk_ldat.
  ENDMETHOD.


  METHOD CHECK_DUPL.
    data : rg_budat type range of budat.

    call method zcl_man_gate=>get_fiscal_dates
      EXPORTING
        ip_zxdat = ip_inv_dt
      IMPORTING
        ep_fdate = data(lv_fdate)
        ep_ldate = data(lv_ldate).

    rg_budat = VALUE #( ( sign = 'I' option = 'BT' low = lv_fdate high = lv_ldate ) ).

    select *
      from zdt_gate_entry
     where vend_no eq @ip_ven_no
       and vend_inv_no eq @ip_inv_no
       and vend_inv_dt in @rg_budat
       and stat_ind eq ''
      into table @data(lt_entry).

    if lt_entry is not initial.
        rt_dupl = CORRESPONDING #( lt_entry ).
    endif.

    free : rg_budat.
  ENDMETHOD.
ENDCLASS.
