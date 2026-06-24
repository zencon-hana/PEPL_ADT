CLASS zcl_mdoc_sync DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    TYPES: tt_read_keys   TYPE TABLE FOR READ IMPORT zi_mdoc_sync,
           tt_read_result TYPE TABLE FOR READ RESULT zi_mdoc_sync,
           tt_post_keys   TYPE TABLE FOR ACTION IMPORT zi_mdoc_sync~post,
           tt_post_rslt   TYPE TABLE FOR ACTION RESULT zi_mdoc_sync~post.

    TYPES: tt_fail_early TYPE RESPONSE FOR FAILED EARLY   zi_mdoc_sync,
           tt_resp_early TYPE RESPONSE FOR REPORTED EARLY zi_mdoc_sync,
           tt_mapp_early TYPE RESPONSE FOR MAPPED EARLY   zi_mdoc_sync.

    TYPES : BEGIN OF ty_jdat,
              mblnr TYPE string,
              mjahr TYPE string,
              mdnno type string,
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

    TYPES : ty_ent_data TYPE zi_mdoc_sync,
            gt_ent_data TYPE STANDARD TABLE OF ty_ent_data WITH NON-UNIQUE DEFAULT KEY.

    TYPES : BEGIN OF ty_add,
              mblnr TYPE string,
            END OF ty_add,
            gt_add TYPE STANDARD TABLE OF ty_add WITH DEFAULT KEY.

    TYPES : BEGIN OF ty_resp,
              status            TYPE string,
              add_mdoc_items    TYPE string_table, "gt_add,
              update_mdoc_items TYPE string_table, "gt_add,
            END OF ty_resp.

*    TYPES: ty_bus_data TYPE zsc_gate_cbo=>tys_yy_1_gatetype,
*           gt_bus_data TYPE TABLE OF zsc_gate_cbo=>tys_yy_1_gatetype.

    TYPES : record TYPE STANDARD TABLE OF zdt_gr_sync,
            tt_cnl TYPE STANDARD TABLE OF i_materialdocumentitem_2,
            ty_cnl TYPE i_materialdocumentitem_2,
            tt_rej TYPE STANDARD TABLE OF i_materialdocumentitem_2,
            ty_rej TYPE i_materialdocumentitem_2.

    CLASS-DATA  : lv_lifnr TYPE string,
                  lv_xblnr TYPE string,
                  lv_zxdat TYPE budat.

    CLASS-DATA : wa_jdat TYPE ty_jdat,
                 it_jdat TYPE gt_jdat,
                 wa_edat TYPE ty_ent_data,
                 it_edat TYPE gt_ent_data,
                 wa_resp TYPE ty_resp,
                 lv_resp TYPE string,
                 it_dcnl TYPE tt_cnl,
                 wa_dcnl TYPE ty_cnl,
                 it_drej TYPE tt_rej,
                 wa_drej TYPE ty_rej.

    CLASS-DATA : wa_data TYPE ty_data.

    CLASS-DATA : wa_json TYPE string.

    METHODS:    read   IMPORTING keys     TYPE tt_read_keys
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
                  EXPORTING ep_mdoc TYPE string,
      get_unit  IMPORTING ip_unit        TYPE I_PurchaseOrderItemAPI01-BaseUnit
                RETURNING VALUE(rt_unit) TYPE string.
ENDCLASS.



CLASS ZCL_MDOC_SYNC IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
  ENDMETHOD.


  METHOD conv_data.
    DATA: exc    TYPE REF TO cx_web_http_client_error,
          lv_url TYPE string.

*    DATA(lo_gcbo) = NEW zcl_gate_crud(  ).


    IF keys IS NOT INITIAL.

      SELECT *
        FROM I_MaterialDocumentItem_2
        FOR ALL ENTRIES IN @keys
         WHERE MaterialDocument EQ @keys-MaterialDocument
           AND MaterialDocumentYear EQ @keys-MaterialDocumentYear
           AND MaterialDocumentItem EQ @keys-MaterialDocumentItem
        INTO TABLE @DATA(it_item).

      IF it_item IS NOT INITIAL.

        LOOP AT it_item INTO DATA(ls_item).
          IF ls_item-GoodsMovementType EQ '102'.
            wa_dcnl = CORRESPONDING #( ls_item ).
            APPEND : wa_dcnl TO it_dcnl.
          ELSEIF ls_item-GoodsMovementType EQ '122'.
            wa_drej = CORRESPONDING #( ls_item ).
            APPEND : wa_drej TO it_drej.
          ENDIF.
          CLEAR : ls_item, wa_dcnl, wa_drej.
        ENDLOOP.

        SELECT *
        FROM i_productdescription
        FOR ALL ENTRIES IN @it_item
        WHERE Product EQ @it_item-Material
        INTO TABLE @DATA(it_prod).

        SELECT *
        FROM I_MaterialDocumentHeader_2
        FOR ALL ENTRIES IN @it_item
        WHERE MaterialDocument EQ @it_item-MaterialDocument
          AND MaterialDocumentYear EQ @it_item-MaterialDocumentYear
        INTO TABLE @DATA(it_head).

        SELECT b~PurchaseOrder,
               b~PurchaseOrderItem
          FROM I_PurchaseOrderAPI01 AS a
          INNER JOIN I_PurchaseOrderItemAPI01 AS b
          ON b~PurchaseOrder EQ a~PurchaseOrder
          FOR ALL ENTRIES IN @it_item
          WHERE b~PurchaseOrder EQ @it_item-PurchaseOrder
            AND b~PurchaseOrderItem EQ @it_item-PurchaseOrderItem
           INTO TABLE @DATA(it_p_ekpo).

        IF it_p_ekpo IS INITIAL.
          SELECT b~SchedulingAgreement,
                 b~SchedulingAgreementItem
          FROM i_schedgagrmthdrapi01 AS a
          INNER JOIN i_schedgagrmtitmapi01 AS b
          ON b~SchedulingAgreement EQ a~SchedulingAgreement
          FOR ALL ENTRIES IN @it_item
          WHERE b~SchedulingAgreement EQ @it_item-PurchaseOrder
            AND b~SchedulingAgreementItem EQ @it_item-PurchaseOrderItem
          INTO TABLE @DATA(it_s_ekpo).

          IF it_s_ekpo IS NOT INITIAL.
            SELECT SchedulingAgreement,
                   SchedulingAgreementItem,
                   ScheduleLine
            FROM i_schedglineapi01
            FOR ALL ENTRIES IN @it_s_ekpo          "#EC CI_NO_TRANSFORM
            WHERE SchedulingAgreement EQ @it_s_ekpo-SchedulingAgreement
              AND SchedulingAgreementItem EQ @it_s_ekpo-SchedulingAgreementItem
            INTO TABLE @DATA(it_s_schl).

            SORT it_s_schl DESCENDING BY SchedulingAgreement SchedulingAgreementItem ScheduleLine.
            DELETE ADJACENT DUPLICATES FROM it_s_schl COMPARING SchedulingAgreement SchedulingAgreementItem.
          ENDIF.
        ELSE.
          IF it_p_ekpo IS NOT INITIAL.
            SELECT PurchaseOrder,
                   PurchaseOrderItem,
                   PurchaseOrderScheduleLine
               FROM I_PurOrdScheduleLineAPI01
               FOR ALL ENTRIES IN @it_p_ekpo       "#EC CI_NO_TRANSFORM
               WHERE PurchaseOrder EQ @it_p_ekpo-PurchaseOrder
                 AND PurchaseOrderItem EQ @it_p_ekpo-PurchaseOrderItem
                INTO TABLE @DATA(it_p_schl).

            SORT it_p_schl DESCENDING BY PurchaseOrder PurchaseOrderItem PurchaseOrderScheduleLine.
            DELETE ADJACENT DUPLICATES FROM it_p_schl COMPARING PurchaseOrder PurchaseOrderItem.
          ENDIF.

        ENDIF.


        LOOP AT it_item INTO DATA(wa_item).
          CLEAR : lv_lifnr, lv_xblnr, lv_zxdat.
          READ TABLE it_p_ekpo INTO DATA(wa_p_ekpo) WITH KEY PurchaseOrder = wa_item-PurchaseOrder
                                                             PurchaseOrderItem = wa_item-PurchaseOrderItem.
          READ TABLE it_p_schl INTO DATA(wa_p_schl) WITH KEY PurchaseOrder = wa_p_ekpo-PurchaseOrder
                                                             PurchaseOrderItem = wa_p_ekpo-PurchaseOrderItem.
          IF  wa_p_ekpo IS INITIAL.
            READ TABLE it_s_ekpo INTO DATA(wa_s_ekpo) WITH KEY SchedulingAgreement = wa_item-PurchaseOrder
                                                             SchedulingAgreementItem = wa_item-PurchaseOrderItem.
            READ TABLE it_s_schl INTO DATA(wa_s_schl) WITH KEY SchedulingAgreement = wa_s_ekpo-SchedulingAgreement
                                                               SchedulingAgreementItem = wa_s_ekpo-SchedulingAgreementItem.
          ENDIF.
          READ TABLE it_prod INTO DATA(wa_prod) WITH KEY product = wa_item-Material.
          READ TABLE it_head INTO DATA(wa_head) WITH KEY MaterialDocument = wa_item-MaterialDocument
                                                         MaterialDocumentYear = wa_item-MaterialDocumentYear.

          lv_lifnr = wa_item-Supplier .
          lv_xblnr = wa_head-ReferenceDocument.
          lv_zxdat = wa_head-PostingDate.

*          CALL METHOD lo_gcbo->gate_read
*            EXPORTING
*              ip_zrgno = wa_item-yy1_gate_entry_no_mmi
*            IMPORTING
*              ep_data  = DATA(lt_gdat)
*              ep_eror  = DATA(ls_eror).

*          IF lt_gdat IS INITIAL.
*            CALL METHOD lo_gcbo->gate_dupl(
*              EXPORTING
*                ip_lifnr = lv_lifnr
*                ip_xblnr = lv_xblnr
*                ip_zxdat = lv_zxdat
*              IMPORTING
*                ep_gedat = lt_gdat
*            ).
*          ENDIF.
          case wa_item-GoodsMovementType.
            WHEN '101'.
              select
              single *
                from zdt_gate_entry "#EC CI_NOORDER
               where matdoc_no   = @wa_item-MaterialDocument
                 and matdoc_item = @wa_item-MaterialDocumentItem
                 and matdoc_yr   = @wa_item-MaterialDocumentYear
                into @data(ls_gdat).

            WHEN '102'.
              select
              single *
                from zdt_gate_entry  "#EC CI_NOORDER
               where matdoc_no   = @wa_item-ReversedMaterialDocument
                 and matdoc_item = @wa_item-ReversedMaterialDocumentItem
                 and matdoc_yr   = @wa_item-ReversedMaterialDocumentYear
                into @ls_gdat.

            WHEN '122'.
              select
              single *
                from zdt_gate_entry  "#EC CI_NOORDER
               where matdoc_no   = @wa_item-InvtryMgmtReferenceDocument
                 and matdoc_item = @wa_item-InvtryMgmtRefDocumentItem
                 and matdoc_yr   = @wa_item-ReferenceDocumentFiscalYear
                into @ls_gdat.

            WHEN '123'.
              SELECT
              single *
                FROM I_MaterialDocumentItem_2
                 WHERE MaterialDocument EQ @wa_item-ReversedMaterialDocument
                   AND MaterialDocumentYear EQ @wa_item-ReversedMaterialDocumentItem
                   AND MaterialDocumentItem EQ @wa_item-ReversedMaterialDocumentYear
                INTO @DATA(ls_item_123).

              if ls_item_123 is not initial.
                  select
                  single *
                    from zdt_gate_entry  "#EC CI_NOORDER
                   where matdoc_no   = @ls_item_123-InvtryMgmtReferenceDocument
                     and matdoc_item = @ls_item_123-InvtryMgmtRefDocumentItem
                     and matdoc_yr   = @ls_item_123-ReferenceDocumentFiscalYear
                    into @ls_gdat.
              endif.
          endcase.

          wa_jdat-mblnr = wa_item-MaterialDocument.
          wa_jdat-mjahr = wa_item-MaterialDocumentYear.
          wa_jdat-zeile = wa_item-MaterialDocumentItem.
          wa_jdat-bwart = wa_item-GoodsMovementType.
          wa_jdat-matnr = wa_item-Material.
          wa_jdat-sgtxt = wa_prod-ProductDescription. "wa_item-MaterialDocumentItemText.
          wa_jdat-werks = wa_item-Plant.
          wa_jdat-lgort = wa_item-StorageLocation.
          wa_jdat-charg = wa_item-Batch.
          wa_jdat-insmk = wa_item-InventoryStockType.
          wa_jdat-sobkz = wa_item-InventorySpecialStockType.
          wa_jdat-lifnr = wa_item-Supplier.
          wa_jdat-kunnr = wa_item-Customer.
          wa_jdat-waers = wa_item-CompanyCodeCurrency.
          wa_jdat-bnbtr = wa_item-TotalGoodsMvtAmtInCCCrcy.
          IF wa_jdat-bwart EQ '102' OR
             wa_jdat-bwart EQ '122' OR
             wa_jdat-bwart EQ '161'.
            wa_item-QuantityInEntryUnit = wa_item-QuantityInEntryUnit * -1.
*             wa_jdat-menge = |{ wa_item-QuantityInBaseUnit SIGN = LEFT }|.
            wa_jdat-menge = |{ wa_item-QuantityInEntryUnit SIGN = LEFT }|.
          ELSE.
            wa_jdat-menge = wa_item-QuantityInEntryUnit.
          ENDIF.
          wa_jdat-meins = zcl_mdoc_sync=>get_unit( ip_unit = wa_item-MaterialBaseUnit ).
          IF wa_jdat-bwart EQ '102' OR
             wa_jdat-bwart EQ '122' OR
             wa_jdat-bwart EQ '161'.
            wa_item-yy1_del_note_qty_mmi = wa_item-yy1_del_note_qty_mmi * -1.
            wa_jdat-lsmng = |{ wa_item-yy1_del_note_qty_mmi SIGN = LEFT }|.
          ELSE.
            wa_jdat-lsmng = wa_item-yy1_del_note_qty_mmi.
          ENDIF.
*          wa_jdat-lsmeh = zcl_mdoc_sync=>get_unit( ip_unit = wa_item-yy1_del_note_qty_mmiu ).
          IF wa_jdat-lsmeh IS INITIAL.
            wa_jdat-lsmeh = wa_item-EntryUnit.
          ENDIF.
          wa_jdat-ebeln = wa_item-PurchaseOrder.
          wa_jdat-ebelp = wa_item-PurchaseOrderItem.
          IF wa_p_schl-PurchaseOrderScheduleLine IS NOT INITIAL.
            wa_jdat-etenr = wa_p_schl-PurchaseOrderScheduleLine.
          ELSEIF wa_s_schl-ScheduleLine IS NOT INITIAL.
            wa_jdat-etenr = wa_s_schl-ScheduleLine.
          ENDIF.
          wa_jdat-lfbja = wa_item-ReferenceDocumentFiscalYear.
          wa_jdat-lfbnr = wa_item-InvtryMgmtReferenceDocument.

          wa_jdat-sjahr = wa_item-ReversedMaterialDocumentYear.
          wa_jdat-smbln = wa_item-ReversedMaterialDocument.
          wa_jdat-bukrs = wa_item-CompanyCode.
          wa_jdat-belnr = wa_item-DeliveryDocument.
          wa_jdat-buzei = wa_item-DeliveryDocumentItem.
          wa_jdat-buzum = ''.
          wa_jdat-rspos = ''.
          wa_jdat-vgart = wa_head-InventoryTransactionType.
          wa_jdat-blart = wa_head-AccountingDocumentType.
*            wa_jdat-cpudt =
*            wa_jdat-cputm =
          wa_jdat-xblnr = wa_head-ReferenceDocument.
          wa_jdat-bktxt = wa_head-MaterialDocumentHeaderText.
*          READ TABLE lt_gdat INTO DATA(ls_gdat) WITH KEY mblnr = wa_item-MaterialDocument
*                                                         zeile = wa_item-MaterialDocumentItem
*                                                         mjahr = wa_item-MaterialDocumentYear.
          IF ls_gdat IS NOT INITIAL.
            wa_jdat-xabln = ls_gdat-gate_no.
            wa_jdat-mdnno = ls_gdat-mdn_no.
            IF ls_gdat-stat_ind = space.
              wa_jdat-gstat = 'ACT'.
            ELSEIF ls_gdat-stat_ind = 'X'.
              wa_jdat-gstat = 'CNL'.
            ENDIF.
          ELSEIF ls_gdat IS INITIAL.
            IF wa_item-GoodsMovementType EQ '102'.
*              READ TABLE lt_gdat INTO ls_gdat WITH KEY  mblnr = wa_item-ReversedMaterialDocument
*                                                        zeile = wa_item-ReversedMaterialDocumentItem
*                                                        mjahr = wa_item-ReversedMaterialDocumentYear.

              wa_jdat-xabln = ls_gdat-gate_no.
              IF ls_gdat-stat_ind = space.
                wa_jdat-gstat = 'ACT'.
              ELSEIF ls_gdat-stat_ind = 'X'.
                wa_jdat-gstat = 'CNL'.
              ENDIF.
            ELSEIF wa_item-GoodsMovementType EQ '122'.
*              READ TABLE lt_gdat INTO ls_gdat WITH KEY  mblnr = wa_item-InvtryMgmtReferenceDocument
*                                                        zeile = wa_item-InvtryMgmtRefDocumentItem
*                                                        mjahr = wa_item-ReferenceDocumentFiscalYear.

              wa_jdat-xabln = ls_gdat-gate_no.
              IF ls_gdat-stat_ind = space.
                wa_jdat-gstat = 'ACT'.
              ELSEIF ls_gdat-stat_ind = 'X'.
                wa_jdat-gstat = 'CNL'.
              ENDIF.

            ELSEIF wa_item-GoodsMovementType EQ '123'.
*              READ TABLE lt_gdat INTO ls_gdat WITH KEY  gate_no = wa_item-yy1_gate_entry_no_mmi.

              wa_jdat-xabln = ls_gdat-gate_no.
              IF ls_gdat-stat_ind = space.
                wa_jdat-gstat = 'ACT'.
              ELSEIF ls_gdat-stat_ind = 'X'.
                wa_jdat-gstat = 'CNL'.
              ENDIF.
            ENDIF.


          ENDIF.
          wa_jdat-shkzg = wa_item-DebitCreditCode.
          CONCATENATE wa_head-DocumentDate+0(4) '-'
                              wa_head-DocumentDate+4(2) '-'
                              wa_head-DocumentDate+6(2)
                              INTO wa_jdat-cpudt.
          CONCATENATE wa_head-PostingDate+0(4) '-'
                             wa_head-PostingDate+4(2) '-'
                             wa_head-PostingDate+6(2)
                             INTO wa_jdat-budat.

          APPEND : wa_jdat TO it_jdat.
          CLEAR : wa_jdat, lv_lifnr, lv_xblnr, lv_zxdat, ls_gdat.
*          FREE  : lt_gdat.
        ENDLOOP.
        IF it_jdat IS NOT INITIAL.
          wa_data-token = zif_cons_var=>portal_tkn.
          wa_data-data = it_jdat.
        ENDIF.

        IF wa_data IS NOT INITIAL.

          wa_json = zcl_mdoc_sync=>data_json( ip_data = wa_data ).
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
                            ip_url_path = zif_cons_var=>matdoc_sync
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
    CLEAR : wa_json.
  ENDMETHOD.


  METHOD data_json.
    rt_json = /ui2/cl_json=>serialize(  data = ip_data
                                          compress = abap_false
                                          pretty_name = /ui2/cl_json=>pretty_mode-user_low_case ).
  ENDMETHOD.


  METHOD get_unit.
    SELECT
       SINGLE UnitOfMeasure,
              UnitOfMeasureISOCode,
              UnitOfMeasure_E
         FROM I_UnitOfMeasure
        WHERE UnitOfMeasure EQ @ip_unit
         INTO @DATA(ls_unit).

    rt_unit = ls_unit-UnitOfMeasure_E.
    CONDENSE rt_unit NO-GAPS.
    CLEAR : ls_unit.
  ENDMETHOD.


  METHOD json_data.
    /ui2/cl_json=>deserialize(  EXPORTING   json = ip_json
                                             pretty_name = /ui2/cl_json=>pretty_mode-user_low_case
                                 CHANGING    data = ep_data ).
  ENDMETHOD.


  METHOD post.
    DATA : lt_tabl TYPE STANDARD TABLE OF zdt_gr_sync,
           ls_tabl TYPE zdt_gr_sync.

    DATA(lo_post) = NEW zcl_mdoc_sync(  ).

    FREE : lt_tabl.

*    CALL METHOD zcl_clear_table=>clean_gr_sync_dt( ).

    IF keys IS NOT INITIAL.

      SELECT *
        FROM zi_mdoc_sync
        FOR ALL ENTRIES IN @keys
        WHERE MaterialDocument EQ @keys-MaterialDocument
          AND MaterialDocumentYear EQ @keys-MaterialDocumentYear
          AND MaterialDocumentItem EQ @keys-MaterialDocumentItem
          INTO TABLE @DATA(it_temp).          "#EC CI_ALL_FIELDS_NEEDED


      CALL METHOD lo_post->conv_data
        EXPORTING
          keys    = keys
        IMPORTING
          ep_mdoc = DATA(lv_mdoc).

      IF lv_mdoc IS NOT INITIAL.
        FREE : wa_resp.
        CALL METHOD zcl_mdoc_sync=>json_data
          EXPORTING
            ip_json = lv_mdoc
          CHANGING
            ep_data = wa_resp.

        IF wa_resp IS NOT INITIAL.
          LOOP AT it_temp INTO DATA(wa_temp).
            IF wa_resp-status = '200' .
              "IF wa_resp-add_mdoc_items IS NOT INITIAL.
              LOOP AT wa_resp-add_mdoc_items INTO DATA(ls_add).
                IF ls_add CS wa_temp-MaterialDocument.
                  ls_tabl-materialdocument = wa_temp-MaterialDocument.
                  ls_tabl-materialdocumentitem = wa_temp-MaterialDocumentItem.
                  ls_tabl-materialdocumentyear = wa_temp-MaterialDocumentYear.
                  ls_tabl-status = wa_resp-status.
                  ls_tabl-message = 'Goods Reciept data added' ##NO_TEXT.
                  APPEND : ls_tabl TO lt_tabl.
                  CLEAR  : ls_tabl.
*                        ELSE.
*                            ls_tabl-materialdocument = wa_temp-MaterialDocument.
*                            ls_tabl-materialdocumentitem = wa_temp-MaterialDocumentItem.
*                            ls_tabl-materialdocumentyear = wa_temp-MaterialDocumentYear.
*                            ls_tabl-status = wa_resp-status.
*                            ls_tabl-message = 'Goods Reciept not added'.
*                            APPEND : ls_tabl TO lt_tabl.
*                            CLEAR  : ls_tabl.
                ENDIF.
                CLEAR : ls_add.
              ENDLOOP.

              "ELSE.
              "IF wa_resp-update_mdoc_items IS NOT INITIAL.
              LOOP AT wa_resp-update_mdoc_items INTO DATA(ls_updt).
                IF ls_updt CS wa_temp-MaterialDocument.
                  ls_tabl-materialdocument = wa_temp-MaterialDocument.
                  ls_tabl-materialdocumentitem = wa_temp-MaterialDocumentItem.
                  ls_tabl-materialdocumentyear = wa_temp-MaterialDocumentYear.
                  ls_tabl-status = wa_resp-status.
                  ls_tabl-message = 'Goods Reciept data updated' ##NO_TEXT.
                  APPEND : ls_tabl TO lt_tabl.
                  CLEAR  : ls_tabl.
*                        ELSE.
*                          ls_tabl-materialdocument = wa_temp-MaterialDocument.
*                          ls_tabl-materialdocumentitem = wa_temp-MaterialDocumentItem.
*                          ls_tabl-materialdocumentyear = wa_temp-MaterialDocumentYear.
*                          ls_tabl-status = wa_resp-status.
*                          ls_tabl-message = 'Goods Reciept data not updated'.
*                          APPEND : ls_tabl TO lt_tabl.
*                          CLEAR  : ls_tabl.
                ENDIF.
              ENDLOOP.
              "ENDIF.
              "ENDIF.
            ELSE.
              IF wa_resp-status NE '200'.
                ls_tabl-materialdocument = wa_temp-MaterialDocument.
                ls_tabl-materialdocumentitem = wa_temp-MaterialDocumentItem.
                ls_tabl-materialdocumentyear = wa_temp-MaterialDocumentYear.
                ls_tabl-status = wa_resp-status.
                ls_tabl-message = 'Goods Reciept data not synced' ##NO_TEXT.
                APPEND : ls_tabl TO lt_tabl.
                CLEAR  : ls_tabl.
              ELSE.
                IF wa_resp-status EQ space.
                  ls_tabl-materialdocument = wa_temp-MaterialDocument.
                  ls_tabl-materialdocumentitem = wa_temp-MaterialDocumentItem.
                  ls_tabl-materialdocumentyear = wa_temp-MaterialDocumentYear.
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

          READ ENTITIES OF zi_mdoc_sync
          ENTITY zi_mdoc_sync
          ALL FIELDS WITH CORRESPONDING #( keys )
          RESULT DATA(lt_result).

          IF lt_result IS NOT INITIAL.
            result = VALUE #( FOR ls_result IN lt_result ( MaterialDocument = ls_result-MaterialDocument
                                                           MaterialDocumentItem = ls_result-MaterialDocumentItem
                                                           MaterialDocumentYear = ls_result-MaterialDocumentYear
                                                           %param = CORRESPONDING #( ls_result ) ) ).
          ENDIF.
        ENDIF.
        FREE : wa_resp-add_mdoc_items, wa_resp-update_mdoc_items.
        CLEAR : wa_resp.
      ENDIF. "end of if lv_mdoc
    ELSE.

    ENDIF. " keys
  ENDMETHOD.


  METHOD read.
    if keys is not initial.
        SELECT *
            FROM zi_mdoc_sync
             FOR ALL ENTRIES IN @keys
           WHERE MaterialDocument EQ @keys-MaterialDocument
             AND MaterialDocumentYear EQ @keys-MaterialDocumentYear
            INTO TABLE @DATA(it_temp).

        result = CORRESPONDING #( it_temp ).
    endif.
  ENDMETHOD.
ENDCLASS.
