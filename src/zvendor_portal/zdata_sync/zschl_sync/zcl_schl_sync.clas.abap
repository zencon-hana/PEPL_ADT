CLASS zcl_schl_sync DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    TYPES : tt_map_early  TYPE RESPONSE FOR MAPPED EARLY zi_schl_sync,
            tt_fail_early TYPE RESPONSE FOR FAILED EARLY zi_schl_sync,
            tt_rept_early TYPE RESPONSE FOR REPORTED EARLY zi_schl_sync.

    TYPES : tt_read_keys TYPE TABLE FOR READ IMPORT zi_schl_sync,
            tt_read_rslt TYPE TABLE FOR READ RESULT zi_schl_sync,
            tt_post_keys TYPE TABLE FOR ACTION IMPORT zi_schl_sync~post,
            tt_post_rslt TYPE TABLE FOR ACTION RESULT zi_schl_sync~post.

    TYPES : BEGIN OF ty_schl,
              ameng TYPE string,
              dabmg TYPE string,
              ebeln TYPE string,
              ebelp TYPE string,
              eindt TYPE string,
              estkz TYPE string,
              etenr TYPE string,
              lifnr TYPE string,
              lpein TYPE string,
              matnr TYPE string,
              menge TYPE string,
              slfdt TYPE string,
              txz01 TYPE string,
              wamng TYPE string,
              wemng TYPE string,
              frgke TYPE string,
              blqty TYPE string,
              emlif TYPE string,
              bname TYPE string,
              sname TYPE string,
            END OF ty_schl.

    TYPES : BEGIN OF ty_schl_dat,
              token TYPE string,
              data  TYPE TABLE OF ty_schl WITH DEFAULT KEY,
            END OF ty_schl_dat.

    TYPES : BEGIN OF ty_add,
              ebeln TYPE string,
            END OF ty_add,
            gt_add TYPE STANDARD TABLE OF ty_add WITH DEFAULT KEY.

    TYPES : BEGIN OF ty_resp,
              status         TYPE string,
              add_del_sch    TYPE string_table, "gt_add,
              update_del_sch TYPE string_table, "gt_add,
            END OF ty_resp.

    TYPES : ty_ent_data TYPE zi_schl_sync,
            gt_ent_data TYPE STANDARD TABLE OF ty_ent_data WITH NON-UNIQUE DEFAULT KEY.

    TYPES : record TYPE STANDARD TABLE OF zdt_schl_sync.

    TYPES : tt_range_month TYPE RANGE OF budat.

    CLASS-DATA : wa_sync TYPE ty_schl_dat,
                 wa_json TYPE string,
                 wa_resp TYPE ty_resp,
                 lv_resp TYPE string,
                 wa_schl TYPE ty_schl,
                 it_schl TYPE STANDARD TABLE OF ty_schl WITH DEFAULT KEY.

    METHODS : read    IMPORTING keys     TYPE    tt_read_keys
                      CHANGING  result   TYPE    tt_read_rslt
                                failed   TYPE    tt_fail_early
                                reported TYPE    tt_rept_early,

      post    IMPORTING keys     TYPE    tt_post_keys
              EXPORTING record   TYPE    record
              CHANGING  result   TYPE    tt_post_rslt
                        mapped   TYPE    tt_map_early
                        failed   TYPE    tt_fail_early
                        reported TYPE    tt_rept_early.

    CLASS-METHODS:
      get_unit      IMPORTING ip_pounit      TYPE I_PurchaseOrderItemAPI01-BaseUnit OPTIONAL
                              ip_scunit      TYPE I_SchedgAgrmtItmApi01-OrderPriceUnit OPTIONAL
                    RETURNING VALUE(rt_unit) TYPE string,

      get_month_dates IMPORTING ip_sydate      TYPE d
                      RETURNING VALUE(rt_date) TYPE tt_range_month.

    INTERFACES : zif_cons_var.
    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
    CLASS-METHODS : sync_schl         IMPORTING keys  TYPE tt_post_keys
                                      EXPORTING schlt TYPE string,

      data_json         IMPORTING ip_data        TYPE any
                        RETURNING VALUE(rt_json) TYPE string,

      json_data         IMPORTING ip_json TYPE string
                        CHANGING  ep_data TYPE any .
ENDCLASS.



CLASS ZCL_SCHL_SYNC IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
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
    IF ip_pounit IS NOT INITIAL.

      SELECT
      SINGLE UnitOfMeasure,
             UnitOfMeasureISOCode,
             UnitOfMeasure_E
        FROM I_UnitOfMeasure                       "#EC CI_NO_TRANSFORM
       WHERE UnitOfMeasure EQ @ip_pounit
        INTO @DATA(ls_punit).

      rt_unit = ls_punit-UnitOfMeasure_E.
      CONDENSE rt_unit NO-GAPS.
      CLEAR : ls_punit.

    ENDIF.

    IF ip_scunit IS NOT INITIAL.

      SELECT
      SINGLE UnitOfMeasure,
             UnitOfMeasureISOCode,
             UnitOfMeasure_E
        FROM I_UnitOfMeasure                       "#EC CI_NO_TRANSFORM
       WHERE UnitOfMeasure EQ @ip_scunit
        INTO @DATA(ls_sunit).

      rt_unit = ls_sunit-UnitOfMeasure_E.
      CONDENSE rt_unit NO-GAPS.
      CLEAR : ls_punit.

    ENDIF.
  ENDMETHOD.


  METHOD post.
    DATA : lt_tabl TYPE STANDARD TABLE OF zdt_schl_sync,
           ls_tabl TYPE zdt_schl_sync.

    DATA(lo_post) = NEW zcl_schl_sync(  ).

    FREE : lt_tabl.

*    CALL METHOD zcl_clear_table=>clean_schl_sync_dt( ).

    if keys is not initial.
        SELECT *
          FROM zi_schl_sync                            "#EC CI_NO_TRANSFORM
          FOR ALL ENTRIES IN @keys
          WHERE ebeln EQ @keys-ebeln
            AND ebelp EQ @keys-ebelp
            AND etenr EQ @keys-etenr
            INTO TABLE @DATA(it_temp).            "#EC CI_ALL_FIELDS_NEEDED

        CALL METHOD lo_post->sync_schl
          EXPORTING
            keys  = keys
          IMPORTING
            schlt = DATA(lv_schlt).

        IF lv_schlt IS NOT INITIAL.
          FREE : wa_resp.
          CALL METHOD zcl_schl_sync=>json_data
            EXPORTING
              ip_json = lv_schlt
            CHANGING
              ep_data = wa_resp.

          IF wa_resp IS NOT INITIAL.
            LOOP AT it_temp INTO DATA(wa_temp).
              IF wa_resp-status = '200' .
                "IF wa_resp-add_del_sch IS NOT INITIAL.
                LOOP AT wa_resp-add_del_sch INTO DATA(ls_add).
                  IF ls_add CS wa_temp-ebeln AND ls_add CS wa_temp-etenr.
                    ls_tabl-purchaseorder = wa_temp-ebeln.
                    ls_tabl-purchaseorderitem = wa_temp-ebelp.
                    ls_tabl-schdline = wa_temp-etenr.
                    ls_tabl-menge = wa_temp-ScheduleLineOrderQuantity.
                    ls_tabl-status = wa_resp-status.
                    ls_tabl-message = 'Schd Line data added'  ##NO_TEXT.
                    APPEND : ls_tabl TO lt_tabl.
                    CLEAR  : ls_tabl.
*                      ELSE.
*                        ls_tabl-purchaseorder = wa_temp-ebeln.
*                        ls_tabl-purchaseorderitem = wa_temp-ebelp.
*                        ls_tabl-status = wa_resp-status.
*                        ls_tabl-message = 'Schd Line not synced'.
*                        APPEND : ls_tabl TO lt_tabl.
*                        CLEAR  : ls_tabl.
                  ENDIF.
                  CLEAR : ls_add.
                ENDLOOP.
                "ELSE.
                "IF wa_resp-update_del_sch IS NOT INITIAL.
                LOOP AT wa_resp-update_del_sch INTO DATA(ls_updt).
                  IF ls_updt CS wa_temp-ebeln AND ls_updt CS wa_temp-etenr.
                    ls_tabl-purchaseorder = wa_temp-ebeln.
                    ls_tabl-purchaseorderitem = wa_temp-ebelp.
                    ls_tabl-schdline = wa_temp-etenr.
                    ls_tabl-menge = wa_temp-ScheduleLineOrderQuantity.
                    ls_tabl-status = wa_resp-status.
                    ls_tabl-message = 'Schd Line data updated'  ##NO_TEXT.
                    APPEND : ls_tabl TO lt_tabl.
                    CLEAR  : ls_tabl.
*                        ELSE.
*                          ls_tabl-purchaseorder = wa_temp-ebeln.
*                          ls_tabl-purchaseorderitem = wa_temp-ebelp.
*                          ls_tabl-status = wa_resp-status.
*                          ls_tabl-message = 'Schd Line not Synced'.
*                          APPEND : ls_tabl TO lt_tabl.
*                          CLEAR  : ls_tabl.
                  ENDIF.
                  CLEAR : ls_updt.
                ENDLOOP.
                "ENDIF.
                "ENDIF.
              ELSE.
                IF wa_resp-status NE '200'.
                  ls_tabl-purchaseorder = wa_temp-ebeln.
                  ls_tabl-purchaseorderitem = wa_temp-ebelp.
                  ls_tabl-schdline = wa_temp-etenr.
                  ls_tabl-menge = wa_temp-ScheduleLineOrderQuantity.
                  ls_tabl-status = wa_resp-status.
                  ls_tabl-message = 'Schd Line data not synced'  ##NO_TEXT.
                  APPEND : ls_tabl TO lt_tabl.
                  CLEAR  : ls_tabl.
                ELSE.
                  IF wa_resp-status EQ space.
                    ls_tabl-purchaseorder = wa_temp-ebeln.
                    ls_tabl-purchaseorderitem = wa_temp-ebelp.
                    ls_tabl-schdline = wa_temp-etenr.
                    ls_tabl-menge = wa_temp-ScheduleLineOrderQuantity.
                    ls_tabl-status = wa_resp-status.
                    ls_tabl-message = 'Portal resp not in JSON'  ##NO_TEXT.
                    APPEND : ls_tabl TO lt_tabl.
                    CLEAR  : ls_tabl.
                  ENDIF..
                ENDIF.
              ENDIF.
              CLEAR : wa_temp, ls_tabl.
            ENDLOOP.
            record = CORRESPONDING #( lt_tabl ).

            READ ENTITIES OF zi_schl_sync
            ENTITY zi_schl_sync
            ALL FIELDS WITH CORRESPONDING #( keys )
            RESULT DATA(lt_result).

            IF lt_result IS NOT INITIAL.
              result = VALUE #( FOR ls_result IN lt_result ( ebeln = ls_result-ebeln
                                                             ebelp = ls_result-ebelp
                                                             etenr = ls_result-etenr
                                                             %param = CORRESPONDING #( ls_result ) ) ).
            ENDIF.
          ENDIF.
        ENDIF.
    endif.
  ENDMETHOD.


  METHOD read.
    if keys is not initial.
        SELECT *
            FROM zi_schl_sync                          "#EC CI_NO_TRANSFORM
             FOR ALL ENTRIES IN @keys
           WHERE ebeln EQ @keys-ebeln
             AND ebelp EQ @keys-ebelp
            INTO TABLE @DATA(it_temp).

        result = CORRESPONDING #( it_temp ).
    endif.
  ENDMETHOD.


  METHOD data_json.
    rt_json = /ui2/cl_json=>serialize(  data = ip_data
                                         compress = abap_false
                                         pretty_name = /ui2/cl_json=>pretty_mode-user_low_case ).
  ENDMETHOD.


  METHOD json_data.
    /ui2/cl_json=>deserialize(  EXPORTING   json = ip_json
                                             pretty_name = /ui2/cl_json=>pretty_mode-user_low_case
                                 CHANGING    data = ep_data ).
  ENDMETHOD.


  METHOD sync_schl.
    TYPES : BEGIN OF ty_line.
              INCLUDE TYPE I_SchedglineApi01.
    TYPES :   srnum TYPE i,
            END OF ty_line.

    TYPES : tt_line TYPE STANDARD TABLE OF ty_line WITH DEFAULT KEY.

    DATA: exc    TYPE REF TO cx_web_http_client_error,
          lv_url TYPE string.

    DATA : lv_count TYPE i,
           lv_cdate TYPE d,
           lv_ndate TYPE d,
           wa_cline TYPE ty_line,
           it_cline TYPE tt_line,
           wa_nline TYPE ty_line,
           it_nline TYPE tt_line,
           it_line  TYPE tt_line.

    FREE : wa_json.
*    DATA(lo_schd) = NEW zcl_schd_agmt_sync(  ).

    IF keys IS NOT INITIAL.
      lv_cdate = cl_abap_context_info=>get_system_date( ).
      DATA(lt_cmonth) = zcl_schl_sync=>get_month_dates( ip_sydate = lv_cdate ).

      lv_ndate = lv_cdate + 31.
      lv_ndate+6(2) = '01'.

      DATA(lt_nmonth) = zcl_schl_sync=>get_month_dates( ip_sydate = lv_ndate ).

      CLEAR : lv_cdate, lv_ndate.

      SELECT *
        FROM I_SchedglineApi01                     "#EC CI_NO_TRANSFORM
         FOR ALL ENTRIES IN @keys
       WHERE SchedulingAgreement EQ @keys-ebeln
         AND SchedulingAgreementItem EQ @keys-ebelp
         AND ScheduleLine EQ @keys-etenr
         AND ScheduleLineDeliveryDate IN @lt_cmonth
        INTO TABLE @DATA(it_cline_temp).

      SELECT *
        FROM I_SchedglineApi01                     "#EC CI_NO_TRANSFORM
         FOR ALL ENTRIES IN @keys
       WHERE SchedulingAgreement EQ @keys-ebeln
         AND SchedulingAgreementItem EQ @keys-ebelp
         AND ScheduleLine EQ @keys-etenr
         AND ScheduleLineDeliveryDate IN @lt_nmonth
        INTO TABLE @DATA(it_nline_temp).


      IF it_cline_temp IS NOT INITIAL.
        LOOP AT it_cline_temp INTO DATA(wa_cline_temp).
          wa_cline = CORRESPONDING #( wa_cline_temp ).
          wa_cline-srnum = 1.
          APPEND : wa_cline TO it_cline.
          CLEAR : wa_cline, wa_cline_temp.
        ENDLOOP.

        SORT it_cline BY SchedulingAgreement SchedulingAgreementItem ScheduleLine ASCENDING ScheduleLineDeliveryDate ASCENDING.
        DELETE ADJACENT DUPLICATES FROM it_cline COMPARING SchedulingAgreement SchedulingAgreementItem.

        IF it_cline IS NOT INITIAL.
          IF it_line IS INITIAL.
            INSERT LINES OF it_cline INTO TABLE it_line.
          ELSE.
            APPEND LINES OF it_cline TO it_line.
          ENDIF.
        ENDIF.

        FREE : it_cline_temp, it_cline.
      ENDIF.

      IF it_nline_temp IS NOT INITIAL.
        LOOP AT it_nline_temp INTO DATA(wa_nline_temp).
          wa_nline = CORRESPONDING #( wa_nline_temp ).
          wa_nline-srnum = 2.
          APPEND : wa_nline TO it_nline.
          CLEAR : wa_nline, wa_nline_temp.
        ENDLOOP.

        SORT it_nline BY SchedulingAgreement SchedulingAgreementItem ScheduleLine ASCENDING ScheduleLineDeliveryDate ASCENDING.
        DELETE ADJACENT DUPLICATES FROM it_nline COMPARING SchedulingAgreement SchedulingAgreementItem.

        IF it_nline IS NOT INITIAL.
          APPEND LINES OF it_nline TO it_line.
        ENDIF.

        FREE : it_nline_temp, it_nline.
      ENDIF.

      IF it_line IS NOT INITIAL.
*            sort it_line by SchedulingAgreement SchedulingAgreementItem ScheduleLine ASCENDING.
*            delete ADJACENT DUPLICATES FROM it_line COMPARING SchedulingAgreement SchedulingAgreementItem.

        SELECT *
          FROM I_SchedglineApi01                   "#EC CI_NO_TRANSFORM
           FOR ALL ENTRIES IN @it_line
         WHERE SchedulingAgreement EQ @it_line-SchedulingAgreement
           AND SchedulingAgreementItem EQ @it_line-SchedulingAgreementItem
           AND ScheduleLineDeliveryDate IN @lt_cmonth
          INTO TABLE @DATA(lt_sline).

        SELECT *
          FROM I_SchedglineApi01                   "#EC CI_NO_TRANSFORM
           FOR ALL ENTRIES IN @it_line
         WHERE SchedulingAgreement EQ @it_line-SchedulingAgreement
           AND SchedulingAgreementItem EQ @it_line-SchedulingAgreementItem
           AND ScheduleLineDeliveryDate IN @lt_nmonth
          INTO TABLE @DATA(lt_nsline).

        SELECT *
          FROM i_schedgagrmtitmapi01               "#EC CI_NO_TRANSFORM
           FOR ALL ENTRIES IN @keys
         WHERE schedulingagreement EQ @keys-ebeln
           AND SchedulingAgreementItem EQ @keys-ebelp
          INTO TABLE @DATA(it_item).

        IF it_item IS NOT INITIAL.
          SELECT *
            FROM  I_SchedgAgrmtItmTP_2             "#EC CI_NO_TRANSFORM
             FOR ALL ENTRIES IN @it_item
           WHERE SchedulingAgreement EQ @it_item-SchedulingAgreement
             AND SchedulingAgreementItem EQ @it_item-SchedulingAgreementItem
            INTO TABLE @DATA(it_eitem).

          SELECT *
            FROM i_schedgagrmthdrapi01             "#EC CI_NO_TRANSFORM
             FOR ALL ENTRIES IN @keys
           WHERE schedulingagreement EQ @keys-ebeln
            INTO TABLE @DATA(it_head).

          IF it_head IS NOT INITIAL.
            SELECT Supplier,
                   SupplierName
              FROM i_supplier                      "#EC CI_NO_TRANSFORM
               FOR ALL ENTRIES IN @it_head
             WHERE Supplier EQ @it_head-Supplier
              INTO TABLE @DATA(it_bill).

            IF it_eitem IS NOT INITIAL.
              SELECT Supplier,
                     SupplierName
                FROM i_supplier                    "#EC CI_NO_TRANSFORM
                 FOR ALL ENTRIES IN @it_eitem
               WHERE Supplier EQ @it_eitem-Subcontractor
                INTO TABLE @DATA(it_ship).
            ENDIF.
          ENDIF.

          LOOP AT it_line INTO DATA(wa_line).
            READ TABLE it_head INTO DATA(wa_hdat) WITH KEY SchedulingAgreement = wa_line-SchedulingAgreement.
            READ TABLE it_item INTO DATA(wa_idat) WITH KEY SchedulingAgreement = wa_line-SchedulingAgreement
                                                           SchedulingAgreementItem = wa_line-SchedulingAgreementItem.
            READ TABLE it_eitem INTO DATA(wa_eitem) WITH KEY SchedulingAgreement = wa_line-SchedulingAgreement
                                                           SchedulingAgreementItem = wa_line-SchedulingAgreementItem.
            READ TABLE it_bill INTO DATA(wa_bill_line) WITH KEY Supplier = wa_hdat-Supplier.
            READ TABLE it_ship INTO DATA(wa_ship_line) WITH KEY Supplier = wa_eitem-Subcontractor.

            IF lt_sline IS NOT INITIAL AND wa_line-srnum EQ '1'.
              LOOP AT lt_sline INTO DATA(ls_sline) WHERE SchedulingAgreement = wa_line-SchedulingAgreement
                                                     AND SchedulingAgreementItem = wa_line-SchedulingAgreementItem.
                CASE ls_sline-DelivDateCategory.
                  WHEN '1'.
                    wa_schl-ameng = wa_schl-ameng + ls_sline-PrevDelivQtyOfScheduleLine.
                    wa_schl-dabmg = wa_schl-dabmg + ls_sline-PrevDelivQtyOfScheduleLine.
                    wa_schl-menge = wa_schl-menge + ls_sline-ScheduleLineOrderQuantity.
                    wa_schl-wamng = wa_schl-wamng + ls_sline-ScheduleLineOrderQuantity.
                    wa_schl-wemng = wa_schl-wemng + ls_sline-RoughGoodsReceiptQty.
                  WHEN OTHERS.
*                                if ls_sline-ScheduleLineOrderQuantity ge ls_sline-RoughGoodsReceiptQty.
                    IF wa_schl-ameng GT 0.
                      wa_schl-ameng = wa_schl-ameng + ls_sline-PrevDelivQtyOfScheduleLine.
                    ELSE.
                      wa_schl-ameng = ls_sline-PrevDelivQtyOfScheduleLine.
                    ENDIF.

                    IF wa_schl-dabmg GT 0.
                      wa_schl-dabmg = wa_schl-dabmg + ls_sline-PrevDelivQtyOfScheduleLine.
                    ELSE.
                      wa_schl-dabmg = ls_sline-PrevDelivQtyOfScheduleLine.
                    ENDIF.

                    IF wa_schl-menge GT 0.
                      wa_schl-menge = wa_schl-menge + ls_sline-ScheduleLineOrderQuantity.
                    ELSE.
                      wa_schl-menge = ls_sline-ScheduleLineOrderQuantity.
                    ENDIF.

                    IF wa_schl-wamng GT 0.
                      wa_schl-wamng = wa_schl-wamng + ls_sline-ScheduleLineOrderQuantity.
                    ELSE.
                      wa_schl-wamng = ls_sline-ScheduleLineOrderQuantity.
                    ENDIF.

                    IF wa_schl-wemng GT 0.
                      wa_schl-wemng = wa_schl-wemng + ls_sline-RoughGoodsReceiptQty.
                    ELSE.
                      wa_schl-wemng = ls_sline-RoughGoodsReceiptQty.
                    ENDIF.
*                                endif.
                ENDCASE.
              ENDLOOP.
            ENDIF.

            IF lt_nsline IS NOT INITIAL AND wa_line-srnum EQ '2'.
              LOOP AT lt_nsline INTO DATA(ls_nsline) WHERE SchedulingAgreement = wa_line-SchedulingAgreement
                                                     AND SchedulingAgreementItem = wa_line-SchedulingAgreementItem.
                CASE ls_nsline-DelivDateCategory.
                  WHEN '1'.
                    wa_schl-ameng = wa_schl-ameng + ls_nsline-PrevDelivQtyOfScheduleLine.
                    wa_schl-dabmg = wa_schl-dabmg + ls_nsline-PrevDelivQtyOfScheduleLine.
                    wa_schl-menge = wa_schl-menge + ls_nsline-ScheduleLineOrderQuantity.
                    wa_schl-wamng = wa_schl-wamng + ls_nsline-ScheduleLineOrderQuantity.
                    wa_schl-wemng = wa_schl-wemng + ls_nsline-RoughGoodsReceiptQty.
                  WHEN OTHERS.
*                                if ls_nsline-ScheduleLineOrderQuantity gt ls_nsline-RoughGoodsReceiptQty.
                    IF wa_schl-ameng GT 0.
                      wa_schl-ameng = wa_schl-ameng + ls_nsline-PrevDelivQtyOfScheduleLine.
                    ELSE.
                      wa_schl-ameng = ls_nsline-PrevDelivQtyOfScheduleLine.
                    ENDIF.

                    IF wa_schl-dabmg GT 0.
                      wa_schl-dabmg = wa_schl-dabmg + ls_nsline-PrevDelivQtyOfScheduleLine.
                    ELSE.
                      wa_schl-dabmg = ls_nsline-PrevDelivQtyOfScheduleLine.
                    ENDIF.

                    IF wa_schl-menge GT 0.
                      wa_schl-menge = wa_schl-menge + ls_nsline-ScheduleLineOrderQuantity.
                    ELSE.
                      wa_schl-menge = ls_nsline-ScheduleLineOrderQuantity.
                    ENDIF.

                    IF wa_schl-wamng GT 0.
                      wa_schl-wamng = wa_schl-wamng + ls_nsline-ScheduleLineOrderQuantity.
                    ELSE.
                      wa_schl-wamng = ls_nsline-ScheduleLineOrderQuantity.
                    ENDIF.

                    IF wa_schl-wemng GT 0.
                      wa_schl-wemng = wa_schl-wemng + ls_nsline-RoughGoodsReceiptQty.
                    ELSE.
                      wa_schl-wemng = ls_nsline-RoughGoodsReceiptQty.
                    ENDIF.
*                                endif.
                ENDCASE.
              ENDLOOP.
            ENDIF.

            wa_schl-ebeln = wa_line-SchedulingAgreement.
            wa_schl-ebelp = wa_line-SchedulingAgreementItem.
            CONCATENATE wa_line-ScheduleLineDeliveryDate(4) '-'
                        wa_line-ScheduleLineDeliveryDate+4(2) '-'
                        '01' "wa_line-ScheduleLineDeliveryDate+6(2)
            INTO wa_schl-eindt.
*                      wa_schl-eindt = wa_line-ScheduleLineDeliveryDate.
            wa_schl-estkz = wa_line-SourceOfCreation.
            wa_schl-etenr = wa_line-ScheduleLine.
            wa_schl-lifnr = wa_bill_line-Supplier.
            wa_schl-lpein = wa_line-DelivDateCategory.
            wa_schl-matnr = wa_idat-Material.

            CONCATENATE wa_line-ScheduleLineDeliveryDate(4) '-'
                        wa_line-ScheduleLineDeliveryDate+4(2) '-'
                        '01' "wa_line-ScheduleLineDeliveryDate+6(2)
            INTO wa_schl-slfdt.
            wa_schl-txz01 = wa_idat-PurchasingDocumentItemText.
            wa_schl-frgke = ''.
            wa_schl-blqty = ( wa_schl-wamng - wa_schl-wemng ).
            wa_schl-emlif = wa_ship_line-Supplier.
            wa_schl-bname = wa_bill_line-SupplierName.
            wa_schl-sname = wa_ship_line-SupplierName.

            APPEND : wa_schl TO it_schl.
            CLEAR : wa_schl, wa_hdat, wa_idat, wa_bill_line, wa_ship_line, wa_eitem .

          ENDLOOP.

          IF it_schl IS NOT INITIAL.
            wa_sync-token = zif_cons_var=>portal_tkn.
            wa_sync-data = it_schl.
          ENDIF.

          IF wa_sync IS NOT INITIAL.
            wa_json = zcl_schl_sync=>data_json( ip_data = wa_sync ).
            IF wa_json IS NOT INITIAL.
              CONDENSE wa_json NO-GAPS.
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
                              ip_url_path = zif_cons_var=>schlin_sync
                            ).
                  schlt = lv_resp.

                CATCH cx_web_http_client_error INTO exc.
                  DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( exc )->if_message~get_longtext( ).
                  ##NO_HANDLER

                CATCH cx_abap_context_info_error INTO DATA(lx_context).
                  exception_message = cl_message_helper=>get_latest_t100_exception( lx_context )->if_message~get_longtext( ).
                  ##NO_HANDLER
                  "handle exception
              ENDTRY.

              CLEAR : lv_cotx_url, lv_url.
            ENDIF.
          ENDIF.
        ENDIF.
      ENDIF.
    ENDIF.
    FREE : lt_cmonth, lt_nmonth, it_line, lt_sline, lt_nsline, it_item, it_eitem, it_head, it_bill, it_ship.
  ENDMETHOD.
ENDCLASS.
