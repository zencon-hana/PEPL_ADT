CLASS zcl_pord_conf DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    TYPES : tt_head type standard table of zdt_pord_cf_head with default key,
            tt_item type standard table of zdt_pord_cf_item with default key,
            ty_deep_head TYPE zsc_pord_conf_utl=>tys_prodn_ord_conf_2_type,
            ty_deep_item type zsc_pord_conf_utl=>tys_prodn_ord_conf_matl_doc__2,
            tt_deep_item type standard table of zsc_pord_conf_utl=>tys_prodn_ord_conf_matl_doc__2 with default key.

    TYPES : tt_read_keys type table for read import zi_pord_conf,
            tt_read_rslt type table for read result zi_pord_conf,
            tt_gdat_keys type table for action import zi_pord_conf~getprddata,
            tt_cret_keys type table for action import zi_pord_conf~crtprdordconf,
            tt_cret_rslt type table for action result zi_pord_conf~crtprdordconf.

    TYPES : tt_map_early type response for mapped early zi_pord_conf,
            tt_fail_early type response for failed early zi_pord_conf,
            tt_rept_early type response for reported early zi_pord_conf.

    types : tt_mvt_result type standard table of d_prodnordconfgetgdsmvtprpslr with default key,
            ty_mvt_result type d_prodnordconfgetgdsmvtprpslr,
            lt_itm TYPE STANDARD table of zdt_pord_cf_item .

    types : begin of ty_message,
                msgid type sy-msgid,
                msgno type sy-msgno,
                msgty type sy-msgty,
                msgv1 type sy-msgv1,
                msgv2 type sy-msgv2,
                msgv3 type sy-msgv3,
                msgv4 type sy-msgv4,
                mesag type string,
            end of ty_message,
            tt_message type standard table of ty_message with default key.

    TYPES : begin of ty_results,
                OrderType                              type string,
                OrderID                                type string,
                OrderItem                              type string,
                Material                               type string,
                Plant                                  type string,
                Batch                                  type string,
                Reservation                            type string,
                ReservationItem                        type string,
                StorageLocation                        type string,
                GoodsMovementType                      type string,
*                GoodsMovementReasonCode                type string,
                GoodsMovementRefDocType                type string,
                ReservationIsFinallyIssued             type xsdboolean, "abap_boolean,
                IsCompletelyDelivered                  type xsdboolean,"abap_boolean,
                MaterialDocumentItemText               type string,
                EntryUnit                              type string,
                QuantityInEntryUnit                    type string,
            end of ty_results,
            tt_results type standard table of ty_results with default key.

     TYPES : begin of ty_item,
                results type tt_results,
             end of ty_item.

     TYPES : begin of ty_head,
               OrderID                                  type string,
               Sequence                                 type string,
               OrderOperation                           type string,
               OrderType                                type string,
*               ConfirmationText                         type string,
               Material                                 type string,
*               OrderPlannedTotalQty                     type string,
               ProductionUnit                           type string,
               FinalConfirmationType                    type string,
               IsFinalConfirmation                      type xsdboolean, "abap_boolean,
               APIConfHasNoGoodsMovements               type xsdboolean, "abap_boolean,
               ConfirmationExternalEntryDate            type string,
               ConfirmationExternalEntryTime            type string,
               EnteredByExternalUser                    type string,
               Plant                                    type string,
               PostingDate                              type string,
               ConfirmationUnit                         type string,
               ConfirmationYieldQuantity                type string,
               ConfirmationScrapQuantity                type string,
               ConfirmationReworkQuantity               type string,
               YY1_ATTENDED_BYATNBY_CFM                 type string,
               YY1_ATTENDED_BYATNPR_CFM                 type string,
               YY1_DOWNTIME1_CFM                        type string,
               YY1_DOWNTIME2_CFM                        type string,
               YY1_DOWNTIME3_CFM                        type string,
               YY1_DOWNTIME4_CFM                        type string,
               YY1_DOWNTIME5_CFM                        type string,
               YY1_DOWNTIME_CD2DNCD2_CFM                type string,
               YY1_DOWNTIME_CD2PLNT2_CFM                type string,
               YY1_downtime_cd3dncd3_CFM                type string,
               YY1_downtime_cd3plnt3_CFM                type string,
               YY1_Downtime_Cd4dncd4_CFM                type string,
               YY1_Downtime_Cd4plnt4_CFM                type string,
               YY1_Downtime_Cd5dncd5_CFM                type string,
               YY1_Downtime_Cd5plnt5_CFM                type string,
               YY1_downtime_codedncd1_CFM               type string,
               YY1_downtime_codewerks_CFM               type string,
               YY1_reworkcode1plant_CFM                 type string,
               YY1_reworkcode1reson_CFM                 type string,
               YY1_REWORKCODE2PLANT_CFM                 type string,
               YY1_REWORKCODE2RESON_CFM                 type string,
               YY1_REWORKCODE3PLANT_CFM                 type string,
               YY1_REWORKCODE3RESON_CFM                 type string,
               YY1_REWORKCODE4PLANT_CFM                 type string,
               YY1_REWORKCODE4RESON_CFM                 type string,
               YY1_REWORKCODE5PLANT_CFM                 type string,
               YY1_REWORKCODE5RESON_CFM                 type string,
               YY1_REWORKCODE6PLANT_CFM                 type string,
               YY1_REWORKCODE6RESON_CFM                 type string,
               YY1_REWORKCODE7PLANT_CFM                 type string,
               YY1_REWORKCODE7RESON_CFM                 type string,
               YY1_rework_quanity1_CFM                  type string,
               YY1_rework_quanity1_CFMU                 type string,
               YY1_rework_quantity2_CFM                 type string,
               YY1_rework_quantity2_CFMU                type string,
               YY1_rework_quantity3_CFM                 type string,
               YY1_rework_quantity3_CFMU                type string,
               YY1_rework_quantity4_CFM                 type string,
               YY1_rework_quantity4_CFMU                type string,
               YY1_rework_quantity5_CFM                 type string,
               YY1_rework_quantity5_CFMU                type string,
               YY1_REWORK_QUANTITY6_CFM                 type string,
               YY1_REWORK_QUANTITY6_CFMU                type string,
               YY1_REWORK_QUANTITY7_CFM                 type string,
               YY1_REWORK_QUANTITY7_CFMU                type string,
               YY1_SCRAPCODE1PLANT_CFM                  type string,
               YY1_SCRAPCODE1SCRAP_CFM                  type string,
               YY1_SCRAPCODE2PLANT_CFM                  type string,
               YY1_SCRAPCODE2SCRAP_CFM                  type string,
               YY1_SCRAPCODE3PLANT_CFM                  type string,
               YY1_SCRAPCODE3SCRAP_CFM                  type string,
               YY1_SCRAPCODE4PLANT_CFM                  type string,
               YY1_SCRAPCODE4SCRAP_CFM                  type string,
               YY1_SCRAPCODE5PLANT_CFM                  type string,
               YY1_SCRAPCODE5SCRAP_CFM                  type string,
               YY1_SCRAPCODE6PLANT_CFM                  type string,
               YY1_SCRAPCODE6SCRAP_CFM                  type string,
               YY1_SCRAPCODE7PLANT_CFM                  type string,
               YY1_SCRAPCODE7SCRAP_CFM                  type string,
               YY1_SCRAP_QTY1_CFM                       type string,
               YY1_SCRAP_QTY1_CFMU                      type string,
               YY1_SCRAP_QTY2_CFM                       type string,
               YY1_SCRAP_QTY2_CFMU                      type string,
               YY1_SCRAP_QTY3_CFM                       type string,
               YY1_SCRAP_QTY3_CFMU                      type string,
               YY1_SCRAP_QTY4_CFM                       type string,
               YY1_SCRAP_QTY4_CFMU                      type string,
               YY1_SCAP_QTY5_CFM                        type string,
               YY1_SCAP_QTY5_CFMU                       type string,
               YY1_SCRAP_QUANTITY6_CFM                  type string,
               YY1_SCRAP_QUANTITY6_CFMU                 type string,
               YY1_SCRAP_QUANTITY7_CFM                  type string,
               YY1_SCRAP_QUANTITY7_CFMU                 type string,
               YY1_SHIFT_CODEENDTM_CFM                  type string,
               YY1_SHIFT_CODESHFCD_CFM                  type string,
               YY1_SHIFT_CODESHFTM_CFM                  type string,
               YY1_SHIFT_CODESTRTM_CFM                  type string,
             end of ty_head.

    TYPES : BEGIN OF ty_deep_conf_api.
                INCLUDE TYPE ty_head.
    TYPES : to_ProdnOrdConfMatlDocItm type ty_item,
            END OF ty_deep_conf_api.

    TYPES : BEGIN OF ty_metadata,
                id type string,
                uri type string,
                type type string,
            END OF ty_metadata.

    types : BEGIN OF ty_resp.
    TYPES : confirmationgroup type string,
            confirmationcount type string,
            __metadata TYPE ty_metadata.
                INCLUDE TYPE ty_head.
    TYPES : to_ProdnOrdConfMatlDocItm type ty_item,
            END OF ty_resp.

    types : begin of ty_conf_resp,
                d type ty_resp,
            end of ty_conf_resp.

    TYPES : BEGIN OF ty_deep_conf.
              INCLUDE TYPE zsc_pord_conf_utl=>tys_prodn_ord_conf_2_type AS header.
    TYPES :   to_prodn_ord_conf_matl_doc TYPE STANDARD TABLE OF zsc_pord_conf_utl=>tys_prodn_ord_conf_matl_doc__2 WITH NON-UNIQUE DEFAULT KEY ,
            END OF ty_deep_conf.

    TYPES : tt_tabl_read_item type standard table of zc_pord_conf_item with default key.

    types : begin of ty_check_mat,
                stats type c length 1,
                compo type matnr,
            end of ty_check_mat,
            tt_check_mat type standard table of ty_check_mat with default key.

    types : ty_item_btch type zdt_pord_cf_btch,
            tt_item_btch type standard table of zdt_pord_cf_btch with default key.

    DATA : lt_head type tt_head,
           ls_head type zdt_pord_cf_head,
           lt_item type tt_item,
           ls_item type zdt_pord_cf_item,
           lt_item_btch type tt_item_btch,
           ls_item_btch type ty_item_btch,
           ls_deep_conf type ty_deep_conf,
           ls_deep_head type ty_deep_head,
           ls_deep_item type ty_deep_item,
           lt_deep_item type tt_deep_item,
           ls_deep_conf_api type ty_deep_conf_api,
           ls_resp type ty_conf_resp.

    METHODS :
                read    importing   keys        type tt_read_keys
                        changing    result      type tt_read_rslt
                                    failed      type tt_fail_early
                                    reported    type tt_rept_early,

                getprddata  importing   keys        type tt_gdat_keys
                            exporting   ep_head     type tt_head
                                        ep_item     type tt_item
                                        ep_btch     type tt_item_btch
                            changing    mapped      type tt_map_early
                                        failed      type tt_fail_early
                                        reported    type tt_rept_early,

                crtprdordconf   importing   keys        type tt_cret_keys
                                exporting   ep_head     type tt_head
                                            ep_err_tab  type tt_message
                                            ep_error    type string_table
                                changing    result      type tt_cret_rslt
                                            mapped      type tt_map_early
                                            failed      type tt_fail_early
                                            reported    type tt_rept_early.

    CLASS-METHODS : time_out importing  ip_gdate type d
                                        ip_gtime type t
                             returning value(rt_flag) type string,
                    updt_prop importing ip_head type zdt_pord_cf_head
                              exporting ep_item type tt_item
                                        ep_btch type tt_item_btch,
                    updt_quan importing ip_item type tt_item
                              returning value(rt_item) type tt_item,
                    chck_comp importing ip_aufnr type aufnr
                              returning value(rt_comp) type tt_check_mat,
                    get_batch importing ip_data TYPE tt_mvt_result
                              RETURNING value(rt_batch) TYPE tt_mvt_result.
    INTERFACES : if_oo_adt_classrun,
                 if_sadl_exit_calc_element_read.
  PROTECTED SECTION.
  PRIVATE SECTION.
    CLASS-METHODS : get_date_time importing ip_date type d optional
                                            ip_time type t optional
                                  exporting ep_pdate type string
                                            ep_edate type string
                                            ep_time type string
                                            ep_user type string,
                        conv_date importing ip_date type d
                                  exporting ep_pdate type string
                                            ep_ptime type string,
                        conv_time importing ip_time type t
                                  returning value(rt_time) type string,
                        data_json IMPORTING ip_data        TYPE ty_deep_conf_api
                                  RETURNING VALUE(rt_json) TYPE string,
                        json_data IMPORTING ip_json TYPE string
                                  CHANGING  ep_data TYPE ty_conf_resp.
ENDCLASS.



CLASS ZCL_PORD_CONF IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  ENDMETHOD.


  METHOD getprddata.
    types : tt_mvt_result type standard table of d_prodnordconfgetgdsmvtprpslr with default key,
            ty_mvt_result type d_prodnordconfgetgdsmvtprpslr.

    data : lv_aufnr type aufnr,
           lv_count type i,
           lt_mvt_result type tt_mvt_result,
           ls_mvt_result type ty_mvt_result,
           ls_mvt_tmp_result type ty_mvt_result,
           lt_mvt_tmp_result type tt_mvt_result,
           lv_confgrp type n length 10.

    DATA(getprd_uuid) = cl_uuid_factory=>create_system_uuid( ).

    TRY.
        data(lv_sylang) = cl_abap_context_info=>get_user_language_abap_format( ).
        data(lv_user) = cl_abap_context_info=>get_user_technical_name( ).
    CATCH CX_ABAP_CONTEXT_INFO_ERROR into data(lx_lang).
        data(exception_message) = cl_message_helper=>get_latest_t100_exception( lx_lang )->if_message~get_longtext( ).
    ENDTRY.

    if keys is not initial.
        lv_aufnr = keys[ 1 ]-%param-prodorder.

        MODIFY ENTITIES OF ZI_PORD_CONF ##EML_FAILED_MISSING_OK
        ENTITY zi_pord_conf
        EXECUTE getf4data
        FROM VALUE #( ( Orderid = lv_aufnr ) ).

        if lv_aufnr is not initial.
            select *
              from I_ProductionOrderItem as a
             inner join I_ProductionOrder as b
                on b~ProductionOrder eq a~ProductionOrder
             where b~ProductionOrder eq @lv_aufnr
              into table @data(lt_pord_dat).

            if lt_pord_dat is not initial.
                select *
                  from I_Product as a
                 inner join I_ProductDescription as b
                    on b~Product eq a~Product
                   and b~Language eq @lv_sylang
                   for all entries in @lt_pord_dat
                 where a~Product eq @lt_pord_dat-a-Product
                  into table @data(lt_mat).
            endif.

            READ ENTITIES OF i_productionordertp
            ENTITY ProductionOrder
            BY \_Component
            ALL FIELDS WITH VALUE #( ( %key-ProductionOrder = lv_aufnr ) )
            RESULT DATA(lt_comp_result)
            FAILED DATA(lt_comp_failed)
            REPORTED DATA(lt_comp_reported).

            READ ENTITIES OF i_productionordertp
            ENTITY ProductionOrder
            BY \_Operation
            ALL FIELDS WITH VALUE #( ( ProductionOrder = lv_aufnr ) )
            RESULT   DATA(lt_opr_result)
            FAILED   DATA(lt_opr_failed)
            REPORTED DATA(lt_opr_reported).

            sort lt_opr_result DESCENDING by ProductionOrderOperation.
            read table lt_opr_result into data(ls_opr_result) index 1.
            delete lt_opr_result where ProductionOrderOperation ne ls_opr_result-ProductionOrderOperation.

            READ ENTITIES OF i_ProductionOrdConfirmationTP
            ENTITY ProductionOrderConfirmation
            EXECUTE GetConfProposal
            FROM VALUE #( ( %param-OrderID = lt_opr_result[ 1 ]-ProductionOrder %param-OrderOperation = lt_opr_result[ 1 ]-ProductionOrderOperation %param-Sequence = lt_opr_result[ 1 ]-ProductionOrderSequence ) )
            RESULT DATA(res_confprop)
            FAILED DATA(fail_confprop)
            REPORTED DATA(rpt_confprop).

            if res_confprop is not initial.
                loop at res_confprop into data(ls_confprop).
                    read table lt_pord_dat into data(ls_pord_dat) with key b-ProductionOrder = ls_confprop-%param-OrderID.
                    read table lt_mat into data(ls_mat) with key a-Product = ls_pord_dat-a-Product.
                    read table lt_opr_result into ls_opr_result with key ProductionOrder = ls_confprop-%param-OrderID.

                    ls_head = CORRESPONDING #( ls_confprop-%param ).
                    ls_head-material = ls_mat-a-Product.
                    ls_head-description = ls_mat-b-ProductDescription.
                    ls_head-ordertype = ls_confprop-%param-OrderType.
                    ls_head-ernam = cl_abap_context_info=>get_user_technical_name( ).
                    ls_head-ezeit = cl_abap_context_info=>get_system_time( ).
                    ls_head-postingdate = cl_abap_context_info=>get_system_date( ).

                    TRY.
                      ls_head-sap_uuid    = getprd_uuid->create_uuid_x16( ).
                      CATCH cx_uuid_error into data(lx_uuid) .
                        exception_message = cl_message_helper=>get_latest_t100_exception( lx_uuid )->if_message~get_longtext( ).
                        ##NO_HANDLER
                    ENDTRY.

                    ls_head-apiconfhasnogoodsmovements = abap_false.
                    ls_head-confirmationquantity = ls_confprop-%param-ConfirmationYieldQuantity.
                    if ls_head-orderplannedtotalqty eq 0.
                        ls_head-orderplannedtotalqty = ls_confprop-%param-ConfirmationYieldQuantity.
                    endif.
                    ls_head-ordertype = ls_pord_dat-a-ProductionOrderType.
                    if ls_head-sequence is initial.
                        ls_head-sequence = '000000'.
                    endif.

                    if ls_head-productionunit is initial.
                        ls_head-productionunit = ls_head-confirmationunit.
                    endif.

                    if ls_head-confirmationgroup is not initial.
                        lv_confgrp = ls_head-confirmationgroup.
                        ls_head-confirmationgroup = space.
                    endif.

                    case ls_head-ordertype.
                        WHEN 'DISM'.
                            READ ENTITIES OF i_ProductionOrdConfirmationTP  ##EML_IN_LOOP_OK
                            ENTITY ProductionOrderConfirmation
                            EXECUTE GetGdsMvtProposal
                            FROM VALUE #( ( ConfirmationGroup = ls_confprop-ConfirmationGroup
                                            %param-ConfirmationReworkQuantity = ls_confprop-%param-ConfirmationYieldQuantity    ) )
                            RESULT DATA(lt_movement_result)
                            FAILED DATA(lt_movement_failed)
                            REPORTED DATA(lt_movement_reported).

                            if lt_movement_result is not initial.
                                delete lt_movement_result where %param-GoodsMovementType eq '101'.
                            endif.
                        WHEN 'REWK'.
                            READ ENTITIES OF i_ProductionOrdConfirmationTP  ##EML_IN_LOOP_OK
                            ENTITY ProductionOrderConfirmation
                            EXECUTE GetGdsMvtProposal
                            FROM VALUE #( ( ConfirmationGroup = ls_confprop-ConfirmationGroup
                                            %param-ConfirmationYieldQuantity = ls_confprop-%param-ConfirmationYieldQuantity  ) )
                            RESULT lt_movement_result
                            FAILED lt_movement_failed
                            REPORTED lt_movement_reported.
                        WHEN others.
                            if ls_confprop-%param-ConfirmationReworkQuantity gt 0.
                                READ ENTITIES OF i_ProductionOrdConfirmationTP  ##EML_IN_LOOP_OK
                                ENTITY ProductionOrderConfirmation
                                EXECUTE GetGdsMvtProposal
                                FROM VALUE #( ( ConfirmationGroup = ls_confprop-ConfirmationGroup
                                                %param-ConfirmationYieldQuantity = ls_confprop-%param-ConfirmationYieldQuantity
                                                %param-ConfirmationReworkQuantity = ls_confprop-%param-ConfirmationReworkQuantity    ) )
                                RESULT lt_movement_result
                                FAILED lt_movement_failed
                                REPORTED lt_movement_reported.
                            elseif ls_confprop-%param-ConfirmationReworkQuantity eq 0.
                                READ ENTITIES OF i_ProductionOrdConfirmationTP  ##EML_IN_LOOP_OK
                                ENTITY ProductionOrderConfirmation
                                EXECUTE GetGdsMvtProposal
                                FROM VALUE #( ( ConfirmationGroup = ls_confprop-ConfirmationGroup
                                                %param-ConfirmationYieldQuantity = ls_confprop-%param-ConfirmationYieldQuantity    ) )
                                RESULT lt_movement_result
                                FAILED lt_movement_failed
                                REPORTED lt_movement_reported.
                            endif.
                    endcase.

                    if lt_movement_result is not initial.
                        loop at lt_movement_result into data(ls_movement_result).
                            if ls_movement_result-%param-GoodsMovementType eq '101'.
                               ls_mvt_result = CORRESPONDING #( ls_movement_result-%param ).
                                append : ls_mvt_result to lt_mvt_result.
                            elseif ls_movement_result-%param-GoodsMovementType eq '261' or ls_movement_result-%param-GoodsMovementType eq '531'.
                                 ls_mvt_tmp_result = CORRESPONDING #( ls_movement_result-%param ).
                                append : ls_mvt_tmp_result to lt_mvt_tmp_result.
                            endif.

                             clear : ls_mvt_result, ls_movement_result,ls_mvt_tmp_result.
                        endloop.

                        if lt_mvt_tmp_result is not initial.
                            data(lt_btch) = zcl_pord_conf=>get_batch( ip_data = lt_mvt_tmp_result ).
                            append lines of lt_mvt_tmp_result to lt_mvt_result.
                        endif.

                        if lt_btch is not initial.
*                           append lines of lt_btch to lt_mvt_result.
                            select *
                              from I_Product as a
                             inner join I_ProductDescription as b
                                on b~Product eq a~Product
                               and b~Language eq @lv_sylang
                               for all entries in @lt_btch "@lt_movement_result
                             where a~Product eq @lt_btch-Material "@lt_movement_result-%param-Material
                              into table @data(lt_mat_item_btch).

*                            free : lt_mvt_tmp_result,lt_btch.
                        endif.

                        if lt_mvt_result is not initial.

                            select *
                              from I_Product as a"#EC CI_FAE_LINES_ENSURED
                             inner join I_ProductDescription as b
                                on b~Product eq a~Product
                               and b~Language eq @lv_sylang
                               for all entries in @lt_mvt_result "@lt_movement_result
                             where a~Product eq @lt_mvt_result-Material "@lt_movement_result-%param-Material
                              into table @data(lt_mat_item).

                            select Product,
                                   Plant,
                                   IsBatchManagementRequired
                              from I_ProductPlantBasic
                               FOR ALL ENTRIES IN @lt_mvt_result
                             where Product eq @lt_mvt_result-Material
                               and Plant   eq @lt_mvt_result-Plant
                               and IsMarkedForDeletion eq ''
                              into table @data(lt_marc).

                        endif.

                        lv_count = 0.

                        loop at lt_mvt_result into ls_mvt_result.
                            read table lt_comp_result into data(ls_comp_result) with key Material = ls_mvt_result-Material.
                            read table lt_mat_item into data(ls_mat_item) with key a-Product = ls_mvt_result-Material. "ls_mvt_result-%param-Material.
                            read table lt_marc into data(ls_marc) with key Product = ls_mvt_result-Material
                                                                           Plant = ls_mvt_result-Plant.

                            loop at lt_btch into data(ls_btch) where Material eq ls_mvt_result-Material
                                                                 and Plant    eq ls_mvt_result-Plant
                                                                 and StorageLocation eq ls_mvt_result-StorageLocation.
                                select
                                single *
                                  from I_StockQuantityCurrentValue_2( P_DISPLAYCURRENCY = 'INR' )"#EC CI_ALL_FIELDS_NEEDED
                                 where Product eq @ls_btch-Material
                                   and Plant eq @ls_btch-Plant
                                   and StorageLocation eq @ls_btch-StorageLocation
                                   and batch eq @ls_btch-Batch
                                   and Supplier eq ''
                                   and InventoryStockType eq '01'
                                   and ValuationAreaType eq '1'
                                  into @data(ls_mblb_item).

                                ls_item-availableqty = ls_item-availableqty + ls_mblb_item-MatlWrhsStkQtyInMatlBaseUnit.
                                ls_item-qtyunit = ls_mblb_item-MaterialBaseUnit.

                                clear : ls_btch, ls_mblb_item.
                            endloop.

*                            select
*                            single *
*                              from I_StockQuantityValueByType "#EC CI_ALL_FIELDS_NEEDED
*                             where Material eq @ls_mvt_result-Material
*                               and Plant eq @ls_mvt_result-Plant
*                               and StorageLocation eq @ls_mvt_result-StorageLocation
*                               and InventoryStockType eq '01'
*                               and ValuationAreaType eq '1'
*                              into @data(ls_mblb_item).

                            lv_count = lv_count + 1.
                            ls_item-sr_no = lv_count.
                            ls_item-userid = ls_head-ernam.
                            ls_item-batch  = COND #( WHEN ls_mvt_result-GoodsMovementType eq '261' and ls_marc-IsBatchManagementRequired eq 'X' THEN 'X'
                                                     ELSE '' ).
                            ls_item-confirmationgroup = ls_mvt_result-ConfirmationGroup.
                            ls_item-customer = ls_mvt_result-Customer.
                            ls_item-description = ls_mat_item-b-ProductDescription.
                            ls_item-entryunit = ls_mvt_result-EntryUnit.
                            ls_item-entryunitisocode = ls_mvt_result-EntryUnitISOCode.
                            ls_item-entryunitsapcode = ls_mvt_result-EntryUnitSAPCode.
                            ls_item-ewmstoragebin = ls_mvt_result-EWMStorageBin.
                            ls_item-ewmwarehouse = ls_mvt_result-EWMWarehouse.
                            ls_item-fgmaterial = ls_head-material.
                            ls_item-fg_uuid = ls_head-sap_uuid.
                            ls_item-goodsmovementreasoncode = ls_mvt_result-GoodsMovementReasonCode.
                            ls_item-goodsmovementrefdoctype = ls_mvt_result-GoodsMovementRefDocType.
                            ls_item-goodsmovementtype = ls_mvt_result-GoodsMovementType.
                            ls_item-inventoryspecialstocktype = ls_mvt_result-InventorySpecialStockType.
                            ls_item-inventoryusabilitycode = ls_mvt_result-InventoryUsabilityCode.
                            ls_item-inventoryvaluationtype = ls_mvt_result-InventoryValuationType.
                            ls_item-iscompletelydelivered = ls_mvt_result-IsCompletelyDelivered.
                            ls_item-manufacturedate = ls_mvt_result-ManufactureDate.
                            ls_item-manufacturingordercategory = ls_mvt_result-ManufacturingOrderCategory.
                            ls_item-material = ls_mvt_result-Material.
                            ls_item-orderid = ls_mvt_result-OrderID.
                            ls_item-orderitem = ls_mvt_result-OrderItem.
                            ls_item-ordertype = ls_head-ordertype.
                            ls_item-plant = ls_mvt_result-Plant.
                            ls_item-quantityinentryunit = COND #( WHEN  ls_head-ordertype eq 'DISM' and
                                                                        ls_item-material ne ls_head-material
                                                                  THEN ( ls_mvt_result-QuantityInEntryUnit * -1 )
                                                                  ELSE ls_mvt_result-QuantityInEntryUnit ).
                            ls_item-reservation = ls_mvt_result-Reservation.
                            ls_item-reservationisfinallyissued = ls_mvt_result-ReservationIsFinallyIssued.
                            ls_item-reservationitem = ls_mvt_result-ReservationItem.
                            ls_item-salesorder = ls_mvt_result-SalesOrder.
                            ls_item-salesorderitem = ls_mvt_result-SalesOrderItem.
                            TRY.
                              ls_item-sap_uuid    = getprd_uuid->create_uuid_x16( ).
                              CATCH cx_uuid_error into lx_uuid .
                                exception_message = cl_message_helper=>get_latest_t100_exception( lx_uuid )->if_message~get_longtext( ).
                                ##NO_HANDLER
                            ENDTRY.
                            ls_item-shelflifeexpirationdate = ls_mvt_result-ShelfLifeExpirationDate.
                            ls_item-storagebin = ls_mvt_result-StorageBin.
                            ls_item-storagelocation = ls_mvt_result-StorageLocation.
                            ls_item-storagetype = ls_mvt_result-StorageType.
                            ls_item-supplier = ls_mvt_result-Supplier.
                            ls_item-wbselementexternalid = ls_mvt_result-WBSElementExternalID.

                            append : ls_item to lt_item.
                             clear : ls_item, ls_mvt_result, ls_comp_result, ls_mblb_item.
                        endloop.

                        loop at lt_btch into ls_btch.
                            read table lt_comp_result into ls_comp_result with key Material = ls_btch-Material.
                            read table lt_mat_item_btch into data(ls_mat_item_btch) with key a-Product = ls_btch-Material. "ls_btch-%param-Material.

                            select
                            single *
                              from I_StockQuantityCurrentValue_2( P_DISPLAYCURRENCY = 'INR' )"#EC CI_ALL_FIELDS_NEEDED
                             where Product eq @ls_btch-Material
                               and Plant eq @ls_btch-Plant
                               and StorageLocation eq @ls_btch-StorageLocation
                               and batch eq @ls_btch-Batch
                               and Supplier eq ''
                               and InventoryStockType eq '01'
                               and ValuationAreaType eq '1'
                              into @data(ls_mblb).

                            lv_count = lv_count + 1.
                            ls_item_btch-sr_no = lv_count.
                            ls_item_btch-userid = ls_head-ernam.
                            ls_item_btch-batch  = ls_btch-batch.
                            ls_item_btch-availableqty = ls_mblb-MatlWrhsStkQtyInMatlBaseUnit.
                            ls_item_btch-qtyunit = ls_mblb-MaterialBaseUnit.
                            ls_item_btch-confirmationgroup = ls_btch-ConfirmationGroup.
                            ls_item_btch-customer = ls_btch-Customer.
                            ls_item_btch-description = ls_mat_item_btch-b-ProductDescription.
                            ls_item_btch-entryunit = ls_btch-EntryUnit.
                            ls_item_btch-entryunitisocode = ls_btch-EntryUnitISOCode.
                            ls_item_btch-entryunitsapcode = ls_btch-EntryUnitSAPCode.
                            ls_item_btch-ewmstoragebin = ls_btch-EWMStorageBin.
                            ls_item_btch-ewmwarehouse = ls_btch-EWMWarehouse.
                            ls_item_btch-fgmaterial = ls_head-material.
                            ls_item_btch-fg_uuid = ls_head-sap_uuid.
                            ls_item_btch-goodsmovementreasoncode = ls_btch-GoodsMovementReasonCode.
                            ls_item_btch-goodsmovementrefdoctype = ls_btch-GoodsMovementRefDocType.
                            ls_item_btch-goodsmovementtype = ls_btch-GoodsMovementType.
                            ls_item_btch-inventoryspecialstocktype = ls_btch-InventorySpecialStockType.
                            ls_item_btch-inventoryusabilitycode = ls_btch-InventoryUsabilityCode.
                            ls_item_btch-inventoryvaluationtype = ls_btch-InventoryValuationType.
                            ls_item_btch-iscompletelydelivered = ls_btch-IsCompletelyDelivered.
                            ls_item_btch-manufacturedate = ls_btch-ManufactureDate.
                            ls_item_btch-manufacturingordercategory = ls_btch-ManufacturingOrderCategory.
                            ls_item_btch-material = ls_btch-Material.
                            ls_item_btch-orderid = ls_btch-OrderID.
                            ls_item_btch-orderitem = ls_btch-OrderItem.
                            ls_item_btch-ordertype = ls_head-ordertype.
                            ls_item_btch-plant = ls_btch-Plant.
                            ls_item_btch-quantityinentryunit = COND #( WHEN  ls_head-ordertype eq 'DISM' and
                                                                        ls_item_btch-material ne ls_head-material
                                                                  THEN ( ls_btch-QuantityInEntryUnit * -1 )
                                                                  ELSE ls_btch-QuantityInEntryUnit ).
                            ls_item_btch-reservation = ls_btch-Reservation.
                            ls_item_btch-reservationisfinallyissued = ls_btch-ReservationIsFinallyIssued.
                            ls_item_btch-reservationitem = ls_btch-ReservationItem.
                            ls_item_btch-salesorder = ls_btch-SalesOrder.
                            ls_item_btch-salesorderitem = ls_btch-SalesOrderItem.
                            TRY.
                              ls_item_btch-sap_uuid    = getprd_uuid->create_uuid_x16( ).
                              CATCH cx_uuid_error into lx_uuid .
                                exception_message = cl_message_helper=>get_latest_t100_exception( lx_uuid )->if_message~get_longtext( ).
                                ##NO_HANDLER
                            ENDTRY.
                            ls_item_btch-shelflifeexpirationdate = ls_btch-ShelfLifeExpirationDate.
                            ls_item_btch-storagebin = ls_btch-StorageBin.
                            ls_item_btch-storagelocation = ls_btch-StorageLocation.
                            ls_item_btch-storagetype = ls_btch-StorageType.
                            ls_item_btch-supplier = ls_btch-Supplier.
                            ls_item_btch-wbselementexternalid = ls_btch-WBSElementExternalID.

                            append : ls_item_btch to lt_item_btch.
                             clear : ls_item_btch, ls_btch, ls_comp_result, ls_mblb, ls_mat_item_btch.
                        endloop.
                        free : lt_mat_item, lt_mat_item_btch, lt_mvt_result, lt_mvt_tmp_result, lt_btch, lt_movement_result.
                    endif.

                    append : ls_head to lt_head.
                     clear : ls_head, ls_confprop, ls_pord_dat, ls_mat.
                endloop.

                if lt_head is not initial.
                    ep_head = CORRESPONDING #( lt_head ).
                endif.

                if lt_item is not initial.
                    ep_item = CORRESPONDING #( lt_item ).
                endif.

                if lt_item_btch is not initial.
                    ep_btch = CORRESPONDING #( lt_item_btch ).
                endif.
            endif.
        endif.
    endif.

    free : lt_head, lt_item, lt_pord_dat, lt_mat, ls_mblb, lv_confgrp.
  ENDMETHOD.


  METHOD crtprdordconf.
    data : ls_head_data type zdt_pord_cf_head,
           lt_head_data type standard table of zdt_pord_cf_head,
           ls_item_data type zdt_pord_cf_item,
           lt_item_data type standard table of zdt_pord_cf_item,
           ls_btch_data type zdt_pord_cf_btch,
           lt_btch_data type standard table of zdt_pord_cf_btch,
           ls_item_api type ty_item,
           lt_item type tt_results,
           ls_item type ty_results.

    if keys is not initial.
        select *
          from zdt_pord_cf_head
           for all entries in @keys
         where sap_uuid eq @keys-SapUuid
           and orderid eq @keys-Orderid
          into table @lt_head_data.

        if lt_head_data is not initial.
            select *
              from zdt_pord_cf_item"#EC CI_NO_TRANSFORM
               for all entries in @lt_head_data
             where fg_uuid eq @lt_head_data-sap_uuid
               and orderid eq @lt_head_data-orderid
               and fgmaterial eq @lt_head_data-material
              into table @lt_item_data.

            if lt_item_data is not initial.
                select *
                  from zdt_pord_cf_btch"#EC CI_NO_TRANSFORM
                   for all entries in @lt_item_data
                 where material eq @lt_item_data-material
                   and plant eq @lt_item_data-plant
                   and storagelocation eq @lt_item_data-storagelocation
                   and orderid eq @lt_item_data-orderid
                   and orderitem eq @lt_item_data-orderitem
                  into table @lt_btch_data.

               call method zcl_pord_conf=>get_date_time
                 IMPORTING
                   ep_pdate = data(lv_date)
                   ep_edate = data(lv_date_e)
                   ep_time = data(lv_time)
                   ep_user = data(lv_user).

               loop at lt_head_data into ls_head_data.
                  select
                  single COUNT(*)
                    from I_PRODUCTIONORDERCONFIRMATION
                   where ProductionOrder eq @ls_head_data-orderid
                    into @data(ls_conf_cnt).

                    loop at lt_item_data into ls_item_data where fg_uuid = ls_head_data-sap_uuid
                                                             and fgmaterial = ls_head_data-material
                                                             and orderid = ls_head_data-orderid.
                      if ls_item_data-batch is initial.
                      ls_item-ordertype = ls_head_data-ordertype.
                      ls_item-orderid = ls_item_data-orderid.
                      ls_item-orderitem = COND #( WHEN ls_item_data-orderitem gt 0 THEN CONV i( ls_item_data-orderitem )
                                                  ELSE '' ).
                      ls_item-material = ls_item_data-material.
                      ls_item-plant = ls_item_data-plant.
                      ls_item-reservation = COND #( WHEN ls_item_data-reservation gt 0  THEN ls_item_data-reservation
                                                    ELSE '' ) .
                      ls_item-reservationitem = COND #( WHEN ls_item_data-reservationitem gt 0 THEN ls_item_data-reservationitem
                                                        ELSE '' ).
                      ls_item-storagelocation = ls_item_data-storagelocation.
                      ls_item-goodsmovementtype = ls_item_data-goodsmovementtype.
*                      ls_item-goodsmovementreasoncode = ls_item_data-goodsmovementreasoncode.
                      ls_item-goodsmovementrefdoctype = COND #( WHEN ls_item_data-goodsmovementrefdoctype is not initial THEN ls_item_data-goodsmovementrefdoctype
                                                                ELSE '' ).
                      ls_item-reservationisfinallyissued = ls_item_data-reservationisfinallyissued.
                      ls_item-iscompletelydelivered = ls_item_data-iscompletelydelivered.
*                      ls_item-materialdocumentitemtext = |{ ls_item-orderid } - { ls_item-orderitem }|.
                      ls_item-entryunit = ls_item_data-entryunit.
                      ls_item-quantityinentryunit = COND #( WHEN ls_item_data-quantityinentryunit lt 0
                                                            THEN ( ls_item_data-quantityinentryunit * -1 )
                                                            ELSE ls_item_data-quantityinentryunit ).
                      ls_item-materialdocumentitemtext = |{ ls_item_data-confirmationgroup }-{ ls_conf_cnt + 1 }|.
                      append : ls_item to lt_item.
                       clear : ls_item, ls_item_data.
                      endif.
                    endloop.

                    loop at lt_item_data into ls_item_data where fg_uuid = ls_head_data-sap_uuid
                                                             and fgmaterial = ls_head_data-material
                                                             and orderid = ls_head_data-orderid
                                                             and batch = 'X'.

                        loop at lt_btch_data into ls_btch_data where material = ls_item_data-material
                                                                 and plant = ls_item_data-plant
                                                                 and storagelocation = ls_item_data-storagelocation.

                          ls_item-ordertype = ls_head_data-ordertype.
                          ls_item-orderid = ls_btch_data-orderid.
                          ls_item-orderitem = COND #( WHEN ls_btch_data-orderitem gt 0 THEN CONV i( ls_btch_data-orderitem )
                                                      ELSE '' ).
                          ls_item-material = ls_btch_data-material.
                          ls_item-plant = ls_btch_data-plant.
                          if ls_item-goodsmovementtype ne '101'.
                            ls_item-batch = ls_btch_data-batch.
                          endif.
                          ls_item-reservation = COND #( WHEN ls_btch_data-reservation gt 0  THEN ls_btch_data-reservation
                                                        ELSE '' ) .
                          ls_item-reservationitem = COND #( WHEN ls_btch_data-reservationitem gt 0 THEN ls_btch_data-reservationitem
                                                            ELSE '' ).
                          ls_item-storagelocation = ls_btch_data-storagelocation.
                          ls_item-goodsmovementtype = ls_btch_data-goodsmovementtype.
*                          ls_item-goodsmovementreasoncode = ls_item_data-goodsmovementreasoncode.
                          ls_item-goodsmovementrefdoctype = COND #( WHEN ls_btch_data-goodsmovementrefdoctype is not initial THEN ls_btch_data-goodsmovementrefdoctype
                                                                    ELSE '' ).
                          ls_item-reservationisfinallyissued = ls_btch_data-reservationisfinallyissued.
                          ls_item-iscompletelydelivered = ls_btch_data-iscompletelydelivered.
*                          ls_item-materialdocumentitemtext = |{ ls_item-orderid } - { ls_item-orderitem }|.
                          ls_item-entryunit = ls_btch_data-entryunit.
                          ls_item-quantityinentryunit = COND #( WHEN ls_btch_data-quantityinentryunit lt 0
                                                                THEN ( ls_btch_data-quantityinentryunit * -1 )
                                                                ELSE ls_btch_data-quantityinentryunit ).
                          ls_item-materialdocumentitemtext = |{ ls_btch_data-confirmationgroup }-{ ls_conf_cnt + 1 }|.
                          append : ls_item to lt_item.
                           clear : ls_item, ls_btch_data.
                        endloop.
                    endloop.

                    if lt_item is not initial.
                        ls_item_api-results = CORRESPONDING #( lt_item ).
                    endif.

                    ls_deep_conf_api-orderid = ls_head_data-orderid.
                    ls_deep_conf_api-sequence = ls_head_data-sequence.
                    ls_deep_conf_api-orderoperation = ls_head_data-orderoperation.
                    ls_deep_conf_api-ordertype = ls_head_data-ordertype.
*                    ls_deep_conf_api-confirmationtext = ls_head_data-confirmationtext.
                    ls_deep_conf_api-material = ls_head_data-material.
*                    ls_deep_conf_api-orderplannedtotalqty = COND #( WHEN ls_head_data-orderplannedtotalqty gt 0 THEN ls_head_data-orderplannedtotalqty
*                                                                    ELSE |0| ).
                    ls_deep_conf_api-productionunit = ls_head_data-productionunit.
                    ls_deep_conf_api-finalconfirmationtype = COND #(    WHEN ls_head_data-orderplannedtotalqty eq ls_head_data-confirmationquantity THEN 'X'
                                                                        ELSE '' ).
                    ls_deep_conf_api-isfinalconfirmation = COND #(  WHEN ls_head_data-orderplannedtotalqty eq ls_head_data-confirmationquantity THEN abap_true
                                                                    ELSE abap_false ).
                    ls_deep_conf_api-apiconfhasnogoodsmovements = abap_false.
                    ls_deep_conf_api-confirmationexternalentrydate = lv_date_e.
                    ls_deep_conf_api-confirmationexternalentrytime = lv_time.
                    ls_deep_conf_api-enteredbyexternaluser = lv_user.
                    ls_deep_conf_api-plant = ls_head_data-plant.

                    call method zcl_pord_conf=>conv_date
                      EXPORTING
                        ip_date  = ls_head_data-postingdate
                      IMPORTING
                        ep_pdate = ls_deep_conf_api-postingdate.

                    ls_deep_conf_api-confirmationunit = ls_head_data-confirmationunit.
                    ls_deep_conf_api-confirmationyieldquantity   = COND #(  WHEN    ls_head_data-ordertype eq 'SORD' or
                                                                                    ls_head_data-ordertype eq 'ZJBW' or
                                                                                    ls_head_data-ordertype eq 'REWK' and
                                                                                    ls_head_data-confirmationquantity gt 0 THEN ls_head_data-confirmationquantity
                                                                            ELSE |0| ).
                    ls_deep_conf_api-confirmationreworkquantity   = COND #( WHEN ls_head_data-ordertype eq 'DISM' and
                                                                                 ls_head_data-confirmationquantity gt 0 THEN ls_head_data-confirmationquantity
                                                                            WHEN ls_head_data-confirmationreworkquantity gt 0 THEN ls_head_data-confirmationreworkquantity
                                                                            ELSE |0| ).
                    ls_deep_conf_api-confirmationscrapquantity    = 0.
                    ls_deep_conf_api-yy1_attended_byatnby_cfm     = ls_head_data-yy1_attended_byatnby_cfm.
                    ls_deep_conf_api-yy1_attended_byatnpr_cfm     = ls_head_data-yy1_attended_byatnpr_cfm.
                    ls_deep_conf_api-yy1_shift_codeshfcd_cfm      = ls_head_data-yy1_shift_codeshfcd_cfm.
                    ls_deep_conf_api-yy1_shift_codeshftm_cfm      = ls_head_data-yy1_shift_codeshftm_cfm.
                    ls_deep_conf_api-yy1_shift_codestrtm_cfm      = zcl_pord_conf=>conv_time( ip_time = ls_head_data-yy1_shift_codestrtm_cfm ).
                    ls_deep_conf_api-yy1_shift_codeendtm_cfm      = zcl_pord_conf=>conv_time( ip_time = ls_head_data-yy1_shift_codeendtm_cfm ).
                    ls_deep_conf_api-yy1_downtime_codedncd1_cfm   = ls_head_data-yy1_downtime_codedncd1_cfm.
                    ls_deep_conf_api-yy1_downtime_codewerks_cfm   = ls_head_data-yy1_downtime_codewerks_cfm.
                    ls_deep_conf_api-yy1_downtime_cd2dncd2_cfm    = ls_head_data-yy1_downtime_cd2dncd2_cfm.
                    ls_deep_conf_api-yy1_downtime_cd2plnt2_cfm    = ls_head_data-yy1_downtime_cd2plnt2_cfm.
                    ls_deep_conf_api-yy1_downtime_cd3dncd3_cfm    = ls_head_data-yy1_downtime_cd3dncd3_cfm.
                    ls_deep_conf_api-yy1_downtime_cd3plnt3_cfm    = ls_head_data-yy1_downtime_cd3plnt3_cfm.
                    ls_deep_conf_api-yy1_downtime_cd4dncd4_cfm    = ls_head_data-yy1_downtime_cd4dncd4_cfm.
                    ls_deep_conf_api-yy1_downtime_cd4plnt4_cfm    = ls_head_data-yy1_downtime_cd4plnt4_cfm.
                    ls_deep_conf_api-yy1_downtime_cd5dncd5_cfm    = ls_head_data-yy1_downtime_cd5dncd5_cfm.
                    ls_deep_conf_api-yy1_downtime_cd5plnt5_cfm    = ls_head_data-yy1_downtime_cd5plnt5_cfm.
                    ls_deep_conf_api-yy1_downtime1_cfm            = COND #( WHEN ls_head_data-yy1_downtime1_cfm gt 0 THEN ls_head_data-yy1_downtime1_cfm
                                                                            ELSE '0' ).
                    ls_deep_conf_api-yy1_downtime2_cfm            = COND #( WHEN ls_head_data-yy1_downtime2_cfm gt 0 THEN ls_head_data-yy1_downtime2_cfm
                                                                            ELSE '0' ).
                    ls_deep_conf_api-yy1_downtime3_cfm            = COND #( WHEN ls_head_data-yy1_downtime3_cfm gt 0 THEN ls_head_data-yy1_downtime3_cfm
                                                                            ELSE '0' ).
                    ls_deep_conf_api-yy1_downtime4_cfm            = COND #( WHEN ls_head_data-yy1_downtime4_cfm gt 0 THEN ls_head_data-yy1_downtime4_cfm
                                                                            ELSE '0' ).
                    ls_deep_conf_api-yy1_downtime5_cfm            = COND #( WHEN ls_head_data-yy1_downtime5_cfm gt 0 THEN ls_head_data-yy1_downtime5_cfm
                                                                            ELSE '0' ).
                    ls_deep_conf_api-yy1_reworkcode1reson_cfm     = ls_head_data-yy1_reworkcode1reson_cfm.
                    ls_deep_conf_api-yy1_reworkcode1plant_cfm     = ls_head_data-yy1_reworkcode1plant_cfm.
                    ls_deep_conf_api-yy1_reworkcode2reson_cfm     = ls_head_data-yy1_reworkcode2reson_cfm.
                    ls_deep_conf_api-yy1_reworkcode2plant_cfm     = ls_head_data-yy1_reworkcode2plant_cfm.
                    ls_deep_conf_api-yy1_reworkcode3reson_cfm     = ls_head_data-yy1_reworkcode3reson_cfm.
                    ls_deep_conf_api-yy1_reworkcode3plant_cfm     = ls_head_data-yy1_reworkcode3plant_cfm.
                    ls_deep_conf_api-yy1_reworkcode4reson_cfm     = ls_head_data-yy1_reworkcode4reson_cfm.
                    ls_deep_conf_api-yy1_reworkcode4plant_cfm     = ls_head_data-yy1_reworkcode4plant_cfm.
                    ls_deep_conf_api-yy1_reworkcode5reson_cfm     = ls_head_data-yy1_reworkcode5reson_cfm.
                    ls_deep_conf_api-yy1_reworkcode5plant_cfm     = ls_head_data-yy1_reworkcode5plant_cfm.
                    ls_deep_conf_api-yy1_reworkcode6reson_cfm     = ls_head_data-yy1_reworkcode6reson_cfm.
                    ls_deep_conf_api-yy1_reworkcode6plant_cfm     = ls_head_data-yy1_reworkcode6plant_cfm.
                    ls_deep_conf_api-yy1_reworkcode7reson_cfm     = ls_head_data-yy1_reworkcode7reson_cfm.
                    ls_deep_conf_api-yy1_reworkcode7plant_cfm     = ls_head_data-yy1_reworkcode7plant_cfm.
                    ls_deep_conf_api-yy1_rework_quanity1_cfm      = COND #( WHEN ls_head_data-yy1_rework_quanity1_cfm gt 0 THEN ls_head_data-yy1_rework_quanity1_cfm
                                                                            ELSE '0.00' ).
                    ls_deep_conf_api-yy1_rework_quanity1_cfmu     = ls_head_data-yy1_rework_quanity1_cfmu.
                    ls_deep_conf_api-yy1_rework_quantity2_cfm     = COND #( WHEN ls_head_data-yy1_rework_quantity2_cfm gt 0 THEN ls_head_data-yy1_rework_quantity2_cfm
                                                                            ELSE '0.00' ).
                    ls_deep_conf_api-yy1_rework_quantity2_cfmu    = ls_head_data-yy1_rework_quantity2_cfmu.
                    ls_deep_conf_api-yy1_rework_quantity3_cfm     = COND #( WHEN ls_head_data-yy1_rework_quantity3_cfm gt 0 THEN ls_head_data-yy1_rework_quantity3_cfm
                                                                            ELSE '0.00' ).
                    ls_deep_conf_api-yy1_rework_quantity3_cfmu    = ls_head_data-yy1_rework_quantity3_cfmu.
                    ls_deep_conf_api-yy1_rework_quantity4_cfm     = COND #( WHEN ls_head_data-yy1_rework_quantity4_cfm gt 0 THEN ls_head_data-yy1_rework_quantity4_cfm
                                                                            ELSE '0.00' ).
                    ls_deep_conf_api-yy1_rework_quantity4_cfmu    = ls_head_data-yy1_rework_quantity4_cfmu.
                    ls_deep_conf_api-yy1_rework_quantity5_cfm     = COND #( WHEN ls_head_data-yy1_rework_quantity5_cfm gt 0 THEN ls_head_data-yy1_rework_quantity5_cfm
                                                                            ELSE '0.00' ).
                    ls_deep_conf_api-yy1_rework_quantity5_cfmu    = ls_head_data-yy1_rework_quantity5_cfmu.
                    ls_deep_conf_api-yy1_rework_quantity6_cfm     = COND #( WHEN ls_head_data-yy1_rework_quantity6_cfm gt 0 THEN ls_head_data-yy1_rework_quantity6_cfm
                                                                            ELSE '0.00' ).
                    ls_deep_conf_api-yy1_rework_quantity6_cfmu    = ls_head_data-yy1_rework_quantity6_cfmu.
                    ls_deep_conf_api-yy1_rework_quantity7_cfm     = COND #( WHEN ls_head_data-yy1_rework_quantity7_cfm gt 0 THEN ls_head_data-yy1_rework_quantity7_cfm
                                                                            ELSE '0.00' ).
                    ls_deep_conf_api-yy1_rework_quantity7_cfmu    = ls_head_data-yy1_rework_quantity7_cfmu.
                    ls_deep_conf_api-yy1_scrapcode1scrap_cfm      = ls_head_data-yy1_scrapcode1scrap_cfm.
                    ls_deep_conf_api-yy1_scrapcode1plant_cfm      = ls_head_data-yy1_scrapcode1plant_cfm.
                    ls_deep_conf_api-yy1_scrapcode2scrap_cfm      = ls_head_data-yy1_scrapcode2scrap_cfm.
                    ls_deep_conf_api-yy1_scrapcode2plant_cfm      = ls_head_data-yy1_scrapcode2plant_cfm.
                    ls_deep_conf_api-yy1_scrapcode3scrap_cfm      = ls_head_data-yy1_scrapcode3scrap_cfm.
                    ls_deep_conf_api-yy1_scrapcode3plant_cfm      = ls_head_data-yy1_scrapcode3plant_cfm.
                    ls_deep_conf_api-yy1_scrapcode4scrap_cfm      = ls_head_data-yy1_scrapcode4scrap_cfm.
                    ls_deep_conf_api-yy1_scrapcode4plant_cfm      = ls_head_data-yy1_scrapcode4plant_cfm.
                    ls_deep_conf_api-yy1_scrapcode5scrap_cfm      = ls_head_data-yy1_scrapcode5scrap_cfm.
                    ls_deep_conf_api-yy1_scrapcode5plant_cfm      = ls_head_data-yy1_scrapcode5plant_cfm.
                    ls_deep_conf_api-yy1_scrapcode6scrap_cfm      = ls_head_data-yy1_scrapcode6scrap_cfm.
                    ls_deep_conf_api-yy1_scrapcode6plant_cfm      = ls_head_data-yy1_scrapcode6plant_cfm.
                    ls_deep_conf_api-yy1_scrapcode7scrap_cfm      = ls_head_data-yy1_scrapcode7scrap_cfm.
                    ls_deep_conf_api-yy1_scrapcode7plant_cfm      = ls_head_data-yy1_scrapcode7plant_cfm.
                    ls_deep_conf_api-yy1_scrap_qty1_cfm           = COND #( WHEN ls_head_data-yy1_scrap_qty1_cfm gt 0 THEN ls_head_data-yy1_scrap_qty1_cfm
                                                                            ELSE '0.00' ).
                    ls_deep_conf_api-yy1_scrap_qty1_cfmu          = ls_head_data-yy1_scrap_qty1_cfmu.
                    ls_deep_conf_api-yy1_scrap_qty2_cfm           = COND #( WHEN ls_head_data-yy1_scrap_qty2_cfm gt 0 THEN ls_head_data-yy1_scrap_qty2_cfm
                                                                            ELSE '0.00' ).
                    ls_deep_conf_api-yy1_scrap_qty2_cfmu          = ls_head_data-yy1_scrap_qty2_cfmu.
                    ls_deep_conf_api-yy1_scrap_qty3_cfm           = COND #( WHEN ls_head_data-yy1_scrap_qty3_cfm gt 0 THEN ls_head_data-yy1_scrap_qty3_cfm
                                                                            ELSE '0.00' ).
                    ls_deep_conf_api-yy1_scrap_qty3_cfmu          = ls_head_data-yy1_scrap_qty3_cfmu.
                    ls_deep_conf_api-yy1_scrap_qty4_cfm           = COND #( WHEN ls_head_data-yy1_scrap_qty4_cfm gt 0 THEN ls_head_data-yy1_scrap_qty4_cfm
                                                                            ELSE '0.00' ).
                    ls_deep_conf_api-yy1_scrap_qty4_cfmu          = ls_head_data-yy1_scrap_qty4_cfmu.
                    ls_deep_conf_api-yy1_scap_qty5_cfm           = COND #( WHEN ls_head_data-yy1_scrap_qty5_cfm gt 0 THEN ls_head_data-yy1_scrap_qty5_cfm
                                                                            ELSE '0.00' ).
                    ls_deep_conf_api-yy1_scap_qty5_cfmu          = ls_head_data-yy1_scrap_qty5_cfmu.
                    ls_deep_conf_api-yy1_scrap_quantity6_cfm      = COND #( WHEN ls_head_data-yy1_scrap_quantity6_cfm gt 0 THEN ls_head_data-yy1_scrap_quantity6_cfm
                                                                            ELSE '0.00' ).
                    ls_deep_conf_api-yy1_scrap_quantity6_cfmu     = ls_head_data-yy1_scrap_quantity6_cfmu.
                    ls_deep_conf_api-yy1_scrap_quantity7_cfm      = COND #( WHEN ls_head_data-yy1_scrap_quantity7_cfm gt 0 THEN ls_head_data-yy1_scrap_quantity7_cfm
                                                                            ELSE '0.00' ).
                    ls_deep_conf_api-yy1_scrap_quantity7_cfmu     = ls_head_data-yy1_scrap_quantity7_cfmu.
                    ls_deep_conf_api-to_prodnordconfmatldocitm-results    = CORRESPONDING #( ls_item_api-results ).
                    clear : ls_head_data, ls_item, ls_conf_cnt.
                    free : lt_item, ls_item_api-results.
               endloop.

               if ls_deep_conf_api is not initial.
                   data(lv_json) = zcl_pord_conf=>data_json( ip_data = ls_deep_conf_api ).
                   CONDENSE lv_json NO-GAPS.

                   if lv_json is not initial.
                        TRY.
                            call method zcl_pord_doc_cret=>post_conf_api
                              EXPORTING
                                ip_data    = lv_json
                              IMPORTING
                                ep_err_tab = data(lt_error)
                                ep_eror    = data(lt_err_msg)
                              RECEIVING
                                rt_resp    = data(lv_resp).

                             if lt_error is initial and lt_err_msg is initial and lv_resp is not initial.
                                call method zcl_pord_conf=>json_data
                                  EXPORTING
                                    ip_json = lv_resp-text
                                  CHANGING
                                    ep_data = ls_resp.

                                if ls_resp is not initial.
                                   loop at lt_head_data into ls_head_data.
                                        ls_head_data-confirmationgroup = ls_resp-d-confirmationgroup.
                                        modify : lt_head_data from ls_head_data.
                                         clear : ls_head_data.
                                   endloop.

                                   ep_head = CORRESPONDING #( lt_head_data ).
                                endif.
                             elseif lt_error is not initial or lt_err_msg is not initial.
                                ep_err_tab = CORRESPONDING #( lt_error ).
                                ep_error = CORRESPONDING #( lt_err_msg ).
                             endif.
*                            CATCH cx_web_http_client_error.

                            CATCH cx_web_http_client_error into data(lx_web_error).
                                DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( lx_web_error )->if_message~get_longtext( ).
                        ENDTRY.
                   endif.
               endif.
            endif.
        endif.

        read table keys into data(ls_key) index 1.

        READ ENTITIES OF ZI_PORD_CONF
        ENTITY zi_pord_conf
        ALL FIELDS WITH CORRESPONDING #( keys )
        RESULT DATA(lt_result)
        FAILED DATA(lt_failed)
        REPORTED DATA(lt_reported).

        result = VALUE #( for ls_rslt_data in lt_head_data (    %key-SapUuid = ls_rslt_data-sap_uuid
                                                                %key-Orderid = ls_rslt_data-orderid
                                                                %param-SapUuid                         = ls_rslt_data-sap_uuid
                                                                %param-Orderid                          = ls_rslt_data-orderid
                                                                %param-Confirmationgroup                = ls_rslt_data-confirmationgroup
                                                                %param-Orderoperation                   = ls_rslt_data-orderoperation
                                                                %param-Ordertype                        = ls_rslt_data-ordertype
                                                                %param-Orderoperationinternalid         = ls_rslt_data-orderoperationinternalid
                                                                %param-Confirmationtext                 = ls_rslt_data-confirmationtext
                                                                %param-Material                         = ls_rslt_data-material
                                                                %param-Description                      = ls_rslt_data-description
                                                                %param-Postingdate                      = ls_rslt_data-postingdate
                                                                %param-Confirmationunit                 = ls_rslt_data-confirmationunit
                                                                %param-Productionunit                   = ls_rslt_data-productionunit
                                                                %param-Confirmationquantity             = ls_rslt_data-confirmationquantity
                                                                %param-Confirmationyieldquantity        = ls_rslt_data-confirmationyieldquantity
                                                                %param-Confirmationscrapquantity        = ls_rslt_data-confirmationscrapquantity
                                                                %param-Confirmationreworkquantity       = ls_rslt_data-confirmationreworkquantity
                                                                %param-Orderplannedtotalqty             = ls_rslt_data-orderplannedtotalqty
                                                                %param-Plant                            = ls_rslt_data-plant
                                                                %param-Workcenter                       = ls_rslt_data-workcenter
                                                                %param-Apiconfhasnogoodsmovements       = ls_rslt_data-apiconfhasnogoodsmovements
                                                                %param-Orderconfirmationrecordtype      = ls_rslt_data-orderconfirmationrecordtype
                                                                %param-Confirmationentrydate            = ls_rslt_data-confirmationentrydate
                                                                %param-Confirmationentrytime            = ls_rslt_data-confirmationentrytime
                                                                %param-Enteredbyuser                    = ls_rslt_data-enteredbyuser
                                                                %param-Yy1AttendedByatnbyCfm            = ls_rslt_data-yy1_attended_byatnby_cfm
                                                                %param-Yy1AttendedByatnprCfm            = ls_rslt_data-yy1_attended_byatnpr_cfm
                                                                %param-Yy1ShiftCodeshfcdCfm             = ls_rslt_data-yy1_shift_codeshfcd_cfm
                                                                %param-Yy1ShiftCodeshftmCfm             = ls_rslt_data-yy1_shift_codeshftm_cfm
                                                                %param-Yy1ShiftCodestrtmCfm             = ls_rslt_data-yy1_shift_codestrtm_cfm
                                                                %param-Yy1ShiftCodeendtmCfm             = ls_rslt_data-yy1_shift_codeendtm_cfm
                                                                %param-Yy1DowntimeCodedncd1Cfm          = ls_rslt_data-yy1_downtime_codedncd1_cfm
                                                                %param-Yy1DowntimeCodewerksCfm          = ls_rslt_data-yy1_downtime_codewerks_cfm
                                                                %param-Yy1DowntimeCd2dncd2Cfm           = ls_rslt_data-yy1_downtime_cd2dncd2_cfm
                                                                %param-Yy1DowntimeCd2plnt2Cfm           = ls_rslt_data-yy1_downtime_cd2plnt2_cfm
                                                                %param-Yy1DowntimeCd3dncd3Cfm           = ls_rslt_data-yy1_downtime_cd3dncd3_cfm
                                                                %param-Yy1DowntimeCd3plnt3Cfm           = ls_rslt_data-yy1_downtime_cd3plnt3_cfm
                                                                %param-Yy1DowntimeCd4dncd4Cfm           = ls_rslt_data-yy1_downtime_cd4dncd4_cfm
                                                                %param-Yy1DowntimeCd4plnt4Cfm           = ls_rslt_data-yy1_downtime_cd4plnt4_cfm
                                                                %param-Yy1DowntimeCd5dncd5Cfm           = ls_rslt_data-yy1_downtime_cd5dncd5_cfm
                                                                %param-Yy1DowntimeCd5plnt5Cfm           = ls_rslt_data-yy1_downtime_cd5plnt5_cfm
                                                                %param-Yy1Downtime1Cfm                  = ls_rslt_data-yy1_downtime1_cfm
                                                                %param-Yy1Downtime2Cfm                  = ls_rslt_data-yy1_downtime2_cfm
                                                                %param-Yy1Downtime3Cfm                  = ls_rslt_data-yy1_downtime3_cfm
                                                                %param-Yy1Downtime4Cfm                  = ls_rslt_data-yy1_downtime4_cfm
                                                                %param-Yy1Downtime5Cfm                  = ls_rslt_data-yy1_downtime5_cfm
                                                                %param-Yy1Reworkcode1resonCfm           = ls_rslt_data-yy1_reworkcode1reson_cfm
                                                                %param-Yy1Reworkcode1plantCfm           = ls_rslt_data-yy1_reworkcode1plant_cfm
                                                                %param-Yy1Reworkcode2resonCfm           = ls_rslt_data-yy1_reworkcode2reson_cfm
                                                                %param-Yy1Reworkcode2plantCfm           = ls_rslt_data-yy1_reworkcode2plant_cfm
                                                                %param-Yy1Reworkcode3resonCfm           = ls_rslt_data-yy1_reworkcode3reson_cfm
                                                                %param-Yy1Reworkcode3plantCfm           = ls_rslt_data-yy1_reworkcode3plant_cfm
                                                                %param-Yy1Reworkcode4resonCfm           = ls_rslt_data-yy1_reworkcode4reson_cfm
                                                                %param-Yy1Reworkcode4plantCfm           = ls_rslt_data-yy1_reworkcode4plant_cfm
                                                                %param-Yy1Reworkcode5resonCfm           = ls_rslt_data-yy1_reworkcode5reson_cfm
                                                                %param-Yy1Reworkcode5plantCfm           = ls_rslt_data-yy1_reworkcode5plant_cfm
                                                                %param-Yy1Reworkcode6resonCfm           = ls_rslt_data-yy1_reworkcode6reson_cfm
                                                                %param-Yy1Reworkcode6plantCfm           = ls_rslt_data-yy1_reworkcode6plant_cfm
                                                                %param-Yy1Reworkcode7resonCfm           = ls_rslt_data-yy1_reworkcode7reson_cfm
                                                                %param-Yy1Reworkcode7plantCfm           = ls_rslt_data-yy1_reworkcode7plant_cfm
                                                                %param-Yy1ReworkQuanity1Cfm             = ls_rslt_data-yy1_rework_quanity1_cfm
                                                                %param-Yy1ReworkQuanity1Cfmu            = ls_rslt_data-yy1_rework_quanity1_cfmu
                                                                %param-Yy1ReworkQuantity2Cfm            = ls_rslt_data-yy1_rework_quantity2_cfm
                                                                %param-Yy1ReworkQuantity2Cfmu           = ls_rslt_data-yy1_rework_quantity2_cfmu
                                                                %param-Yy1ReworkQuantity3Cfm            = ls_rslt_data-yy1_rework_quantity3_cfm
                                                                %param-Yy1ReworkQuantity3Cfmu           = ls_rslt_data-yy1_rework_quantity3_cfmu
                                                                %param-Yy1ReworkQuantity4Cfm            = ls_rslt_data-yy1_rework_quantity4_cfm
                                                                %param-Yy1ReworkQuantity4Cfmu           = ls_rslt_data-yy1_rework_quantity4_cfmu
                                                                %param-Yy1ReworkQuantity5Cfm            = ls_rslt_data-yy1_rework_quantity5_cfm
                                                                %param-Yy1ReworkQuantity5Cfmu           = ls_rslt_data-yy1_rework_quantity5_cfmu
                                                                %param-Yy1ReworkQuantity6Cfm            = ls_rslt_data-yy1_rework_quantity6_cfm
                                                                %param-Yy1ReworkQuantity6Cfmu           = ls_rslt_data-yy1_rework_quantity6_cfmu
                                                                %param-Yy1ReworkQuantity7Cfm            = ls_rslt_data-yy1_rework_quantity7_cfm
                                                                %param-Yy1ReworkQuantity7Cfmu           = ls_rslt_data-yy1_rework_quantity7_cfmu
                                                                %param-Yy1Scrapcode1scrapCfm            = ls_rslt_data-yy1_scrapcode1scrap_cfm
                                                                %param-Yy1Scrapcode1plantCfm            = ls_rslt_data-yy1_scrapcode1plant_cfm
                                                                %param-Yy1Scrapcode2scrapCfm            = ls_rslt_data-yy1_scrapcode2scrap_cfm
                                                                %param-Yy1Scrapcode2plantCfm            = ls_rslt_data-yy1_scrapcode2plant_cfm
                                                                %param-Yy1Scrapcode3scrapCfm            = ls_rslt_data-yy1_scrapcode3scrap_cfm
                                                                %param-Yy1Scrapcode3plantCfm            = ls_rslt_data-yy1_scrapcode3plant_cfm
                                                                %param-Yy1Scrapcode4scrapCfm            = ls_rslt_data-yy1_scrapcode4scrap_cfm
                                                                %param-Yy1Scrapcode4plantCfm            = ls_rslt_data-yy1_scrapcode4plant_cfm
                                                                %param-Yy1Scrapcode5scrapCfm            = ls_rslt_data-yy1_scrapcode5scrap_cfm
                                                                %param-Yy1Scrapcode5plantCfm            = ls_rslt_data-yy1_scrapcode5plant_cfm
                                                                %param-Yy1Scrapcode6scrapCfm            = ls_rslt_data-yy1_scrapcode6scrap_cfm
                                                                %param-Yy1Scrapcode6plantCfm            = ls_rslt_data-yy1_scrapcode6plant_cfm
                                                                %param-Yy1Scrapcode7scrapCfm            = ls_rslt_data-yy1_scrapcode7scrap_cfm
                                                                %param-Yy1Scrapcode7plantCfm            = ls_rslt_data-yy1_scrapcode7plant_cfm
                                                                %param-Yy1ScrapQty1Cfm                  = ls_rslt_data-yy1_scrap_qty1_cfm
                                                                %param-Yy1ScrapQty1Cfmu                 = ls_rslt_data-yy1_scrap_qty1_cfmu
                                                                %param-Yy1ScrapQty2Cfm                  = ls_rslt_data-yy1_scrap_qty2_cfm
                                                                %param-Yy1ScrapQty2Cfmu                 = ls_rslt_data-yy1_scrap_qty2_cfmu
                                                                %param-Yy1ScrapQty3Cfm                  = ls_rslt_data-yy1_scrap_qty3_cfm
                                                                %param-Yy1ScrapQty3Cfmu                 = ls_rslt_data-yy1_scrap_qty3_cfmu
                                                                %param-Yy1ScrapQty4Cfm                  = ls_rslt_data-yy1_scrap_qty4_cfm
                                                                %param-Yy1ScrapQty4Cfmu                 = ls_rslt_data-yy1_scrap_qty4_cfmu
                                                                %param-Yy1ScrapQty5Cfm                  = ls_rslt_data-yy1_scrap_qty5_cfm
                                                                %param-Yy1ScrapQty5Cfmu                 = ls_rslt_data-yy1_scrap_qty5_cfmu
                                                                %param-Yy1ScrapQuantity6Cfm             = ls_rslt_data-yy1_scrap_quantity6_cfm
                                                                %param-Yy1ScrapQuantity6Cfmu            = ls_rslt_data-yy1_scrap_quantity6_cfmu
                                                                %param-Yy1ScrapQuantity7Cfm             = ls_rslt_data-yy1_scrap_quantity7_cfm
                                                                %param-Yy1ScrapQuantity7Cfmu            = ls_rslt_data-yy1_scrap_quantity7_cfmu ) ).


    endif.

    free : lt_head_data, ls_head_data, lt_item_data, ls_item_data, ls_deep_conf,
           ls_deep_head, lt_deep_item, ls_deep_item, ls_item, lt_item, ls_item_api.
  ENDMETHOD.


  METHOD time_out.
    data:  lv_tims type timestamp,
           lv_sec1 TYPE i,
           lv_sec2 TYPE i,
           lv_diff_sec TYPE i,
           lv_diff_min TYPE i.

    GET TIME STAMP FIELD lv_tims.

    try.
        convert time stamp lv_tims
                time zone cl_abap_context_info=>get_user_time_zone( )
                into date data(lv_date)
                     time data(lv_time).

      catch cx_abap_context_info_error into data(lx_error).
        data(exception_message) = cl_message_helper=>get_latest_t100_exception( lx_error )->if_message~get_longtext( ).
        "handle exception
    endtry.

    if lv_date eq ip_gdate.

        lv_sec1 = ( lv_time(2) * 3600 ) + ( lv_time+2(2) * 60 ) + ( lv_time+4(2) ).

        lv_sec2 = ( ip_gtime(2) * 3600 ) + ( ip_gtime+2(2) * 60 ) + ( ip_gtime+4(2) ).

        data(lv_btime) = lv_sec1 - lv_sec2.

        lv_diff_min = lv_btime / 60 .

        if lv_diff_min lt 7.
            rt_flag = 'X'.
        endif.
    elseif lv_date lt ip_gdate.
        rt_flag = 'X'.
    elseif lv_date gt ip_gdate.
        rt_flag = space.
    endif.

    clear : lv_tims, lv_sec1, lv_sec2, lv_btime, lv_diff_min.
  ENDMETHOD.


  METHOD get_date_time.
    data:  lv_tims type timestamp,
           lv_epoch_ms_p TYPE p length 16 decimals 0,
           lv_epoch_ms_e TYPE p length 16 decimals 0.

    ep_user = cl_abap_context_info=>get_user_technical_name( ).

    GET TIME STAMP FIELD lv_tims.

    TRY.
        CONVERT TIME STAMP lv_tims TIME ZONE cl_abap_context_info=>get_user_time_zone( )
                INTO DATE DATA(lv_cnv_date)
                     TIME DATA(lv_cnv_time).

        call method cl_abap_tstmp=>systemtstmp_syst2utc
          EXPORTING
            syst_date       = lv_cnv_date
            syst_time       = lv_cnv_time
*            pendantic_check = ' '
          IMPORTING
            utc_tstmp       = data(lv_utc_tims).

        call method cl_abap_tstmp=>subtract
          EXPORTING
            tstmp1 = lv_utc_tims
            tstmp2 = cl_abap_tstmp=>unix_zero
          RECEIVING
            r_secs = data(lv_msec_e).

        call method cl_abap_tstmp=>subtract
          EXPORTING
            tstmp1 = lv_tims
            tstmp2 = cl_abap_tstmp=>unix_zero
          RECEIVING
            r_secs = data(lv_msec_p).

      CATCH cx_parameter_invalid_type into data(lx_invalid_type).
        data(exception_message) = cl_message_helper=>get_latest_t100_exception( lx_invalid_type )->if_message~get_longtext( ).
      CATCH cx_parameter_invalid_range into data(lx_invalid_range).
        exception_message = cl_message_helper=>get_latest_t100_exception( lx_invalid_range )->if_message~get_longtext( ).
      CATCH cx_abap_context_info_error into data(lx_info_error).
        exception_message = cl_message_helper=>get_latest_t100_exception( lx_info_error )->if_message~get_longtext( ).
        "handle exception
    ENDTRY.

    lv_epoch_ms_e = lv_msec_e * 1000.

    lv_epoch_ms_p = lv_msec_p * 1000.

    ep_edate = |/Date({ lv_epoch_ms_e })/|.

    ep_pdate = |/Date({ lv_epoch_ms_p })/|.

    ep_time = |PT{ lv_cnv_time(2) }H{ lv_cnv_time+2(2) }M{ lv_cnv_time+4(2) }S|.

    clear : lv_tims, lv_cnv_date, lv_cnv_time, lv_utc_tims, lv_epoch_ms_e, lv_epoch_ms_p.

  ENDMETHOD.


  METHOD conv_time.
     rt_time = |PT{ ip_time(2) }H{ ip_time+2(2) }M{ ip_time+4(2) }S|.
  ENDMETHOD.


  METHOD data_json.

    DATA : lt_name_map TYPE /ui2/cl_json=>name_mappings.

lt_name_map = VALUE #(  ( abap = 'ORDERID'                          json = 'OrderID'                          )
                            ( abap = 'SEQUENCE'                         json = 'Sequence'                         ) ##NO_TEXT
                            ( abap = 'ORDEROPERATION'                   json = 'OrderOperation'                   )
                            ( abap = 'ORDERTYPE'                        json = 'OrderType'                        )
                            ( abap = 'CONFIRMATIONTEXT'                 json = 'ConfirmationText'                 )
                            ( abap = 'MATERIAL'                         json = 'Material'                         ) ##NO_TEXT
                            ( abap = 'ORDERPLANNEDTOTALQTY'             json = 'OrderPlannedTotalQty'             )
                            ( abap = 'PRODUCTIONUNIT'                   json = 'ProductionUnit'                   )
                            ( abap = 'FINALCONFIRMATIONTYPE'            json = 'FinalConfirmationType'            )
                            ( abap = 'ISFINALCONFIRMATION'              json = 'IsFinalConfirmation'              )
                            ( abap = 'APICONFHASNOGOODSMOVEMENTS'       json = 'APIConfHasNoGoodsMovements'       )
                            ( abap = 'CONFIRMATIONEXTERNALENTRYDATE'    json = 'ConfirmationExternalEntryDate'    )
                            ( abap = 'CONFIRMATIONEXTERNALENTRYTIME'    json = 'ConfirmationExternalEntryTime'    )
                            ( abap = 'ENTEREDBYEXTERNALUSER'            json = 'EnteredByExternalUser'            )
                            ( abap = 'PLANT'                            json = 'Plant'                            ) ##NO_TEXT
                            ( abap = 'POSTINGDATE'                      json = 'PostingDate'                      )
                            ( abap = 'CONFIRMATIONUNIT'                 json = 'ConfirmationUnit'                 )
                            ( abap = 'CONFIRMATIONYIELDQUANTITY'        json = 'ConfirmationYieldQuantity'        )
                            ( abap = 'CONFIRMATIONSCRAPQUANTITY'        json = 'ConfirmationScrapQuantity'        )
                            ( abap = 'CONFIRMATIONREWORKQUANTITY'       json = 'ConfirmationReworkQuantity'       )
                            ( abap = 'YY1_ATTENDED_BYATNBY_CFM'         json = 'YY1_ATTENDED_BYATNBY_CFM'         )
                            ( abap = 'YY1_ATTENDED_BYATNPR_CFM'         json = 'YY1_ATTENDED_BYATNPR_CFM'         )
                            ( abap = 'YY1_DOWNTIME1_CFM'                json = 'YY1_DOWNTIME_01_CFM'                )
                            ( abap = 'YY1_DOWNTIME2_CFM'                json = 'YY1_DOWNTIME_02_CFM'                )
                            ( abap = 'YY1_DOWNTIME3_CFM'                json = 'YY1_DOWNTIME_03_CFM'                )
                            ( abap = 'YY1_DOWNTIME4_CFM'                json = 'YY1_DOWNTIME_04_CFM'                )
                            ( abap = 'YY1_DOWNTIME5_CFM'                json = 'YY1_DOWNTIME_05_CFM'                )
                            ( abap = 'YY1_DOWNTIME_CD2DNCD2_CFM'        json = 'YY1_DOWNTIME_CD2DNCD2_CFM'        )
                            ( abap = 'YY1_DOWNTIME_CD2PLNT2_CFM'        json = 'YY1_DOWNTIME_CD2PLNT2_CFM'        )
                            ( abap = 'YY1_DOWNTIME_CD3DNCD3_CFM'        json = 'YY1_DOWNTIME_CD3dncd3_CFM'        )
                            ( abap = 'YY1_DOWNTIME_CD3PLNT3_CFM'        json = 'YY1_DOWNTIME_CD3plnt3_CFM'        )
                            ( abap = 'YY1_DOWNTIME_CD4DNCD4_CFM'        json = 'YY1_DOWNTIME_CD4dncd4_CFM'        )
                            ( abap = 'YY1_DOWNTIME_CD4PLNT4_CFM'        json = 'YY1_DOWNTIME_CD4plnt4_CFM'        )
                            ( abap = 'YY1_DOWNTIME_CD5DNCD5_CFM'        json = 'YY1_DOWNTIME_CD5dncd5_CFM'        )
                            ( abap = 'YY1_DOWNTIME_CD5PLNT5_CFM'        json = 'YY1_DOWNTIME_CD5plnt5_CFM'        )
                            ( abap = 'YY1_DOWNTIME_CODEDNCD1_CFM'       json = 'YY1_DOWNTIME_CODEdncd1_CFM'       )
                            ( abap = 'YY1_DOWNTIME_CODEWERKS_CFM'       json = 'YY1_DOWNTIME_CODEwerks_CFM'       )
                            ( abap = 'YY1_REWORKCODE1PLANT_CFM'         json = 'YY1_REWORKCODE1plant_CFM'         )
                            ( abap = 'YY1_REWORKCODE1RESON_CFM'         json = 'YY1_REWORKCODE1reson_CFM'         )
                            ( abap = 'YY1_REWORKCODE2PLANT_CFM'         json = 'YY1_REWORKCODE2PLANT_CFM'         )
                            ( abap = 'YY1_REWORKCODE2RESON_CFM'         json = 'YY1_REWORKCODE2RESON_CFM'         )
                            ( abap = 'YY1_REWORKCODE3PLANT_CFM'         json = 'YY1_REWORKCODE3PLANT_CFM'         )
                            ( abap = 'YY1_REWORKCODE3RESON_CFM'         json = 'YY1_REWORKCODE3RESON_CFM'         )
                            ( abap = 'YY1_REWORKCODE4PLANT_CFM'         json = 'YY1_REWORKCODE4PLANT_CFM'         )
                            ( abap = 'YY1_REWORKCODE4RESON_CFM'         json = 'YY1_REWORKCODE4RESON_CFM'         )
                            ( abap = 'YY1_REWORKCODE5PLANT_CFM'         json = 'YY1_REWORKCODE5PLANT_CFM'         )
                            ( abap = 'YY1_REWORKCODE5RESON_CFM'         json = 'YY1_REWORKCODE5RESON_CFM'         )
                            ( abap = 'YY1_REWORKCODE6PLANT_CFM'         json = 'YY1_REWORKCODE6PLANT_CFM'         )
                            ( abap = 'YY1_REWORKCODE6RESON_CFM'         json = 'YY1_REWORKCODE6RESON_CFM'         )
                            ( abap = 'YY1_REWORKCODE7PLANT_CFM'         json = 'YY1_REWORKCODE7PLANT_CFM'         )
                            ( abap = 'YY1_REWORKCODE7RESON_CFM'         json = 'YY1_REWORKCODE7RESON_CFM'         )
                            ( abap = 'YY1_REWORK_QUANITY1_CFM '         json = 'YY1_REWORKQUANTITY1_CFM'          )
                            ( abap = 'YY1_REWORK_QUANITY1_CFMU'         json = 'YY1_REWORKQUANTITY1_CFMU'         )
                            ( abap = 'YY1_REWORK_QUANTITY2_CFM'         json = 'YY1_REWORKQUANTITY2_CFM'         )
                            ( abap = 'YY1_REWORK_QUANTITY2_CFMU'        json = 'YY1_REWORKQUANTITY2_CFMU'        )
                            ( abap = 'YY1_REWORK_QUANTITY3_CFM'         json = 'YY1_REWORKQUANTITY3_CFM'         )
                            ( abap = 'YY1_REWORK_QUANTITY3_CFMU'        json = 'YY1_REWORKQUANTITY3_CFMU'        )
                            ( abap = 'YY1_REWORK_QUANTITY4_CFM'         json = 'YY1_REWORKQUANTITY4_CFM'         )
                            ( abap = 'YY1_REWORK_QUANTITY4_CFMU'        json = 'YY1_REWORKQUANTITY4_CFMU'        )
                            ( abap = 'YY1_REWORK_QUANTITY5_CFM'         json = 'YY1_REWORKQUANTITY5_CFM'         )
                            ( abap = 'YY1_REWORK_QUANTITY5_CFMU'        json = 'YY1_REWORKQUANTITY5_CFMU'        )
                            ( abap = 'YY1_REWORK_QUANTITY6_CFM'         json = 'YY1_REWORKQUANTITY6_CFM'         )
                            ( abap = 'YY1_REWORK_QUANTITY6_CFMU'        json = 'YY1_REWORKQUANTITY6_CFMU'        )
                            ( abap = 'YY1_REWORK_QUANTITY7_CFM'         json = 'YY1_REWORKQUANTITY7_CFM'         )
                            ( abap = 'YY1_REWORK_QUANTITY7_CFMU'        json = 'YY1_REWORKQUANTITY7_CFMU'        )
                            ( abap = 'YY1_SCRAPCODE1PLANT_CFM'          json = 'YY1_SCRAPCODE1PLANT_CFM'          )
                            ( abap = 'YY1_SCRAPCODE1SCRAP_CFM'          json = 'YY1_SCRAPCODE1SCRAP_CFM'          )
                            ( abap = 'YY1_SCRAPCODE2PLANT_CFM'          json = 'YY1_SCRAPCODE2PLANT_CFM'          )
                            ( abap = 'YY1_SCRAPCODE2SCRAP_CFM'          json = 'YY1_SCRAPCODE2SCRAP_CFM'          )
                            ( abap = 'YY1_SCRAPCODE3PLANT_CFM'          json = 'YY1_SCRAPCODE3PLANT_CFM'          )
                            ( abap = 'YY1_SCRAPCODE3SCRAP_CFM'          json = 'YY1_SCRAPCODE3SCRAP_CFM'          )
                            ( abap = 'YY1_SCRAPCODE4PLANT_CFM'          json = 'YY1_SCRAPCODE4PLANT_CFM'          )
                            ( abap = 'YY1_SCRAPCODE4SCRAP_CFM'          json = 'YY1_SCRAPCODE4SCRAP_CFM'          )
                            ( abap = 'YY1_SCRAPCODE5PLANT_CFM'          json = 'YY1_SCRAPCODE5PLANT_CFM'          )
                            ( abap = 'YY1_SCRAPCODE5SCRAP_CFM'          json = 'YY1_SCRAPCODE5SCRAP_CFM'          )
                            ( abap = 'YY1_SCRAPCODE6PLANT_CFM'          json = 'YY1_SCRAPCODE6PLANT_CFM'          )
                            ( abap = 'YY1_SCRAPCODE6SCRAP_CFM'          json = 'YY1_SCRAPCODE6SCRAP_CFM'          )
                            ( abap = 'YY1_SCRAPCODE7PLANT_CFM'          json = 'YY1_SCRAPCODE7PLANT_CFM'          )
                            ( abap = 'YY1_SCRAPCODE7SCRAP_CFM'          json = 'YY1_SCRAPCODE7SCRAP_CFM'          )
                            ( abap = 'YY1_SCRAP_QTY1_CFM'               json = 'YY1_SCRAPQUANTITY_CFM'               )
                            ( abap = 'YY1_SCRAP_QTY1_CFMU'              json = 'YY1_SCRAPQUANTITY_CFMU'              )
                            ( abap = 'YY1_SCRAP_QTY2_CFM'               json = 'YY1_SCRAPQUANTITY2_CFM'               )
                            ( abap = 'YY1_SCRAP_QTY2_CFMU'              json = 'YY1_SCRAPQUANTITY2_CFMU'              )
                            ( abap = 'YY1_SCRAP_QTY3_CFM'               json = 'YY1_SCRAPQUANTITY3_CFM'               )
                            ( abap = 'YY1_SCRAP_QTY3_CFMU'              json = 'YY1_SCRAPQUANTITY3_CFMU'              )
                            ( abap = 'YY1_SCRAP_QTY4_CFM'               json = 'YY1_SCRAPQUANTITY4_CFM'               )
                            ( abap = 'YY1_SCRAP_QTY4_CFMU'              json = 'YY1_SCRAPQUANTITY4_CFMU'              )
                            ( abap = 'YY1_SCAP_QTY5_CFM'                json = 'YY1_SCRAPQUANTITY5_CFM'                )
                            ( abap = 'YY1_SCAP_QTY5_CFMU'               json = 'YY1_SCRAPQUANTITY5_CFMU'               )
                            ( abap = 'YY1_SCRAP_QUANTITY6_CFM'          json = 'YY1_SCRAPQUANTITY6_CFM'          )
                            ( abap = 'YY1_SCRAP_QUANTITY6_CFMU'         json = 'YY1_SCRAPQUANTITY6_CFMU'         )
                            ( abap = 'YY1_SCRAP_QUANTITY7_CFM'          json = 'YY1_SCRAPQUANTITY7_CFM'          )
                            ( abap = 'YY1_SCRAP_QUANTITY7_CFMU'         json = 'YY1_SCRAPQUANTITY7_CFMU'         )
                            ( abap = 'YY1_SHIFT_CODEENDTM_CFM'          json = 'YY1_SHIFT_CODEENDTM_CFM'          )
                            ( abap = 'YY1_SHIFT_CODESHFCD_CFM'          json = 'YY1_SHIFT_CODESHFCD_CFM'          )
                            ( abap = 'YY1_SHIFT_CODESHFTM_CFM'          json = 'YY1_SHIFT_CODESHFTM_CFM'          )
                            ( abap = 'YY1_SHIFT_CODESTRTM_CFM'          json = 'YY1_SHIFT_CODESTRTM_CFM'          )
                            ( abap = 'TO_PRODNORDCONFMATLDOCITM'        json = 'to_ProdnOrdConfMatlDocItm'        )
                            ( abap = 'RESULTS'                          json = 'results'                          )
                            ( abap = 'ORDERITEM'                        json = 'OrderItem'                        )
                            ( abap = 'RESERVATION'                      json = 'Reservation'                      ) ##NO_TEXT
                            ( abap = 'RESERVATIONITEM'                  json = 'ReservationItem'                  )
                            ( abap = 'STORAGELOCATION'                  json = 'StorageLocation'                  )
                            ( abap = 'BATCH'                            json = 'Batch'                            )
                            ( abap = 'GOODSMOVEMENTTYPE'                json = 'GoodsMovementType'                )
                            ( abap = 'GOODSMOVEMENTREASONCODE'          json = 'GoodsMovementReasonCode'          )
                            ( abap = 'GOODSMOVEMENTREFDOCTYPE'          json = 'GoodsMovementRefDocType'          )
                            ( abap = 'RESERVATIONISFINALLYISSUED'       json = 'ReservationIsFinallyIssued'       )
                            ( abap = 'ISCOMPLETELYDELIVERED'            json = 'IsCompletelyDelivered'            )
                            ( abap = 'MATERIALDOCUMENTITEMTEXT'         json = 'MaterialDocumentItemText'         )
                            ( abap = 'ENTRYUNIT'                        json = 'EntryUnit'                        )
                            ( abap = 'QUANTITYINENTRYUNIT'              json = 'QuantityInEntryUnit'     ) ).

    rt_json = /ui2/cl_json=>serialize(  data = ip_data
                                        compress = abap_false
                                        name_mappings = lt_name_map
                                        pretty_name = /ui2/cl_json=>pretty_mode-none ).
  ENDMETHOD.


  METHOD json_data.
    /ui2/cl_json=>deserialize(  EXPORTING   json = ip_json
                                            pretty_name = /ui2/cl_json=>pretty_mode-user_low_case
                                CHANGING    data = ep_data ).
  ENDMETHOD.


  METHOD read.
    if keys is not initial.
        select *
          from zi_pord_conf
           for all entries in @keys
         where SapUuid eq @keys-SapUuid
           and Orderid eq @keys-Orderid
          into table @data(lt_head_data).

        if lt_head_data is not initial.
            result = CORRESPONDING #( lt_head_data ).
        endif.
        free : lt_head_data.
    endif.
  ENDMETHOD.


  METHOD UPDT_PROP.
    types : tt_updt type table for UPDATE zi_pord_conf_item,
            ty_updt type line of tt_updt.

    data : lt_mvt_result type tt_mvt_result,
           ls_mvt_result type ty_mvt_result,
           ls_mvt_tmp_result type ty_mvt_result,
           lt_mvt_tmp_result type tt_mvt_result.

    data: lt_head type standard table of zdt_pord_cf_head,
          ls_head type zdt_pord_cf_head,
          lt_item type standard table of zdt_pord_cf_item,
          ls_item type zdt_pord_cf_item,
          lt_item_btch type standard table of zdt_pord_cf_btch,
          ls_item_btch type zdt_pord_cf_btch,
          lt_updt type tt_updt,
          ls_updt type ty_updt.

    ls_head = ip_head.

    if ls_head is not initial.
        data(lv_user) = cl_abap_context_info=>get_user_technical_name( ).

        select *
          from zdt_pord_cf_item
         where fg_uuid eq @ls_head-sap_uuid
           and orderid eq @ls_head-orderid
           and fgmaterial eq @ls_head-material
           and userid eq @lv_user
          into table @lt_item.

        if lt_item is not initial.
            select *
              from zdt_pord_cf_btch
               for all entries in @lt_item
             where material eq @lt_item-material
               and plant eq @lt_item-plant
               and storagelocation eq @lt_item-storagelocation
               and userid eq @lv_user
              into table @lt_item_btch.

            read table lt_item into ls_item index 1."#EC CI_NOORDER

            case ls_head-ordertype.
                WHEN 'DISM'.
                    READ ENTITIES OF i_ProductionOrdConfirmationTP
                    ENTITY ProductionOrderConfirmation
                    EXECUTE GetGdsMvtProposal
                    FROM VALUE #( ( ConfirmationGroup = ls_item-confirmationgroup
                                    %param-ConfirmationReworkQuantity = ls_head-confirmationquantity    ) )
                    RESULT DATA(lt_movement_result)
                    FAILED DATA(lt_movement_failed)
                    REPORTED DATA(lt_movement_reported).

                    if lt_movement_result is not initial.
                        delete lt_movement_result where %param-GoodsMovementType eq '101'.
                    endif.
                WHEN others.
                    if ls_head-confirmationreworkquantity gt 0.
                        READ ENTITIES OF i_ProductionOrdConfirmationTP
                        ENTITY ProductionOrderConfirmation
                        EXECUTE GetGdsMvtProposal
                        FROM VALUE #( ( ConfirmationGroup = ls_item-confirmationgroup
                                        %param-ConfirmationYieldQuantity = ls_head-confirmationquantity
                                        %param-ConfirmationReworkQuantity = ls_head-confirmationreworkquantity  ) )
                        RESULT lt_movement_result
                        FAILED lt_movement_failed
                        REPORTED lt_movement_reported.
                    else.
                        READ ENTITIES OF i_ProductionOrdConfirmationTP
                        ENTITY ProductionOrderConfirmation
                        EXECUTE GetGdsMvtProposal
                        FROM VALUE #( ( ConfirmationGroup = ls_item-confirmationgroup
                                        %param-ConfirmationYieldQuantity = ls_head-confirmationquantity    ) )
                        RESULT lt_movement_result
                        FAILED lt_movement_failed
                        REPORTED lt_movement_reported.
                    endif.
            endcase.

            if lt_movement_result is not initial.
                loop at lt_movement_result into data(ls_movement_result).
                    if ls_movement_result-%param-GoodsMovementType eq '101'.
                       ls_mvt_result = CORRESPONDING #( ls_movement_result-%param ).
                       append : ls_mvt_result to lt_mvt_result.
                    elseif ls_movement_result-%param-GoodsMovementType eq '261' or ls_movement_result-%param-GoodsMovementType eq '531'.
                         ls_mvt_tmp_result = CORRESPONDING #( ls_movement_result-%param ).
                         append : ls_mvt_tmp_result to lt_mvt_tmp_result.
                    endif.

                    clear : ls_mvt_result, ls_movement_result,ls_mvt_tmp_result.
                endloop.

                if lt_mvt_tmp_result is not initial.
                    data(lt_btch) = zcl_pord_conf=>get_batch( ip_data = lt_mvt_tmp_result ).
                    append lines of lt_mvt_tmp_result to lt_mvt_result.
                endif.

                loop at lt_mvt_result into ls_mvt_result.
                    loop at lt_item into ls_item where material = ls_mvt_result-Material
                                                   and plant    = ls_mvt_result-Plant.
                        ls_item-quantityinentryunit = COND #( WHEN ls_item-ordertype eq 'DISM' and
                                                                   ls_item-material ne ls_item-fgmaterial
                                                              THEN ( ls_mvt_result-QuantityInEntryUnit * -1 )
                                                              ELSE ls_mvt_result-QuantityInEntryUnit ).

*                        select
*                        single *
*                          from I_StockQuantityValueByType "#EC CI_ALL_FIELDS_NEEDED
*                         where Material eq @ls_item-material
*                           and Plant eq @ls_item-plant
*                           and StorageLocation eq @ls_item-storagelocation
*                           and InventoryStockType eq '01'
*                           and ValuationAreaType eq '1'
*                          into @data(ls_mblb).

                        ls_item-availableqty = 0. "Because Its getting recalculated.

                        loop at lt_btch into data(ls_btch) where Material eq ls_mvt_result-Material
                                                             and Plant    eq ls_mvt_result-Plant
                                                             and StorageLocation eq ls_mvt_result-StorageLocation.
                            select
                            single *
                              from I_StockQuantityCurrentValue_2( P_DISPLAYCURRENCY = 'INR' )"#EC CI_ALL_FIELDS_NEEDED
                             where Product eq @ls_btch-Material
                               and Plant eq @ls_btch-Plant
                               and StorageLocation eq @ls_btch-StorageLocation
                               and batch eq @ls_btch-Batch
                               and Supplier eq ''
                               and InventoryStockType eq '01'
                               and ValuationAreaType eq '1'
                              into @data(ls_mblb).

                            ls_item-availableqty = ls_item-availableqty + ls_mblb-MatlWrhsStkQtyInMatlBaseUnit.
                            ls_item-qtyunit = ls_mblb-MaterialBaseUnit.

                            clear : ls_btch, ls_mblb.
                        endloop.
*                        ls_item-availableqty = ls_mblb-MatlWrhsStkQtyInMatlBaseUnit.

                        modify : lt_item from ls_item.
                         clear : ls_item, ls_updt, ls_mblb.
                    endloop.
                    clear : ls_mvt_result.
               endloop.

               loop at lt_item_btch into ls_item_btch.
                   read table lt_btch into ls_btch with key Material = ls_item_btch-material
                                                            Plant    = ls_item_btch-plant
                                                            Batch    = ls_item_btch-batch.
                   if ls_btch is initial.
                       delete lt_item_btch where material = ls_item_btch-material
                                             and Plant    = ls_item_btch-plant
                                             and Batch    = ls_item_btch-batch.
                   endif.
                   clear : ls_btch,ls_item_btch.
               endloop.

               loop at lt_btch into ls_btch.
                    loop at lt_item_btch into ls_item_btch where material = ls_btch-Material
                                                             and plant    = ls_btch-Plant
                                                             and storagelocation = ls_btch-StorageLocation
                                                             and batch = ls_btch-Batch.
                        ls_item_btch-quantityinentryunit = COND #( WHEN ls_item_btch-ordertype eq 'DISM' and
                                                                        ls_item_btch-material ne ls_item_btch-fgmaterial
                                                                   THEN ( ls_btch-QuantityInEntryUnit * -1 )
                                                                   ELSE ls_btch-QuantityInEntryUnit ).

                        select
                        single *
                          from I_StockQuantityCurrentValue_2( P_DISPLAYCURRENCY = 'INR' )"#EC CI_ALL_FIELDS_NEEDED
                         where Product eq @ls_item_btch-material
                           and Plant eq @ls_item_btch-plant
                           and StorageLocation eq @ls_item_btch-storagelocation
                           and Batch    eq @ls_item_btch-batch
                           and Supplier eq ''
                           and InventoryStockType eq '01'
                           and ValuationAreaType eq '1'
                          into @data(ls_mblb_btch).

                        ls_item_btch-availableqty = ls_mblb_btch-MatlWrhsStkQtyInMatlBaseUnit.

                        modify : lt_item_btch from ls_item_btch.
                         clear : ls_item_btch, ls_mblb_btch.
                    endloop.
                    clear : ls_btch.
                endloop.
                ep_item = CORRESPONDING #( lt_item ).
                ep_btch = CORRESPONDING #( lt_item_btch ).
            endif.
        endif.
    endif.

    free : lt_item, ls_item, lt_updt, ls_updt, lt_mvt_result, lt_mvt_tmp_result, lt_btch,
           lt_item_btch, ls_item_btch,lt_movement_result, lt_movement_failed, lt_movement_reported.

  ENDMETHOD.


  METHOD IF_SADL_EXIT_CALC_ELEMENT_READ~CALCULATE.
    data : lt_tabl_read_item type tt_tabl_read_item.

    lt_tabl_read_item = CORRESPONDING #( it_original_data ).

    if lt_tabl_read_item is not initial.
        loop at lt_tabl_read_item into data(ls_tabl_read_item).
            select
            single *
              from zdt_pord_cf_item "#EC CI_NOORDER
             where sap_uuid eq @ls_tabl_read_item-SapUuid
               and sr_no eq @ls_tabl_read_item-SrNo
               and orderid eq @ls_tabl_read_item-Orderid
               and orderitem eq @ls_tabl_read_item-Orderitem
               and material eq @ls_tabl_read_item-Material
              into @data(ls_item).

            if ls_item is not initial.
                select
                single *
                  from I_StockQuantityCurrentValue_2( P_DISPLAYCURRENCY = 'INR' )
                 where Product eq @ls_item-material
                   and Plant eq @ls_item-plant
                   and StorageLocation eq @ls_item-storagelocation
                   and Supplier eq ''
                   and InventoryStockType eq '01'
                   and ValuationAreaType eq '1'
                  into @data(ls_mblb).

                ls_tabl_read_item-Quantityinentryunit = ls_item-quantityinentryunit.
                ls_tabl_read_item-CompQty = ls_item-quantityinentryunit.

                if ls_mblb is not initial.
                    ls_tabl_read_item-Availableqty = ls_mblb-MatlWrhsStkQtyInMatlBaseUnit.
                    ls_tabl_read_item-UnrsQty = ls_mblb-MatlWrhsStkQtyInMatlBaseUnit.
                endif.

                modify : lt_tabl_read_item from ls_tabl_read_item.
                 clear : ls_tabl_read_item.
            endif.

            clear : ls_tabl_read_item, ls_mblb, ls_item.
        endloop.

        ct_calculated_data = CORRESPONDING #( lt_tabl_read_item ).
    endif.
  ENDMETHOD.


  METHOD IF_SADL_EXIT_CALC_ELEMENT_READ~GET_CALCULATION_INFO.

  ENDMETHOD.


  METHOD CONV_DATE.
    data:  lv_tims type timestamp,
           lv_epoch_ms_p TYPE p length 16 decimals 0,
           lv_epoch_ms_e TYPE p length 16 decimals 0.

    GET TIME STAMP FIELD lv_tims.

    TRY.

        call method cl_abap_tstmp=>systemtstmp_syst2utc
          EXPORTING
            syst_date       = ip_date
            syst_time       = cl_abap_context_info=>get_system_time( )
*            pendantic_check = ' '
          IMPORTING
            utc_tstmp       = data(lv_utc_tims).

        call method cl_abap_tstmp=>subtract
          EXPORTING
            tstmp1 = lv_utc_tims
            tstmp2 = cl_abap_tstmp=>unix_zero
          RECEIVING
            r_secs = data(lv_msec_p).

      CATCH cx_parameter_invalid_type into data(lx_invalid_type).
        data(exception_message) = cl_message_helper=>get_latest_t100_exception( lx_invalid_type )->if_message~get_longtext( ).
      CATCH cx_parameter_invalid_range into data(lx_invalid_range).
        exception_message = cl_message_helper=>get_latest_t100_exception( lx_invalid_range )->if_message~get_longtext( ).
      CATCH cx_abap_context_info_error into data(lx_info_error).
        exception_message = cl_message_helper=>get_latest_t100_exception( lx_info_error )->if_message~get_longtext( ).
        "handle exception
    ENDTRY.

    lv_epoch_ms_p = lv_msec_p * 1000.

    ep_pdate = |/Date({ lv_epoch_ms_p })/|.

    data(lv_cnv_time) = cl_abap_context_info=>get_system_time( ).

    ep_ptime = |PT{ lv_cnv_time(2) }H{ lv_cnv_time+2(2) }M{ lv_cnv_time+4(2) }S|.

    clear : lv_tims, lv_cnv_time, lv_utc_tims, lv_epoch_ms_e, lv_epoch_ms_p.
  ENDMETHOD.


  METHOD UPDT_QUAN.
    types : tt_updt type table for UPDATE zi_pord_conf_item,
            ty_updt type line of tt_updt.

    data: lt_head type standard table of zdt_pord_cf_head,
          ls_head type zdt_pord_cf_head,
          lt_item type standard table of zdt_pord_cf_item,
          ls_item type zdt_pord_cf_item,
          lt_updt type tt_updt,
          ls_updt type ty_updt.

    lt_item = ip_item.

    if lt_item is not initial.
        loop at lt_item into ls_item.
            select
            single *
              from I_StockQuantityCurrentValue_2( P_DISPLAYCURRENCY = 'INR' )
             where Product eq @ls_item-material
               and Plant eq @ls_item-plant
               and StorageLocation eq @ls_item-storagelocation
               and Supplier eq ''
               and InventoryStockType eq '01'
               and ValuationAreaType eq '1'
              into @data(ls_mblb).

            ls_updt-SapUuid = ls_item-sap_uuid.
            ls_updt-SrNo = ls_item-sr_no.
            ls_updt-Orderid = ls_item-orderid.
            ls_updt-Orderitem = ls_item-orderitem.
            ls_updt-Material = ls_item-material.

            if ls_mblb is not initial.
                if ls_mblb-MatlWrhsStkQtyInMatlBaseUnit gt 0.
                    ls_updt-Availableqty = ls_mblb-MatlWrhsStkQtyInMatlBaseUnit.
                    ls_item-availableqty = ls_mblb-MatlWrhsStkQtyInMatlBaseUnit.

                    ls_updt-%control-Availableqty = if_abap_behv=>mk-on.

                    append : ls_updt to lt_updt.

                    MODIFY ENTITIES OF ZI_PORD_CONF ##EML_IN_LOOP_OK
                    ENTITY zi_pord_conf_item
                    UPDATE FROM lt_updt
                    FAILED DATA(lt_updt_failed)
                    REPORTED DATA(lt_updt_reported).
                endif.
            endif.
            clear : ls_item, ls_mblb, ls_updt.
             free : lt_updt.
        endloop.
    endif.

    rt_item = lt_item.

    free : ls_item, ls_mblb, ls_updt, lt_updt, lt_item.
  ENDMETHOD.


  METHOD CHCK_COMP.
    data : lt_check_mat type tt_check_mat.

    select
    single ProductionOrder,
           ProductionOrderType
      from I_ProductionOrder
     where ProductionOrder eq @ip_aufnr
      into @data(ls_pord_dat).

    READ ENTITIES OF i_productionordertp
    ENTITY ProductionOrder
    BY \_Component
    ALL FIELDS WITH VALUE #( ( %key-ProductionOrder = ip_aufnr ) )
    RESULT DATA(lt_comp_result)
    FAILED DATA(lt_comp_failed)
    REPORTED DATA(lt_comp_reported).

    READ ENTITIES OF i_productionordertp
    ENTITY ProductionOrder
    BY \_Operation
    ALL FIELDS WITH VALUE #( ( ProductionOrder = ip_aufnr ) )
    RESULT   DATA(lt_opr_result)
    FAILED   DATA(lt_opr_failed)
    REPORTED DATA(lt_opr_reported).

    sort lt_opr_result DESCENDING by ProductionOrderOperation.
    read table lt_opr_result into data(ls_opr_result) index 1.
    delete lt_opr_result where ProductionOrderOperation ne ls_opr_result-ProductionOrderOperation.

    READ ENTITIES OF i_ProductionOrdConfirmationTP
    ENTITY ProductionOrderConfirmation
    EXECUTE GetConfProposal
    FROM VALUE #( ( %param-OrderID = lt_opr_result[ 1 ]-ProductionOrder %param-OrderOperation = lt_opr_result[ 1 ]-ProductionOrderOperation %param-Sequence = lt_opr_result[ 1 ]-ProductionOrderSequence ) )
    RESULT DATA(res_confprop)
    FAILED DATA(fail_confprop)
    REPORTED DATA(rpt_confprop).

    if res_confprop is not initial.
        loop at res_confprop into data(ls_confprop).
            case ls_pord_dat-ProductionOrderType.
                WHEN 'DISM'.
                    READ ENTITIES OF i_ProductionOrdConfirmationTP  ##EML_IN_LOOP_OK
                    ENTITY ProductionOrderConfirmation
                    EXECUTE GetGdsMvtProposal
                    FROM VALUE #( ( ConfirmationGroup = ls_confprop-ConfirmationGroup
                                    %param-ConfirmationReworkQuantity = ls_confprop-%param-ConfirmationYieldQuantity    ) )
                    RESULT DATA(lt_movement_result)
                    FAILED DATA(lt_movement_failed)
                    REPORTED DATA(lt_movement_reported).

                    if lt_movement_result is not initial.
                        delete lt_movement_result where %param-GoodsMovementType eq '101'.
                    endif.
                WHEN 'REWK'.
                    READ ENTITIES OF i_ProductionOrdConfirmationTP  ##EML_IN_LOOP_OK
                    ENTITY ProductionOrderConfirmation
                    EXECUTE GetGdsMvtProposal
                    FROM VALUE #( ( ConfirmationGroup = ls_confprop-ConfirmationGroup
                                    %param-ConfirmationYieldQuantity = ls_confprop-%param-ConfirmationYieldQuantity  ) )
                    RESULT lt_movement_result
                    FAILED lt_movement_failed
                    REPORTED lt_movement_reported.
                WHEN others.
                    if ls_confprop-%param-ConfirmationReworkQuantity gt 0.
                        READ ENTITIES OF i_ProductionOrdConfirmationTP  ##EML_IN_LOOP_OK
                        ENTITY ProductionOrderConfirmation
                        EXECUTE GetGdsMvtProposal
                        FROM VALUE #( ( ConfirmationGroup = ls_confprop-ConfirmationGroup
                                        %param-ConfirmationYieldQuantity = ls_confprop-%param-ConfirmationYieldQuantity
                                        %param-ConfirmationReworkQuantity = ls_confprop-%param-ConfirmationReworkQuantity    ) )
                        RESULT lt_movement_result
                        FAILED lt_movement_failed
                        REPORTED lt_movement_reported.
                    elseif ls_confprop-%param-ConfirmationReworkQuantity eq 0.
                        READ ENTITIES OF i_ProductionOrdConfirmationTP  ##EML_IN_LOOP_OK
                        ENTITY ProductionOrderConfirmation
                        EXECUTE GetGdsMvtProposal
                        FROM VALUE #( ( ConfirmationGroup = ls_confprop-ConfirmationGroup
                                        %param-ConfirmationYieldQuantity = ls_confprop-%param-ConfirmationYieldQuantity    ) )
                        RESULT lt_movement_result
                        FAILED lt_movement_failed
                        REPORTED lt_movement_reported.
                    endif.
            endcase.
        endloop.

        if lt_movement_result is not initial and lt_comp_result is not initial.
            delete lt_movement_result where %param-GoodsMovementType eq '101'.

            data(lv_comp) = lines( lt_comp_result ).
            data(lv_gmvt) = lines( lt_movement_result ).

            if lv_comp ne lv_gmvt.
                loop at lt_comp_result into data(ls_comp_result).
                    read table lt_movement_result into data(ls_movement_result) with key %param-Material = ls_comp_result-Material.
                    if ls_movement_result is initial.
                        rt_comp = VALUE #( ( stats = 'X' compo = ls_comp_result-Material ) ).
                    endif.
                    clear : ls_movement_result, ls_comp_result.
                endloop.
            endif.
        endif.
    endif.
    free : lv_comp, lv_gmvt, lt_comp_result, lt_movement_result, res_confprop, lt_opr_result.
  ENDMETHOD.


  METHOD GET_BATCH.
    DATA : ls_data type ty_mvt_result,
           lt_data type tt_mvt_result,
           ls_btch type ty_mvt_result,
           lt_btch type tt_mvt_result.

    data : lv_bquan type menge_d,
           lv_blqty type menge_d,
           lv_cnqty type menge_d.


    lt_data = CORRESPONDING #( ip_data ).

    if lt_data is not initial.

        select Product,
               Plant,
               IsBatchManagementRequired
          from I_ProductPlantBasic
           FOR ALL ENTRIES IN @lt_data
         where Product eq @lt_data-Material
           and Plant   eq @lt_data-Plant
           and IsMarkedForDeletion eq ''
          into table @data(lt_marc).

        select *
          from zi_pord_batch_stock
           for all entries in @lt_data
         where Material eq @lt_data-Material
           and Plant    eq @lt_data-Plant
           and StorageLocation eq @lt_data-StorageLocation
           and Batch is not initial
           and TotalStock gt 0
          into table @data(lt_chrg).

      sort lt_chrg by Material Plant StorageLocation batch ASCENDING.

      loop at lt_data into ls_data.
        read table lt_marc into data(ls_marc) with key Product = ls_data-Material
                                                       Plant   = ls_data-Plant.
        read table lt_chrg into data(ls_csloc) with key Material = ls_data-Material
                                                        Plant = ls_data-Plant
                                                        StorageLocation = ls_data-StorageLocation.
          if ls_marc-IsBatchManagementRequired = 'X'.
             lv_bquan = ls_data-QuantityInEntryUnit.
              if lt_chrg is not initial.
                 if ls_csloc is not initial.
                     if lv_bquan gt 0.
                        lv_blqty = lv_bquan.
                        loop at lt_chrg into data(ls_chrg) where Material = ls_data-Material.
                            if lv_blqty gt 0.
                               ls_btch       = CORRESPONDING #( ls_data ).
                               ls_btch-Batch = ls_chrg-Batch.
                               ls_btch-QuantityInEntryUnit = COND #( WHEN lv_blqty lt ls_chrg-TotalStock THEN lv_blqty
                                                                     ELSE ls_chrg-TotalStock ).
                               lv_blqty = lv_blqty - ls_btch-QuantityInEntryUnit.
                               append : ls_btch to lt_btch.
                            endif.
                            clear : ls_chrg,ls_btch.
                        endloop.
                      endif.
                  elseif ls_csloc is initial.
                    ls_btch  = CORRESPONDING #( ls_data ).
                    append : ls_btch to lt_btch.
                  endif.
              endif.
          else.
               ls_btch  = CORRESPONDING #( ls_data ).
               append : ls_btch to lt_btch.
          endif.

          clear : ls_data,lv_bquan,lv_blqty,ls_marc, ls_csloc.
      endloop.




      if lt_btch is not initial.
         rt_batch = CORRESPONDING #( lt_btch ).
      endif.
    endif.
    free : lt_btch,lt_chrg,lt_data, lt_marc.
  ENDMETHOD.
ENDCLASS.
