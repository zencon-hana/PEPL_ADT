CLASS zcl_purc_sync DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    TYPES : tt_map_early  TYPE RESPONSE FOR MAPPED EARLY zi_purc_sync,
            tt_fail_early TYPE RESPONSE FOR FAILED EARLY zi_purc_sync,
            tt_rept_early TYPE RESPONSE FOR REPORTED EARLY zi_purc_sync.

    TYPES : tt_read_keys TYPE TABLE FOR READ IMPORT zi_purc_sync,
            tt_read_rslt TYPE TABLE FOR READ RESULT zi_purc_sync,
            tt_post_keys TYPE TABLE FOR ACTION IMPORT zi_purc_sync~post,
            tt_post_rslt TYPE TABLE FOR ACTION RESULT zi_purc_sync~post.

    TYPES : BEGIN OF ty_data,
              ebeln   TYPE string,
              ebelp   TYPE string,
              loekz   TYPE string,
              aedat   TYPE string,
              matnr   TYPE string,
              ematn   TYPE string,
              txz01   TYPE string,
              bukrs   TYPE string,
              werks   TYPE string,
              lgort   TYPE string,
              matkl   TYPE string,
              ktmng   TYPE string,
              menge   TYPE string,
              meins   TYPE string,
              netpr   TYPE string,
              peinh   TYPE string,
              netwr   TYPE string,
              brtwr   TYPE string,
              pstyp   TYPE string,
              knttp   TYPE string,
              lmein   TYPE string,
              bstyp   TYPE string,
              bsart   TYPE string,
              statu   TYPE string,
              lifnr   TYPE string,
              lifnr_n TYPE string,
              zterm   TYPE string,
              ekorg   TYPE string,
              ekgrp   TYPE string,
              waers   TYPE string,
              bedat   TYPE string,
              kdatb   TYPE string,
              kdate   TYPE string,
              elikz   TYPE string,
              emlif   TYPE string,
              emlif_n TYPE string,
              lblkz   TYPE string,
              frgke   TYPE string,
              gstrt   TYPE string,
              tolerance type string,
            END OF ty_data,
            gt_data TYPE STANDARD TABLE OF ty_data WITH DEFAULT KEY.

    TYPES : BEGIN OF ty_po_dat,
              token TYPE string,
              data  TYPE gt_data,
            END OF ty_po_dat.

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
              status               TYPE string,
              add_po_items         TYPE string_table, "gt_add,
              update_user_po_items TYPE string_table, "gt_add,
            END OF ty_resp.

    TYPES : BEGIN OF ty_tax,
              tax_code TYPE c LENGTH 2,
              cgst     TYPE dmbtr, "p length 2 decimals 2,
              sgst     TYPE dmbtr, "p length 2 decimals 2,
              igst     TYPE dmbtr, "p length 2 decimals 2,
            END OF ty_tax.

    TYPES : record TYPE STANDARD TABLE OF zdt_purc_sync.

    TYPES : BEGIN OF ty_line.
              INCLUDE TYPE I_PurOrdScheduleLineAPI01.
    TYPES :   srnum TYPE i,
            END OF ty_line.

    TYPES : tt_line TYPE STANDARD TABLE OF ty_line WITH DEFAULT KEY.

    TYPES : tt_range_month TYPE RANGE OF budat.

    CLASS-DATA: exc    TYPE REF TO cx_web_http_client_error,
                lv_url TYPE string.

    CLASS-DATA : lv_count TYPE i,
                 lv_cdate TYPE d,
                 lv_ndate TYPE d,
                 wa_cline TYPE ty_line,
                 it_cline TYPE tt_line,
                 wa_nline TYPE ty_line,
                 it_nline TYPE tt_line,
                 it_line  TYPE tt_line.


    CLASS-DATA : lv_resp  TYPE string,
                 lv_taxrt TYPE string.

    CLASS-DATA : wa_data   TYPE ty_data,
                 it_data   TYPE gt_data,
                 wa_sync   TYPE ty_po_dat,
                 wa_json   TYPE string,
                 wa_resp   TYPE ty_resp,
                 wa_schl   TYPE ty_schl,
                 it_schl   TYPE STANDARD TABLE OF ty_schl WITH DEFAULT KEY,
                 wa_sync_l TYPE ty_schl_dat,
                 wa_tax    TYPE ty_tax,
                 it_tax    TYPE STANDARD TABLE OF ty_tax WITH DEFAULT KEY.

    METHODS : read    IMPORTING keys     TYPE    tt_read_keys
                      CHANGING  result   TYPE    tt_read_rslt
                                failed   TYPE    tt_fail_early
                                reported TYPE    tt_rept_early,

      post    IMPORTING keys     TYPE    tt_post_keys
              EXPORTING record   TYPE    record
                        error    TYPE    string_table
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
    CLASS-METHODS : sync_pord         IMPORTING keys  TYPE tt_post_keys
                                      EXPORTING pordt TYPE string
                                                porlt TYPE string
                                                error TYPE string_table,
      data_json         IMPORTING ip_data        TYPE any
                        RETURNING VALUE(rt_json) TYPE string,
      json_data         IMPORTING ip_json TYPE string
                        CHANGING  ep_data TYPE any .
ENDCLASS.



CLASS ZCL_PURC_SYNC IMPLEMENTATION.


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
    DATA : lt_tabl TYPE STANDARD TABLE OF zdt_purc_sync,
           ls_tabl TYPE zdt_purc_sync.

    DATA(lo_post) = NEW zcl_purc_sync(  ).

    FREE : lt_tabl.

*    CALL METHOD zcl_clear_table=>clean_purc_sync_dt( ).
    if keys is not initial.
        SELECT *
          FROM zi_purc_sync "#EC CI_NO_TRANSFORM
          FOR ALL ENTRIES IN @keys
          WHERE ebeln EQ @keys-ebeln
            AND ebelp EQ @keys-ebelp
            INTO TABLE @DATA(it_temp). "#EC CI_ALL_FIELDS_NEEDED

        CALL METHOD lo_post->sync_pord
          EXPORTING
            keys  = keys
          IMPORTING
            pordt = DATA(lv_pordt)
            porlt = DATA(lv_porlt)
            error = DATA(lt_error).

        IF lt_error IS NOT INITIAL.
          error = CORRESPONDING #( lt_error ).
        ENDIF.

        IF lv_pordt IS NOT INITIAL.
          FREE : wa_resp.
          CALL METHOD zcl_purc_sync=>json_data
            EXPORTING
              ip_json = lv_pordt
            CHANGING
              ep_data = wa_resp.

          IF wa_resp IS NOT INITIAL.
            LOOP AT it_temp INTO DATA(wa_temp).
              IF wa_resp-status = '200' .
                "IF wa_resp-add_po_items IS NOT INITIAL.
                LOOP AT wa_resp-add_po_items INTO DATA(ls_add).
                  IF ls_add CS wa_temp-ebeln.
                    IF lv_porlt CS '200'.
                      ls_tabl-purchaseorder = wa_temp-ebeln.
                      ls_tabl-purchaseorderitem = wa_temp-ebelp.
                      ls_tabl-status = wa_resp-status.
                      ls_tabl-message = 'PO data - Line data added' ##NO_TEXT.
                      APPEND : ls_tabl TO lt_tabl.
                      CLEAR  : ls_tabl.
                    ELSE.
                      ls_tabl-purchaseorder = wa_temp-ebeln.
                      ls_tabl-purchaseorderitem = wa_temp-ebeln.
                      ls_tabl-status = wa_resp-status.
                      ls_tabl-message = 'PO data - Line not synced' ##NO_TEXT.
                      APPEND : ls_tabl TO lt_tabl.
                      CLEAR  : ls_tabl.
                    ENDIF.
                  ENDIF.
                  CLEAR : ls_add.
                ENDLOOP.
                "ELSE.
                "IF wa_resp-update_user_po_items IS NOT INITIAL.
                LOOP AT wa_resp-update_user_po_items INTO DATA(ls_updt).
                  IF ls_updt CS wa_temp-ebeln.
                    IF lv_porlt CS '200'.
                      ls_tabl-purchaseorder = wa_temp-ebeln.
                      ls_tabl-purchaseorderitem = wa_temp-ebelp.
                      ls_tabl-status = wa_resp-status.
                      ls_tabl-message = 'PO updated - Line data updated' ##NO_TEXT.
                      APPEND : ls_tabl TO lt_tabl.
                      CLEAR  : ls_tabl.
                    ELSE.
                      ls_tabl-purchaseorder = wa_temp-ebeln.
                      ls_tabl-purchaseorderitem = wa_temp-ebelp.
                      ls_tabl-status = wa_resp-status.
                      ls_tabl-message = 'PO updated - Line not Synced' ##NO_TEXT.
                      APPEND : ls_tabl TO lt_tabl.
                      CLEAR  : ls_tabl.
                    ENDIF.
                  ENDIF.
                  CLEAR : ls_updt.
                ENDLOOP.
                "ENDIF.
                "ENDIF.
              ELSE.
                IF wa_resp-status NE '200'.
                  ls_tabl-purchaseorder = wa_temp-ebeln.
                  ls_tabl-purchaseorderitem = wa_temp-ebelp.
                  ls_tabl-status = wa_resp-status.
                  ls_tabl-message = 'PO data not synced' ##NO_TEXT.
                  APPEND : ls_tabl TO lt_tabl.
                  CLEAR  : ls_tabl.
                ELSE.
                  IF wa_resp-status EQ space.
                    ls_tabl-purchaseorder = wa_temp-ebeln.
                    ls_tabl-purchaseorderitem = wa_temp-ebelp.
                    ls_tabl-status = wa_resp-status.
                    ls_tabl-message = 'Portal resp not in JSON' ##NO_TEXT.
                    APPEND : ls_tabl TO lt_tabl.
                    CLEAR  : ls_tabl.
                  ENDIF..
                ENDIF.
              ENDIF.
              CLEAR : wa_temp, ls_tabl.
            ENDLOOP.
            record = CORRESPONDING #( lt_tabl ).

            READ ENTITIES OF zi_purc_sync
            ENTITY zi_purc_sync
            ALL FIELDS WITH CORRESPONDING #( keys )
            RESULT DATA(lt_result).

            IF lt_result IS NOT INITIAL.
              result = VALUE #( FOR ls_result IN lt_result ( ebeln = ls_result-ebeln
                                                             ebelp = ls_result-ebelp
                                                             %param = CORRESPONDING #( ls_result ) ) ).
            ENDIF.
          ENDIF.
        ENDIF.
    endif.
  ENDMETHOD.


  METHOD read.
    if keys is not initial.
        SELECT *
         FROM zi_purc_sync                             "#EC CI_NO_TRANSFORM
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


  METHOD sync_pord.
    DATA: exc    TYPE REF TO cx_web_http_client_error,
          exc_1  TYPE REF TO cx_web_http_client_error,
          lv_url TYPE string,
          lv_tax TYPE string.
    FREE : it_data, wa_data, wa_sync, lv_resp, wa_json.
*    DATA(lo_schd) = NEW zcl_schd_agmt_sync(  ).

    IF keys IS NOT INITIAL.

      SELECT *
        FROM I_PurchaseOrderItemAPI01              "#EC CI_NO_TRANSFORM
         FOR ALL ENTRIES IN @keys
       WHERE PurchaseOrder EQ @keys-ebeln
         AND PurchaseOrderItem EQ @keys-ebelp
        INTO TABLE @DATA(it_item).

      IF it_item IS NOT INITIAL.
        SELECT *
          FROM I_PurchaseOrderAPI01                "#EC CI_NO_TRANSFORM
           FOR ALL ENTRIES IN @it_item
         WHERE PurchaseOrder EQ @it_item-PurchaseOrder
          INTO TABLE @DATA(it_head).

        select Product,
               ExternalProductGroup
          from I_Product "#EC CI_NO_TRANSFORM
           for all entries in @it_item
         where Product eq @it_item-Material
          into table @data(lt_mgrp).

        SELECT *
          FROM zz1_tax_code1                       "#EC CI_NO_TRANSFORM
           FOR ALL ENTRIES IN @it_item
         WHERE tax_code EQ @it_item-TaxCode
          INTO TABLE @DATA(it_taxc).

        IF it_taxc IS NOT INITIAL.
          LOOP AT it_taxc INTO DATA(wa_taxc).

            wa_tax-tax_code = wa_taxc-tax_code.

            IF wa_taxc-cgst GT 0.
              lv_tax = wa_taxc-cgst.
*
*                   <CGST> = lv_tax.
              TRY.
                  CALL METHOD cl_abap_decfloat=>read_decfloat16
                    EXPORTING
                      string = lv_tax
                    IMPORTING
                      value  = DATA(lv_val)
                      rc     = DATA(lv_rc).

                CATCH cx_sy_conversion_overflow into data(lx_conv_oflow).
                    data(exception_message) = cl_message_helper=>get_latest_t100_exception( lx_conv_oflow )->if_message~get_longtext( ).
                CATCH cx_abap_decfloat_invalid_char into data(lx_decfl_error).
                    exception_message = cl_message_helper=>get_latest_t100_exception( lx_decfl_error )->if_message~get_longtext( ).
                CATCH cx_abap_decfloat_parse_err into data(lx_parse_error).
                    exception_message = cl_message_helper=>get_latest_t100_exception( lx_parse_error )->if_message~get_longtext( ).
              ENDTRY.
*                   wa_tax-cgst     = wa_taxc-cgst.
              CLEAR : lv_tax.

              lv_tax = lv_val.
              SPLIT lv_tax AT '.' INTO DATA(lv_str1) DATA(lv_str2).

              CONCATENATE lv_str1 lv_str2+0(2) INTO DATA(lv_cgst) SEPARATED BY '.'.

              wa_tax-cgst     = lv_cgst.

              CLEAR : lv_val, lv_tax, lv_rc, lv_str1, lv_str2, lv_cgst.
            ELSEIF wa_taxc-cgst EQ 0.
              wa_tax-cgst     = 0.
            ENDIF.

            IF wa_taxc-sgst GT 0.
              lv_tax = wa_taxc-sgst.
*
*                   <CGST> = lv_tax.
              TRY.
                  CALL METHOD cl_abap_decfloat=>read_decfloat16
                    EXPORTING
                      string = lv_tax
                    IMPORTING
                      value  = lv_val
                      rc     = lv_rc.
                CATCH cx_sy_conversion_overflow into lx_conv_oflow.
                    exception_message = cl_message_helper=>get_latest_t100_exception( lx_conv_oflow )->if_message~get_longtext( ).
                CATCH cx_abap_decfloat_invalid_char into lx_decfl_error.
                    exception_message = cl_message_helper=>get_latest_t100_exception( lx_decfl_error )->if_message~get_longtext( ).
                CATCH cx_abap_decfloat_parse_err into lx_parse_error.
                    exception_message = cl_message_helper=>get_latest_t100_exception( lx_parse_error )->if_message~get_longtext( ).
              ENDTRY.
              CLEAR : lv_tax.

              lv_tax = lv_val.
              SPLIT lv_tax AT '.' INTO lv_str1 lv_str2.

              CONCATENATE lv_str1 lv_str2+0(2) INTO DATA(lv_sgst) SEPARATED BY '.'.

              wa_tax-sgst     = lv_sgst.

              CLEAR : lv_val, lv_tax, lv_rc, lv_str1, lv_str2, lv_sgst.
            ELSEIF wa_taxc-sgst EQ 0.
              wa_tax-sgst     = 0.
            ENDIF.

            IF wa_taxc-igst GT 0.
              lv_tax = wa_taxc-igst.
*
*                   <CGST> = lv_tax.
              TRY.
                  CALL METHOD cl_abap_decfloat=>read_decfloat16
                    EXPORTING
                      string = lv_tax
                    IMPORTING
                      value  = lv_val
                      rc     = lv_rc.
                CATCH cx_sy_conversion_overflow into lx_conv_oflow.
                    exception_message = cl_message_helper=>get_latest_t100_exception( lx_conv_oflow )->if_message~get_longtext( ).
                CATCH cx_abap_decfloat_invalid_char into lx_decfl_error.
                    exception_message = cl_message_helper=>get_latest_t100_exception( lx_decfl_error )->if_message~get_longtext( ).
                CATCH cx_abap_decfloat_parse_err into lx_parse_error.
                    exception_message = cl_message_helper=>get_latest_t100_exception( lx_parse_error )->if_message~get_longtext( ).
              ENDTRY.
              CLEAR : lv_tax.

              lv_tax = lv_val.
              SPLIT lv_tax AT '.' INTO lv_str1 lv_str2.

              CONCATENATE lv_str1 lv_str2+0(2) INTO DATA(lv_igst) SEPARATED BY '.'.

              wa_tax-igst     = lv_igst.

              CLEAR : lv_val, lv_tax, lv_rc, lv_str1, lv_str2, lv_igst.
            ELSEIF wa_taxc-igst EQ 0.
              wa_tax-igst     = 0.
            ENDIF.

            APPEND : wa_tax TO it_tax.
            CLEAR : wa_tax, wa_taxc.
          ENDLOOP.
        ENDIF.

        SELECT Supplier,
               SupplierName
          FROM i_supplier                          "#EC CI_NO_TRANSFORM
           FOR ALL ENTRIES IN @it_head        "#EC CI_FAE_LINES_ENSURED
         WHERE Supplier EQ @it_head-Supplier
          INTO TABLE @DATA(it_bill).

        SELECT Supplier,
               SupplierName
          FROM i_supplier                          "#EC CI_NO_TRANSFORM
           FOR ALL ENTRIES IN @it_item
         WHERE Supplier EQ @it_item-Subcontractor
          INTO TABLE @DATA(it_ship).

        LOOP AT it_item INTO DATA(wa_item).
          READ TABLE it_head INTO DATA(wa_head) WITH KEY PurchaseOrder = wa_item-PurchaseOrder.
          READ TABLE it_bill INTO DATA(wa_bill) WITH KEY Supplier = wa_head-Supplier.
          READ TABLE it_ship INTO DATA(wa_ship) WITH KEY Supplier = wa_item-Subcontractor.
          READ TABLE it_tax INTO wa_tax WITH KEY tax_code = wa_item-TaxCode.
          read table lt_mgrp into data(ls_mgrp) with key Product = wa_item-Material.

          IF wa_head-ReleaseIsNotCompleted EQ space.
            wa_data-ebeln = wa_item-PurchaseOrder.
            wa_data-ebelp = wa_item-PurchaseOrderItem.
            wa_data-loekz = wa_item-purchasingdocumentdeletioncode.
            CONCATENATE wa_head-creationdate(4) '-'
                        wa_head-creationdate+4(2) '-'
                        wa_head-creationdate+6(2)
                   INTO wa_data-aedat.
            wa_data-matnr = wa_item-material.
            wa_data-ematn = wa_item-suppliermaterialnumber.
            wa_data-txz01 = wa_item-PurchaseOrderItemText.
            wa_data-bukrs = wa_item-companycode.
            wa_data-werks = wa_item-plant.
            wa_data-lgort = wa_item-storagelocation.
            wa_data-matkl = wa_item-materialgroup.
            wa_data-ktmng = wa_item-OrderQuantity.
            wa_data-menge = wa_item-OrderQuantity.
            wa_data-meins = zcl_purc_sync=>get_unit( ip_pounit = wa_item-PurchaseOrderQuantityUnit ).
            wa_data-netpr = wa_item-netpriceamount.
            wa_data-peinh = wa_item-netpricequantity.
            wa_data-netwr = ( wa_data-ktmng * ( wa_data-netpr / wa_data-peinh ) ) .
            wa_data-brtwr = wa_data-netwr.
            wa_data-pstyp = wa_item-PurchaseOrderItemCategory.
            wa_data-knttp = wa_item-accountassignmentcategory.
            wa_data-lmein = zcl_purc_sync=>get_unit( ip_pounit = wa_item-orderpriceunit ).
            wa_data-bstyp = wa_item-PurchaseOrderItemCategory.
            wa_data-bsart = wa_head-PurchaseOrderType.
            wa_data-statu = wa_head-purchasingdocumentorigin.
            wa_data-lifnr = wa_head-supplier.
            wa_data-zterm = wa_head-paymentterms.
            wa_data-ekorg = wa_head-purchasingorganization.
            wa_data-ekgrp = wa_head-purchasinggroup.
            wa_data-waers = wa_head-documentcurrency.
            wa_data-bedat = wa_head-PurchaseOrderDate.
            wa_data-kdatb = wa_head-validitystartdate.
            wa_data-kdate = wa_head-validityenddate.
            wa_data-elikz = space.
            wa_data-emlif = wa_ship-Supplier.
            wa_data-lblkz = space.
            wa_data-frgke = ''.
            wa_data-emlif_n = wa_ship-SupplierName.
            wa_data-lifnr_n = wa_bill-SupplierName.
            IF wa_tax-cgst GT 0 OR wa_tax-cgst IS NOT INITIAL.
              lv_taxrt = wa_tax-cgst + wa_tax-sgst.
              wa_data-gstrt = lv_taxrt.
              CLEAR : lv_taxrt.
            ELSE.
              IF wa_taxc-igst GT 0 OR wa_taxc-igst IS NOT INITIAL.
                wa_data-gstrt = wa_tax-igst.
              ENDIF.
            ENDIF.
            wa_data-tolerance = COND #( WHEN ls_mgrp is not initial and ls_mgrp-ExternalProductGroup eq '55002' THEN wa_item-OverdelivTolrtdLmtRatioInPct
                                        ELSE |0| ).
            APPEND : wa_data TO it_data.
            CLEAR : wa_data, wa_item, wa_head, wa_ship, wa_bill, ls_mgrp.
          ELSEIF wa_head-ReleaseIsNotCompleted EQ 'X'.
            error = VALUE #( ( |{ wa_head-PurchaseOrder } is not Released| ) ) ##NO_TEXT.
            CLEAR : wa_data, wa_item, wa_head, wa_ship, wa_bill, ls_mgrp.
          ENDIF.
        ENDLOOP.

        IF it_data IS NOT INITIAL.
          wa_sync-token = zif_cons_var=>portal_tkn.
          wa_sync-data = it_data.
        ENDIF.

        IF wa_sync IS NOT INITIAL.
          wa_json = zcl_purc_sync=>data_json( ip_data = wa_sync ).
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
                            ip_url_path = zif_cons_var=>purord_sync
                          ).
                pordt = lv_resp.
              CATCH cx_web_http_client_error INTO exc.
                exception_message = cl_message_helper=>get_latest_t100_exception( exc )->if_message~get_longtext( ).
                ##NO_HANDLER
              CATCH cx_abap_context_info_error INTO DATA(lx_context).
                exception_message = cl_message_helper=>get_latest_t100_exception( lx_context )->if_message~get_longtext( ).
                ##NO_HANDLER
                "handle exception
            ENDTRY.

            CLEAR : lv_cotx_url, lv_url.
          ENDIF.
        ENDIF.

        IF it_item IS NOT INITIAL.
          FREE : wa_json, lv_resp.

          lv_cdate = cl_abap_context_info=>get_system_date( ).
          DATA(lt_cmonth) = zcl_schl_sync=>get_month_dates( ip_sydate = lv_cdate ).

          lv_ndate = lv_cdate + 31.
          lv_ndate+6(2) = '01'.

          DATA(lt_nmonth) = zcl_schl_sync=>get_month_dates( ip_sydate = lv_ndate ).

          CLEAR : lv_cdate, lv_ndate.

          SELECT *
            FROM I_PurOrdScheduleLineAPI01
             FOR ALL ENTRIES IN @it_item
           WHERE PurchaseOrder EQ @it_item-PurchaseOrder
             AND PurchaseOrderItem EQ @it_item-PurchaseOrderItem
             AND ScheduleLineDeliveryDate IN @lt_cmonth
            INTO TABLE @DATA(it_cline_temp).

          SELECT *
            FROM I_PurOrdScheduleLineAPI01
             FOR ALL ENTRIES IN @it_item
           WHERE PurchaseOrder EQ @it_item-PurchaseOrder
             AND PurchaseOrderItem EQ @it_item-PurchaseOrderItem
             AND ScheduleLineDeliveryDate IN @lt_nmonth
            INTO TABLE @DATA(it_nline_temp).

          IF it_cline_temp IS NOT INITIAL.
            LOOP AT it_cline_temp INTO DATA(wa_cline_temp).
              wa_cline = CORRESPONDING #( wa_cline_temp ).
              wa_cline-srnum = 1.
              APPEND : wa_cline TO it_cline.
              CLEAR : wa_cline, wa_cline_temp.
            ENDLOOP.

            SORT it_cline BY PurchaseOrder PurchaseOrderItem PurchaseOrderScheduleLine ASCENDING ScheduleLineDeliveryDate ASCENDING.
            DELETE ADJACENT DUPLICATES FROM it_cline COMPARING PurchaseOrder PurchaseOrderItem.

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

            SORT it_nline BY PurchaseOrder PurchaseOrderItem PurchaseOrderScheduleLine ASCENDING ScheduleLineDeliveryDate ASCENDING.
            DELETE ADJACENT DUPLICATES FROM it_nline COMPARING PurchaseOrder PurchaseOrderItem.

            IF it_nline IS NOT INITIAL.
              APPEND LINES OF it_nline TO it_line.
            ENDIF.

            FREE : it_nline_temp, it_nline.
          ENDIF.

          IF it_line IS NOT INITIAL.
*                sort it_line by PurchaseOrder PurchaseOrderItem PurchaseOrderScheduleLine DESCENDING.
*                delete ADJACENT DUPLICATES FROM it_line COMPARING PurchaseOrder PurchaseOrderItem.

            SELECT *
              FROM I_PurOrdScheduleLineAPI01
               FOR ALL ENTRIES IN @it_line
             WHERE PurchaseOrder EQ @it_line-PurchaseOrder
               AND PurchaseOrderItem EQ @it_line-PurchaseOrderItem
               AND ScheduleLineDeliveryDate IN @lt_cmonth
              INTO TABLE @DATA(it_sline).

            SELECT *
              FROM I_PurOrdScheduleLineAPI01
               FOR ALL ENTRIES IN @it_line
             WHERE PurchaseOrder EQ @it_line-PurchaseOrder
               AND PurchaseOrderItem EQ @it_line-PurchaseOrderItem
               AND ScheduleLineDeliveryDate IN @lt_nmonth
              INTO TABLE @DATA(it_nsline).

            LOOP AT it_line INTO DATA(wa_line).
              READ TABLE it_head INTO DATA(wa_hdat) WITH KEY PurchaseOrder = wa_line-PurchaseOrder.
              READ TABLE it_item INTO DATA(wa_idat) WITH KEY PurchaseOrder = wa_line-PurchaseOrder
                                                             PurchaseOrderItem = wa_line-PurchaseOrderItem.
              READ TABLE it_bill INTO DATA(wa_bill_line) WITH KEY Supplier = wa_hdat-Supplier.
              READ TABLE it_ship INTO DATA(wa_ship_line) WITH KEY Supplier = wa_idat-Subcontractor.

              IF wa_hdat-ReleaseIsNotCompleted EQ space.
                IF it_sline IS NOT INITIAL AND wa_line-srnum EQ '1'.
                  LOOP AT it_sline INTO DATA(ls_sline) WHERE PurchaseOrder EQ wa_line-PurchaseOrder
                                                         AND PurchaseOrderItem EQ wa_line-PurchaseOrderItem.
                    CASE ls_sline-DelivDateCategory.
                      WHEN '1'.
                        wa_schl-ameng = wa_schl-ameng + ls_sline-PrevDelivQtyOfScheduleLine.
                        wa_schl-dabmg = wa_schl-dabmg + ls_sline-PrevDelivQtyOfScheduleLine.
                        wa_schl-menge = wa_schl-menge + ls_sline-ScheduleLineOrderQuantity.
                        wa_schl-wamng = wa_schl-wamng + ls_sline-ScheduleLineOrderQuantity.
                        wa_schl-wemng = wa_schl-wemng + ls_sline-RoughGoodsReceiptQty.
                      WHEN OTHERS.
                        IF ls_sline-ScheduleLineOrderQuantity GT ls_sline-RoughGoodsReceiptQty.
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
                        ENDIF.
                    ENDCASE.
                  ENDLOOP.
                ENDIF.

                IF it_nsline IS NOT INITIAL AND wa_line-srnum EQ '2'.
                  LOOP AT it_nsline INTO DATA(ls_nsline) WHERE PurchaseOrder EQ wa_line-PurchaseOrder
                                                         AND PurchaseOrderItem EQ wa_line-PurchaseOrderItem.
                    CASE ls_nsline-DelivDateCategory.
                      WHEN '1'.
                        wa_schl-ameng = wa_schl-ameng + ls_nsline-PrevDelivQtyOfScheduleLine.
                        wa_schl-dabmg = wa_schl-dabmg + ls_nsline-PrevDelivQtyOfScheduleLine.
                        wa_schl-menge = wa_schl-menge + ls_nsline-ScheduleLineOrderQuantity.
                        wa_schl-wamng = wa_schl-wamng + ls_nsline-ScheduleLineOrderQuantity.
                        wa_schl-wemng = wa_schl-wemng + ls_nsline-RoughGoodsReceiptQty.
                      WHEN OTHERS.
                        IF ls_nsline-ScheduleLineOrderQuantity GT ls_nsline-RoughGoodsReceiptQty.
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
                        ENDIF.
                    ENDCASE.
                  ENDLOOP.
                ENDIF.

                wa_schl-ebeln = wa_line-PurchaseOrder.
                wa_schl-ebelp = wa_line-PurchaseOrderItem.
                CONCATENATE wa_line-ScheduleLineDeliveryDate(4) '-'
                            wa_line-ScheduleLineDeliveryDate+4(2) '-'
                            '01' "wa_line-ScheduleLineDeliveryDate+6(2)
                INTO wa_schl-eindt.
*                          wa_schl-eindt = wa_line-ScheduleLineDeliveryDate.
                wa_schl-estkz = wa_line-SourceOfCreation.
                wa_schl-etenr = wa_line-PurchaseOrderScheduleLine.
                wa_schl-lifnr = wa_bill_line-Supplier.
                wa_schl-lpein = wa_line-DelivDateCategory.
                wa_schl-matnr = wa_idat-Material.

                CONCATENATE wa_line-ScheduleLineDeliveryDate(4) '-'
                            wa_line-ScheduleLineDeliveryDate+4(2) '-'
                            '01' "wa_line-ScheduleLineDeliveryDate+6(2)
                INTO wa_schl-slfdt.
                wa_schl-txz01 = wa_idat-PurchaseOrderItemText.
                wa_schl-frgke = ''.
                wa_schl-blqty = ( wa_schl-wamng - wa_schl-wemng ).
                wa_schl-emlif = wa_ship_line-Supplier.
                wa_schl-bname = wa_bill_line-SupplierName.
                wa_schl-sname = wa_ship_line-SupplierName.

                APPEND : wa_schl TO it_schl.
                CLEAR : wa_schl, wa_hdat, wa_idat, wa_bill_line, wa_ship_line.
              ELSEIF wa_hdat-ReleaseIsNotCompleted EQ 'X'.
                error = VALUE #( ( |{ wa_line-PurchaseOrder } - { wa_line-PurchaseOrderScheduleLine } is not Synced| ) ) ##NO_TEXT.
              ENDIF.
            ENDLOOP.
          ENDIF.

          IF it_schl IS NOT INITIAL.
            wa_sync_l-token = zif_cons_var=>portal_tkn.
            wa_sync_l-data = it_schl.
          ENDIF.

          IF wa_sync_l IS NOT INITIAL.
            wa_json = zcl_purc_sync=>data_json( ip_data = wa_sync_l ).
            IF wa_json IS NOT INITIAL.
              TRY.

                  lv_cotx_url = cl_abap_context_info=>get_system_url( ).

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
                  porlt = lv_resp.
                CATCH cx_web_http_client_error INTO exc_1.
                  exception_message = cl_message_helper=>get_latest_t100_exception( exc_1 )->if_message~get_longtext( ).
                  ##NO_HANDLER

                CATCH cx_abap_context_info_error INTO lx_context.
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
  ENDMETHOD.
ENDCLASS.
