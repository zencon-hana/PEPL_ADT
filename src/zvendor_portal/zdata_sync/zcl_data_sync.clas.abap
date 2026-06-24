CLASS zcl_data_sync DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    TYPES: BEGIN OF ty_mdoc,
             mblnr TYPE I_MaterialDocumentHeader_2-MaterialDocument,
             mjahr TYPE I_MaterialDocumentHeader_2-MaterialDocumentYear,
           END OF ty_mdoc,
           gt_mdoc TYPE STANDARD TABLE OF ty_mdoc WITH DEFAULT KEY.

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

    types : begin of ty_cngr,
                mblnr TYPE I_MaterialDocumentHeader_2-MaterialDocument,
                mjahr TYPE I_MaterialDocumentHeader_2-MaterialDocumentYear,
                bwart TYPE I_MaterialDocumentItem_2-GoodsMovementType,
                zrgno type c length 10,
            end of ty_cngr.

    types : tt_eror type string_table,
            tt_cngr type standard table of ty_cngr with default key.

    TYPES : begin of ty_json_data,
                matnr type string,
                maktx type string,
                lifnr type string,
                name1 type string,
                meins type string,
                menge type string,
                maxstock type string,
                werks type string,
            end of ty_json_data,
            tt_json_data type table of ty_json_data with default key.

    types : begin of ty_temp_mblb.
                INCLUDE type I_StockQuantityCurrentValue_2.
    types :     index type i,
                srnum type i,
            end of ty_temp_mblb,
            tt_temp_mblb type standard table of ty_temp_mblb with default key.

    TYPES : begin of ty_json_body,
                token type string,
                data type tt_json_data,
            end of ty_json_body.

    TYPES : BEGIN OF ty_resp,
              status           TYPE string,
              add_items   TYPE string_table,
              update_items TYPE string_table,
            END OF ty_resp.

    types : begin of ty_mat_sync,
                material type matnr,
                plant type werks_d,
            end of ty_mat_sync,
            tt_mat_sync type standard table of ty_mat_sync with default key.

    types : begin of ty_mblb_app_job,
                matnr type I_StockQuantityCurrentValue_2-Product,
                werks type I_StockQuantityCurrentValue_2-Plant,
            end of ty_mblb_app_job,
            tt_mblb_app_job type standard table of ty_mblb_app_job with default key.

    CLASS-DATA  : lv_lifnr TYPE string,
                  lv_xblnr TYPE string,
                  lv_zxdat TYPE budat,
                  wa_jdat  TYPE ty_jdat,
                  it_jdat  TYPE gt_jdat,
                  wa_cngr  type ty_cngr,
                  it_cngr  type tt_cngr.

    CLASS-DATA :    ls_temp_mblb   type ty_temp_mblb,
                    lt_temp_mblb   type tt_temp_mblb,
                    lv_index       type i,
                    lv_srnum       type i.

    CLASS-DATA : wa_data TYPE ty_data.

    CLASS-DATA : wa_json TYPE string,
                 lv_resp type string,
                 it_eror type tt_eror.

    CLASS-DATA : ls_json_data type ty_json_data,
                 lt_json_data type tt_json_data,
                 ls_json_body type ty_json_body.

    CLASS-METHODS : mdoc_sync IMPORTING ip_mdoc        TYPE gt_mdoc OPTIONAL
                                        ip_gate        type zdt_gate_entry-gate_no
                                        ip_sdat        TYPE budat OPTIONAL
                                        ip_edat        TYPE budat OPTIONAL
                              EXPORTING ep_resp        type string
                                        ep_eror        type tt_eror
                                        ep_cngr        type tt_cngr,
                    mdoc_cncl_sync  IMPORTING ip_mdoc        TYPE gt_mdoc OPTIONAL
                                              ip_sdat        TYPE budat OPTIONAL
                                              ip_edat        TYPE budat OPTIONAL
                                    EXPORTING ep_resp        type string
                                              ep_eror        type tt_eror
                                              ep_cngr        type tt_cngr,
                    mdoc_subr_sync IMPORTING ip_mdoc        TYPE gt_mdoc OPTIONAL
                                             ip_sdat        TYPE budat OPTIONAL
                                             ip_edat        TYPE budat OPTIONAL
                                   EXPORTING ep_resp        type string
                                             ep_eror        type tt_eror
                                             ep_cngr        type tt_cngr,
                    mblb_sync IMPORTING ip_matnr type I_StockQuantityCurrentValue_2-Product optional
                                        ip_lifnr type I_StockQuantityCurrentValue_2-Supplier optional
                                        ip_werks type I_StockQuantityCurrentValue_2-Plant optional
                                        ip_table type tt_mblb_app_job optional
                              RETURNING VALUE(rt_resp) type string,

                    mat_sync Importing ip_matnr type matnr optional
                                       ip_werks type werks_d optional
                                       ip_table type tt_mat_sync optional
                             returning value(rt_resp) type string,
                    get_unit  IMPORTING ip_unit        TYPE I_PurchaseOrderItemAPI01-BaseUnit
                              RETURNING VALUE(rt_unit) TYPE string.
  PROTECTED SECTION.
  PRIVATE SECTION.
       CLASS-METHODS :   data_json      IMPORTING ip_data        TYPE ty_data
                                        RETURNING VALUE(rt_json) TYPE string,
                         data_json_mblb IMPORTING ip_data        TYPE ty_json_body
                                        RETURNING VALUE(rt_json) TYPE string.

ENDCLASS.



CLASS ZCL_DATA_SYNC IMPLEMENTATION.


  METHOD data_json.
    rt_json = /ui2/cl_json=>serialize(  data = ip_data
                                      compress = abap_false
                                      pretty_name = /ui2/cl_json=>pretty_mode-user_low_case ).
  ENDMETHOD.


  METHOD data_json_mblb.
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


  METHOD MBLB_SYNC.
    data : lv_sylang type cl_abap_context_info=>ty_language_key,
           lv_json type string,
           lv_url  type string.

    DATA : lv_matnr       TYPE I_StockQuantityCurrentValue_2-Product,
           lv_lifnr       TYPE I_StockQuantityCurrentValue_2-Supplier,
           lv_plant       type I_StockQuantityCurrentValue_2-Plant.

    if ip_table is initial.
        select *
          from I_StockQuantityCurrentValue_2( P_DISPLAYCURRENCY = 'INR' )
         where Product eq @ip_matnr "in @lt_range_matnr
           and Supplier eq @ip_lifnr "in @lt_range_matnr
           and Plant eq @ip_werks
           and InventoryStockType eq '01'
           and ValuationAreaType eq '1'
          into table @data(lt_mblb).
    elseif ip_table is initial.
        select *
          from I_StockQuantityCurrentValue_2( P_DISPLAYCURRENCY = 'INR' )
           for all entries in @ip_table
         where Product eq @ip_table-matnr "in @lt_range_matnr
           and Plant eq @ip_table-werks
           and Supplier is not initial
           and InventoryStockType eq '01'
           and ValuationAreaType eq '1'
          into table @lt_mblb.
    endif.

    IF lt_mblb IS NOT INITIAL.
          SORT lt_mblb BY Product ASCENDING Supplier ASCENDING.

*         DELETE ADJACENT DUPLICATES FROM lt_mblb COMPARING Product Supplier.

          clear : lv_lifnr, lv_matnr, lv_plant.

          lv_index = 0.
          lv_srnum = 0.

          loop at lt_mblb into data(ls_mblb).
            if lv_matnr ne ls_mblb-Product or
               lv_lifnr ne ls_mblb-Supplier or
               lv_plant ne ls_mblb-Plant.
               clear : lv_matnr, lv_lifnr, lv_srnum, lv_plant.
               lv_matnr = ls_mblb-Product.
               lv_lifnr = ls_mblb-Supplier.
               lv_plant = ls_mblb-Plant.
               lv_index = lv_index + 1.
               lv_srnum = lv_srnum + 1.
               ls_temp_mblb = CORRESPONDING #( ls_mblb ).
               ls_temp_mblb-index = lv_index.
               ls_temp_mblb-srnum = lv_srnum.

               append : ls_temp_mblb to lt_temp_mblb.
                clear : ls_temp_mblb, ls_mblb.
            else.
                lv_srnum = lv_srnum + 1.
                ls_temp_mblb = CORRESPONDING #( ls_mblb ).
                ls_temp_mblb-index = lv_index.
                ls_temp_mblb-srnum = lv_srnum.

                append : ls_temp_mblb to lt_temp_mblb.
                 clear : ls_temp_mblb, ls_mblb.
            endif.
          endloop.

          delete lt_temp_mblb where srnum ne 1.

        TRY.
            lv_sylang = cl_abap_context_info=>get_user_language_abap_format( ).
          CATCH cx_abap_context_info_error INTO DATA(lx_context_error).
            data(exception_message) = cl_message_helper=>get_latest_t100_exception( lx_context_error )->if_message~get_longtext( ).
            "handle exception
        ENDTRY.

        SELECT *
          FROM I_ProductDescriptionTP_2
           FOR ALL ENTRIES IN @lt_mblb
         WHERE Product EQ @lt_mblb-Product
           AND Language EQ @lv_sylang
          INTO TABLE @DATA(lt_desc).

        SELECT Supplier,
               SupplierName
          FROM I_Supplier
           FOR ALL ENTRIES IN @lt_mblb
         WHERE Supplier EQ @lt_mblb-Supplier
          INTO TABLE @DATA(lt_vend).

        loop at lt_temp_mblb into ls_temp_mblb.
            READ TABLE lt_desc INTO DATA(ls_desc) WITH KEY Product = ls_temp_mblb-Product
                                                             Language = lv_sylang.

            READ TABLE lt_vend INTO DATA(ls_vend) WITH KEY Supplier = ls_temp_mblb-Supplier.

            ls_json_data-matnr  = ls_temp_mblb-Product.
            ls_json_data-maktx  = ls_desc-ProductDescription.
            ls_json_data-lifnr  = ls_temp_mblb-Supplier.
            ls_json_data-name1  = ls_vend-SupplierName.
            ls_json_data-meins  = ls_temp_mblb-MaterialBaseUnit.
            ls_json_data-werks  = ls_temp_mblb-Plant.

            LOOP AT lt_mblb INTO ls_mblb where Product = ls_temp_mblb-Product
                                           and Supplier = ls_temp_mblb-Supplier
                                           and Plant = ls_temp_mblb-Plant.

              ls_json_data-menge  = ls_json_data-menge + ls_mblb-MatlWrhsStkQtyInMatlBaseUnit.
            ENDLOOP.
            APPEND : ls_json_data TO lt_json_data.
             CLEAR : ls_json_data,ls_desc, ls_vend, ls_mblb,ls_temp_mblb.
        endloop.

        if lt_json_data is not initial.
            ls_json_body-token = ZIF_CONS_VAR=>portal_tkn.
            ls_json_body-data  = CORRESPONDING #( lt_json_data ).

            lv_json = zcl_data_sync=>data_json_mblb( ip_data = ls_json_body ).

            REPLACE ALL OCCURRENCES OF 'null' IN lv_json WITH space.

            try.
                data(lv_cotx_url) = cl_abap_context_info=>get_system_url( ).

                if lv_cotx_url CS '434367' OR lv_cotx_url CS '437161'.
                    lv_url = zif_cons_var=>portal_dev.
                else.
                    lv_url = zif_cons_var=>portal_prd.
                endif.

                lv_resp = zcl_api=>call_apip(
                            ip_data     = lv_json
                            ip_url      = lv_url
                            ip_url_path = zif_cons_var=>substk_sync
                          ).

                if lv_resp is not initial.
                   rt_resp = lv_resp.
                endif.
              catch cx_abap_context_info_error into lx_context_error.
                  exception_message = cl_message_helper=>get_latest_t100_exception( lx_context_error )->if_message~get_longtext( ).
                "handle exception
              catch cx_web_http_client_error into data(lx_clnt_eror).
                  exception_message = cl_message_helper=>get_latest_t100_exception( lx_clnt_eror )->if_message~get_longtext( ).
                "handle exception
            endtry.
        endif.
    endif.
    clear : lv_resp, lv_url, lv_cotx_url, lv_json, ls_json_body, lv_sylang.
    free : lt_json_data, lt_desc, lt_vend, lt_mblb, lt_temp_mblb.
  ENDMETHOD.


  METHOD MDOC_CNCL_SYNC.
*    DATA : lt_range_budat TYPE RANGE OF budat,
*           it_mdoc        TYPE gt_mdoc,
*           wa_mdoc        type ty_mdoc,
*           lv_sdat        TYPE budat,
*           lv_edat        TYPE budat,
*           exc TYPE REF TO cx_web_http_client_error,
*           lv_url         type string.
*
*
*
*    lv_sdat = ip_sdat.
*    lv_edat = ip_edat.
*    it_mdoc = ip_mdoc.
*
*    IF lv_sdat IS  NOT INITIAL AND lv_edat IS NOT INITIAL.
*      APPEND VALUE #( sign = 'I' option = 'BT' low = lv_sdat  high = lv_edat ) TO lt_range_budat.
*    ELSE.
*      IF lv_sdat IS NOT INITIAL AND lv_edat IS INITIAL.
*        lv_edat = lv_sdat.
*        APPEND VALUE #( sign = 'I' option = 'BT' low = lv_sdat  high = lv_edat ) TO lt_range_budat.
*      ENDIF.
*    ENDIF.
*
*    IF it_mdoc IS NOT INITIAL.
*      SELECT *
*        FROM I_MaterialDocumentHeader_2 AS a
*        INNER JOIN I_MaterialDocumentItem_2 AS b
*        ON b~MaterialDocument EQ a~MaterialDocument
*        AND b~MaterialDocumentYear EQ a~MaterialDocumentYear
*        FOR ALL ENTRIES IN @it_mdoc
*        WHERE a~MaterialDocument EQ @it_mdoc-mblnr
*          AND a~MaterialDocumentYear EQ @it_mdoc-mjahr
*          and a~InventoryTransactionType eq 'WE'
*          AND b~GoodsMovementType in ( '102', '122', '123', '161', '162' )
**          and b~Material is not initial
*        INTO TABLE @DATA(it_item).
*    ELSEIF it_mdoc IS INITIAL.
*      SELECT *
*        FROM I_MaterialDocumentHeader_2 AS a
*        INNER JOIN I_MaterialDocumentItem_2 AS b
*        ON b~MaterialDocument EQ a~MaterialDocument
*        AND b~MaterialDocumentYear EQ a~MaterialDocumentYear
*        WHERE a~CreationDate IN @lt_range_budat "a~PostingDate IN @lt_range_budat
*          and a~InventoryTransactionType eq 'WE'
*          AND b~GoodsMovementType in ( '102', '122', '123', '161', '162' )
**          and b~Material is not initial
*        INTO TABLE @it_item.
*    ENDIF.
*
*    IF it_item IS NOT INITIAL.
*      select *
*        from I_PRODUCTDESCRIPTION
*        for ALL ENTRIES IN @it_item"#EC CI_NO_TRANSFORM
*        where Product eq @it_item-b-Material
*        into table @data(it_prod).
*
*      SELECT b~PurchaseOrder,
*             b~PurchaseOrderItem
*        FROM I_PurchaseOrderAPI01 AS a
*        INNER JOIN I_PurchaseOrderItemAPI01 AS b
*        ON b~PurchaseOrder EQ a~PurchaseOrder
*        FOR ALL ENTRIES IN @it_item"#EC CI_NO_TRANSFORM
*        WHERE b~PurchaseOrder EQ @it_item-b-PurchaseOrder
*          AND b~PurchaseOrderItem EQ @it_item-b-PurchaseOrderItem
*         INTO TABLE @DATA(it_p_ekpo).
*
*      IF it_p_ekpo IS NOT INITIAL.
*          SELECT PurchaseOrder,
*                 PurchaseOrderItem,
*                 PurchaseOrderScheduleLine
*             FROM I_PurOrdScheduleLineAPI01
*             FOR ALL ENTRIES IN @it_p_ekpo"#EC CI_NO_TRANSFORM
*             WHERE PurchaseOrder EQ @it_p_ekpo-PurchaseOrder
*               AND PurchaseOrderItem EQ @it_p_ekpo-PurchaseOrderItem
*              INTO TABLE @DATA(it_p_schl).
*
*          sort it_p_schl DESCENDING by PurchaseOrder PurchaseOrderItem PurchaseOrderScheduleLine.
*          DELETE ADJACENT DUPLICATES FROM it_p_schl COMPARING PurchaseOrder PurchaseOrderItem.
*      ENDIF.
*
*      SELECT b~SchedulingAgreement,
*             b~SchedulingAgreementItem
*        FROM i_schedgagrmthdrapi01 AS a
*       INNER JOIN i_schedgagrmtitmapi01 AS b
*          ON b~SchedulingAgreement EQ a~SchedulingAgreement
*         FOR ALL ENTRIES IN @it_item"#EC CI_NO_TRANSFORM
*       WHERE b~SchedulingAgreement EQ @it_item-b-PurchaseOrder
*         AND b~SchedulingAgreementItem EQ @it_item-b-PurchaseOrderItem
*        INTO TABLE @DATA(it_s_ekpo).
*
*      IF it_s_ekpo IS NOT INITIAL.
*          SELECT SchedulingAgreement,
*                 SchedulingAgreementItem,
*                 ScheduleLine
*          FROM i_schedglineapi01
*          FOR ALL ENTRIES IN @it_s_ekpo"#EC CI_NO_TRANSFORM
*          WHERE SchedulingAgreement EQ @it_s_ekpo-SchedulingAgreement
*            AND SchedulingAgreementItem EQ @it_s_ekpo-SchedulingAgreementItem
*          INTO TABLE @DATA(it_s_schl).
*
*          SORT it_s_schl DESCENDING BY SchedulingAgreement SchedulingAgreementItem ScheduleLine.
*          DELETE ADJACENT DUPLICATES FROM it_s_schl COMPARING SchedulingAgreement SchedulingAgreementItem.
*      ENDIF.
*
*      LOOP AT it_item INTO DATA(wa_item).
*        clear : lv_lifnr, lv_xblnr, lv_zxdat.
*          READ TABLE it_p_ekpo INTO DATA(wa_p_ekpo) WITH KEY PurchaseOrder = wa_item-b-PurchaseOrder
*                                                             PurchaseOrderItem = wa_item-b-PurchaseOrderItem.
*          READ TABLE it_p_schl INTO DATA(wa_p_schl) WITH KEY PurchaseOrder = wa_p_ekpo-PurchaseOrder
*                                                             PurchaseOrderItem = wa_p_ekpo-PurchaseOrderItem.
*          READ TABLE it_s_ekpo INTO DATA(wa_s_ekpo) WITH KEY SchedulingAgreement = wa_item-b-PurchaseOrder
*                                                             SchedulingAgreementItem = wa_item-b-PurchaseOrderItem.
*          READ TABLE it_s_schl INTO DATA(wa_s_schl) WITH KEY SchedulingAgreement = wa_s_ekpo-SchedulingAgreement
*                                                             SchedulingAgreementItem = wa_s_ekpo-SchedulingAgreementItem.
*          READ TABLE it_prod   into data(wa_prod)   WITH KEY Product = wa_item-b-Material.
*
*        lv_lifnr = wa_item-b-Supplier .
*        lv_xblnr = wa_item-a-ReferenceDocument.
*        lv_zxdat = wa_item-a-PostingDate.
*
*          CALL METHOD lo_gcbo->gate_read
*            EXPORTING
*              ip_zrgno = wa_item-b-yy1_gate_entry_no_mmi
*            IMPORTING
*              ep_data  = DATA(lt_gdat)
*              ep_eror  = DATA(ls_eror).
*
*        if lt_gdat is initial.
*
*            lo_gcbo->gate_dupl(
*              EXPORTING
*                ip_lifnr = lv_lifnr
*                ip_xblnr = lv_xblnr
*                ip_zxdat = lv_zxdat
*              IMPORTING
*                ep_gedat = lt_gdat
*            ).
*
*        endif.
*
*          wa_jdat-mblnr = wa_item-b-MaterialDocument.
*          wa_jdat-mjahr = wa_item-b-MaterialDocumentYear.
*          wa_jdat-zeile = wa_item-b-MaterialDocumentItem.
*          wa_jdat-bwart = wa_item-b-GoodsMovementType.
*          wa_jdat-matnr = wa_item-b-Material.
*          wa_jdat-sgtxt = wa_prod-ProductDescription. "wa_item-MaterialDocumentItemText.
*          wa_jdat-werks = wa_item-b-Plant.
*          wa_jdat-lgort = wa_item-b-StorageLocation.
*          wa_jdat-charg = wa_item-b-Batch.
*          wa_jdat-insmk = wa_item-b-InventoryStockType.
*          wa_jdat-sobkz = wa_item-b-InventorySpecialStockType.
*          wa_jdat-lifnr = wa_item-b-Supplier.
*          wa_jdat-kunnr = wa_item-b-Customer.
*          wa_jdat-waers = wa_item-b-CompanyCodeCurrency.
*          wa_jdat-bnbtr = wa_item-b-TotalGoodsMvtAmtInCCCrcy.
*          IF wa_jdat-bwart EQ '102' OR
*             wa_jdat-bwart EQ '122' OR
*             wa_jdat-bwart EQ '161'.
*            wa_item-b-QuantityInEntryUnit = wa_item-b-QuantityInEntryUnit * -1.
**             wa_jdat-menge = |{ wa_item-QuantityInBaseUnit SIGN = LEFT }|.
*            wa_jdat-menge = |{ wa_item-b-QuantityInEntryUnit SIGN = LEFT }|.
*          ELSE.
*            wa_jdat-menge = wa_item-b-QuantityInEntryUnit.
*          ENDIF.
*          wa_jdat-meins = zcl_data_sync=>get_unit( ip_unit = wa_item-b-MaterialBaseUnit ).
*          IF wa_jdat-bwart EQ '102' OR
*             wa_jdat-bwart EQ '122' OR
*             wa_jdat-bwart EQ '161'.
*            wa_item-b-yy1_del_note_qty_mmi = wa_item-b-yy1_del_note_qty_mmi * -1.
*            wa_jdat-lsmng = |{ wa_item-b-yy1_del_note_qty_mmi SIGN = LEFT }|.
*          ELSE.
*            wa_jdat-lsmng = wa_item-b-yy1_del_note_qty_mmi.
*          ENDIF.
*          wa_jdat-lsmeh = zcl_data_sync=>get_unit( ip_unit = wa_item-b-yy1_del_note_qty_mmiu ).
*          IF wa_jdat-lsmeh IS INITIAL.
*            wa_jdat-lsmeh = wa_item-b-EntryUnit.
*          ENDIF.
*          wa_jdat-ebeln = wa_item-b-PurchaseOrder.
*          wa_jdat-ebelp = wa_item-b-PurchaseOrderItem.
*          IF wa_p_schl-PurchaseOrderScheduleLine IS NOT INITIAL.
*            wa_jdat-etenr = wa_p_schl-PurchaseOrderScheduleLine.
*          ELSEIF wa_s_schl-ScheduleLine IS NOT INITIAL.
*            wa_jdat-etenr = wa_s_schl-ScheduleLine.
*          ENDIF.
*          wa_jdat-lfbja = wa_item-b-ReferenceDocumentFiscalYear.
*          wa_jdat-lfbnr = wa_item-b-InvtryMgmtReferenceDocument.
*
*          wa_jdat-sjahr = wa_item-b-ReversedMaterialDocumentYear.
*          wa_jdat-smbln = wa_item-b-ReversedMaterialDocument.
*          wa_jdat-bukrs = wa_item-b-CompanyCode.
*          wa_jdat-belnr = wa_item-b-DeliveryDocument.
*          wa_jdat-buzei = wa_item-b-DeliveryDocumentItem.
*          wa_jdat-buzum = ''.
*          wa_jdat-rspos = ''.
*          wa_jdat-vgart = wa_item-a-InventoryTransactionType.
*          wa_jdat-blart = wa_item-a-AccountingDocumentType.
**            wa_jdat-cpudt =
**            wa_jdat-cputm =
*          wa_jdat-xblnr = wa_item-a-ReferenceDocument.
*          wa_jdat-bktxt = wa_item-a-MaterialDocumentHeaderText.
*          READ TABLE lt_gdat INTO DATA(ls_gdat) WITH KEY mblnr = wa_item-b-MaterialDocument
*                                                         zeile = wa_item-b-MaterialDocumentItem
*                                                         mjahr = wa_item-b-MaterialDocumentYear.
*          IF ls_gdat IS NOT INITIAL.
*            wa_jdat-xabln = ls_gdat-zrgno.
*            IF ls_gdat-zstat = space.
*              wa_jdat-gstat = 'ACT'.
*            ELSEIF ls_gdat-zstat = 'X'.
*              wa_jdat-gstat = 'CNL'.
*            ENDIF.
*          ELSEIF ls_gdat IS INITIAL.
*            IF wa_item-b-GoodsMovementType EQ '102'.
*              READ TABLE lt_gdat INTO ls_gdat WITH KEY  mblnr = wa_item-b-ReversedMaterialDocument
*                                                        zeile = wa_item-b-ReversedMaterialDocumentItem
*                                                        mjahr = wa_item-b-ReversedMaterialDocumentYear.
*
*              wa_jdat-xabln = ls_gdat-zrgno.
*              IF ls_gdat-zstat = space.
*                wa_jdat-gstat = 'ACT'.
*              ELSEIF ls_gdat-zstat = 'X'.
*                wa_jdat-gstat = 'CNL'.
*              ENDIF.
*            ELSEIF wa_item-b-GoodsMovementType EQ '122'.
*              READ TABLE lt_gdat INTO ls_gdat WITH KEY  mblnr = wa_item-b-InvtryMgmtReferenceDocument
*                                                        zeile = wa_item-b-InvtryMgmtRefDocumentItem
*                                                        mjahr = wa_item-b-ReferenceDocumentFiscalYear.
*
*              wa_jdat-xabln = ls_gdat-zrgno.
*              IF ls_gdat-zstat = space.
*                wa_jdat-gstat = 'ACT'.
*              ELSEIF ls_gdat-zstat = 'X'.
*                wa_jdat-gstat = 'CNL'.
*              ENDIF.
*
*            ELSEIF wa_item-b-GoodsMovementType EQ '123'.
*              READ TABLE lt_gdat INTO ls_gdat WITH KEY  zrgno = wa_item-b-yy1_gate_entry_no_mmi.
*
*              wa_jdat-xabln = ls_gdat-zrgno.
*              IF ls_gdat-zstat = space.
*                wa_jdat-gstat = 'ACT'.
*              ELSEIF ls_gdat-zstat = 'X'.
*                wa_jdat-gstat = 'CNL'.
*              ENDIF.
*            ENDIF.
*          ENDIF.
*          wa_jdat-shkzg = wa_item-b-DebitCreditCode.
*          CONCATENATE wa_item-a-DocumentDate+0(4) '-'
*                              wa_item-a-DocumentDate+4(2) '-'
*                              wa_item-a-DocumentDate+6(2)
*                              INTO wa_jdat-cpudt.
*          CONCATENATE wa_item-a-PostingDate+0(4) '-'
*                             wa_item-a-PostingDate+4(2) '-'
*                             wa_item-a-PostingDate+6(2)
*                             INTO wa_jdat-budat.
*
*         if wa_jdat-bwart eq '102' and ( wa_jdat-gstat eq 'ACT' or wa_jdat-gstat eq space ).
*            wa_cngr-mblnr = wa_jdat-mblnr.
*            wa_cngr-mjahr = wa_jdat-mjahr.
*            wa_cngr-bwart = wa_jdat-bwart.
*            wa_cngr-zrgno = ls_gdat-zrgno.
*
*            append : wa_cngr to it_cngr.
*             clear : wa_cngr.
*         else.
*            APPEND : wa_jdat TO it_jdat.
*         endif.
*
*        CLEAR : wa_jdat, lv_lifnr, lv_xblnr, lv_zxdat, wa_item, wa_p_ekpo, wa_s_ekpo, wa_p_schl, wa_s_schl, ls_gdat.
*        FREE  : lt_gdat.
*      ENDLOOP.
*
*      IF it_jdat IS NOT INITIAL.
*        sort it_jdat by mblnr ASCENDING.
*        wa_data-token = zif_cons_var=>portal_tkn.
*        wa_data-data = it_jdat.
*      elseif it_jdat is INITIAL.
*        it_eror = VALUE #( ( CONV string( 'No data available' ) ) ).
*      ENDIF.
*
*      IF wa_data IS NOT INITIAL.
*        wa_json = zcl_data_sync=>data_json( ip_data = wa_data ).
*        IF wa_json IS NOT INITIAL.
*          TRY.
*            DATA(lv_cotx_url) = cl_abap_context_info=>get_system_url( ).
*
*            if lv_cotx_url CS '412713' or lv_cotx_url CS '415364' .
*                lv_url = zif_cons_var=>portal_dev.
*            else.
*                lv_url = zif_cons_var=>portal_prd.
*            endif.
*
*            lv_resp = zcl_api=>call_apip(
*                          ip_data     = wa_json
*                          ip_url      = lv_url "zif_cons_var=>portal_dev
*                          ip_url_path = zif_cons_var=>matdoc_sync
*                      ).
*            ep_resp = lv_resp.
*
*            CATCH cx_web_http_client_error into exc.
*               DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( exc )->if_message~get_longtext( ).
*               it_eror = VALUE #( ( CONV string( exception_message ) ) ).
*               ##NO_HANDLER
*            CATCH cx_abap_context_info_error into data(lx_context).
*                exception_message = cl_message_helper=>get_latest_t100_exception( lx_context )->if_message~get_longtext( ).
*                it_eror = VALUE #( ( CONV string( exception_message ) ) ).
*                ##NO_HANDLER
*                "handle exception
*          ENDTRY.
*        ENDIF.
*      ENDIF.
*
*      IF it_eror is not INITIAL.
*        ep_eror = it_eror.
*      endif.
*
*      if it_cngr is not initial.
*        ep_cngr = CORRESPONDING #( it_cngr ).
*      endif.
*    ENDIF.
*
*    free : it_eror, it_jdat, it_p_schl, it_s_schl, it_s_ekpo, it_p_ekpo, it_prod, it_item, it_cngr .
*    clear : lv_resp, lv_url, lv_cotx_url, wa_json, wa_data, wa_jdat.
  ENDMETHOD.


  METHOD MDOC_SUBR_SYNC.
*    DATA : lt_range_budat TYPE RANGE OF budat,
*           it_mdoc        TYPE gt_mdoc,
*           wa_mdoc        type ty_mdoc,
*           lv_sdat        TYPE budat,
*           lv_edat        TYPE budat,
*           exc TYPE REF TO cx_web_http_client_error,
*           lv_url         type string.
*
*    DATA(lo_gcbo) = NEW zcl_gate_crud(  ).
*
*    lv_sdat = ip_sdat.
*    lv_edat = ip_edat.
*    it_mdoc = ip_mdoc.
*
*    IF lv_sdat IS  NOT INITIAL AND lv_edat IS NOT INITIAL.
*      APPEND VALUE #( sign = 'I' option = 'BT' low = lv_sdat  high = lv_edat ) TO lt_range_budat.
*    ELSE.
*      IF lv_sdat IS NOT INITIAL AND lv_edat IS INITIAL.
*        lv_edat = lv_sdat.
*        APPEND VALUE #( sign = 'I' option = 'BT' low = lv_sdat  high = lv_edat ) TO lt_range_budat.
*      ENDIF.
*    ENDIF.
*
*    IF it_mdoc IS NOT INITIAL.
*      SELECT *
*        FROM I_MaterialDocumentHeader_2 AS a
*        INNER JOIN I_MaterialDocumentItem_2 AS b
*        ON b~MaterialDocument EQ a~MaterialDocument
*        AND b~MaterialDocumentYear EQ a~MaterialDocumentYear
*        FOR ALL ENTRIES IN @it_mdoc
*        WHERE a~MaterialDocument EQ @it_mdoc-mblnr
*          AND a~MaterialDocumentYear EQ @it_mdoc-mjahr
*          AND b~GoodsMovementType eq '542'
*          AND b~InventorySpecialStockType eq 'O'
**          and b~Material is not initial
*        INTO TABLE @DATA(it_item).
*    ELSEIF it_mdoc IS INITIAL.
*      SELECT *
*        FROM I_MaterialDocumentHeader_2 AS a
*        INNER JOIN I_MaterialDocumentItem_2 AS b
*        ON b~MaterialDocument EQ a~MaterialDocument
*        AND b~MaterialDocumentYear EQ a~MaterialDocumentYear
*        WHERE a~PostingDate IN @lt_range_budat
*          AND b~GoodsMovementType eq '542'
*          AND b~InventorySpecialStockType eq 'O'
**          and b~Material is not initial
*        INTO TABLE @it_item.
*    ENDIF.
*
*    IF it_item IS NOT INITIAL.
*      select *
*        from I_PRODUCTDESCRIPTION
*        for ALL ENTRIES IN @it_item"#EC CI_NO_TRANSFORM
*        where Product eq @it_item-b-Material
*        into table @data(it_prod).
*
*      SELECT b~PurchaseOrder,
*             b~PurchaseOrderItem
*        FROM I_PurchaseOrderAPI01 AS a
*        INNER JOIN I_PurchaseOrderItemAPI01 AS b
*        ON b~PurchaseOrder EQ a~PurchaseOrder
*        FOR ALL ENTRIES IN @it_item"#EC CI_NO_TRANSFORM
*        WHERE b~PurchaseOrder EQ @it_item-b-PurchaseOrder
*          AND b~PurchaseOrderItem EQ @it_item-b-PurchaseOrderItem
*         INTO TABLE @DATA(it_p_ekpo).
*
*      IF it_p_ekpo IS NOT INITIAL.
*          SELECT PurchaseOrder,
*                 PurchaseOrderItem,
*                 PurchaseOrderScheduleLine
*             FROM I_PurOrdScheduleLineAPI01
*             FOR ALL ENTRIES IN @it_p_ekpo"#EC CI_NO_TRANSFORM
*             WHERE PurchaseOrder EQ @it_p_ekpo-PurchaseOrder
*               AND PurchaseOrderItem EQ @it_p_ekpo-PurchaseOrderItem
*              INTO TABLE @DATA(it_p_schl).
*
*          sort it_p_schl DESCENDING by PurchaseOrder PurchaseOrderItem PurchaseOrderScheduleLine.
*          DELETE ADJACENT DUPLICATES FROM it_p_schl COMPARING PurchaseOrder PurchaseOrderItem.
*      ENDIF.
*
*      SELECT b~SchedulingAgreement,
*             b~SchedulingAgreementItem
*        FROM i_schedgagrmthdrapi01 AS a
*       INNER JOIN i_schedgagrmtitmapi01 AS b
*          ON b~SchedulingAgreement EQ a~SchedulingAgreement
*         FOR ALL ENTRIES IN @it_item"#EC CI_NO_TRANSFORM
*       WHERE b~SchedulingAgreement EQ @it_item-b-PurchaseOrder
*         AND b~SchedulingAgreementItem EQ @it_item-b-PurchaseOrderItem
*        INTO TABLE @DATA(it_s_ekpo).
*
*      IF it_s_ekpo IS NOT INITIAL.
*          SELECT SchedulingAgreement,
*                 SchedulingAgreementItem,
*                 ScheduleLine
*          FROM i_schedglineapi01
*          FOR ALL ENTRIES IN @it_s_ekpo"#EC CI_NO_TRANSFORM
*          WHERE SchedulingAgreement EQ @it_s_ekpo-SchedulingAgreement
*            AND SchedulingAgreementItem EQ @it_s_ekpo-SchedulingAgreementItem
*          INTO TABLE @DATA(it_s_schl).
*
*          SORT it_s_schl DESCENDING BY SchedulingAgreement SchedulingAgreementItem ScheduleLine.
*          DELETE ADJACENT DUPLICATES FROM it_s_schl COMPARING SchedulingAgreement SchedulingAgreementItem.
*      ENDIF.
*
*      LOOP AT it_item INTO DATA(wa_item).
*        clear : lv_lifnr, lv_xblnr, lv_zxdat.
*          READ TABLE it_p_ekpo INTO DATA(wa_p_ekpo) WITH KEY PurchaseOrder = wa_item-b-PurchaseOrder
*                                                             PurchaseOrderItem = wa_item-b-PurchaseOrderItem.
*          READ TABLE it_p_schl INTO DATA(wa_p_schl) WITH KEY PurchaseOrder = wa_p_ekpo-PurchaseOrder
*                                                             PurchaseOrderItem = wa_p_ekpo-PurchaseOrderItem.
*          READ TABLE it_s_ekpo INTO DATA(wa_s_ekpo) WITH KEY SchedulingAgreement = wa_item-b-PurchaseOrder
*                                                             SchedulingAgreementItem = wa_item-b-PurchaseOrderItem.
*          READ TABLE it_s_schl INTO DATA(wa_s_schl) WITH KEY SchedulingAgreement = wa_s_ekpo-SchedulingAgreement
*                                                             SchedulingAgreementItem = wa_s_ekpo-SchedulingAgreementItem.
*          READ TABLE it_prod   into data(wa_prod)   WITH KEY Product = wa_item-b-Material.
*
*        lv_lifnr = wa_item-b-Supplier .
*        lv_xblnr = wa_item-a-ReferenceDocument.
*        lv_zxdat = wa_item-a-PostingDate.
*
*          CALL METHOD lo_gcbo->gate_read
*            EXPORTING
*              ip_zrgno = wa_item-b-yy1_gate_entry_no_mmi
*            IMPORTING
*              ep_data  = DATA(lt_gdat)
*              ep_eror  = DATA(ls_eror).
*
*        if lt_gdat is initial.
*
*            lo_gcbo->gate_dupl(
*              EXPORTING
*                ip_lifnr = lv_lifnr
*                ip_xblnr = lv_xblnr
*                ip_zxdat = lv_zxdat
*              IMPORTING
*                ep_gedat = lt_gdat
*            ).
*
*        endif.
*
*          wa_jdat-mblnr = wa_item-b-MaterialDocument.
*          wa_jdat-mjahr = wa_item-b-MaterialDocumentYear.
*          wa_jdat-zeile = wa_item-b-MaterialDocumentItem.
*          wa_jdat-bwart = wa_item-b-GoodsMovementType.
*          wa_jdat-matnr = wa_item-b-Material.
*          wa_jdat-sgtxt = wa_prod-ProductDescription. "wa_item-MaterialDocumentItemText.
*          wa_jdat-werks = wa_item-b-Plant.
*          wa_jdat-lgort = wa_item-b-StorageLocation.
*          wa_jdat-charg = wa_item-b-Batch.
*          wa_jdat-insmk = wa_item-b-InventoryStockType.
*          wa_jdat-sobkz = wa_item-b-InventorySpecialStockType.
*          wa_jdat-lifnr = wa_item-b-Supplier.
*          wa_jdat-kunnr = wa_item-b-Customer.
*          wa_jdat-waers = wa_item-b-CompanyCodeCurrency.
*          wa_jdat-bnbtr = wa_item-b-TotalGoodsMvtAmtInCCCrcy.
**          IF wa_jdat-bwart EQ '102' OR
**             wa_jdat-bwart EQ '122' OR
**             wa_jdat-bwart EQ '161'.
**            wa_item-b-QuantityInEntryUnit = wa_item-b-QuantityInEntryUnit * -1.
***             wa_jdat-menge = |{ wa_item-QuantityInBaseUnit SIGN = LEFT }|.
**            wa_jdat-menge = |{ wa_item-b-QuantityInEntryUnit SIGN = LEFT }|.
**          ELSE.
**            wa_jdat-menge = wa_item-b-QuantityInEntryUnit.
**          ENDIF.
*
*          wa_jdat-menge = wa_item-b-QuantityInEntryUnit * -1.
*          wa_jdat-menge = |{ wa_item-b-QuantityInEntryUnit SIGN = LEFT }|.
*          wa_jdat-meins = zcl_data_sync=>get_unit( ip_unit = wa_item-b-MaterialBaseUnit ).
*
**          IF wa_jdat-bwart EQ '102' OR
**             wa_jdat-bwart EQ '122' OR
**             wa_jdat-bwart EQ '161'.
**            wa_item-b-yy1_del_note_qty_mmi = wa_item-b-yy1_del_note_qty_mmi * -1.
**            wa_jdat-lsmng = |{ wa_item-b-yy1_del_note_qty_mmi SIGN = LEFT }|.
**          ELSE.
**            wa_jdat-lsmng = wa_item-b-yy1_del_note_qty_mmi.
**          ENDIF.
*
*          wa_jdat-lsmng = wa_item-b-yy1_del_note_qty_mmi * -1.
*          wa_jdat-lsmeh = zcl_data_sync=>get_unit( ip_unit = wa_item-b-yy1_del_note_qty_mmiu ).
*          IF wa_jdat-lsmeh IS INITIAL.
*            wa_jdat-lsmeh = wa_item-b-EntryUnit.
*          ENDIF.
*          wa_jdat-ebeln = wa_item-b-PurchaseOrder.
*          wa_jdat-ebelp = wa_item-b-PurchaseOrderItem.
*          IF wa_p_schl-PurchaseOrderScheduleLine IS NOT INITIAL.
*            wa_jdat-etenr = wa_p_schl-PurchaseOrderScheduleLine.
*          ELSEIF wa_s_schl-ScheduleLine IS NOT INITIAL.
*            wa_jdat-etenr = wa_s_schl-ScheduleLine.
*          ENDIF.
*          wa_jdat-lfbja = wa_item-b-ReferenceDocumentFiscalYear.
*          wa_jdat-lfbnr = wa_item-b-InvtryMgmtReferenceDocument.
*
*          wa_jdat-sjahr = wa_item-b-ReversedMaterialDocumentYear.
*          wa_jdat-smbln = wa_item-b-ReversedMaterialDocument.
*          wa_jdat-bukrs = wa_item-b-CompanyCode.
*          wa_jdat-belnr = wa_item-b-DeliveryDocument.
*          wa_jdat-buzei = wa_item-b-DeliveryDocumentItem.
*          wa_jdat-buzum = ''.
*          wa_jdat-rspos = ''.
*          wa_jdat-vgart = wa_item-a-InventoryTransactionType.
*          wa_jdat-blart = wa_item-a-AccountingDocumentType.
**            wa_jdat-cpudt =
**            wa_jdat-cputm =
*          wa_jdat-xblnr = wa_item-a-ReferenceDocument.
*          wa_jdat-bktxt = wa_item-a-MaterialDocumentHeaderText.
*          READ TABLE lt_gdat INTO DATA(ls_gdat) WITH KEY mblnr = wa_item-b-MaterialDocument
*                                                         zeile = wa_item-b-MaterialDocumentItem
*                                                         mjahr = wa_item-b-MaterialDocumentYear.
*          IF ls_gdat IS NOT INITIAL.
*            wa_jdat-xabln = ls_gdat-zrgno.
*            IF ls_gdat-zstat = space.
*              wa_jdat-gstat = 'ACT'.
*            ELSEIF ls_gdat-zstat = 'X'.
*              wa_jdat-gstat = 'CNL'.
*            ENDIF.
*          ELSEIF ls_gdat IS INITIAL.
*            IF wa_item-b-GoodsMovementType EQ '102'.
*              READ TABLE lt_gdat INTO ls_gdat WITH KEY  mblnr = wa_item-b-ReversedMaterialDocument
*                                                        zeile = wa_item-b-ReversedMaterialDocumentItem
*                                                        mjahr = wa_item-b-ReversedMaterialDocumentYear.
*
*              wa_jdat-xabln = ls_gdat-zrgno.
*              IF ls_gdat-zstat = space.
*                wa_jdat-gstat = 'ACT'.
*              ELSEIF ls_gdat-zstat = 'X'.
*                wa_jdat-gstat = 'CNL'.
*              ENDIF.
*            ELSEIF wa_item-b-GoodsMovementType EQ '122'.
*              READ TABLE lt_gdat INTO ls_gdat WITH KEY  mblnr = wa_item-b-InvtryMgmtReferenceDocument
*                                                        zeile = wa_item-b-InvtryMgmtRefDocumentItem
*                                                        mjahr = wa_item-b-ReferenceDocumentFiscalYear.
*
*              wa_jdat-xabln = ls_gdat-zrgno.
*              IF ls_gdat-zstat = space.
*                wa_jdat-gstat = 'ACT'.
*              ELSEIF ls_gdat-zstat = 'X'.
*                wa_jdat-gstat = 'CNL'.
*              ENDIF.
*
*            ELSEIF wa_item-b-GoodsMovementType EQ '123'.
*              READ TABLE lt_gdat INTO ls_gdat WITH KEY  zrgno = wa_item-b-yy1_gate_entry_no_mmi.
*
*              wa_jdat-xabln = ls_gdat-zrgno.
*              IF ls_gdat-zstat = space.
*                wa_jdat-gstat = 'ACT'.
*              ELSEIF ls_gdat-zstat = 'X'.
*                wa_jdat-gstat = 'CNL'.
*              ENDIF.
*            ENDIF.
*          ENDIF.
*          wa_jdat-shkzg = wa_item-b-DebitCreditCode.
*          CONCATENATE wa_item-a-DocumentDate+0(4) '-'
*                              wa_item-a-DocumentDate+4(2) '-'
*                              wa_item-a-DocumentDate+6(2)
*                              INTO wa_jdat-cpudt.
*          CONCATENATE wa_item-a-PostingDate+0(4) '-'
*                             wa_item-a-PostingDate+4(2) '-'
*                             wa_item-a-PostingDate+6(2)
*                             INTO wa_jdat-budat.
*
*        APPEND : wa_jdat TO it_jdat.
*
*        CLEAR : wa_jdat, lv_lifnr, lv_xblnr, lv_zxdat, wa_item, wa_p_ekpo, wa_s_ekpo, wa_p_schl, wa_s_schl, ls_gdat.
*        FREE  : lt_gdat.
*      ENDLOOP.
*
*      IF it_jdat IS NOT INITIAL.
*        sort it_jdat by mblnr ASCENDING.
*        wa_data-token = zif_cons_var=>portal_tkn.
*        wa_data-data = it_jdat.
*      elseif it_jdat is INITIAL.
*        it_eror = VALUE #( ( CONV string( 'No data available' ) ) ).
*      ENDIF.
*
*      IF wa_data IS NOT INITIAL.
*        wa_json = zcl_data_sync=>data_json( ip_data = wa_data ).
*        IF wa_json IS NOT INITIAL.
*          TRY.
*            DATA(lv_cotx_url) = cl_abap_context_info=>get_system_url( ).
*
*            if lv_cotx_url CS '412713' or lv_cotx_url CS '415364' .
*                lv_url = zif_cons_var=>portal_dev.
*            else.
*                lv_url = zif_cons_var=>portal_prd.
*            endif.
*
*            lv_resp = zcl_api=>call_apip(
*                          ip_data     = wa_json
*                          ip_url      = lv_url "zif_cons_var=>portal_dev
*                          ip_url_path = zif_cons_var=>subchl_sync "matdoc_sync
*                      ).
*            ep_resp = lv_resp.
*
*            CATCH cx_web_http_client_error into exc.
*               DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( exc )->if_message~get_longtext( ).
*               it_eror = VALUE #( ( CONV string( exception_message ) ) ).
*               ##NO_HANDLER
*            CATCH cx_abap_context_info_error into data(lx_context).
*                exception_message = cl_message_helper=>get_latest_t100_exception( lx_context )->if_message~get_longtext( ).
*                it_eror = VALUE #( ( CONV string( exception_message ) ) ).
*                ##NO_HANDLER
*                "handle exception
*          ENDTRY.
*        ENDIF.
*      ENDIF.
*
*      IF it_eror is not INITIAL.
*        ep_eror = it_eror.
*      endif.
*    ENDIF.
*
*    free : it_eror, it_jdat, it_p_schl, it_s_schl, it_s_ekpo, it_p_ekpo, it_prod, it_item, it_cngr .
*    clear : lv_resp, lv_url, lv_cotx_url, wa_json, wa_data, wa_jdat.

  ENDMETHOD.


  METHOD mdoc_sync.

    DATA : lt_range_budat TYPE RANGE OF budat,
           it_mdoc        TYPE gt_mdoc,
           wa_mdoc        type ty_mdoc,
           lv_sdat        TYPE budat,
           lv_edat        TYPE budat,
           exc TYPE REF TO cx_web_http_client_error,
           lv_url         type string.



    lv_sdat = ip_sdat.
    lv_edat = ip_edat.
    it_mdoc = ip_mdoc.

    IF lv_sdat IS  NOT INITIAL AND lv_edat IS NOT INITIAL.
      APPEND VALUE #( sign = 'I' option = 'BT' low = lv_sdat  high = lv_edat ) TO lt_range_budat.
    ELSE.
      IF lv_sdat IS NOT INITIAL AND lv_edat IS INITIAL.
        lv_edat = lv_sdat.
        APPEND VALUE #( sign = 'I' option = 'BT' low = lv_sdat  high = lv_edat ) TO lt_range_budat.
      ENDIF.
    ENDIF.

    IF it_mdoc IS NOT INITIAL.
      SELECT *
        FROM I_MaterialDocumentHeader_2 AS a
       INNER JOIN I_MaterialDocumentItem_2 AS b
          ON b~MaterialDocument EQ a~MaterialDocument
         AND b~MaterialDocumentYear EQ a~MaterialDocumentYear
         FOR ALL ENTRIES IN @it_mdoc
       WHERE a~MaterialDocument EQ @it_mdoc-mblnr
         AND a~MaterialDocumentYear EQ @it_mdoc-mjahr
         and a~InventoryTransactionType eq 'WE'
         AND b~GoodsMovementType in ( '101', '102', '122', '123', '161', '162' )
*          and b~Material is not initial
        INTO TABLE @DATA(it_item).
    ELSEIF it_mdoc IS INITIAL.
      SELECT *
        FROM I_MaterialDocumentHeader_2 AS a
        INNER JOIN I_MaterialDocumentItem_2 AS b
        ON b~MaterialDocument EQ a~MaterialDocument
        AND b~MaterialDocumentYear EQ a~MaterialDocumentYear
        WHERE a~PostingDate IN @lt_range_budat
          and a~InventoryTransactionType eq 'WE'
          AND b~GoodsMovementType in ( '101', '102', '122', '123', '161', '162' )
*          and b~Material is not initial
        INTO TABLE @it_item.
    ENDIF.

    IF it_item IS NOT INITIAL.
      select *
        from I_PRODUCTDESCRIPTION
        for ALL ENTRIES IN @it_item"#EC CI_NO_TRANSFORM
        where Product eq @it_item-b-Material
        into table @data(it_prod).

      SELECT b~PurchaseOrder,
             b~PurchaseOrderItem
        FROM I_PurchaseOrderAPI01 AS a
        INNER JOIN I_PurchaseOrderItemAPI01 AS b
        ON b~PurchaseOrder EQ a~PurchaseOrder
        FOR ALL ENTRIES IN @it_item"#EC CI_NO_TRANSFORM
        WHERE b~PurchaseOrder EQ @it_item-b-PurchaseOrder
          AND b~PurchaseOrderItem EQ @it_item-b-PurchaseOrderItem
         INTO TABLE @DATA(it_p_ekpo).

      IF it_p_ekpo IS NOT INITIAL.
          SELECT PurchaseOrder,
                 PurchaseOrderItem,
                 PurchaseOrderScheduleLine
             FROM I_PurOrdScheduleLineAPI01
             FOR ALL ENTRIES IN @it_p_ekpo"#EC CI_NO_TRANSFORM
             WHERE PurchaseOrder EQ @it_p_ekpo-PurchaseOrder
               AND PurchaseOrderItem EQ @it_p_ekpo-PurchaseOrderItem
              INTO TABLE @DATA(it_p_schl).

          sort it_p_schl DESCENDING by PurchaseOrder PurchaseOrderItem PurchaseOrderScheduleLine.
          DELETE ADJACENT DUPLICATES FROM it_p_schl COMPARING PurchaseOrder PurchaseOrderItem.
      ENDIF.

      SELECT b~SchedulingAgreement,
             b~SchedulingAgreementItem
        FROM i_schedgagrmthdrapi01 AS a
       INNER JOIN i_schedgagrmtitmapi01 AS b
          ON b~SchedulingAgreement EQ a~SchedulingAgreement
         FOR ALL ENTRIES IN @it_item"#EC CI_NO_TRANSFORM
       WHERE b~SchedulingAgreement EQ @it_item-b-PurchaseOrder
         AND b~SchedulingAgreementItem EQ @it_item-b-PurchaseOrderItem
        INTO TABLE @DATA(it_s_ekpo).

      IF it_s_ekpo IS NOT INITIAL.
          SELECT SchedulingAgreement,
                 SchedulingAgreementItem,
                 ScheduleLine
          FROM i_schedglineapi01
          FOR ALL ENTRIES IN @it_s_ekpo"#EC CI_NO_TRANSFORM
          WHERE SchedulingAgreement EQ @it_s_ekpo-SchedulingAgreement
            AND SchedulingAgreementItem EQ @it_s_ekpo-SchedulingAgreementItem
          INTO TABLE @DATA(it_s_schl).

          SORT it_s_schl DESCENDING BY SchedulingAgreement SchedulingAgreementItem ScheduleLine.
          DELETE ADJACENT DUPLICATES FROM it_s_schl COMPARING SchedulingAgreement SchedulingAgreementItem.
      ENDIF.

      LOOP AT it_item INTO DATA(wa_item).
        clear : lv_lifnr, lv_xblnr, lv_zxdat.
          READ TABLE it_p_ekpo INTO DATA(wa_p_ekpo) WITH KEY PurchaseOrder = wa_item-b-PurchaseOrder
                                                             PurchaseOrderItem = wa_item-b-PurchaseOrderItem.
          READ TABLE it_p_schl INTO DATA(wa_p_schl) WITH KEY PurchaseOrder = wa_p_ekpo-PurchaseOrder
                                                             PurchaseOrderItem = wa_p_ekpo-PurchaseOrderItem.
          READ TABLE it_s_ekpo INTO DATA(wa_s_ekpo) WITH KEY SchedulingAgreement = wa_item-b-PurchaseOrder
                                                             SchedulingAgreementItem = wa_item-b-PurchaseOrderItem.
          READ TABLE it_s_schl INTO DATA(wa_s_schl) WITH KEY SchedulingAgreement = wa_s_ekpo-SchedulingAgreement
                                                             SchedulingAgreementItem = wa_s_ekpo-SchedulingAgreementItem.
          READ TABLE it_prod   into data(wa_prod)   WITH KEY Product = wa_item-b-Material.

        lv_lifnr = wa_item-b-Supplier .
        lv_xblnr = wa_item-a-ReferenceDocument.
        lv_zxdat = wa_item-a-PostingDate.

        select *
          from zdt_gate_entry
         where gate_no = @wa_item-b-yy1_gate_entry_no_mmi
          into table @DATA(lt_gdat).


        if lt_gdat is initial.
*            select *
*              from zdt_gate_entry
*             where vend_no = @lv_lifnr
*               and vend_inv_no = @lv_xblnr
*               and vend_inv_dt = @lv_zxdat
*              into table @lt_gdat.

*            select *
*              from zdt_gate_entry
*             where matdoc_no = @wa_item-b-MaterialDocument
*               and matdoc_yr = @wa_item-b-MaterialDocumentYear
*              into table @lt_gdat.

            if ip_gate is not initial.
                select *
                  from zdt_gate_entry
                 where gate_no = @ip_gate
                  into table @lt_gdat.
            endif.
        endif.

          wa_jdat-mblnr = wa_item-b-MaterialDocument.
          wa_jdat-mjahr = wa_item-b-MaterialDocumentYear.
          wa_jdat-zeile = wa_item-b-MaterialDocumentItem.
          wa_jdat-bwart = wa_item-b-GoodsMovementType.
          wa_jdat-matnr = wa_item-b-Material.
          wa_jdat-sgtxt = wa_prod-ProductDescription. "wa_item-MaterialDocumentItemText.
          wa_jdat-werks = wa_item-b-Plant.
          wa_jdat-lgort = wa_item-b-StorageLocation.
          wa_jdat-charg = wa_item-b-Batch.
          wa_jdat-insmk = wa_item-b-InventoryStockType.
          wa_jdat-sobkz = wa_item-b-InventorySpecialStockType.
          wa_jdat-lifnr = wa_item-b-Supplier.
          wa_jdat-kunnr = wa_item-b-Customer.
          wa_jdat-waers = wa_item-b-CompanyCodeCurrency.
          wa_jdat-bnbtr = wa_item-b-TotalGoodsMvtAmtInCCCrcy.
          IF wa_jdat-bwart EQ '102' OR
             wa_jdat-bwart EQ '122' OR
             wa_jdat-bwart EQ '161'.
            wa_item-b-QuantityInEntryUnit = wa_item-b-QuantityInEntryUnit * -1.
*             wa_jdat-menge = |{ wa_item-QuantityInBaseUnit SIGN = LEFT }|.
            wa_jdat-menge = |{ wa_item-b-QuantityInEntryUnit SIGN = LEFT }|.
          ELSE.
            wa_jdat-menge = wa_item-b-QuantityInEntryUnit.
          ENDIF.
          wa_jdat-meins = zcl_data_sync=>get_unit( ip_unit = wa_item-b-MaterialBaseUnit ).
          IF wa_jdat-bwart EQ '102' OR
             wa_jdat-bwart EQ '122' OR
             wa_jdat-bwart EQ '161'.
            wa_item-b-yy1_del_note_qty_mmi = wa_item-b-yy1_del_note_qty_mmi * -1.
            wa_jdat-lsmng = |{ wa_item-b-yy1_del_note_qty_mmi SIGN = LEFT }|.
          ELSE.
            wa_jdat-lsmng = wa_item-b-yy1_del_note_qty_mmi.
          ENDIF.
          wa_jdat-lsmeh = zcl_data_sync=>get_unit( ip_unit = wa_item-b-yy1_del_note_qty_mmiu ).
          IF wa_jdat-lsmeh IS INITIAL.
            wa_jdat-lsmeh = wa_item-b-EntryUnit.
          ENDIF.
          wa_jdat-ebeln = wa_item-b-PurchaseOrder.
          wa_jdat-ebelp = wa_item-b-PurchaseOrderItem.
          IF wa_p_schl-PurchaseOrderScheduleLine IS NOT INITIAL.
            wa_jdat-etenr = wa_p_schl-PurchaseOrderScheduleLine.
          ELSEIF wa_s_schl-ScheduleLine IS NOT INITIAL.
            wa_jdat-etenr = wa_s_schl-ScheduleLine.
          ENDIF.
          wa_jdat-lfbja = wa_item-b-ReferenceDocumentFiscalYear.
          wa_jdat-lfbnr = wa_item-b-InvtryMgmtReferenceDocument.

          wa_jdat-sjahr = wa_item-b-ReversedMaterialDocumentYear.
          wa_jdat-smbln = wa_item-b-ReversedMaterialDocument.
          wa_jdat-bukrs = wa_item-b-CompanyCode.
          wa_jdat-belnr = wa_item-b-DeliveryDocument.
          wa_jdat-buzei = wa_item-b-DeliveryDocumentItem.
          wa_jdat-buzum = ''.
          wa_jdat-rspos = ''.
          wa_jdat-vgart = wa_item-a-InventoryTransactionType.
          wa_jdat-blart = wa_item-a-AccountingDocumentType.
*            wa_jdat-cpudt =
*            wa_jdat-cputm =
          wa_jdat-xblnr = wa_item-a-ReferenceDocument.
          wa_jdat-bktxt = wa_item-a-MaterialDocumentHeaderText.
*          READ TABLE lt_gdat INTO DATA(ls_gdat) WITH KEY matdoc_no   = wa_item-b-MaterialDocument
*                                                         matdoc_item = wa_item-b-MaterialDocumentItem
*                                                         matdoc_yr   = wa_item-b-MaterialDocumentYear.
          read table lt_gdat into data(ls_gdat) with key gate_no = wa_item-b-yy1_gate_entry_no_mmi.
          if ls_gdat is initial.
            READ TABLE lt_gdat INTO ls_gdat WITH KEY gate_no = ip_gate.
          endif.

          IF ls_gdat IS NOT INITIAL.
            wa_jdat-xabln = ls_gdat-gate_no.
            wa_jdat-mdnno = ls_gdat-mdn_no.
            IF ls_gdat-stat_ind = space.
              wa_jdat-gstat = 'ACT'.
            ELSEIF ls_gdat-stat_ind = 'X'.
              wa_jdat-gstat = 'CNL'.
            ENDIF.
          ELSEIF ls_gdat IS INITIAL.
            IF wa_item-b-GoodsMovementType EQ '102'.
              READ TABLE lt_gdat INTO ls_gdat WITH KEY  matdoc_no   = wa_item-b-ReversedMaterialDocument
                                                        matdoc_item = wa_item-b-ReversedMaterialDocumentItem
                                                        matdoc_yr   = wa_item-b-ReversedMaterialDocumentYear.

              wa_jdat-xabln = ls_gdat-gate_no.
              IF ls_gdat-stat_ind = space.
                wa_jdat-gstat = 'ACT'.
              ELSEIF ls_gdat-stat_ind = 'X'.
                wa_jdat-gstat = 'CNL'.
              ENDIF.
            ELSEIF wa_item-b-GoodsMovementType EQ '122'.
              READ TABLE lt_gdat INTO ls_gdat WITH KEY  matdoc_no = wa_item-b-InvtryMgmtReferenceDocument
                                                        matdoc_item = wa_item-b-InvtryMgmtRefDocumentItem
                                                        matdoc_yr = wa_item-b-ReferenceDocumentFiscalYear.

              wa_jdat-xabln = ls_gdat-gate_no.
              IF ls_gdat-stat_ind = space.
                wa_jdat-gstat = 'ACT'.
              ELSEIF ls_gdat-stat_ind = 'X'.
                wa_jdat-gstat = 'CNL'.
              ENDIF.

            ELSEIF wa_item-b-GoodsMovementType EQ '123'.
              READ TABLE lt_gdat INTO ls_gdat WITH KEY  gate_no = wa_item-b-yy1_gate_entry_no_mmi.

              wa_jdat-xabln = ls_gdat-gate_no.
              IF ls_gdat-stat_ind = space.
                wa_jdat-gstat = 'ACT'.
              ELSEIF ls_gdat-stat_ind = 'X'.
                wa_jdat-gstat = 'CNL'.
              ENDIF.
            ENDIF.
          ENDIF.
          wa_jdat-shkzg = wa_item-b-DebitCreditCode.
          CONCATENATE wa_item-a-DocumentDate+0(4) '-'
                              wa_item-a-DocumentDate+4(2) '-'
                              wa_item-a-DocumentDate+6(2)
                              INTO wa_jdat-cpudt.
          CONCATENATE wa_item-a-PostingDate+0(4) '-'
                             wa_item-a-PostingDate+4(2) '-'
                             wa_item-a-PostingDate+6(2)
                             INTO wa_jdat-budat.

         if wa_jdat-bwart eq '102' and ( wa_jdat-gstat eq 'ACT' or wa_jdat-gstat eq space ).
            wa_cngr-mblnr = wa_jdat-mblnr.
            wa_cngr-mjahr = wa_jdat-mjahr.
            wa_cngr-bwart = wa_jdat-bwart.
            wa_cngr-zrgno = ls_gdat-gate_no.

            append : wa_cngr to it_cngr.
             clear : wa_cngr.
         else.
            APPEND : wa_jdat TO it_jdat.
         endif.

        CLEAR : wa_jdat, lv_lifnr, lv_xblnr, lv_zxdat, wa_item, wa_p_ekpo, wa_s_ekpo, wa_p_schl, wa_s_schl, ls_gdat.
        FREE  : lt_gdat.
      ENDLOOP.

      IF it_jdat IS NOT INITIAL.
        sort it_jdat by mblnr ASCENDING.
        wa_data-token = zif_cons_var=>portal_tkn.
        wa_data-data = it_jdat.
      elseif it_jdat is INITIAL.
        it_eror = VALUE #( ( CONV string( 'No data available' ) ) ) ##NO_TEXT .
      ENDIF.

      IF wa_data IS NOT INITIAL.
        wa_json = zcl_data_sync=>data_json( ip_data = wa_data ).
        IF wa_json IS NOT INITIAL.
          TRY.
            DATA(lv_cotx_url) = cl_abap_context_info=>get_system_url( ).

            if lv_cotx_url CS '434367' OR lv_cotx_url CS '437161'.
                lv_url = zif_cons_var=>portal_dev.
            else.
                lv_url = zif_cons_var=>portal_prd.
            endif.

            lv_resp = zcl_api=>call_apip(
                          ip_data     = wa_json
                          ip_url      = lv_url "zif_cons_var=>portal_dev
                          ip_url_path = zif_cons_var=>matdoc_sync
                      ).
            ep_resp = lv_resp.

            CATCH cx_web_http_client_error into exc.
               DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( exc )->if_message~get_longtext( ).
               it_eror = VALUE #( ( CONV string( exception_message ) ) ).
               ##NO_HANDLER
            CATCH cx_abap_context_info_error into data(lx_context).
                exception_message = cl_message_helper=>get_latest_t100_exception( lx_context )->if_message~get_longtext( ).
                it_eror = VALUE #( ( CONV string( exception_message ) ) ).
                ##NO_HANDLER
                "handle exception
          ENDTRY.
        ENDIF.
      ENDIF.

      IF it_eror is not INITIAL.
        ep_eror = it_eror.
      endif.

      if it_cngr is not initial.
        ep_cngr = CORRESPONDING #( it_cngr ).
      endif.
    ENDIF.

    free : it_eror, it_jdat, it_p_schl, it_s_schl, it_s_ekpo, it_p_ekpo, it_prod, it_item, it_cngr .
    clear : lv_resp, lv_url, lv_cotx_url, wa_json, wa_data, wa_jdat.
  ENDMETHOD.


  METHOD MAT_SYNC.
    data: lv_url type string.

    if ip_table is initial.
    select *
      from zi_mat_sync
     where Product eq @ip_matnr
       and Plant eq @ip_werks
      into table @data(lt_enty).
    elseif ip_table is not initial.
    select *
      from zi_mat_sync
       for all entries in @ip_table
     where Product eq @ip_table-material
       and Plant eq @ip_table-plant
      into table @lt_enty.
    endif.

    if lt_enty is not initial.
        loop at lt_enty into data(ls_enty).
            ls_json_data-matnr = |{ ls_enty-Product ALPHA = OUT }|.
            CONDENSE ls_json_data-matnr NO-GAPS.
            ls_json_data-lifnr = space.
            ls_json_data-maktx = ls_enty-Description.
            ls_json_data-meins = |{ ls_enty-BaseUnit }|.
            ls_json_data-menge = |{ ls_enty-TotalStock }|.
            ls_json_data-maxstock = |{ ls_enty-MaximumStockQuantity }|.
            ls_json_data-werks = |{ ls_enty-Plant }|.

            append : ls_json_data to lt_json_data.
             clear : ls_json_data.
        endloop.

        if lt_json_data is not initial.
            ls_json_body-token = zif_cons_var=>portal_tkn.
            ls_json_body-data = CORRESPONDING #( lt_json_data ).

            if ls_json_body is not initial.
                wa_json = zcl_data_sync=>data_json_mblb( ip_data = ls_json_body ).
                CONDENSE wa_json NO-GAPS.
                if wa_json is not initial.
                      TRY.
                          DATA(lv_cotx_url) = cl_abap_context_info=>get_system_url( ).

                          IF lv_cotx_url CS '434367' OR lv_cotx_url CS '437161' .
                            lv_url = zif_cons_var=>portal_dev.
                          ELSE.
                            lv_url = zif_cons_var=>portal_prd.
                          ENDIF.

                          lv_resp = zcl_api=>call_apip(
                                      ip_data     = wa_json
                                      ip_url      = lv_url
                                      ip_url_path = zif_cons_var=>substk_sync
                                    ).

                          rt_resp = lv_resp.
                        CATCH cx_abap_context_info_error INTO data(lx_context_error).
                            data(exception_message) = cl_message_helper=>get_latest_t100_exception( lx_context_error )->if_message~get_longtext( ).
                          "handle exception
                        CATCH cx_web_http_client_error into data(lx_client_error).
                            exception_message = cl_message_helper=>get_latest_t100_exception( lx_client_error )->if_message~get_longtext( ).
                          "handle exception
                      ENDTRY.
                endif.
            endif.
        endif.
    endif.

    free : lt_enty, wa_json, lv_resp, lv_url, lv_cotx_url, ls_json_body, lt_json_data.

  ENDMETHOD.
ENDCLASS.
