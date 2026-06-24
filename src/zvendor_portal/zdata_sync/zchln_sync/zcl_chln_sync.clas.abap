CLASS zcl_chln_sync DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    TYPES: tt_read_keys   TYPE TABLE FOR READ IMPORT zi_chln_sync,
           tt_read_result TYPE TABLE FOR READ RESULT zi_chln_sync,
           tt_post_keys   TYPE TABLE FOR ACTION IMPORT zi_chln_sync~post,
           tt_post_rslt   TYPE TABLE FOR ACTION RESULT zi_chln_sync~post.

    TYPES: tt_fail_early TYPE RESPONSE FOR FAILED EARLY zi_chln_sync,
           tt_resp_early TYPE RESPONSE FOR REPORTED EARLY zi_chln_sync,
           tt_mapp_early TYPE RESPONSE FOR MAPPED EARLY zi_chln_sync.

    TYPES : BEGIN OF ty_jdat,
              mblnr TYPE string,
              mjahr TYPE string,
              zeile TYPE string,
              bwart TYPE string,
              matnr TYPE string,
              sgtxt TYPE string,
              werks TYPE string,
              lgort TYPE string,
              charg TYPE string,
              insmk TYPE string,
              sobkz TYPE string,
              lifnr TYPE string,
              kunnr TYPE string,
              waers TYPE string,
              bnbtr TYPE string,
              menge TYPE string,
              meins TYPE string,
              lsmng TYPE string,
              lsmeh TYPE string,
              ebeln TYPE string,
              ebelp TYPE string,
              etenr TYPE string,
              lfbja TYPE string,
              lfbnr TYPE string,
              sjahr TYPE string,
              smbln TYPE string,
              bukrs TYPE string,
              belnr TYPE string,
              buzei TYPE string,
              buzum TYPE string,
              rspos TYPE string,
              vgart TYPE string,
              blart TYPE string,
              budat TYPE string,
              cpudt TYPE string,
              cputm TYPE string,
              xblnr TYPE string,
              bktxt TYPE string,
              xabln TYPE string,
              gstat TYPE string,
              shkzg TYPE string,
            END OF ty_jdat,
            gt_jdat TYPE STANDARD TABLE OF ty_jdat WITH NON-UNIQUE DEFAULT KEY.

    TYPES : BEGIN OF ty_data,
              token TYPE string,
              data  TYPE gt_jdat,
            END OF ty_data.

    TYPES : ty_ent_data TYPE zi_chln_sync,
            gt_ent_data TYPE STANDARD TABLE OF ty_ent_data WITH NON-UNIQUE DEFAULT KEY.

    TYPES : BEGIN OF ty_add,
              mblnr TYPE string,
              zeile TYPE string,
            END OF ty_add,
            gt_add TYPE STANDARD TABLE OF ty_add WITH DEFAULT KEY.

    TYPES : BEGIN OF ty_resp,
              status            TYPE string,
              add_mdoc_items    TYPE gt_add,
              update_mdoc_items TYPE gt_add,
            END OF ty_resp.

    TYPES : record TYPE STANDARD TABLE OF zdt_gr_sync.

    CLASS-DATA : wa_jdat TYPE ty_jdat,
                 it_jdat TYPE gt_jdat,
                 wa_edat TYPE ty_ent_data,
                 it_edat TYPE gt_ent_data,
                 wa_resp TYPE ty_resp,
                 lv_resp TYPE string.

    CLASS-DATA : wa_data TYPE ty_data.

    CLASS-DATA : wa_json TYPE string.

    METHODS: read   IMPORTING keys     TYPE tt_read_keys
                    CHANGING  result   TYPE tt_read_result
                              failed   TYPE tt_fail_early
                              reported TYPE tt_resp_early,

      post   IMPORTING keys     TYPE tt_post_keys
             EXPORTING record   TYPE record
             CHANGING  result   TYPE tt_post_rslt
                       mapped   TYPE tt_mapp_early
                       failed   TYPE tt_fail_early
                       reported TYPE tt_resp_early.
    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
    CLASS-METHODS :   data_json   IMPORTING ip_data        TYPE ty_data
                                  RETURNING VALUE(rt_json) TYPE string,
      json_data   IMPORTING ip_json TYPE string
                  CHANGING  ep_data TYPE ty_resp,
      conv_data   IMPORTING keys    TYPE tt_post_keys
                  EXPORTING ep_mdoc TYPE string.
ENDCLASS.



CLASS ZCL_CHLN_SYNC IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
  ENDMETHOD.


  METHOD post.
    DATA : lt_tabl TYPE STANDARD TABLE OF zdt_gr_sync,
           ls_tabl TYPE zdt_gr_sync.

    DATA(lo_post) = NEW zcl_chln_sync(  ).

    FREE : lt_tabl.

*    CALL METHOD zcl_clear_table=>clean_gr_sync_dt( ).
    if keys is not initial.
        SELECT *
          FROM zi_chln_sync "#EC CI_ALL_FIELDS_NEEDED
           FOR ALL ENTRIES IN @keys
         WHERE materialdocument EQ @keys-materialdocument
           AND materialdocumentyear EQ @keys-materialdocumentyear
          INTO TABLE @DATA(it_temp).

        CALL METHOD lo_post->conv_data
          EXPORTING
            keys    = keys
          IMPORTING
            ep_mdoc = DATA(lv_subc).

        IF lv_subc IS NOT INITIAL.
          FREE : wa_resp.
          CALL METHOD zcl_chln_sync=>json_data
            EXPORTING
              ip_json = lv_subc
            CHANGING
              ep_data = wa_resp.

          IF wa_resp IS NOT INITIAL.
            LOOP AT it_temp INTO DATA(wa_temp).
              IF wa_resp-status = '200' .
                IF wa_resp-add_mdoc_items IS NOT INITIAL.
                  IF lv_subc CS wa_temp-materialdocument.
                    ls_tabl-materialdocument = wa_temp-materialdocument.
                    ls_tabl-materialdocumentitem = wa_temp-materialdocumentitem.
                    ls_tabl-materialdocumentyear = wa_temp-materialdocumentyear.
                    ls_tabl-status = wa_resp-status.
                    ls_tabl-message = 'Challan data added' ##NO_TEXT.
                    APPEND : ls_tabl TO lt_tabl.
                    CLEAR  : ls_tabl.
                  ELSE.
                    ls_tabl-materialdocument = wa_temp-materialdocument.
                    ls_tabl-materialdocumentitem = wa_temp-materialdocumentitem.
                    ls_tabl-materialdocumentyear = wa_temp-materialdocumentyear.
                    ls_tabl-status = wa_resp-status.
                    ls_tabl-message = 'Challan data not added' ##NO_TEXT.
                    APPEND : ls_tabl TO lt_tabl.
                    CLEAR  : ls_tabl.
                  ENDIF.
                ELSE.
                  IF wa_resp-update_mdoc_items IS NOT INITIAL.
                    IF lv_subc CS wa_temp-materialdocument.
                      ls_tabl-materialdocument = wa_temp-materialdocument.
                      ls_tabl-materialdocumentitem = wa_temp-materialdocumentitem.
                      ls_tabl-materialdocumentyear = wa_temp-materialdocumentyear.
                      ls_tabl-status = wa_resp-status.
                      ls_tabl-message = 'Challan data updated' ##NO_TEXT.
                      APPEND : ls_tabl TO lt_tabl.
                      CLEAR  : ls_tabl.
                    ELSE.
                      ls_tabl-materialdocument = wa_temp-materialdocument.
                      ls_tabl-materialdocumentitem = wa_temp-materialdocumentitem.
                      ls_tabl-materialdocumentyear = wa_temp-materialdocumentyear.
                      ls_tabl-status = wa_resp-status.
                      ls_tabl-message = 'Challan data not updated' ##NO_TEXT.
                      APPEND : ls_tabl TO lt_tabl.
                      CLEAR  : ls_tabl.
                    ENDIF.
                  ENDIF.
                ENDIF.
              ELSE.
                IF wa_resp-status NE '200'.
                  ls_tabl-materialdocument = wa_temp-materialdocument.
                  ls_tabl-materialdocumentitem = wa_temp-materialdocumentitem.
                  ls_tabl-materialdocumentyear = wa_temp-materialdocumentyear.
                  ls_tabl-status = wa_resp-status.
                  ls_tabl-message = 'Challan data not synced' ##NO_TEXT.
                  APPEND : ls_tabl TO lt_tabl.
                  CLEAR  : ls_tabl.
                ELSE.
                  IF wa_resp-status EQ space.
                    ls_tabl-materialdocument = wa_temp-materialdocument.
                    ls_tabl-materialdocumentitem = wa_temp-materialdocumentitem.
                    ls_tabl-materialdocumentyear = wa_temp-materialdocumentyear.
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

            READ ENTITIES OF zi_chln_sync
            ENTITY zi_chln_sync
            ALL FIELDS WITH CORRESPONDING #( keys )
            RESULT DATA(lt_result).

            IF lt_result IS NOT INITIAL.
              result = VALUE #( FOR ls_result IN lt_result ( materialdocument = ls_result-materialdocument
                                                             materialdocumentitem = ls_result-materialdocumentitem
                                                             materialdocumentyear = ls_result-materialdocumentyear
                                                             %param = CORRESPONDING #( ls_result ) ) ).
            ENDIF.
          ENDIF.
        ENDIF.
    endif.
  ENDMETHOD.


  METHOD read.
    if keys is not initial.
        SELECT *
            FROM zi_chln_sync
             FOR ALL ENTRIES IN @keys
           WHERE materialdocument EQ @keys-materialdocument
             AND materialdocumentyear EQ @keys-materialdocumentyear
            INTO TABLE @DATA(it_temp).

        result = CORRESPONDING #( it_temp ).
    endif.
  ENDMETHOD.


  METHOD conv_data.
    DATA: exc    TYPE REF TO cx_web_http_client_error,
          lv_url TYPE string.
*    DATA(lo_gcbo) = NEW zcl_gate_crud(  ).

    IF keys IS NOT INITIAL.

      SELECT *
      FROM i_materialdocumentitem_2
      FOR ALL ENTRIES IN @keys
       WHERE materialdocument EQ @keys-materialdocument
         AND materialdocumentyear EQ @keys-materialdocumentyear
         AND materialdocumentitem EQ @keys-materialdocumentitem
      INTO TABLE @DATA(it_item).

      IF it_item IS NOT INITIAL.

        SELECT *
          FROM i_billingdocumentitem               "#EC CI_NO_TRANSFORM
          FOR ALL ENTRIES IN @it_item
          WHERE referencesddocument EQ @it_item-materialdocument
          INTO TABLE @DATA(it_bill).

        SELECT billingdocument,
               documentreferenceid
        FROM i_billingdocument                     "#EC CI_NO_TRANSFORM
        FOR ALL ENTRIES IN @it_bill           "#EC CI_FAE_LINES_ENSURED
        WHERE billingdocument = @it_bill-billingdocument
        INTO TABLE @DATA(it_ref).


        SELECT *
        FROM i_producttext                         "#EC CI_NO_TRANSFORM
        FOR ALL ENTRIES IN @it_item
        WHERE product EQ @it_item-material
        INTO TABLE @DATA(it_desc).

        SELECT *
        FROM i_materialdocumentheader_2            "#EC CI_NO_TRANSFORM
        FOR ALL ENTRIES IN @it_item
        WHERE materialdocument EQ @it_item-materialdocument
          AND materialdocumentyear EQ @it_item-materialdocumentyear
        INTO TABLE @DATA(it_head).

        SELECT b~purchaseorder,
               b~purchaseorderitem
          FROM i_purchaseorderapi01 AS a           "#EC CI_NO_TRANSFORM
          INNER JOIN i_purchaseorderitemapi01 AS b
          ON b~purchaseorder EQ a~purchaseorder
          FOR ALL ENTRIES IN @it_item
          WHERE b~purchaseorder EQ @it_item-purchaseorder
            AND b~purchaseorderitem EQ @it_item-purchaseorderitem
           INTO TABLE @DATA(it_p_ekpo).

        IF it_p_ekpo IS INITIAL.
          SELECT b~schedulingagreement,
                 b~schedulingagreementitem
          FROM i_schedgagrmthdrapi01 AS a          "#EC CI_NO_TRANSFORM
          INNER JOIN i_schedgagrmtitmapi01 AS b
          ON b~schedulingagreement EQ a~schedulingagreement
          FOR ALL ENTRIES IN @it_item
          WHERE b~schedulingagreement EQ @it_item-purchaseorder
            AND b~schedulingagreementitem EQ @it_item-purchaseorderitem
          INTO TABLE @DATA(it_s_ekpo).

          IF it_s_ekpo IS NOT INITIAL.
            SELECT schedulingagreement,
                   schedulingagreementitem,
                   scheduleline
            FROM i_schedglineapi01                 "#EC CI_NO_TRANSFORM
            FOR ALL ENTRIES IN @it_s_ekpo
            WHERE schedulingagreement EQ @it_s_ekpo-schedulingagreement
              AND schedulingagreementitem EQ @it_s_ekpo-schedulingagreementitem
            INTO TABLE @DATA(it_s_schl).

            SORT it_s_schl DESCENDING BY scheduleline.
            DELETE ADJACENT DUPLICATES FROM it_s_schl COMPARING schedulingagreement.
          ENDIF.
        ELSE.
          IF it_p_ekpo IS NOT INITIAL.
            SELECT purchaseorder,
                   purchaseorderitem,
                   purchaseorderscheduleline
               FROM i_purordschedulelineapi01      "#EC CI_NO_TRANSFORM
               FOR ALL ENTRIES IN @it_p_ekpo
               WHERE purchaseorder EQ @it_p_ekpo-purchaseorder
                 AND purchaseorderitem EQ @it_p_ekpo-purchaseorderitem
                INTO TABLE @DATA(it_p_schl).
          ENDIF.

        ENDIF.

        LOOP AT it_item INTO DATA(wa_item).
          READ TABLE it_p_ekpo INTO DATA(wa_p_ekpo) WITH KEY purchaseorder = wa_item-purchaseorder
                                                             purchaseorderitem = wa_item-purchaseorderitem.
          READ TABLE it_p_schl INTO DATA(wa_p_schl) WITH KEY purchaseorder = wa_p_ekpo-purchaseorder
                                                             purchaseorderitem = wa_p_ekpo-purchaseorderitem.
          READ TABLE it_desc INTO DATA(wa_desc)     WITH KEY product = wa_item-material.
          READ TABLE it_bill INTO DATA(wa_bill)     WITH KEY referencesddocument = wa_item-materialdocument.
          READ TABLE it_ref  INTO DATA(wa_ref)      WITH KEY billingdocument = wa_bill-billingdocument.

          IF sy-subrc NE 0.
            READ TABLE it_s_ekpo INTO DATA(wa_s_ekpo) WITH KEY schedulingagreement = wa_item-purchaseorder
                                                             schedulingagreementitem = wa_item-purchaseorderitem.
            READ TABLE it_s_schl INTO DATA(wa_s_schl) WITH KEY schedulingagreement = wa_s_ekpo-schedulingagreement
                                                               schedulingagreementitem = wa_s_ekpo-schedulingagreementitem.
          ENDIF.

          READ TABLE it_head INTO DATA(wa_head) WITH KEY materialdocument = wa_item-materialdocument
                                                             materialdocumentyear = wa_item-materialdocumentyear.

          wa_jdat-mblnr = wa_item-materialdocument.
          wa_jdat-mjahr = wa_item-materialdocumentyear.
          wa_jdat-zeile = wa_item-materialdocumentitem.
          wa_jdat-bwart = wa_item-goodsmovementtype.
          wa_jdat-matnr = wa_item-material.
          wa_jdat-sgtxt = wa_bill-billingdocumentitemtext. " wa_item-MaterialDocumentItemText.
          wa_jdat-werks = wa_item-plant.
          wa_jdat-lgort = wa_item-storagelocation.
          wa_jdat-charg = wa_item-batch.
          wa_jdat-insmk = wa_item-inventorystocktype.
          wa_jdat-sobkz = wa_item-inventoryspecialstocktype.
          wa_jdat-lifnr = wa_item-supplier.
          wa_jdat-kunnr = wa_item-customer.
          wa_jdat-waers = wa_item-companycodecurrency.
          wa_jdat-bnbtr = wa_item-totalgoodsmvtamtincccrcy.
          wa_jdat-menge = wa_item-quantityinbaseunit.
          wa_jdat-meins = wa_item-materialbaseunit.
          wa_jdat-lsmng = wa_item-quantityinentryunit.
          wa_jdat-lsmeh = wa_item-entryunit.
          wa_jdat-ebeln = wa_bill-billingdocument.          "wa_item-PurchaseOrder.
          wa_jdat-ebelp = wa_bill-billingdocumentcategory.  "wa_item-PurchaseOrderItem.
          IF wa_p_schl-purchaseorderscheduleline IS NOT INITIAL.
            wa_jdat-etenr = wa_p_schl-purchaseorderscheduleline.
          ELSEIF wa_s_schl-scheduleline IS NOT INITIAL.
            wa_jdat-etenr = wa_s_schl-scheduleline.
          ENDIF.
          wa_jdat-lfbja = wa_item-referencedocumentfiscalyear.
          wa_jdat-lfbnr = wa_head-referencedocument.
          wa_jdat-sjahr = wa_item-reversedmaterialdocumentyear.
          wa_jdat-smbln = wa_item-reversedmaterialdocument.
          wa_jdat-bukrs = wa_item-companycode.
          wa_jdat-belnr = wa_item-deliverydocument.
          wa_jdat-buzei = wa_item-deliverydocumentitem.
          wa_jdat-buzum = ''.
          wa_jdat-rspos = ''.
          wa_jdat-vgart = wa_head-inventorytransactiontype.
          wa_jdat-blart = wa_head-accountingdocumenttype.
*            wa_jdat-cpudt =
*            wa_jdat-cputm =
          wa_jdat-xblnr = wa_ref-documentreferenceid. "wa_head-ReferenceDocument.
          wa_jdat-bktxt = ''.
          wa_jdat-xabln = ''.
          wa_jdat-gstat = ''.
          wa_jdat-shkzg = wa_item-debitcreditcode.
          CONCATENATE wa_head-documentdate+0(4) '-'
                              wa_head-documentdate+4(2) '-'
                              wa_head-documentdate+6(2)
                              INTO wa_jdat-cpudt.
*          CONCATENATE wa_head-PostingDate+0(4) '-'
*                             wa_head-PostingDate+4(2) '-'
*                             wa_head-PostingDate+6(2)
*                             INTO wa_jdat-budat.

          CONCATENATE wa_bill-billingdocumentdate+0(4) '-'
                      wa_bill-billingdocumentdate+4(2) '-'
                      wa_bill-billingdocumentdate+6(2)
                      INTO wa_jdat-budat.

          APPEND : wa_jdat TO it_jdat.
          CLEAR : wa_jdat.
        ENDLOOP.
        IF it_jdat IS NOT INITIAL.
          wa_data-token = zif_cons_var=>portal_tkn.
          wa_data-data = it_jdat.
        ENDIF.

        IF wa_data IS NOT INITIAL.
          wa_json = zcl_chln_sync=>data_json( ip_data = wa_data ).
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
                            ip_url_path = zif_cons_var=>subchl_sync
                          ).
                ep_mdoc = lv_resp.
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
      ENDIF.  " end of it_item IF
    ENDIF. " end of keys IF
  ENDMETHOD.


  METHOD data_json.
    rt_json = /ui2/cl_json=>serialize(  data = wa_data
                                     compress = abap_false
                                     pretty_name = /ui2/cl_json=>pretty_mode-user_low_case ).
  ENDMETHOD.


  METHOD json_data.
    /ui2/cl_json=>deserialize(  EXPORTING   json = ip_json
                                             pretty_name = /ui2/cl_json=>pretty_mode-user_low_case
                                 CHANGING    data = ep_data ).
  ENDMETHOD.
ENDCLASS.
