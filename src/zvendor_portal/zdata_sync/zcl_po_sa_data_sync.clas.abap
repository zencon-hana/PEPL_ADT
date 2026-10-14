CLASS zcl_po_sa_data_sync DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
*****************************************************************************
* PO Data Sync Structures
*****************************************************************************
   TYPES : BEGIN OF ty_po_data,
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
            END OF ty_po_data,
            gt_po_data TYPE STANDARD TABLE OF ty_po_data WITH DEFAULT KEY.

    TYPES : BEGIN OF ty_po_dat,
              token TYPE string,
              data  TYPE gt_po_data,
            END OF ty_po_dat.

    TYPES : BEGIN OF ty_po_schl,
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
            END OF ty_po_schl.

    TYPES : BEGIN OF ty_po_schl_dat,
              token TYPE string,
              data  TYPE TABLE OF ty_po_schl WITH DEFAULT KEY,
            END OF ty_po_schl_dat.

    TYPES : BEGIN OF ty_add,
              ebeln TYPE string,
            END OF ty_add,
            gt_add TYPE STANDARD TABLE OF ty_add WITH DEFAULT KEY.

    TYPES : BEGIN OF ty_po_resp,
              status               TYPE string,
              add_po_items         TYPE string_table, "gt_add,
              update_user_po_items TYPE string_table, "gt_add,
            END OF ty_po_resp.

    TYPES : BEGIN OF ty_tax,
              tax_code TYPE c LENGTH 2,
              cgst     TYPE dmbtr, "p length 2 decimals 2,
              sgst     TYPE dmbtr, "p length 2 decimals 2,
              igst     TYPE dmbtr, "p length 2 decimals 2,
            END OF ty_tax.

    TYPES : BEGIN OF ty_line.
              INCLUDE TYPE I_PurOrdScheduleLineAPI01.
    TYPES :   srnum TYPE i,
            END OF ty_line.

    TYPES : tt_line TYPE STANDARD TABLE OF ty_line WITH DEFAULT KEY.

    TYPES : tt_range_month TYPE RANGE OF budat.

    types : begin of ty_ok_po_doc,
                PurchaseOrder type ebeln,
                PurchaseOrderItem type ebelp,
            end of ty_ok_po_doc,
            tt_ok_po_doc type standard table of ty_ok_po_doc with empty key.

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

    CLASS-DATA : wa_po_data   TYPE ty_po_data,
                 it_po_data   TYPE gt_po_data,
                 ls_ok_po_doc type ty_ok_po_doc,
                 lt_ok_po_doc type tt_ok_po_doc,
                 wa_sync   TYPE ty_po_dat,
                 wa_json   TYPE string,
                 wa_po_resp   TYPE ty_po_resp,
                 wa_po_schl   TYPE ty_po_schl,
                 it_po_schl   TYPE STANDARD TABLE OF ty_po_schl WITH DEFAULT KEY,
                 wa_sync_l TYPE ty_po_schl_dat,
                 wa_tax    TYPE ty_tax,
                 it_tax    TYPE STANDARD TABLE OF ty_tax WITH DEFAULT KEY.

*****************************************************************************
* SA Data Sync Structures
*****************************************************************************
TYPES : BEGIN OF ty_sa_data,
              ebeln        TYPE string,
              ebelp        TYPE string,
              loekz        TYPE string,
              aedat        TYPE string,
              matnr        TYPE string,
              ematn        TYPE string,
              txz01        TYPE string,
              bukrs        TYPE string,
              werks        TYPE string,
              lgort        TYPE string,
              matkl        TYPE string,
              ktmng        TYPE string,
              menge        TYPE string,
              meins        TYPE string,
              netpr        TYPE string,
              peinh        TYPE string,
              netwr        TYPE string,
              brtwr        TYPE string,
              pstyp        TYPE string,
              knttp        TYPE string,
              lmein        TYPE string,
              bstyp        TYPE string,
              bsart        TYPE string,
              statu        TYPE string,
              lifnr        TYPE string,
              lifnr_n      TYPE string,
              zterm        TYPE string,
              ekorg        TYPE string,
              ekgrp        TYPE string,
              waers        TYPE string,
              bedat        TYPE string,
              kdatb        TYPE string,
              kdate        TYPE string,
              elikz        TYPE string,
              emlif        TYPE string,
              emlif_n      TYPE string,
              lblkz        TYPE string,
              frgke        TYPE string,
              sch_qty      TYPE string,
              sch_open_qty TYPE string,
              gstrt        TYPE string,
              tolerance    type string,
            END OF ty_sa_data,
            gt_sa_data TYPE STANDARD TABLE OF ty_sa_data WITH DEFAULT KEY.

    TYPES : BEGIN OF ty_sa_dat,
              token TYPE string,
              data  TYPE gt_sa_data,
            END OF ty_sa_dat.

    TYPES : BEGIN OF ty_sa_schl,
              ebeln TYPE string,
              ebelp TYPE string,
              etenr TYPE string,
              eindt TYPE string,
              slfdt TYPE string,
              lpein TYPE string,
              menge TYPE string,
              ameng TYPE string,
              wemng TYPE string,
              wamng TYPE string,
              estkz TYPE string,
              dabmg TYPE string,
              matnr TYPE string,
              txz01 TYPE string,
              lifnr TYPE string,
              frgke TYPE string,
              emlif TYPE string,
              bname TYPE string,
              sname TYPE string,
              blqty TYPE string,
            END OF ty_sa_schl.

    TYPES : BEGIN OF ty_schl_dat,
              token TYPE string,
              data  TYPE TABLE OF ty_sa_schl WITH DEFAULT KEY,
            END OF ty_schl_dat.

    TYPES : BEGIN OF ty_sa_add,
              ebeln TYPE string,
            END OF ty_sa_add,
            gt_sa_add TYPE STANDARD TABLE OF ty_sa_add WITH DEFAULT KEY.

    TYPES : BEGIN OF ty_sa_resp,
              status               TYPE string,
              add_po_items         TYPE string_table, "gt_add,
              update_user_po_items TYPE string_table, "gt_add,
            END OF ty_sa_resp.

    TYPES : BEGIN OF ty_temp,
              data    TYPE zi_scha_sync,
              status  TYPE c LENGTH 3,
              message TYPE string,
            END OF ty_temp.

    TYPES : BEGIN OF ty_sa_tax,
              tax_code TYPE c LENGTH 2,
              cgst     TYPE dmbtr, "p length 13 decimals 2,
              sgst     TYPE dmbtr, "p length 13 decimals 2,
              igst     TYPE dmbtr, "p length 13 decimals 2,
            END OF ty_sa_tax.

    TYPES : BEGIN OF ty_bven,
              emlif TYPE lifnr,
            END OF ty_bven,
            tt_bven TYPE STANDARD TABLE OF ty_bven WITH DEFAULT KEY.

    TYPES : BEGIN OF ty_sa_line.
              INCLUDE TYPE i_schedglineapi01.
    TYPES :   srnum TYPE i,
            END OF ty_sa_line.

    TYPES : tt_sa_line TYPE STANDARD TABLE OF ty_sa_line WITH DEFAULT KEY.

    types : begin of ty_input_data,
                ponum type ebeln,
                poitm type ebelp,
            end of ty_input_data,
            tt_input_data type standard table of ty_input_data with empty key.

    types : begin of ty_ok_sa_doc,
                SchedulingAgreement type ebeln,
                SchedulingAgreementItem type ebelp,
            end of ty_ok_sa_doc,
            tt_ok_sa_doc type standard table of ty_ok_sa_doc with empty key.

    DATA : wa_temp TYPE ty_temp,
           it_temp TYPE TABLE OF ty_temp WITH DEFAULT KEY,
           wa_bven TYPE ty_bven,
           it_bven TYPE tt_bven.

    CLASS-DATA : wa_sa_cline TYPE ty_sa_line,
                 it_sa_cline TYPE tt_sa_line,
                 wa_sa_nline TYPE ty_sa_line,
                 it_sa_nline TYPE tt_sa_line,
                 it_sa_line  TYPE tt_sa_line.

    CLASS-DATA : wa_sa_data   TYPE ty_sa_data,
                 it_sa_data   TYPE gt_sa_data,
                 ls_ok_sa_doc type ty_ok_sa_doc,
                 lt_ok_sa_doc type tt_ok_sa_doc,
                 wa_sa_sync   TYPE ty_sa_dat,
                 wa_sa_resp   TYPE ty_sa_resp,
                 wa_sa_schl   TYPE ty_sa_schl,
                 it_sa_schl   TYPE STANDARD TABLE OF ty_sa_schl WITH DEFAULT KEY,
                 wa_sa_sync_l TYPE ty_schl_dat,
                 wa_sa_tax    TYPE ty_sa_tax,
                 it_sa_tax    TYPE STANDARD TABLE OF ty_tax WITH DEFAULT KEY.

    CLASS-METHODS: po_sync importing ip_data        type tt_input_data
                           exporting ep_resp        type string
                                     ep_schl_resp   type string
                                     ep_error       type string_table,
                   sa_sync importing ip_data        type tt_input_data
                           exporting ep_resp        type string
                                     ep_schl_resp   type string
                                     ep_error       type string_table.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
    CLASS-METHODS : data_json         IMPORTING ip_data        TYPE any
                                      RETURNING VALUE(rt_json) TYPE string,
                    json_data         IMPORTING ip_json TYPE string
                                      CHANGING  ep_data TYPE any .
ENDCLASS.



CLASS ZCL_PO_SA_DATA_SYNC IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
  ENDMETHOD.


  METHOD po_sync.
    DATA: exc    TYPE REF TO cx_web_http_client_error,
          exc_1  TYPE REF TO cx_web_http_client_error,
          lv_url TYPE string,
          lv_tax TYPE string.
    FREE : it_po_data, wa_po_data, wa_sync, lv_resp, wa_json.
*    DATA(lo_schd) = NEW zcl_schd_agmt_sync(  ).

      SELECT *
        FROM I_PurchaseOrderItemAPI01              "#EC CI_NO_TRANSFORM
         FOR ALL ENTRIES IN @ip_data
       WHERE PurchaseOrder EQ @ip_data-ponum
         AND PurchaseOrderItem EQ @ip_data-poitm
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
            wa_po_data-ebeln = wa_item-PurchaseOrder.
            wa_po_data-ebelp = wa_item-PurchaseOrderItem.
            wa_po_data-loekz = wa_item-purchasingdocumentdeletioncode.
            CONCATENATE wa_head-creationdate(4) '-'
                        wa_head-creationdate+4(2) '-'
                        wa_head-creationdate+6(2)
                   INTO wa_po_data-aedat.
            wa_po_data-matnr = wa_item-material.
            wa_po_data-ematn = wa_item-suppliermaterialnumber.
            wa_po_data-txz01 = wa_item-PurchaseOrderItemText.
            wa_po_data-bukrs = wa_item-companycode.
            wa_po_data-werks = wa_item-plant.
            wa_po_data-lgort = wa_item-storagelocation.
            wa_po_data-matkl = wa_item-materialgroup.
            wa_po_data-ktmng = wa_item-OrderQuantity.
            wa_po_data-menge = wa_item-OrderQuantity.
            wa_po_data-meins = zcl_purc_sync=>get_unit( ip_pounit = wa_item-PurchaseOrderQuantityUnit ).
            wa_po_data-netpr = wa_item-netpriceamount.
            wa_po_data-peinh = wa_item-netpricequantity.
            wa_po_data-netwr = ( wa_po_data-ktmng * ( wa_po_data-netpr / wa_po_data-peinh ) ) .
            wa_po_data-brtwr = wa_po_data-netwr.
            wa_po_data-pstyp = wa_item-PurchaseOrderItemCategory.
            wa_po_data-knttp = wa_item-accountassignmentcategory.
            wa_po_data-lmein = zcl_purc_sync=>get_unit( ip_pounit = wa_item-orderpriceunit ).
            wa_po_data-bstyp = wa_item-PurchaseOrderItemCategory.
            wa_po_data-bsart = wa_head-PurchaseOrderType.
            wa_po_data-statu = wa_head-purchasingdocumentorigin.
            wa_po_data-lifnr = wa_head-supplier.
            wa_po_data-zterm = wa_head-paymentterms.
            wa_po_data-ekorg = wa_head-purchasingorganization.
            wa_po_data-ekgrp = wa_head-purchasinggroup.
            wa_po_data-waers = wa_head-documentcurrency.
            wa_po_data-bedat = wa_head-PurchaseOrderDate.
            wa_po_data-kdatb = wa_head-validitystartdate.
            wa_po_data-kdate = wa_head-validityenddate.
            wa_po_data-elikz = space.
            wa_po_data-emlif = wa_ship-Supplier.
            wa_po_data-lblkz = space.
            wa_po_data-frgke = ''.
            wa_po_data-emlif_n = wa_ship-SupplierName.
            wa_po_data-lifnr_n = wa_bill-SupplierName.
            IF wa_tax-cgst GT 0 OR wa_tax-cgst IS NOT INITIAL.
              lv_taxrt = wa_tax-cgst + wa_tax-sgst.
              wa_po_data-gstrt = lv_taxrt.
              CLEAR : lv_taxrt.
            ELSE.
              IF wa_taxc-igst GT 0 OR wa_taxc-igst IS NOT INITIAL.
                wa_po_data-gstrt = wa_tax-igst.
              ENDIF.
            ENDIF.
            wa_po_data-tolerance = COND #( WHEN ls_mgrp is not initial and ls_mgrp-ExternalProductGroup eq '55002' THEN wa_item-OverdelivTolrtdLmtRatioInPct
                                        ELSE |0| ).
            APPEND : wa_po_data TO it_po_data.

            ls_ok_po_doc-purchaseorder = wa_item-PurchaseOrder.
            ls_ok_po_doc-purchaseorderitem = wa_item-PurchaseOrderItem.

            append : ls_ok_po_doc to lt_ok_po_doc.

            CLEAR : wa_po_data, wa_item, wa_head, wa_ship, wa_bill, ls_mgrp,
                    ls_ok_po_doc.
          ELSEIF wa_head-ReleaseIsNotCompleted EQ 'X'.
            ep_error = VALUE #( ( |{ wa_head-PurchaseOrder } is not Released| ) ) ##NO_TEXT.
            CLEAR : wa_po_data, wa_item, wa_head, wa_ship, wa_bill, ls_mgrp.
          ENDIF.
        ENDLOOP.

        IF it_po_data IS NOT INITIAL.
            wa_sync-token = zif_cons_var=>portal_tkn.
            wa_sync-data = it_po_data.

            IF wa_sync IS NOT INITIAL.
              wa_json = zcl_po_sa_data_sync=>data_json( ip_data = wa_sync ).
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
                    ep_resp = lv_resp.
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
        ENDIF.

        IF it_item IS NOT INITIAL and it_po_data IS NOT INITIAL.
          FREE : wa_json, lv_resp.

          lv_cdate = cl_abap_context_info=>get_system_date( ).
          DATA(lt_cmonth) = zcl_schl_sync=>get_month_dates( ip_sydate = lv_cdate ).

          lv_ndate = lv_cdate + 31.
          lv_ndate+6(2) = '01'.

          DATA(lt_nmonth) = zcl_schl_sync=>get_month_dates( ip_sydate = lv_ndate ).

          CLEAR : lv_cdate, lv_ndate.

          SELECT *
            FROM I_PurOrdScheduleLineAPI01
             FOR ALL ENTRIES IN @lt_ok_po_doc "it_item
           WHERE PurchaseOrder EQ @lt_ok_po_doc-PurchaseOrder
             AND PurchaseOrderItem EQ @lt_ok_po_doc-PurchaseOrderItem
             AND ScheduleLineDeliveryDate IN @lt_cmonth
            INTO TABLE @DATA(it_cline_temp).

          SELECT *
            FROM I_PurOrdScheduleLineAPI01
             FOR ALL ENTRIES IN @lt_ok_po_doc "it_item
           WHERE PurchaseOrder EQ @lt_ok_po_doc-PurchaseOrder
             AND PurchaseOrderItem EQ @lt_ok_po_doc-PurchaseOrderItem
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
                        wa_po_schl-ameng = wa_po_schl-ameng + ls_sline-PrevDelivQtyOfScheduleLine.
                        wa_po_schl-dabmg = wa_po_schl-dabmg + ls_sline-PrevDelivQtyOfScheduleLine.
                        wa_po_schl-menge = wa_po_schl-menge + ls_sline-ScheduleLineOrderQuantity.
                        wa_po_schl-wamng = wa_po_schl-wamng + ls_sline-ScheduleLineOrderQuantity.
                        wa_po_schl-wemng = wa_po_schl-wemng + ls_sline-RoughGoodsReceiptQty.
                      WHEN OTHERS.
                        IF ls_sline-ScheduleLineOrderQuantity GT ls_sline-RoughGoodsReceiptQty.
                          IF wa_po_schl-ameng GT 0.
                            wa_po_schl-ameng = wa_po_schl-ameng + ls_sline-PrevDelivQtyOfScheduleLine.
                          ELSE.
                            wa_po_schl-ameng = ls_sline-PrevDelivQtyOfScheduleLine.
                          ENDIF.

                          IF wa_po_schl-dabmg GT 0.
                            wa_po_schl-dabmg = wa_po_schl-dabmg + ls_sline-PrevDelivQtyOfScheduleLine.
                          ELSE.
                            wa_po_schl-dabmg = ls_sline-PrevDelivQtyOfScheduleLine.
                          ENDIF.

                          IF wa_po_schl-menge GT 0.
                            wa_po_schl-menge = wa_po_schl-menge + ls_sline-ScheduleLineOrderQuantity.
                          ELSE.
                            wa_po_schl-menge = ls_sline-ScheduleLineOrderQuantity.
                          ENDIF.

                          IF wa_po_schl-wamng GT 0.
                            wa_po_schl-wamng = wa_po_schl-wamng + ls_sline-ScheduleLineOrderQuantity.
                          ELSE.
                            wa_po_schl-wamng = ls_sline-ScheduleLineOrderQuantity.
                          ENDIF.

                          IF wa_po_schl-wemng GT 0.
                            wa_po_schl-wemng = wa_po_schl-wemng + ls_sline-RoughGoodsReceiptQty.
                          ELSE.
                            wa_po_schl-wemng = ls_sline-RoughGoodsReceiptQty.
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
                        wa_po_schl-ameng = wa_po_schl-ameng + ls_nsline-PrevDelivQtyOfScheduleLine.
                        wa_po_schl-dabmg = wa_po_schl-dabmg + ls_nsline-PrevDelivQtyOfScheduleLine.
                        wa_po_schl-menge = wa_po_schl-menge + ls_nsline-ScheduleLineOrderQuantity.
                        wa_po_schl-wamng = wa_po_schl-wamng + ls_nsline-ScheduleLineOrderQuantity.
                        wa_po_schl-wemng = wa_po_schl-wemng + ls_nsline-RoughGoodsReceiptQty.
                      WHEN OTHERS.
                        IF ls_nsline-ScheduleLineOrderQuantity GT ls_nsline-RoughGoodsReceiptQty.
                          IF wa_po_schl-ameng GT 0.
                            wa_po_schl-ameng = wa_po_schl-ameng + ls_nsline-PrevDelivQtyOfScheduleLine.
                          ELSE.
                            wa_po_schl-ameng = ls_nsline-PrevDelivQtyOfScheduleLine.
                          ENDIF.

                          IF wa_po_schl-dabmg GT 0.
                            wa_po_schl-dabmg = wa_po_schl-dabmg + ls_nsline-PrevDelivQtyOfScheduleLine.
                          ELSE.
                            wa_po_schl-dabmg = ls_nsline-PrevDelivQtyOfScheduleLine.
                          ENDIF.

                          IF wa_po_schl-menge GT 0.
                            wa_po_schl-menge = wa_po_schl-menge + ls_nsline-ScheduleLineOrderQuantity.
                          ELSE.
                            wa_po_schl-menge = ls_nsline-ScheduleLineOrderQuantity.
                          ENDIF.

                          IF wa_po_schl-wamng GT 0.
                            wa_po_schl-wamng = wa_po_schl-wamng + ls_nsline-ScheduleLineOrderQuantity.
                          ELSE.
                            wa_po_schl-wamng = ls_nsline-ScheduleLineOrderQuantity.
                          ENDIF.

                          IF wa_po_schl-wemng GT 0.
                            wa_po_schl-wemng = wa_po_schl-wemng + ls_nsline-RoughGoodsReceiptQty.
                          ELSE.
                            wa_po_schl-wemng = ls_nsline-RoughGoodsReceiptQty.
                          ENDIF.
                        ENDIF.
                    ENDCASE.
                  ENDLOOP.
                ENDIF.

                wa_po_schl-ebeln = wa_line-PurchaseOrder.
                wa_po_schl-ebelp = wa_line-PurchaseOrderItem.
                CONCATENATE wa_line-ScheduleLineDeliveryDate(4) '-'
                            wa_line-ScheduleLineDeliveryDate+4(2) '-'
                            '01' "wa_line-ScheduleLineDeliveryDate+6(2)
                INTO wa_po_schl-eindt.
*                          wa_po_schl-eindt = wa_line-ScheduleLineDeliveryDate.
                wa_po_schl-estkz = wa_line-SourceOfCreation.
                wa_po_schl-etenr = wa_line-PurchaseOrderScheduleLine.
                wa_po_schl-lifnr = wa_bill_line-Supplier.
                wa_po_schl-lpein = wa_line-DelivDateCategory.
                wa_po_schl-matnr = wa_idat-Material.

                CONCATENATE wa_line-ScheduleLineDeliveryDate(4) '-'
                            wa_line-ScheduleLineDeliveryDate+4(2) '-'
                            '01' "wa_line-ScheduleLineDeliveryDate+6(2)
                INTO wa_po_schl-slfdt.
                wa_po_schl-txz01 = wa_idat-PurchaseOrderItemText.
                wa_po_schl-frgke = ''.
                wa_po_schl-blqty = ( wa_po_schl-wamng - wa_po_schl-wemng ).
                wa_po_schl-emlif = wa_ship_line-Supplier.
                wa_po_schl-bname = wa_bill_line-SupplierName.
                wa_po_schl-sname = wa_ship_line-SupplierName.

                APPEND : wa_po_schl TO it_po_schl.
                CLEAR : wa_po_schl, wa_hdat, wa_idat, wa_bill_line, wa_ship_line.
              ELSEIF wa_hdat-ReleaseIsNotCompleted EQ 'X'.
*                ep_error = VALUE #( ( |{ wa_line-PurchaseOrder } - { wa_line-PurchaseOrderScheduleLine } is not Synced| ) ) ##NO_TEXT.

                APPEND |{ wa_line-PurchaseOrder } - { wa_line-PurchaseOrderScheduleLine } is not Synced| to ep_error.
              ENDIF.
            ENDLOOP.
          ENDIF.

          IF it_po_schl IS NOT INITIAL.
            wa_sync_l-token = zif_cons_var=>portal_tkn.
            wa_sync_l-data = it_po_schl.
          ENDIF.

          IF wa_sync_l IS NOT INITIAL.
            wa_json = zcl_po_sa_data_sync=>data_json( ip_data = wa_sync_l ).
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
                  ep_schl_resp = lv_resp.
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

      clear : lv_resp, lv_url, lv_cotx_url, wa_json, wa_sync_l.
       free : it_po_schl, it_line, it_sline, it_nsline, it_cline, it_ship, it_bill, it_item, it_tax,
              it_taxc, lt_mgrp, it_head.
  ENDMETHOD.


  METHOD sa_sync.
    DATA: exc    TYPE REF TO cx_web_http_client_error,
          exc_1  TYPE REF TO cx_web_http_client_error,
          lv_url TYPE string,
          lv_tax TYPE string.

    FIELD-SYMBOLS : <cgst> TYPE f.

    FREE : it_sa_data, wa_sa_data, wa_sync, lv_resp, wa_json.
*    DATA(lo_schd) = NEW zcl_schd_agmt_sync(  ).

      SELECT *
        FROM i_schedgagrmtitmapi01                 "#EC CI_NO_TRANSFORM
         FOR ALL ENTRIES IN @ip_data
       WHERE schedulingagreement EQ @ip_data-ponum
         AND schedulingagreementitem EQ @ip_data-poitm
        INTO TABLE @DATA(it_item).

      IF it_item IS NOT INITIAL.
        SELECT *
          FROM i_schedgagrmthdrapi01               "#EC CI_NO_TRANSFORM
           FOR ALL ENTRIES IN @it_item
         WHERE schedulingagreement EQ @it_item-schedulingagreement
          INTO TABLE @DATA(it_head).

        select Product,
               ExternalProductGroup
          from I_Product "#EC CI_NO_TRANSFORM
           for all entries in @it_item
         where Product eq @it_item-Material
          into table @data(lt_mgrp).

        SELECT *
          FROM i_schedgagrmthdrtp_2                "#EC CI_NO_TRANSFORM
           FOR ALL ENTRIES IN @it_head        "#EC CI_FAE_LINES_ENSURED
         WHERE schedulingagreement EQ @it_head-schedulingagreement
          INTO TABLE @DATA(it_rels).          "#EC CI_ALL_FIELDS_NEEDED

        SELECT *
          FROM zz1_tax_code1                       "#EC CI_NO_TRANSFORM
           FOR ALL ENTRIES IN @it_item
         WHERE tax_code EQ @it_item-taxcode
          INTO TABLE @DATA(it_taxc).

        IF it_taxc IS NOT INITIAL.
          LOOP AT it_taxc INTO DATA(wa_taxc).

            wa_sa_tax-tax_code = wa_taxc-tax_code.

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
*                   wa_sa_tax-cgst     = wa_taxc-cgst.
              CLEAR : lv_tax.

              lv_tax = lv_val.
              SPLIT lv_tax AT '.' INTO DATA(lv_str1) DATA(lv_str2).

              CONCATENATE lv_str1 lv_str2+0(2) INTO DATA(lv_cgst) SEPARATED BY '.'.

              wa_sa_tax-cgst     = lv_cgst.

              CLEAR : lv_val, lv_tax, lv_rc, lv_str1, lv_str2, lv_cgst.
            ELSEIF wa_taxc-cgst EQ 0.
              wa_sa_tax-cgst     = 0.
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

              wa_sa_tax-sgst     = lv_sgst.

              CLEAR : lv_val, lv_tax, lv_rc, lv_str1, lv_str2, lv_sgst.
            ELSEIF wa_taxc-sgst EQ 0.
              wa_sa_tax-sgst     = 0.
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

              wa_sa_tax-igst     = lv_igst.

              CLEAR : lv_val, lv_tax, lv_rc, lv_str1, lv_str2, lv_igst.
            ELSEIF wa_taxc-igst EQ 0.
              wa_sa_tax-igst     = 0.
            ENDIF.

            APPEND : wa_sa_tax TO it_sa_tax.
            CLEAR : wa_sa_tax, wa_taxc.
          ENDLOOP.
        ENDIF.

        SELECT *
          FROM  i_schedgagrmtitmtp_2               "#EC CI_NO_TRANSFORM
           FOR ALL ENTRIES IN @it_item
         WHERE schedulingagreement EQ @it_item-schedulingagreement
           AND schedulingagreementitem EQ @it_item-schedulingagreementitem
          INTO TABLE @DATA(it_eitem).

        SELECT supplier,
               suppliername
          FROM i_supplier                          "#EC CI_NO_TRANSFORM
           FOR ALL ENTRIES IN @it_head        "#EC CI_FAE_LINES_ENSURED
         WHERE supplier EQ @it_head-supplier
          INTO TABLE @DATA(it_bill).


        IF it_eitem IS NOT INITIAL.
          SELECT supplier,
                 suppliername
            FROM i_supplier                        "#EC CI_NO_TRANSFORM
             FOR ALL ENTRIES IN @it_eitem
           WHERE supplier EQ @it_eitem-subcontractor
            INTO TABLE @DATA(it_ship).
        ENDIF.

*          SELECT *
*            FROM i_schedgagrmtreleasedocapi01
*             FOR ALL ENTRIES IN @it_item
*           WHERE schedulingagreement EQ @it_item-schedulingagreement
*             AND schedulingagreementitem EQ @it_item-schedulingagreementitem
*            INTO TABLE @DATA(it_rels)."#EC CI_ALL_FIELDS_NEEDED

        LOOP AT it_item INTO DATA(wa_item).
          READ TABLE it_head INTO DATA(wa_head) WITH KEY schedulingagreement = wa_item-schedulingagreement.
          READ TABLE it_rels INTO DATA(wa_rels) WITH KEY schedulingagreement = wa_item-schedulingagreement.
          READ TABLE it_eitem INTO DATA(wa_eitm) WITH KEY schedulingagreement = wa_item-schedulingagreement
                                                         schedulingagreementitem = wa_item-schedulingagreementitem.
          READ TABLE it_bill INTO DATA(wa_bill) WITH KEY supplier = wa_head-supplier.
          READ TABLE it_ship INTO DATA(wa_ship) WITH KEY supplier = wa_eitm-subcontractor.
          READ TABLE it_tax INTO wa_tax WITH KEY tax_code = wa_item-taxcode.
          read table lt_mgrp into data(ls_mgrp) with key Product = wa_item-Material.

          IF wa_rels-releaseisnotcompleted EQ space.
            wa_sa_data-ebeln = wa_item-schedulingagreement.
            wa_sa_data-ebelp = wa_item-schedulingagreementitem.
            wa_sa_data-loekz = wa_item-purchasingdocumentdeletioncode.
            CONCATENATE wa_head-creationdate(4) '-'
                        wa_head-creationdate+4(2) '-'
                        wa_head-creationdate+6(2)
                   INTO wa_sa_data-aedat.
            wa_sa_data-matnr = wa_item-material.
            wa_sa_data-ematn = wa_item-suppliermaterialnumber.
            wa_sa_data-txz01 = wa_item-purchasingdocumentitemtext.
            wa_sa_data-bukrs = wa_item-companycode.
            wa_sa_data-werks = wa_item-plant.
            wa_sa_data-lgort = wa_item-storagelocation.
            wa_sa_data-matkl = wa_item-materialgroup.
            wa_sa_data-ktmng = wa_item-targetquantity.
            wa_sa_data-menge = wa_item-targetquantity.
            wa_sa_data-meins = wa_item-orderpriceunit.
            wa_sa_data-netpr = wa_item-netpriceamount.
            wa_sa_data-peinh = wa_item-netpricequantity.
            if wa_sa_data-peinh is not initial.
            wa_sa_data-netwr = ( wa_sa_data-ktmng * ( wa_sa_data-netpr / wa_sa_data-peinh ) ) .
            endif.
            wa_sa_data-brtwr = wa_head-targetamount.
            wa_sa_data-pstyp = wa_eitm-PurchasingDocumentItemCategory.
            wa_sa_data-knttp = wa_item-accountassignmentcategory.
            wa_sa_data-lmein = wa_item-orderpriceunit.
            wa_sa_data-bstyp = wa_item-purchasingdocumentcategory.
            wa_sa_data-bsart = wa_head-purchasingdocumenttype.
            wa_sa_data-statu = wa_head-purchasingdocumentorigin.
            wa_sa_data-lifnr = wa_head-supplier.
            wa_sa_data-zterm = wa_head-paymentterms.
            wa_sa_data-ekorg = wa_head-purchasingorganization.
            wa_sa_data-ekgrp = wa_head-purchasinggroup.
            wa_sa_data-waers = wa_head-documentcurrency.
            wa_sa_data-bedat = wa_head-purchasingdocumentorderdate.
            IF wa_head-validitystartdate IS NOT INITIAL.
            wa_sa_data-kdatb = wa_head-validitystartdate.
            endif.
            wa_sa_data-kdate = wa_head-validityenddate.
            wa_sa_data-elikz = space.
            wa_sa_data-emlif = wa_ship-supplier.
            wa_sa_data-lblkz = space.
            wa_sa_data-sch_qty   = 0.
            wa_sa_data-sch_open_qty = 0.
            wa_sa_data-frgke = wa_head-scheduleagreementhasreleasedoc.
            wa_sa_data-emlif_n = wa_ship-suppliername.
            wa_sa_data-lifnr_n = wa_bill-suppliername.
            IF wa_tax-cgst GT 0 OR wa_tax-cgst IS NOT INITIAL.
              lv_taxrt = wa_tax-cgst + wa_tax-sgst.
              wa_sa_data-gstrt = lv_taxrt.
              CLEAR : lv_taxrt.
            ELSE.
              IF wa_tax-igst GT 0 OR wa_tax-igst IS NOT INITIAL.
                wa_sa_data-gstrt = wa_tax-igst.
              ENDIF.
            ENDIF.
            wa_sa_data-tolerance = COND #( WHEN ls_mgrp is not initial and ls_mgrp-ExternalProductGroup eq '55002' THEN wa_item-OverdelivTolrtdLmtRatioInPct
                                        ELSE |0| ) .
            APPEND : wa_sa_data TO it_sa_data.

            ls_ok_sa_doc-schedulingagreement = wa_item-SchedulingAgreement.
            ls_ok_sa_doc-schedulingagreementitem = wa_item-SchedulingAgreementItem.

            append : ls_ok_sa_doc to lt_ok_sa_doc.

            CLEAR : wa_sa_data, wa_item, wa_head, wa_rels, wa_ship, wa_bill, wa_eitm, ls_mgrp,
                    ls_ok_sa_doc.
          ELSEIF wa_rels-releaseisnotcompleted EQ 'X'.
            ep_error = VALUE #( ( |{ wa_item-schedulingagreement } is not Released| ) ) ##NO_TEXT.
            CLEAR : wa_sa_data, wa_item, wa_head, wa_rels, wa_ship, wa_bill, wa_eitm, ls_mgrp.
          ENDIF.
        ENDLOOP.

        IF it_sa_data IS NOT INITIAL.
            wa_sa_sync-token = zif_cons_var=>portal_tkn.
            wa_sa_sync-data = it_sa_data.


            IF wa_sa_sync IS NOT INITIAL.
              wa_json = zcl_po_sa_data_sync=>data_json( ip_data = wa_sa_sync ).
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
                                ip_url_path = zif_cons_var=>purord_sync
                              ).
                    ep_resp = lv_resp.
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
        ENDIF.

        IF it_item IS NOT INITIAL and it_sa_data IS NOT INITIAL.
          FREE : wa_json, lv_resp.

          lv_cdate = cl_abap_context_info=>get_system_date( ).
          DATA(lt_cmonth) = zcl_scha_sync=>get_month_dates( ip_sydate = lv_cdate ).

          lv_ndate = lv_cdate + 31.
          lv_ndate+6(2) = '01'.

          DATA(lt_nmonth) = zcl_scha_sync=>get_month_dates( ip_sydate = lv_ndate ).

          CLEAR : lv_cdate, lv_ndate.

          SELECT *
            FROM i_schedglineapi01                 "#EC CI_NO_TRANSFORM
             FOR ALL ENTRIES IN @lt_ok_sa_doc "it_item
           WHERE schedulingagreement EQ @lt_ok_sa_doc-SchedulingAgreement
             AND schedulingagreementitem EQ @lt_ok_sa_doc-SchedulingAgreementItem
             AND schedulelinedeliverydate IN @lt_cmonth
            INTO TABLE @DATA(it_cline_temp).

          SELECT *
            FROM i_schedglineapi01                 "#EC CI_NO_TRANSFORM
             FOR ALL ENTRIES IN @lt_ok_sa_doc "it_item
           WHERE schedulingagreement EQ @lt_ok_sa_doc-SchedulingAgreement
             AND schedulingagreementitem EQ @lt_ok_sa_doc-SchedulingAgreementItem
             AND schedulelinedeliverydate IN @lt_nmonth
            INTO TABLE @DATA(it_nline_temp).

          IF it_cline_temp IS NOT INITIAL.
            LOOP AT it_cline_temp INTO DATA(wa_cline_temp).
              wa_sa_cline = CORRESPONDING #( wa_cline_temp ).
              wa_sa_cline-srnum = 1.
              APPEND : wa_sa_cline TO it_sa_cline.
              CLEAR : wa_sa_cline, wa_cline_temp.
            ENDLOOP.

            SORT it_sa_cline BY schedulingagreement schedulingagreementitem scheduleline ASCENDING schedulelinedeliverydate ASCENDING.
            DELETE ADJACENT DUPLICATES FROM it_sa_cline COMPARING schedulingagreement schedulingagreementitem.

            IF it_sa_cline IS NOT INITIAL.
              IF it_sa_line IS INITIAL.
                INSERT LINES OF it_sa_cline INTO TABLE it_sa_line.
              ELSE.
                APPEND LINES OF it_sa_cline TO it_sa_line.
              ENDIF.
            ENDIF.

            FREE : it_cline_temp, it_sa_cline.
          ENDIF.

          IF it_nline_temp IS NOT INITIAL.
            LOOP AT it_nline_temp INTO DATA(wa_nline_temp).
              wa_sa_nline = CORRESPONDING #( wa_nline_temp ).
              wa_sa_nline-srnum = 2.
              APPEND : wa_sa_nline TO it_sa_nline.
              CLEAR : wa_sa_nline, wa_nline_temp.
            ENDLOOP.

            SORT it_sa_nline BY schedulingagreement schedulingagreementitem scheduleline ASCENDING schedulelinedeliverydate ASCENDING.
            DELETE ADJACENT DUPLICATES FROM it_sa_nline COMPARING schedulingagreement schedulingagreementitem.

            IF it_sa_nline IS NOT INITIAL.
              APPEND LINES OF it_sa_nline TO it_sa_line.
            ENDIF.

            FREE : it_nline_temp, it_sa_nline.
          ENDIF.

          IF it_sa_line IS NOT INITIAL.
*                sort it_line by SchedulingAgreement SchedulingAgreementItem ScheduleLine ASCENDING.
*                delete ADJACENT DUPLICATES FROM it_line COMPARING SchedulingAgreement SchedulingAgreementItem.

            SELECT *
              FROM i_schedglineapi01               "#EC CI_NO_TRANSFORM
               FOR ALL ENTRIES IN @it_sa_line
             WHERE schedulingagreement EQ @it_sa_line-schedulingagreement
               AND schedulingagreementitem EQ @it_sa_line-schedulingagreementitem
               AND schedulelinedeliverydate IN @lt_cmonth
              INTO TABLE @DATA(lt_sline).

            SELECT *
              FROM i_schedglineapi01               "#EC CI_NO_TRANSFORM
               FOR ALL ENTRIES IN @it_sa_line
             WHERE schedulingagreement EQ @it_sa_line-schedulingagreement
               AND schedulingagreementitem EQ @it_sa_line-schedulingagreementitem
               AND schedulelinedeliverydate IN @lt_nmonth
              INTO TABLE @DATA(lt_nsline).

            LOOP AT it_sa_line INTO DATA(wa_sa_line).
              READ TABLE it_head INTO DATA(wa_hdat) WITH KEY schedulingagreement = wa_sa_line-schedulingagreement.
              READ TABLE it_item INTO DATA(wa_idat) WITH KEY schedulingagreement = wa_sa_line-schedulingagreement
                                                             schedulingagreementitem = wa_sa_line-schedulingagreementitem.
              READ TABLE it_eitem INTO DATA(wa_eitem) WITH KEY schedulingagreement = wa_sa_line-schedulingagreement
                                                             schedulingagreementitem = wa_sa_line-schedulingagreementitem.
              READ TABLE it_bill INTO DATA(wa_bill_line) WITH KEY supplier = wa_hdat-supplier.
              READ TABLE it_ship INTO DATA(wa_ship_line) WITH KEY supplier = wa_eitem-subcontractor.
              READ TABLE it_rels INTO DATA(wa_lrel) WITH KEY schedulingagreement = wa_item-schedulingagreement.
              IF wa_lrel-releaseisnotcompleted EQ ''.
                IF lt_sline IS NOT INITIAL AND wa_sa_line-srnum EQ '1'.
                  LOOP AT lt_sline INTO DATA(ls_sline) WHERE schedulingagreement = wa_sa_line-schedulingagreement
                                                            AND schedulingagreementitem = wa_sa_line-schedulingagreementitem.
                    CASE ls_sline-delivdatecategory.
                      WHEN '1'.
                        wa_sa_schl-ameng = wa_sa_schl-ameng + ls_sline-prevdelivqtyofscheduleline.
                        wa_sa_schl-dabmg = wa_sa_schl-dabmg + ls_sline-prevdelivqtyofscheduleline.
                        wa_sa_schl-menge = wa_sa_schl-menge + ls_sline-schedulelineorderquantity.
                        wa_sa_schl-wamng = wa_sa_schl-wamng + ls_sline-schedulelineorderquantity.
                        wa_sa_schl-wemng = wa_sa_schl-wemng + ls_sline-roughgoodsreceiptqty.
                      WHEN OTHERS.
*                                        if ls_sline-ScheduleLineOrderQuantity gt ls_sline-RoughGoodsReceiptQty.
                        IF wa_sa_schl-ameng GT 0.
                          wa_sa_schl-ameng = wa_sa_schl-ameng + ls_sline-prevdelivqtyofscheduleline.
                        ELSE.
                          wa_sa_schl-ameng = ls_sline-prevdelivqtyofscheduleline.
                        ENDIF.

                        IF wa_sa_schl-dabmg GT 0.
                          wa_sa_schl-dabmg = wa_sa_schl-dabmg + ls_sline-prevdelivqtyofscheduleline.
                        ELSE.
                          wa_sa_schl-dabmg = ls_sline-prevdelivqtyofscheduleline.
                        ENDIF.

                        IF wa_sa_schl-menge GT 0.
                          wa_sa_schl-menge = wa_sa_schl-menge + ls_sline-schedulelineorderquantity.
                        ELSE.
                          wa_sa_schl-menge = ls_sline-schedulelineorderquantity.
                        ENDIF.

                        IF wa_sa_schl-wamng GT 0.
                          wa_sa_schl-wamng = wa_sa_schl-wamng + ls_sline-schedulelineorderquantity.
                        ELSE.
                          wa_sa_schl-wamng = ls_sline-schedulelineorderquantity.
                        ENDIF.

                        IF wa_sa_schl-wemng GT 0.
                          wa_sa_schl-wemng = wa_sa_schl-wemng + ls_sline-roughgoodsreceiptqty.
                        ELSE.
                          wa_sa_schl-wemng = ls_sline-roughgoodsreceiptqty.
                        ENDIF.
*                                        endif.
                    ENDCASE.
                  ENDLOOP.
                ENDIF.

                IF lt_nsline IS NOT INITIAL AND wa_sa_line-srnum EQ '2'.
                  LOOP AT lt_nsline INTO DATA(ls_nsline) WHERE schedulingagreement = wa_sa_line-schedulingagreement
                                                           AND schedulingagreementitem = wa_sa_line-schedulingagreementitem.
                    CASE ls_nsline-delivdatecategory.
                      WHEN '1'.
                        wa_sa_schl-ameng = wa_sa_schl-ameng + ls_nsline-prevdelivqtyofscheduleline.
                        wa_sa_schl-dabmg = wa_sa_schl-dabmg + ls_nsline-prevdelivqtyofscheduleline.
                        wa_sa_schl-menge = wa_sa_schl-menge + ls_nsline-schedulelineorderquantity.
                        wa_sa_schl-wamng = wa_sa_schl-wamng + ls_nsline-schedulelineorderquantity.
                        wa_sa_schl-wemng = wa_sa_schl-wemng + ls_nsline-roughgoodsreceiptqty.
                      WHEN OTHERS.
*                                        if ls_nsline-ScheduleLineOrderQuantity gt ls_nsline-RoughGoodsReceiptQty.
                        IF wa_sa_schl-ameng GT 0.
                          wa_sa_schl-ameng = wa_sa_schl-ameng + ls_nsline-prevdelivqtyofscheduleline.
                        ELSE.
                          wa_sa_schl-ameng = ls_nsline-prevdelivqtyofscheduleline.
                        ENDIF.

                        IF wa_sa_schl-dabmg GT 0.
                          wa_sa_schl-dabmg = wa_sa_schl-dabmg + ls_nsline-prevdelivqtyofscheduleline.
                        ELSE.
                          wa_sa_schl-dabmg = ls_nsline-prevdelivqtyofscheduleline.
                        ENDIF.

                        IF wa_sa_schl-menge GT 0.
                          wa_sa_schl-menge = wa_sa_schl-menge + ls_nsline-schedulelineorderquantity.
                        ELSE.
                          wa_sa_schl-menge = ls_nsline-schedulelineorderquantity.
                        ENDIF.

                        IF wa_sa_schl-wamng GT 0.
                          wa_sa_schl-wamng = wa_sa_schl-wamng + ls_nsline-schedulelineorderquantity.
                        ELSE.
                          wa_sa_schl-wamng = ls_nsline-schedulelineorderquantity.
                        ENDIF.

                        IF wa_sa_schl-wemng GT 0.
                          wa_sa_schl-wemng = wa_sa_schl-wemng + ls_nsline-roughgoodsreceiptqty.
                        ELSE.
                          wa_sa_schl-wemng = ls_nsline-roughgoodsreceiptqty.
                        ENDIF.
*                                        endif.
                    ENDCASE.
                  ENDLOOP.
                ENDIF.

                wa_sa_schl-ebeln = wa_sa_line-schedulingagreement.
                wa_sa_schl-ebelp = wa_sa_line-schedulingagreementitem.
                CONCATENATE wa_sa_line-schedulelinedeliverydate(4) '-'
                            wa_sa_line-schedulelinedeliverydate+4(2) '-'
                            '01' "wa_line-ScheduleLineDeliveryDate+6(2)
                INTO wa_sa_schl-eindt.
*                              wa_sa_schl-eindt = wa_line-ScheduleLineDeliveryDate.
                wa_sa_schl-estkz = wa_sa_line-sourceofcreation.
                wa_sa_schl-etenr = wa_sa_line-scheduleline.
                wa_sa_schl-lifnr = wa_bill_line-supplier.
                wa_sa_schl-lpein = wa_sa_line-delivdatecategory.
                wa_sa_schl-matnr = wa_idat-material.

                CONCATENATE wa_sa_line-schedulelinedeliverydate(4) '-'
                            wa_sa_line-schedulelinedeliverydate+4(2) '-'
                            '01' "wa_line-ScheduleLineDeliveryDate+6(2)
                INTO wa_sa_schl-slfdt.
                wa_sa_schl-txz01 = wa_idat-purchasingdocumentitemtext.
                wa_sa_schl-frgke = ''.
                wa_sa_schl-blqty = ( wa_sa_schl-wamng - wa_sa_schl-wemng ).
                wa_sa_schl-emlif = wa_ship_line-supplier.
                wa_sa_schl-bname = wa_bill_line-suppliername.
                wa_sa_schl-sname = wa_ship_line-suppliername.

                APPEND : wa_sa_schl TO it_sa_schl.
                CLEAR : wa_sa_schl, wa_hdat, wa_idat, wa_bill_line, wa_ship_line, wa_lrel, wa_eitem .
              ELSEIF wa_lrel-releaseisnotcompleted EQ 'X'.
*                ep_error = VALUE #( ( |{ wa_item-schedulingagreement - wa_sa_line-scheduleline } is not Synced| ) ) ##NO_TEXT.
                 APPEND |{ wa_item-schedulingagreement - wa_sa_line-scheduleline } is not Synced| to ep_error.
              ENDIF.
            ENDLOOP.
          ENDIF.

          IF it_sa_schl IS NOT INITIAL.
            wa_sa_sync_l-token = zif_cons_var=>portal_tkn.
            wa_sa_sync_l-data = it_sa_schl.
          ENDIF.

          IF wa_sa_sync_l IS NOT INITIAL.
            wa_json = zcl_po_sa_data_sync=>data_json( ip_data = wa_sa_sync_l ).
            IF wa_json IS NOT INITIAL.
              CONDENSE wa_json NO-GAPS.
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
                  ep_schl_resp = lv_resp.
                CATCH cx_web_http_client_error INTO exc_1.
                  exception_message = cl_message_helper=>get_latest_t100_exception( exc_1 )->if_message~get_longtext( ).
                  ##NO_HANDLER

                CATCH cx_abap_context_info_error INTO lx_context.
                  exception_message = cl_message_helper=>get_latest_t100_exception( lx_context )->if_message~get_longtext( ).
                  ##NO_HANDLER
                  "handle exception
              ENDTRY.

              CLEAR : lv_url, lv_cotx_url.
            ENDIF.
          ENDIF.
        ENDIF.
      ENDIF.
      clear : lv_resp, lv_url, lv_cotx_url, wa_json, wa_sa_sync_l.
       free : it_sa_schl, it_sa_line, lt_sline, lt_nsline, it_ship, it_bill, it_cline, it_eitem, it_sa_tax,
              it_taxc, it_rels, lt_mgrp, it_head.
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
ENDCLASS.
