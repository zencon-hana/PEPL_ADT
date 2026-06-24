CLASS zcl_mdoc_cret DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    TYPES : tt_map_early  TYPE RESPONSE FOR MAPPED EARLY zi_mdoc_cret,
            tt_fail_early TYPE RESPONSE FOR FAILED EARLY zi_mdoc_cret,
            tt_rept_early TYPE RESPONSE FOR REPORTED EARLY zi_mdoc_cret.

    TYPES : tt_keys_getm TYPE TABLE FOR ACTION IMPORT zi_mdoc_cret~getmdn,
            tt_keys_post TYPE TABLE FOR ACTION IMPORT zi_mdoc_cret~postgr,
            tt_rslt_post TYPE TABLE FOR ACTION RESULT zi_mdoc_cret~postgr,
            tt_keys_rbom type table for action import zi_mdoc_cret~recalculatebom.

    types : ty_gr_cret type zdt_gr_cret,
            tt_gr_cret type standard table of zdt_gr_cret with default key,
            ty_gr_bom type zdt_gr_bom,
            tt_gr_bom type standard table of zdt_gr_bom with default key,
            ty_mdnno   TYPE c LENGTH 10.

     types : begin of ty_cqty,
                material type matnr,
                req_qty type menge_d,
                avl_qty type menge_d,
             end of ty_cqty,
             tt_cqty type standard table of ty_cqty with default key.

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

    TYPES : BEGIN OF ty_deep.
              INCLUDE TYPE zsc_mdoc_cret=>tys_a_material_document_head_2.
    TYPES :   to_material_document_item TYPE STANDARD TABLE OF zsc_mdoc_cret=>tys_a_material_document_item_t WITH NON-UNIQUE DEFAULT KEY,
            END OF ty_deep.

    TYPES: BEGIN OF ty_mes,
             lang  TYPE string,
             value TYPE string,
           END OF ty_mes.

    TYPES: BEGIN OF ty_application,
             component_id    TYPE string,
             service_namespace TYPE string,
             service_id      TYPE string,
             service_version   TYPE string,
           END OF ty_application.

    TYPES: BEGIN OF ty_error_resolution,
             sap_transaction TYPE string,
             sap_note        TYPE string,
           END OF ty_error_resolution.

    TYPES: BEGIN OF ty_errordetail,
             contentid    TYPE string,
             code         TYPE string,
             message      TYPE string,
             longtext_url TYPE string,
             propertyref  TYPE string,
             severity     TYPE string,
             transition   TYPE abap_bool,
             target       TYPE string,
           END OF ty_errordetail.

    TYPES: BEGIN OF ty_innererror,
             application     TYPE ty_application,
             transactionid   TYPE string,
             timestamp       TYPE string,
             error_resolution TYPE ty_error_resolution,
             errordetails    TYPE TABLE OF ty_errordetail with default key,
           END OF ty_innererror.

    TYPES: BEGIN OF ty_error,
             code    TYPE string,
             message TYPE ty_mes,
             innererror TYPE ty_innererror,
           END OF ty_error.

    TYPES: BEGIN OF ty_json_error,
             error TYPE ty_error,
           END OF ty_json_error.

    TYPES: BEGIN OF ty_mdoc,
             mblnr TYPE I_MaterialDocumentHeader_2-MaterialDocument,
             mjahr TYPE I_MaterialDocumentHeader_2-MaterialDocumentYear,
           END OF ty_mdoc.

    TYPES : ty_head      TYPE zsc_mdoc_cret=>tys_a_material_document_head_2,
            ty_item      TYPE zsc_mdoc_cret=>tys_a_material_document_item_t,
            tt_item      TYPE STANDARD TABLE OF zsc_mdoc_cret=>tys_a_material_document_item_t  WITH DEFAULT KEY.

    types : tt_range_month type range of budat,
            ty_main_enty   type zi_mdoc_cret,
            tt_main_enty   type standard table of zi_mdoc_cret with default key.

    TYPES : BEGIN OF ty_keys,
                mdnno TYPE c LENGTH 10,
                gatno TYPE c LENGTH 10,
            END OF ty_keys.

    TYPES : ty_matnr type c length 18,
            ty_werks type c length 4,
            ty_lifnr type c length 10,
            ty_dctyp type c length 3.

    types : begin of ty_bom_input,
                fgmat type matnr,
                plant type werks_d,
            end of ty_bom_input.

    types : ty_bom_table type d_billofmaterialexplodebomr,
            tt_bom_table type standard table of d_billofmaterialexplodebomr with default key.

    DATA : wa_keys TYPE ty_keys,
           it_keys TYPE STANDARD TABLE OF ty_keys.


    CLASS-DATA: ls_mkpf    TYPE ty_head,
                lt_mseg    TYPE tt_item,
                wa_deep    TYPE ty_deep,
                ls_message TYPE zdt_message.

    CLASS-DATA : lv_uname TYPE string,
                 lv_passd TYPE string.

    CLASS-DATA:
      lt_business_data TYPE TABLE OF zsc_mdoc_cret=>tys_a_material_document_head_2,
      ls_business_data TYPE zsc_mdoc_cret=>tys_a_material_document_head_2,
      ls_head_data     TYPE zsc_mdoc_cret=>tys_a_material_document_head_2,
      ls_item_data     TYPE zsc_mdoc_cret=>tys_a_material_document_item_t,
      lo_http_client   TYPE REF TO if_web_http_client,
      lo_client_proxy  TYPE REF TO /iwbep/if_cp_client_proxy,
      mo_client_proxy  TYPE REF TO /iwbep/if_cp_client_proxy,
      lo_request_mdoc  TYPE REF TO /iwbep/if_cp_request_create,
      lo_response_mdoc TYPE REF TO /iwbep/if_cp_response_create,
      ls_entity_key    TYPE zsc_mdoc_cret=>tys_a_material_document_head_2.

    CLASS-DATA : ls_head        TYPE ty_head,
                 lt_item         TYPE tt_item,
                 wa_data          TYPE ty_head,
                 wa_mkpf          TYPE ty_head,
                 lt_property      TYPE STANDARD TABLE OF string,
                 lt_deep_property TYPE STANDARD TABLE OF string,
                 wa_mdoc          type ty_mdoc,
                 it_mdoc          type STANDARD TABLE OF ty_mdoc with default key.


    METHODS : getmdn    IMPORTING   keys     TYPE tt_keys_getm
                        exporting   ep_tabl  type tt_gr_cret
                                    ep_bom   type tt_gr_bom
                         CHANGING   mapped   TYPE tt_map_early
                                    failed   TYPE tt_fail_early
                                    reported TYPE tt_rept_early,

              postgr    IMPORTING   keys     TYPE tt_keys_post
                        EXPORTING   ep_tabl  TYPE tt_gr_cret
                                    error    type string_table
                                    err_tab  type tt_message
                         CHANGING   result   TYPE tt_rslt_post
                                    mapped   TYPE tt_map_early
                                    failed   TYPE tt_fail_early
                                    reported TYPE tt_rept_early,

              recalculatebom    importing   keys        type    tt_keys_rbom
                                EXPORTING   ep_tabl     type    tt_gr_cret
                                changing    mapped      type    tt_map_early
                                            failed      type    tt_fail_early
                                            reported    type    tt_rept_early.

 CLASS-METHODS : post_mdoc      IMPORTING   ip_deep        TYPE ty_deep
                                            ip_mdnno       TYPE ty_mdnno OPTIONAL
                                exporting   ep_data        TYPE zsc_mdoc_cret=>tys_a_material_document_head_2
                                            ep_msg         type string_table
                                            ep_err_tab     type tt_message
                                            ep_eror        type string,

                  get_error_message importing ip_data type string
                                    exporting ep_message type string_table
                                              ep_mes_tab type tt_message,
                  get_uuid RETURNING VALUE(rt_uuid) TYPE sysuuid_x16,

                  time_out importing ip_gtime type abp_creation_tstmpl
                           returning value(rt_flag) type string,

                  check_bom importing ip_tabl type ty_main_enty
                            returning value(rt_flag) type string,

                  get_bom importing ip_data type ty_gr_cret
                                    ip_dctyp type ty_dctyp optional
                          returning value(rt_tabl) type tt_gr_bom,
                  get_bom_data importing ip_data type ty_bom_input
                               returning value(rt_data) type tt_bom_table,
                  check_mcnl importing ip_mblnr type mblnr
                                       ip_mjahr type mjahr
                             returning value(rt_flag) type string,
                  get_dupl_gr_tabl  importing   ip_data type ty_gr_cret
                                     exporting  ep_mblnr type mblnr
                                                ep_xblnr type string, "This is to Check Duplicate GR from Place holder Table
                  get_fiscal_dates  IMPORTING   ip_zxdat TYPE budat
                                    EXPORTING   ep_fdate TYPE budat
                                                ep_ldate TYPE budat,
                  get_unit importing ip_unit type meins optional
                           returning value(rt_unit) type meins.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
     CLASS-METHODS : json_data   IMPORTING ip_json TYPE string
                                 CHANGING  ep_data TYPE ty_json_error,
                     get_month_dates importing ip_sydate type d
                                     returning value(rt_date) type tt_range_month,
                     get_soqty importing ip_ebeln type ebeln
                                         ip_ebelp type ebelp
                               RETURNING VALUE(rt_soqty) type menge_d,
                     get_mat_text importing ip_matnr type ty_matnr
                                  returning value(rt_text) type txz01.
ENDCLASS.



CLASS ZCL_MDOC_CRET IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
  ENDMETHOD.


  METHOD getmdn.

    DATA : wa_gr TYPE ty_gr_cret,
           it_gr TYPE tt_gr_cret,
           ls_bom_data type ty_gr_bom,
           lt_bom_data type tt_gr_bom.

    data : lv_factor type p length 13 decimals 3.

       free : it_keys.

       if keys is not initial.
          loop at keys into data(ls_keys).
            wa_keys-gatno = ls_keys-%param-gatno.
            wa_keys-mdnno = ls_keys-%param-mdnno.

            append : wa_keys to it_keys.
             clear : ls_keys, wa_keys.
          endloop.

          read table it_keys into wa_keys index 1.

          if wa_keys-gatno is not initial.
              select *
                from zdt_gate_entry
               where gate_no eq @wa_keys-gatno
                 and stat_ind eq ''
                into table @data(it_gate).

          elseif wa_keys-mdnno is not initial.
              select *
                from zdt_gate_entry
               where mdn_no  eq @wa_keys-mdnno
                 and stat_ind eq ''
                into table @it_gate.
          endif.

          clear : wa_keys.


        IF it_gate IS NOT INITIAL.
          LOOP AT it_gate INTO DATA(wa_gate).

            select
            single SchedulingAgreement,
                   SchedulingAgreementItem,
                   Subcontractor,
                   SupplierIsSubcontractor,
                   PurchasingDocumentItemCategory
              from I_SchedgAgrmtItmTP_2
             where SchedulingAgreement eq @wa_gate-purord_no
               and SchedulingAgreementItem eq @wa_gate-purord_item
*               and SupplierIsSubcontractor eq 'X'
              into @data(ls_vend_sch).

           if ls_vend_sch is not initial.
              SELECT
              single *
                FROM i_schedgagrmtitmapi01
               WHERE schedulingagreement EQ @wa_gate-purord_no
                 AND schedulingagreementitem EQ @wa_gate-purord_item
                 AND Material IS NOT INITIAL
                INTO @DATA(wa_schd).

              if wa_schd is not initial.
                select
                single Product,
                       AlternativeUnit,
                       QuantityNumerator,
                       QuantityDenominator,
                       BaseUnit
                  from I_ProductUnitsOfMeasure
                 where Product eq @wa_schd-Material
                   and AlternativeUnit ne @wa_schd-OrderQuantityUnit
                  into @data(ls_schd_mat).
              endif.

           elseif ls_vend_sch is initial.
                select
                single PurchaseOrder,
                       PurchaseOrderItem,
                       Subcontractor,
                       SupplierIsSubcontractor,
                       PurchaseOrderItemCategory
                  from I_PurchaseOrderItemAPI01
                 where PurchaseOrder eq @wa_gate-purord_no
                   and PurchaseOrderItem eq @wa_gate-purord_item
*                   and SupplierIsSubcontractor eq 'X'
                  into @data(ls_vend_por).

                if ls_vend_por is not initial.
                    SELECT
                    SINGLE *
                      FROM i_purchaseorderitemapi01
                     WHERE purchaseorder EQ @wa_gate-purord_no
                       AND purchaseorderitem EQ @wa_gate-purord_item
                       AND Material IS NOT INITIAL
                      INTO @DATA(wa_pord).

                    if wa_pord is not initial.
                      select
                      single Product,
                             AlternativeUnit,
                             QuantityNumerator,
                             QuantityDenominator,
                             BaseUnit
                        from I_ProductUnitsOfMeasure
                       where Product eq @wa_pord-Material
                         and AlternativeUnit ne @wa_pord-PurchaseOrderQuantityUnit
                        into @data(ls_pord_mat).
                    endif.
                endif.
           endif.

           select
           single Product,
                  IsBatchManagementRequired
             from I_ProductPlantBasic
            where Product eq @wa_gate-material
              and IsBatchManagementRequired eq 'X'
             into @data(ls_batch).

           select
           single Product,
                  ExternalProductGroup
             from I_Product
            where Product eq @wa_gate-material
             into @data(ls_extgrp).

            if ls_schd_mat is not initial.
               data(lv_unit_flag) = COND #( WHEN ls_schd_mat-BaseUnit ne ls_schd_mat-AlternativeUnit THEN 'X'
                                            ELSE '' ).

               data(lv_unit) = ls_schd_mat-AlternativeUnit.

               lv_factor = COND #( WHEN wa_gate-del_note_unit eq ls_schd_mat-AlternativeUnit THEN ( ls_schd_mat-QuantityNumerator / ls_schd_mat-QuantityDenominator )
                                   ELSE COND #( WHEN wa_gate-del_note_unit eq ls_schd_mat-BaseUnit THEN ( ls_schd_mat-QuantityDenominator / ls_schd_mat-QuantityNumerator ) ) ).

            elseif ls_pord_mat is not initial.
               lv_unit_flag = COND #( WHEN ls_pord_mat-BaseUnit ne ls_pord_mat-AlternativeUnit THEN 'X'
                                      ELSE '' ).

               lv_unit = ls_pord_mat-AlternativeUnit.

               lv_factor = COND #( WHEN wa_gate-del_note_unit eq ls_pord_mat-AlternativeUnit THEN ( ls_pord_mat-QuantityNumerator / ls_pord_mat-QuantityDenominator )
                                   ELSE COND #( WHEN wa_gate-del_note_unit eq ls_pord_mat-BaseUnit THEN ( ls_pord_mat-QuantityDenominator / ls_pord_mat-QuantityNumerator ) ) ).
            endif.

            wa_gr-sap_uuid              = zcl_mdoc_cret=>get_uuid( ).
            wa_gr-gate_no               = wa_gate-gate_no.
            wa_gr-mdn_no                = wa_gate-mdn_no.
            wa_gr-gate_cret_at          = wa_gate-created_at.
            wa_gr-created_by            = cl_abap_context_info=>get_user_technical_name( ).
            wa_gr-display_by            = cl_abap_context_info=>get_user_technical_name( ).
*            GET TIME STAMP FIELD wa_gr-created_at.
            wa_gr-vendor_no             = wa_gate-vend_no.
            wa_gr-material              = wa_gate-material.
            wa_gr-mat_grp               = ls_extgrp-ExternalProductGroup.
            wa_gr-item_cat              = COND #( WHEN ls_vend_por is not initial THEN ls_vend_por-PurchaseOrderItemCategory
                                                  ELSE COND #( WHEN ls_vend_sch is not initial THEN ls_vend_sch-PurchasingDocumentItemCategory
                                                               ELSE '' ) ).
            wa_gr-purord_no             = wa_gate-purord_no.
            wa_gr-purord_item           = wa_gate-purord_item.
            wa_gr-comp_code             = wa_gate-comp_code.
            wa_gr-plant                 = wa_gate-plant.
            wa_gr-str_loc               = wa_gate-str_loc.
            wa_gr-sch_open_qty          = zcl_mdoc_cret=>get_soqty( ip_ebeln = wa_gr-purord_no ip_ebelp = wa_gr-purord_item ).
            wa_gr-actual_qty            = wa_gate-del_note_qty.
            wa_gr-quantity              = ''.
            wa_gr-unit                  = COND #( WHEN wa_schd is not initial THEN wa_schd-OrderQuantityUnit
                                                  ELSE COND #( WHEN wa_pord is not initial THEN wa_pord-PurchaseOrderQuantityUnit ) ). "wa_gate-del_note_unit.
            wa_gr-qty_alt_unit          = COND #( WHEN lv_unit_flag eq 'X' THEN ( wa_gr-actual_qty * lv_factor )
                                                  ELSE '' ).
            wa_gr-qty_alt_unit          = CEIL( wa_gr-qty_alt_unit ).

            wa_gr-alt_unit              = COND #( WHEN lv_unit_flag eq 'X' THEN lv_unit
                                                  ELSE wa_gr-unit ).
            wa_gr-factor                = lv_factor.
            wa_gr-del_note_qty          = wa_gate-del_note_qty.
            wa_gr-del_note_unit         = wa_gate-del_note_unit.
            wa_gr-dir_ind               = wa_gate-dir_ind.
            wa_gr-mat_text              = wa_gate-mat_text.
            wa_gr-vend_inv_no           = wa_gate-vend_inv_no.
            wa_gr-vend_inv_date         = wa_gate-vend_inv_dt.
            wa_gr-vehicle_no            = wa_gate-vehicle_no.
            wa_gr-matdoc_no             = wa_gate-matdoc_no.
            wa_gr-matdoc_yr             = wa_gate-matdoc_yr.
            wa_gr-cust_mat_code         = wa_gate-cust_mat_code.
            wa_gr-vend_name             = wa_gate-vend_name.
            wa_gr-stat_ind              = wa_gate-stat_ind.
            wa_gr-reason_code           = wa_gate-reason_code.
            wa_gr-matdoc_item           = wa_gate-matdoc_item.
            wa_gr-category              = wa_gate-gate_cat.
            wa_gr-conf_id               = wa_gate-conf_id.
            if wa_gr-matdoc_no is not initial.
                data(lv_flag) = zcl_mdoc_cret=>check_mcnl( ip_mblnr = wa_gr-matdoc_no ip_mjahr = CONV #( wa_gr-matdoc_yr ) ).

                if lv_flag eq 'X'.
                    wa_gr-matdoc_no             = space.
                    wa_gr-matdoc_yr             = space.
                    wa_gr-matdoc_item           = space.
                endif.
            endif.

            if ls_vend_sch is not initial.
                if ls_vend_sch-PurchasingDocumentItemCategory eq 3.
                    data(lt_bom) = zcl_mdoc_cret=>get_bom(  ip_data  = wa_gr  ip_dctyp = 'SCH' ).
                endif.
            elseif ls_vend_por is not initial.
                if ls_vend_por-PurchaseOrderItemCategory eq 3.
                    lt_bom = zcl_mdoc_cret=>get_bom(  ip_data  = wa_gr  ip_dctyp = 'POR' ).
                endif.
            endif.

            if lt_bom is not initial.
                APPEND LINES OF lt_bom to ep_bom.
            endif.

            append : wa_gr to it_gr.
            clear  : wa_gr,wa_gate, lv_flag, ls_schd_mat, ls_pord_mat, lv_unit_flag, lv_unit, wa_schd, wa_pord.
            free : lt_bom, ls_vend_sch, ls_vend_por, ls_batch.
         ENDLOOP.
         if it_gr is not initial.
            ep_tabl = CORRESPONDING #( it_gr ).
         endif.
        ENDIF.
    endif."if keys not initial
  ENDMETHOD.


  METHOD postgr.
    TYPES : ty_head TYPE zsc_mdoc_cret=>tys_a_material_document_head_2,
            ty_item TYPE zsc_mdoc_cret=>tys_a_material_document_item_t,
            tt_item TYPE STANDARD TABLE OF ty_item WITH DEFAULT KEY.

    DATA : wa_head TYPE ty_head,
           wa_item TYPE ty_item,
           it_item TYPE tt_item,
           wa_ibom type ty_item,
           it_ibom type tt_item,
           wa_resp TYPE ty_head,
           wa_head_ptop type ty_head,
           wa_item_ptop type ty_item,
           it_item_ptop type tt_item,
           gs_message type ty_message,
           gt_message type tt_message.

    data : lv_cnt type i,
           lv_cnt_bom type i,
           lv_lcnt type i,
           lv_plcnt type i,
           lv_cnt_ptop type i,
           lv_lcnt_ptop type i,
           lv_plcnt_ptop type i,
           lv_atime type t,
           lv_matnr type n length 18.

    data(lv_user) = cl_abap_context_info=>get_user_technical_name( ).

    IF keys IS NOT INITIAL.
      SELECT *
        FROM zdt_gr_cret
        FOR ALL ENTRIES IN @keys
        WHERE gate_no EQ @keys-GateNo
          and matdoc_no eq ''
          and display_by eq @lv_user
        INTO TABLE @DATA(it_temp).

      IF it_temp IS NOT INITIAL.

        select *
          from zdt_gr_bom"#EC CI_NO_TRANSFORM
           for all entries in @it_temp
         where fg_uuid eq @it_temp-sap_uuid
           and fgmaterial eq @it_temp-material
          into table @data(lt_bom).

        lv_cnt = 0.
        lv_lcnt = 0.
        lv_plcnt = 0.
        lv_cnt_ptop = 0.
        lv_lcnt_ptop = 0.
        lv_plcnt_ptop = 0.

        data(lv_tims) = cl_abap_context_info=>get_system_time( ).
        lv_atime = 053000.

        loop at it_temp into data(wa_temp).
          call method zcl_mdoc_cret=>get_dupl_gr_tabl
            EXPORTING
              ip_data  = wa_temp
            IMPORTING
              ep_mblnr = data(gv_mblnr)
              ep_xblnr = data(gv_xblnr).

          if gv_mblnr is initial.


                    lv_cnt = lv_cnt + 1.

                    wa_head-document_date = wa_temp-vend_inv_date.
                    try.
                        convert time stamp wa_temp-created_at
                                time zone  cl_abap_context_info=>get_user_time_zone( )
                                into date data(lv_date)
                                     time data(lv_time).

                        catch cx_abap_context_info_error into data(lx_error).
                            data(exception_message) = cl_message_helper=>get_latest_t100_exception( lx_error )->if_message~get_longtext( ).
                        "handle exception
                    endtry.

                    wa_head-posting_date = COND #( WHEN ( lv_tims ge '183000' and lv_tims le '235959' ) THEN ( lv_date + 1 )
                                                   ELSE lv_date ).
                    wa_head-goods_movement_code  = '01'.
                    wa_head-reference_document   = wa_temp-vend_inv_no.
                    wa_head-material_document_header_t =  wa_temp-vehicle_no.
                    wa_item-material                    = wa_temp-material.
                    wa_item-plant                       = wa_temp-plant.
                    wa_item-storage_location            = wa_temp-str_loc.
                    wa_item-goods_movement_type         = '101'.
                    wa_item-supplier                    = wa_temp-vendor_no.
                    wa_item-purchase_order              = wa_temp-purord_no.
                    wa_item-purchase_order_item         = wa_temp-purord_item.
                    wa_item-entry_unit                  = zcl_mdoc_cret=>get_unit( ip_unit = wa_temp-unit ). "zcl_mdoc_cret=>get_unit( ip_unit = wa_temp-del_note_unit ).
                    wa_item-quantity_in_entry_unit      = wa_temp-actual_qty.
                    wa_item-yy1_del_note_qty_mmi        = wa_temp-del_note_qty.
                    wa_item-yy1_del_note_qty_mmit       = zcl_mdoc_cret=>get_unit( ip_unit = wa_temp-del_note_unit ).
                    wa_item-yy1_del_note_qty_mmiu       = zcl_mdoc_cret=>get_unit( ip_unit = wa_temp-del_note_unit ).
                    wa_item-yy1_gate_entry_no_mmi       = wa_temp-gate_no.
                    wa_item-yy1_erfmg_mmi               = wa_temp-qty_alt_unit.
                    wa_item-yy1_erfmg_mmit              = zcl_mdoc_cret=>get_unit( ip_unit = wa_temp-alt_unit ).
                    wa_item-yy1_erfmg_mmiu              = zcl_mdoc_cret=>get_unit( ip_unit = wa_temp-alt_unit ).
                    wa_item-goods_movement_ref_doc_typ  = 'B'.
                    wa_item-material_document_parent_l  = 0.
                    wa_item-material_document_line      = lv_cnt.

                    append : wa_item to it_item.
                     clear : wa_item.

          elseif gv_mblnr is not initial.

            gs_message-msgid = 'ZMCL_MDOC_CRET'.
            gs_message-msgno = '004'.
            gs_message-msgty = 'E'.
            gs_message-msgv1 = gv_mblnr.
            gs_message-msgv2 = gv_xblnr.

            append : gs_message to gt_message.
             clear : gs_message.


          endif.
          clear : gv_mblnr, gv_xblnr.
        endloop.

        lv_cnt_bom = 0.

        if it_item is not initial and lt_bom is not initial.
            lv_cnt_bom = lv_cnt. "This is important to get last count of wa_item.
            loop at it_item into wa_item.
                if lt_bom is not initial.
                    loop at lt_bom into data(ls_bom) where fgmaterial   eq wa_item-material
                                                       and purord_no    eq wa_item-purchase_order
                                                       and purord_item  eq wa_item-purchase_order_item.
                        lv_cnt_bom = lv_cnt_bom + 1.

                        wa_ibom-material                    = ls_bom-material.
                        wa_ibom-plant                       = wa_item-plant.
                        wa_ibom-storage_location            = wa_item-storage_location.
                        wa_ibom-batch                       = ls_bom-batch.
                        wa_ibom-goods_movement_type         = COND #( WHEN ls_bom-bom_qty lt 0 THEN '545'
                                                                      ELSE '543' ).
                        wa_ibom-inventory_special_stock_ty  = 'O'.
                        wa_ibom-supplier                    = wa_item-supplier.
                        wa_ibom-purchase_order              = COND #( WHEN wa_ibom-goods_movement_type eq '543' THEN wa_item-purchase_order
                                                                      ELSE '' ).
                        wa_ibom-purchase_order_item         = COND #( WHEN wa_ibom-goods_movement_type eq '543' THEN wa_item-purchase_order_item
                                                                      ELSE '' ).
                        wa_ibom-entry_unit                  = zcl_mdoc_cret=>get_unit( ip_unit = ls_bom-bom_unit ).
                        wa_ibom-quantity_in_entry_unit      = COND #( WHEN ls_bom-bom_qty lt 0 THEN ( ls_bom-bom_qty * -1 )
                                                                      ELSE ls_bom-bom_qty ).
                        wa_ibom-yy1_gate_entry_no_mmi       = wa_item-yy1_gate_entry_no_mmi.
                        wa_ibom-goods_movement_ref_doc_typ  = ''.
                        wa_ibom-material_document_parent_l = wa_item-material_document_line.
                        wa_ibom-material_document_line = lv_cnt_bom.

                        append : wa_ibom to it_ibom.
                         clear : wa_ibom, ls_bom.
                    endloop.

                    loop at lt_bom into ls_bom where fgmaterial eq wa_item-material
                                                 and bom_qty lt 0.
                        lv_cnt_bom = lv_cnt_bom + 1.

                        wa_ibom-material                    = ls_bom-material.
                        wa_ibom-plant                       = wa_item-plant.
                        wa_ibom-storage_location            = wa_item-storage_location.
                        wa_ibom-batch                       = ls_bom-batch.
                        wa_ibom-goods_movement_type         = COND #( WHEN ls_bom-bom_qty lt 0 THEN '545'
                                                                      ELSE '543' ).
                        wa_ibom-inventory_special_stock_ty  = 'O'.
                        wa_ibom-supplier                    = wa_item-supplier.
                        wa_ibom-purchase_order              = COND #( WHEN wa_ibom-goods_movement_type eq '543' THEN wa_item-purchase_order
                                                                      ELSE '' ).
                        wa_ibom-purchase_order_item         = COND #( WHEN wa_ibom-goods_movement_type eq '543' THEN wa_item-purchase_order_item
                                                                      ELSE '' ).
                        wa_ibom-entry_unit                  = zcl_mdoc_cret=>get_unit( ip_unit = ls_bom-bom_unit ).
                        wa_ibom-quantity_in_entry_unit      = COND #( WHEN ls_bom-bom_qty lt 0 THEN ( ls_bom-bom_qty * -1 )
                                                                      ELSE ls_bom-bom_qty ).
                        wa_ibom-yy1_gate_entry_no_mmi       = wa_item-yy1_gate_entry_no_mmi.
                        wa_ibom-goods_movement_ref_doc_typ  = ''.
                        wa_ibom-material_document_parent_l = wa_item-material_document_line.
                        wa_ibom-material_document_line = lv_cnt_bom.

                        append : wa_ibom to it_ibom.
                         clear : wa_ibom, ls_bom.
                    endloop.
                endif.
            endloop.

            if it_ibom is not initial.
                APPEND LINES OF it_ibom to it_item.
            endif.
        endif.

        if gt_message is not initial.
            err_tab = CORRESPONDING #( gt_message ).
        endif.

        free : gt_message, gs_message.

*-------Clear Count Variables--------*
        lv_cnt = 0.
        lv_lcnt = 0.
        lv_plcnt = 0.
        lv_cnt_ptop = 0.
        lv_lcnt_ptop = 0.
        lv_plcnt_ptop = 0.
*------------------------------------*

        if err_tab is initial.
            wa_deep = CORRESPONDING #( DEEP wa_head ).
            wa_deep-to_material_document_item = CORRESPONDING #( DEEP it_item ).

            if wa_deep is not initial.
                call method zcl_mdoc_cret=>post_mdoc
                  EXPORTING
                    ip_deep    = wa_deep
                  IMPORTING
                    ep_data    = wa_mkpf
                    ep_msg     = data(lt_eror)
                    ep_err_tab = data(lt_etab).
            endif.

            if lt_eror is not initial.
                error = CORRESPONDING #( lt_eror ).
            endif.

            if lt_etab is not initial.
                err_tab = CORRESPONDING #( lt_etab ).
            endif.


              IF wa_mkpf IS NOT INITIAL.
                   wa_mdoc-mblnr = wa_mkpf-material_document.
                   wa_mdoc-mjahr = wa_mkpf-material_document_year.

                    append : wa_mdoc to it_mdoc.
                     clear : wa_mdoc.

                    call method zcl_data_sync=>mdoc_sync
                      EXPORTING
                        ip_mdoc = it_mdoc
                        ip_gate = keys[ 1 ]-GateNo
                      IMPORTING
                        ep_resp = data(lv_gr_resp).

                    select MaterialDocument,
                           MaterialDocumentYear,
                           MaterialDocumentItem,
                           PurchaseOrder,
                           PurchaseOrderItem,
                           GoodsMovementType,
                           Material,
                           Supplier,
                           Plant,
                           Batch
                      from I_MaterialDocumentItem_2
                     where MaterialDocument     = @wa_mkpf-material_document
                       and MaterialDocumentYear = @wa_mkpf-material_document_year
                      into table @data(lt_mseg).

                      loop at it_temp into wa_temp.
                       read table lt_mseg into data(ls_mseg) with key PurchaseOrder     = wa_temp-purord_no
                                                                      PurchaseOrderItem = wa_temp-purord_item
                                                                      Material          = wa_temp-material.
                        wa_temp-matdoc_no   = ls_mseg-MaterialDocument.
                        wa_temp-matdoc_yr   = ls_mseg-MaterialDocumentYear.
                        wa_temp-matdoc_item = ls_mseg-MaterialDocumentItem.
                        wa_temp-batch = ls_mseg-Batch.

                        modify : it_temp from wa_temp.
                         clear : wa_temp,ls_mseg.
                      endloop.

                      loop at lt_mseg into ls_mseg.

                           if ls_mseg-GoodsMovementType ne '101'.
                                call method zcl_data_sync=>mblb_sync
                                  EXPORTING
                                    ip_matnr = ls_mseg-Material
                                    ip_lifnr = ls_mseg-Supplier
                                    ip_werks = ls_mseg-Plant
                                  RECEIVING
                                    rt_resp  = data(lv_mblb_resp).

                           elseif ls_mseg-GoodsMovementType eq '101'.
                                call method zcl_data_sync=>mat_sync
                                  EXPORTING
                                    ip_matnr = ls_mseg-Material
                                    ip_werks = ls_mseg-Plant
                                  RECEIVING
                                    rt_resp  = data(lv_mat_resp).
                           endif.

                           clear : ls_mseg, lv_mblb_resp.
                      endloop.
              ENDIF.

              free : it_mdoc,lt_mseg.

              FREE : it_item, it_ibom.
             CLEAR : wa_head, wa_resp, wa_deep,wa_mkpf.
            ep_tabl = CORRESPONDING #( it_temp ).
        endif.

        READ ENTITIES of ZI_MDOC_CRET
        ENTITY zi_mdoc_cret
        ALL FIELDS WITH CORRESPONDING #( keys )
        RESULT DATA(lt_result).

        if lt_result is not initial.
            result = VALUE #( for ls_result in lt_result ( %key = ls_result-%key
                                                           %param = CORRESPONDING #( DEEP ls_result ) ) ).
        endif.
      ENDIF.
    ENDIF.
    clear : lv_user.
  ENDMETHOD.


  METHOD post_mdoc.
    DATA : lt_head_desc_node TYPE STANDARD TABLE OF string,
           lt_item_desc_node TYPE STANDARD TABLE OF string,
           ls_data           TYPE ty_deep,
           exc               TYPE REF TO cx_abap_context_info_error.
    TRY.
        " Create http client
        CLEAR : ls_business_data, ls_data.

        ls_data = ip_deep.

        SELECT *
          FROM zdt_comm_user
         WHERE uname EQ 'ZVP_USER'
          INTO TABLE @DATA(it_user).                    "#EC CI_NOWHERE

        CLEAR : lv_uname , lv_passd.

        READ TABLE it_user INTO DATA(wa_user) INDEX 1. "#EC CI_NOORDER

        lv_uname = wa_user-uname.
        lv_passd = wa_user-passd.


        DATA(lv_cotx_url) = cl_abap_context_info=>get_system_url( ).
        CONCATENATE 'https://' lv_cotx_url ':443' INTO DATA(lv_url)  .

        DATA(lo_destination) = cl_http_destination_provider=>create_by_url( i_url = lv_url ).
        lo_http_client = cl_web_http_client_manager=>create_by_http_destination( lo_destination ).


        lo_http_client->get_http_request( )->set_authorization_basic(
          EXPORTING
            i_username = lv_uname "zif_cons_var=>c_user-scm_user
            i_password = lv_passd "zif_cons_var=>c_user-scm_pass
        ).

        lo_client_proxy = /iwbep/cl_cp_factory_remote=>create_v2_remote_proxy(
          EXPORTING
             is_proxy_model_key       = VALUE #( repository_id       = 'DEFAULT'
                                                 proxy_model_id      = 'ZSC_MDOC_CRET'
                                                 proxy_model_version = '0001' )
            io_http_client             = lo_http_client
            iv_relative_service_root   = '/sap/opu/odata/sap/API_MATERIAL_DOCUMENT_SRV/' ).

        ASSERT lo_http_client IS BOUND.


* Prepare business data
        " Navigate to the resource and create a request for the create operation
        lo_request_mdoc = lo_client_proxy->create_resource_for_entity_set( 'A_MATERIAL_DOCUMENT_HEADER' )->create_request_for_create( ).

        lt_head_desc_node = VALUE #( ( CONV string( 'DOCUMENT_DATE' ) )
                                     ( CONV string( 'POSTING_DATE' ) )
                                     ( CONV string( 'GOODS_MOVEMENT_CODE' ) )
                                     ( CONV string( 'MATERIAL_DOCUMENT_HEADER_T' ) )
                                     ( CONV string( 'REFERENCE_DOCUMENT' ) )
                                     ( CONV string( 'GOODS_MOVEMENT_CODE' ) ) ).

        lt_item_desc_node = VALUE #( ( CONV string( 'MATERIAL' ) )
                                     ( CONV string( 'PLANT' ) )
                                     ( CONV string( 'STORAGE_LOCATION' ) )
                                     ( CONV string( 'BATCH' ) )
                                     ( CONV string( 'GOODS_MOVEMENT_TYPE' ) )
                                     ( CONV string( 'INVENTORY_SPECIAL_STOCK_TY' ) )
                                     ( CONV string( 'SUPPLIER' ) )
                                     ( CONV string( 'PURCHASE_ORDER' ) )
                                     ( CONV string( 'PURCHASE_ORDER_ITEM' ) )
                                     ( CONV string( 'GOODS_MOVEMENT_REF_DOC_TYP' ) )
                                     ( CONV string( 'ENTRY_UNIT' ) )
                                     ( CONV string( 'QUANTITY_IN_ENTRY_UNIT' ) )
                                     ( CONV string( 'ISSG_OR_RCVG_MATERIAL' ) )
                                     ( CONV string( 'ISSUING_OR_RECEIVING_PLANT' ) )
                                     ( CONV string( 'ISSUING_OR_RECEIVING_STORA' ) )
                                     ( CONV string( 'MATERIAL_DOCUMENT_ITEM_TEX' ) )
                                     ( CONV string( 'MATERIAL_DOCUMENT_PARENT_L' ) )
                                     ( CONV string( 'MATERIAL_DOCUMENT_LINE' ) )
                                     ( CONV string( 'YY1_ERFMG_MMI' ) )
                                     ( CONV string( 'YY1_ERFMG_MMIU' ) )
                                     ( CONV string( 'YY1_GATE_ENTRY_NO_MMI' ) )
                                     ( CONV string( 'YY1_DEL_NOTE_QTY_MMI' ) )
                                     ( CONV string( 'YY1_DEL_NOTE_QTY_MMIU' ) )
                                     ( CONV string( 'YY1_DEL_NOTE_QTY_MMIT' ) )
                                     ( CONV string( 'YY1_ERFMG_MMIT' ) ) ).

        DATA(lo_data_desc_node) = lo_request_mdoc->create_data_descripton_node( ).

        lo_data_desc_node->set_properties( lt_head_desc_node ).

        lo_data_desc_node->add_child( 'TO_MATERIAL_DOCUMENT_ITEM' )->set_properties( lt_item_desc_node ).


        " Set the business data for the created entity
        lo_request_mdoc->set_deep_business_data(
         EXPORTING
           is_business_data            = ls_data
           io_data_description         = lo_data_desc_node ).

        " Execute the request
        lo_response_mdoc = lo_request_mdoc->execute( ).

        " Get the after image
        lo_response_mdoc->get_business_data( IMPORTING es_business_data = ls_business_data ).

      CATCH /iwbep/cx_cp_remote INTO DATA(lx_remote).
        " Handle remote Exception
        " It contains details about the problems of your http(s) connection
        data(exception_message) = cl_message_helper=>get_latest_t100_exception( lx_remote )->if_message~get_longtext( ).

        IF ls_business_data IS INITIAL.
          data(http_scode) = lx_remote->http_status_code.
          if http_scode eq 400.
            data(http_err) = lx_remote->http_error_body.

            call method zcl_mdoc_cret=>get_error_message
              EXPORTING
                ip_data    = http_err
              IMPORTING
                ep_message = data(lt_err_msg)
                ep_mes_tab = data(lt_msg_tab).

            if lt_err_msg is not initial.
                ep_msg = CORRESPONDING #( lt_err_msg ).
            endif.
          endif.
          ep_err_tab = CORRESPONDING #( lt_msg_tab ).
          ep_eror = exception_message.
          clear : http_scode, http_err.
          free : lt_err_msg, lt_msg_tab.
        ELSE.
          IF ls_business_data IS NOT INITIAL.
            ep_data = ls_business_data.
          ENDIF.
        ENDIF.


      CATCH /iwbep/cx_gateway INTO DATA(lx_gateway).
        " Handle Exception
        exception_message = cl_message_helper=>get_latest_t100_exception( lx_gateway )->if_message~get_longtext( ).
        IF ls_business_data IS INITIAL.
          http_scode = lx_remote->http_status_code.
          if http_scode eq 400.
            http_err = lx_remote->http_error_body.
            call method zcl_mdoc_cret=>get_error_message
              EXPORTING
                ip_data    = http_err
              IMPORTING
                ep_message = lt_err_msg
                ep_mes_tab = lt_msg_tab.

            if lt_err_msg is not initial.
                ep_msg = CORRESPONDING #( lt_err_msg ).
            endif.
          endif.
          ep_eror = exception_message.
          ep_err_tab = CORRESPONDING #( lt_msg_tab ).
          clear : http_scode, http_err.
          free : lt_err_msg, lt_msg_tab.
        ELSE.
          IF ls_business_data IS NOT INITIAL.
            ep_data = ls_business_data.
          ENDIF.
        ENDIF.

      CATCH cx_web_http_client_error INTO DATA(lx_web_http_client_error).
        " Handle Exception
        exception_message = cl_message_helper=>get_latest_t100_exception( lx_web_http_client_error )->if_message~get_longtext( ).
        IF ls_business_data IS INITIAL.
          http_scode = lx_remote->http_status_code.
          if http_scode eq 400.
            http_err = lx_remote->http_error_body.
            call method zcl_mdoc_cret=>get_error_message
              EXPORTING
                ip_data    = http_err
              IMPORTING
                ep_message = lt_err_msg
                ep_mes_tab = lt_msg_tab.

            if lt_err_msg is not initial.
                ep_msg = CORRESPONDING #( lt_err_msg ).
            endif.
          endif.
          ep_eror = exception_message.
          ep_err_tab = CORRESPONDING #( lt_msg_tab ).
          clear : http_scode, http_err.
          free : lt_err_msg, lt_msg_tab.
        ELSE.
          IF ls_business_data IS NOT INITIAL.
            ep_data = ls_business_data.
          ENDIF.
        ENDIF.

      CATCH cx_abap_context_info_error INTO exc.
        exception_message = cl_message_helper=>get_latest_t100_exception( exc )->if_message~get_longtext( ).
        ##NO_HANDLER

      CATCH cx_http_dest_provider_error into data(lx_dest).
        ##NO_HANDLER
        exception_message = cl_message_helper=>get_latest_t100_exception( lx_dest )->if_message~get_longtext( ).
        IF ls_business_data IS INITIAL.
          http_scode = lx_remote->http_status_code.
          if http_scode eq 400.
            http_err = lx_remote->http_error_body.
            call method zcl_mdoc_cret=>get_error_message
              EXPORTING
                ip_data    = http_err
              IMPORTING
                ep_message = lt_err_msg
                ep_mes_tab = lt_msg_tab.

            if lt_err_msg is not initial.
                ep_msg = CORRESPONDING #( lt_err_msg ).
            endif.
          endif.
          ep_eror = exception_message.
          ep_err_tab = CORRESPONDING #( lt_msg_tab ).
          clear : http_scode, http_err.
          free : lt_err_msg, lt_msg_tab.
        ELSE.
          IF ls_business_data IS NOT INITIAL.
            ep_data = ls_business_data.
          ENDIF.
        ENDIF.
    ENDTRY.
    FREE : lv_uname, lv_passd, wa_user,it_user, ls_message, lt_err_msg, lt_msg_tab.
  ENDMETHOD.


  METHOD get_error_message.
     data : lt_message type string_table,
            ls_mes_tab type ty_message,
            lt_mes_tab type tt_message,
            wa_error type ty_json_error,
            lv_regex_pattern type string,
            lo_regex type ref to cl_abap_regex,
            lo_match type ref to cl_abap_matcher,
            lv_find type abap_bool.


     if ip_data is not initial.
        call method zcl_mdoc_cret=>json_data
          EXPORTING
            ip_json = ip_data
          CHANGING
            ep_data = wa_error.

        if wa_error is not initial.
            if wa_error-error-innererror-errordetails is not initial.
                loop at wa_error-error-innererror-errordetails into data(ls_error).
                    APPEND : ls_error-message to ep_message.
                    clear : ls_error.
                endloop.

                if sy-batch eq abap_false.
                    loop at wa_error-error-innererror-errordetails into ls_error.
                        TRY.

                            if ls_error-longtext_url CS '%20'.
                                REPLACE ALL OCCURRENCES OF '%20' in ls_error-longtext_url with ` `.
                            endif.

                            if ls_error-longtext_url CS '%2F'.
                                REPLACE ALL OCCURRENCES OF '%2F' in ls_error-longtext_url with '.'.
                            endif.

                            if ls_error-longtext_url CS '%3A'.
                                REPLACE ALL OCCURRENCES OF '%3A' in ls_error-longtext_url with ':'.
                            endif.

                            if ls_error-longtext_url CS '%2C'.
                                REPLACE ALL OCCURRENCES OF '%2C' in ls_error-longtext_url with ','.
                            endif.

                            lv_regex_pattern = |MSGID='([^']*)'|.

                            lo_regex = cl_abap_regex=>create_pcre( pattern  = lv_regex_pattern ).
                            lo_match = lo_regex->create_matcher( text   = ls_error-longtext_url ).

                            lv_find = lo_match->find_next( ).

                            if lv_find eq 'X'.
                                ls_mes_tab-msgty = 'E'.
                                ls_mes_tab-msgid = lo_match->get_submatch( index = 1 ).
                            endif.

                            clear : lv_regex_pattern, lo_regex, lo_match, lv_find.

                            lv_regex_pattern = |MSGNO='([^']*)'|.

                            lo_regex = cl_abap_regex=>create_pcre( pattern  = lv_regex_pattern ).
                            lo_match = lo_regex->create_matcher( text   = ls_error-longtext_url ).

                            lv_find = lo_match->find_next( ).

                            if lv_find eq 'X'.
                                ls_mes_tab-msgno = lo_match->get_submatch( index = 1 ).
                            endif.

                            clear : lv_regex_pattern, lo_regex, lo_match, lv_find.

                            lv_regex_pattern = |MESSAGE_V1='([^']*)'|.

                            lo_regex = cl_abap_regex=>create_pcre( pattern  = lv_regex_pattern ).
                            lo_match = lo_regex->create_matcher( text   = ls_error-longtext_url ).

                            lv_find = lo_match->find_next( ).

                            if lv_find eq 'X'.
                                ls_mes_tab-msgv1 = lo_match->get_submatch( index = 1 ).
                            endif.

                            clear : lv_regex_pattern, lo_regex, lo_match, lv_find.

                            lv_regex_pattern = |MESSAGE_V2='([^']*)'|.

                            lo_regex = cl_abap_regex=>create_pcre( pattern  = lv_regex_pattern ).
                            lo_match = lo_regex->create_matcher( text   = ls_error-longtext_url ).

                            lv_find = lo_match->find_next( ).

                            if lv_find eq 'X'.
                                ls_mes_tab-msgv2 = lo_match->get_submatch( index = 1 ).
                            endif.

                            clear : lv_regex_pattern, lo_regex, lo_match, lv_find.

                            lv_regex_pattern = |MESSAGE_V3='([^']*)'|.

                            lo_regex = cl_abap_regex=>create_pcre( pattern  = lv_regex_pattern ).
                            lo_match = lo_regex->create_matcher( text   = ls_error-longtext_url ).

                            lv_find = lo_match->find_next( ).

                            if lv_find eq 'X'.
                                ls_mes_tab-msgv3 = lo_match->get_submatch( index = 1 ).
                            endif.

                            clear : lv_regex_pattern, lo_regex, lo_match, lv_find.

                            lv_regex_pattern = |MESSAGE_V4='([^']*)'|.

                            lo_regex = cl_abap_regex=>create_pcre( pattern  = lv_regex_pattern ).
                            lo_match = lo_regex->create_matcher( text   = ls_error-longtext_url ).

                            lv_find = lo_match->find_next( ).

                            if lv_find eq 'X'.
                                data(lv_msg3) = lo_match->get_submatch( index = 1 ).

                                split lv_msg3 at '%20' into data(lv_str1) data(lv_str2).
                                CONCATENATE lv_str1 lv_str2 into ls_mes_tab-msgv4 separated by space.
                            endif.

                            clear : lv_regex_pattern, lo_regex, lo_match, lv_msg3, lv_str1, lv_str2.

                            if ls_mes_tab is not initial.
                                append : ls_mes_tab to lt_mes_tab.
                                 clear : ls_mes_tab.
                            endif.

                            CATCH cx_root INTO DATA(lx_regex_error).
                                data(regex_exception) = cl_message_helper=>get_latest_t100_exception( lx_regex_error )->if_message~get_longtext( ).
                        ENDTRY.
                        clear: ls_error.
                    endloop.

                    if lt_mes_tab is not initial.
                        ep_mes_tab = CORRESPONDING #( lt_mes_tab ).
                    endif.

                    free : lt_mes_tab.
                endif.
            else.
                append : | { wa_error-error-message-value } | to ep_message.
                append : | { wa_error-error-code } | to ep_message.
            endif.
            free : wa_error.
        endif.
     endif.
  ENDMETHOD.


  METHOD get_uuid.
    DATA: exc TYPE REF TO cx_uuid_error.
    DATA(getdat_uuid) = cl_uuid_factory=>create_system_uuid( ).

    TRY.
        DATA(uuid_get)    = getdat_uuid->create_uuid_x16( ).

        IF uuid_get IS NOT INITIAL.
          rt_uuid = uuid_get.
        ENDIF.
      CATCH cx_uuid_error INTO exc.
        DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( exc )->if_message~get_longtext( ).
        ##NO_HANDLER
    ENDTRY.
    CLEAR : uuid_get.
  ENDMETHOD.


  METHOD json_data.
    /ui2/cl_json=>deserialize(  EXPORTING   json = ip_json
                                            pretty_name = /ui2/cl_json=>pretty_mode-user_low_case
                                CHANGING    data = ep_data ).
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

        convert time stamp ip_gtime
                time zone cl_abap_context_info=>get_user_time_zone( )
                into date data(lv_gdate)
                     time data(lv_gtime).

      catch cx_abap_context_info_error into data(lx_error).
        data(exception_message) = cl_message_helper=>get_latest_t100_exception( lx_error )->if_message~get_longtext( ).
        "handle exception
    endtry.

    lv_sec1 = ( lv_time(2) * 3600 ) + ( lv_time+2(2) * 60 ) + ( lv_time+4(2) ).

    lv_sec2 = ( lv_gtime(2) * 3600 ) + ( lv_gtime+2(2) * 60 ) + ( lv_gtime+4(2) ).

    data(lv_btime) = lv_sec1 - lv_sec2.

    lv_diff_min = lv_btime / 60 .

    if lv_diff_min lt 7.
        rt_flag = 'X'.
    endif.
  ENDMETHOD.


  METHOD check_bom.
    data(ls_tabl) = ip_tabl.

    select
    single SchedulingAgreement,
           SchedulingAgreementItem,
           Subcontractor,
           SupplierIsSubcontractor,
           PurchasingDocumentItemCategory
      from I_SchedgAgrmtItmTP_2
     where SchedulingAgreement eq @ls_tabl-PurordNo
       and SchedulingAgreementItem eq @ls_tabl-PurordItem
*       and SupplierIsSubcontractor eq 'X'
      into @data(ls_vend_sch).

       if ls_vend_sch is initial.
            select
            single PurchaseOrder,
                   PurchaseOrderItem,
                   Subcontractor,
                   SupplierIsSubcontractor,
                   PurchaseOrderItemCategory
              from I_PurchaseOrderItemAPI01
             where PurchaseOrder eq @ls_tabl-PurordNo
               and PurchaseOrderItem eq @ls_tabl-PurordItem
*               and SupplierIsSubcontractor eq 'X'
              into @data(ls_vend_por).
       endif.

       if ls_vend_sch is not initial.
           data(lt_date) = zcl_mdoc_cret=>get_month_dates( ip_sydate =  cl_abap_context_info=>get_system_date( ) ).

            if ls_vend_sch-PurchasingDocumentItemCategory eq 3.
                select *
                  from I_SchedglineApi01
                 where SchedulingAgreement eq @ls_vend_sch-SchedulingAgreement
                   and SchedulingAgreementItem eq @ls_vend_sch-SchedulingAgreementItem
                   and ScheduleLineDeliveryDate in @lt_date
                  into table @data(lt_s_schl).

                if lt_s_schl is not initial.
                    sort lt_s_schl by SchedulingAgreement SchedulingAgreementItem ScheduleLine DESCENDING.
                    delete ADJACENT DUPLICATES FROM lt_s_schl COMPARING SchedulingAgreement SchedulingAgreementItem.

                    read table lt_s_schl into data(ls_s_schl) with key SchedulingAgreement = ls_vend_sch-SchedulingAgreement
                                                                       SchedulingAgreementItem = ls_vend_sch-SchedulingAgreementItem.

                    if ls_s_schl is not initial.

                         READ ENTITIES OF I_SchedgAgrmtHdrTP_2
                         ENTITY PurSchedgAgrmtItmScheduleLine
                         BY \_SchedgAgrmtSubcontrgComp
                         ALL FIELDS WITH VALUE #( ( %key-SchedulingAgreement = ls_vend_sch-SchedulingAgreement
                                                    %key-SchedulingAgreementItem = ls_vend_sch-SchedulingAgreementItem
                                                    %key-ScheduleLine = ls_s_schl-ScheduleLine ) )
                         RESULT DATA(lt_sch_result)
                         FAILED DATA(lt_sch_failed)
                         REPORTED DATA(lt_sch_reported).

                        if lt_sch_result is initial.
                            rt_flag = 'X'.
                        endif.
                    endif.
                endif.

                free : lt_sch_result, lt_sch_failed, lt_sch_reported, ls_s_schl,lt_s_schl, ls_vend_sch.
            endif.
        endif.

        if ls_vend_por is not initial.
            if ls_vend_por-PurchaseOrderItemCategory eq 3.
                select *
                  from I_PurOrdScheduleLineAPI01
                 where PurchaseOrder eq @ls_vend_por-PurchaseOrder
                   and PurchaseOrderItem eq @ls_vend_por-PurchaseOrderItem
                  into table @data(lt_pline).

                if lt_pline is not initial.
                    sort lt_pline by PurchaseOrder ASCENDING PurchaseOrderItem ASCENDING PurchaseOrderScheduleLine DESCENDING.
                    delete ADJACENT DUPLICATES FROM lt_pline COMPARING PurchaseOrder PurchaseOrderItem.
                    read table lt_pline into data(ls_pline) index 1.

                    READ ENTITIES OF I_PurchaseOrderTP_2
                    ENTITY PurchaseOrderScheduleLine
                    BY \_SubcontractingComponent
                    ALL FIELDS WITH VALUE #( ( %key-PurchaseOrder = ls_vend_por-PurchaseOrder
                                               %key-PurchaseOrderItem = ls_vend_por-PurchaseOrderItem
                                               %key-ScheduleLine = ls_pline-PurchaseOrderScheduleLine ) )
                    RESULT DATA(lt_por_result)
                    FAILED DATA(lt_por_failed)
                    REPORTED DATA(lt_por_reported).

                    if lt_por_result is initial.
                        rt_flag = 'X'.
                    endif.
                endif.
            endif.

            free : lt_por_result, lt_por_failed, lt_pline, ls_pline, ls_vend_por.
        endif.

        free : lt_date.
  ENDMETHOD.


  METHOD get_month_dates.
     data : lv_first_day type d,
           lv_last_day type d.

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


  METHOD get_soqty.
     data : lv_squan type menge_d,
            lv_gquan type menge_d.

        data(lt_dates) = zcl_mdoc_cret=>get_month_dates( ip_sydate =  cl_abap_context_info=>get_system_date( ) ).

    select *
      from I_PurOrdScheduleLineAPI01
     where PurchaseOrder eq @ip_ebeln
       and PurchaseOrderItem eq @ip_ebelp
*       and ScheduleLineDeliveryDate in @lt_dates
      into table @data(it_p_schl).

    if it_p_schl is initial.
       select *
          from I_SchedglineApi01
         where SchedulingAgreement eq @ip_ebeln
           and SchedulingAgreementItem eq @ip_ebelp
           and ScheduleLineDeliveryDate in @lt_dates
          into table @data(it_s_schl).
    endif.

    if it_p_schl is not initial.
        loop at it_p_schl into data(wa_p_schl).
            case wa_p_schl-DelivDateCategory.
                WHEN '1'.
                    if wa_p_Schl-ScheduleLineOrderQuantity gt wa_p_schl-RoughGoodsReceiptQty.
                        rt_soqty = rt_soqty + ( wa_p_Schl-ScheduleLineOrderQuantity - wa_p_schl-RoughGoodsReceiptQty ).
                    endif.
                WHEN others.
                    if wa_p_Schl-ScheduleLineOrderQuantity gt wa_p_schl-RoughGoodsReceiptQty.
                        if rt_soqty gt 0.
                            rt_soqty = rt_soqty + ( wa_p_Schl-ScheduleLineOrderQuantity - wa_p_schl-RoughGoodsReceiptQty ).
                        else.
                            rt_soqty = wa_p_Schl-ScheduleLineOrderQuantity - wa_p_schl-RoughGoodsReceiptQty.
                        endif.
                    endif.
            endcase.
        endloop.
    endif.

    if it_s_schl is not initial.
        loop at it_s_schl into data(wa_s_schl).
            case wa_s_schl-DelivDateCategory.
                WHEN '1'.
                    if wa_s_Schl-ScheduleLineOrderQuantity gt wa_s_schl-RoughGoodsReceiptQty.
                        rt_soqty = rt_soqty + ( wa_s_Schl-ScheduleLineOrderQuantity - wa_s_schl-RoughGoodsReceiptQty ).
                    endif.
                WHEN others.
                    if wa_s_Schl-ScheduleLineOrderQuantity gt wa_s_schl-RoughGoodsReceiptQty.
                        if rt_soqty gt 0.
                            rt_soqty = rt_soqty + ( wa_s_Schl-ScheduleLineOrderQuantity - wa_s_schl-RoughGoodsReceiptQty ).
                        else.
                            rt_soqty = wa_s_Schl-ScheduleLineOrderQuantity - wa_s_schl-RoughGoodsReceiptQty.
                        endif.
                    endif.
            endcase.
        endloop.
    endif.

    free : it_s_schl, it_p_schl.
    clear : wa_s_schl, wa_p_schl.
  ENDMETHOD.


  METHOD get_dupl_gr_tabl.
    data : rg_budat type range of budat.

    data(ls_data) = ip_data.

    call method zcl_mdoc_cret=>get_fiscal_dates
      EXPORTING
        ip_zxdat = ls_data-vend_inv_date
      IMPORTING
        ep_fdate = data(lv_fdate)
        ep_ldate = data(lv_ldate).

    IF lv_fdate IS NOT INITIAL AND lv_ldate IS NOT INITIAL.
      APPEND VALUE #( sign = 'I' option = 'BT' low = lv_fdate high = lv_ldate ) TO rg_budat.
    ENDIF.

    if ls_data is not initial.
        SELECT a~materialdocument,
               a~materialdocumentyear,
               b~MaterialDocumentItem,
               a~postingdate,
               a~referencedocument,
               a~documentdate,
               a~inventorytransactiontype,
               a~materialdocumentheadertext,
               b~supplier
          FROM i_materialdocumentheader_2 AS a
         INNER JOIN i_materialdocumentitem_2 AS b
            ON b~materialdocument EQ a~materialdocument
           AND b~materialdocumentyear EQ a~materialdocumentyear
         WHERE a~referencedocument EQ @ls_data-vend_inv_no
*           AND a~materialdocumentheadertext EQ @ls_gdat-zscpn
           AND a~documentdate IN @rg_budat
           AND a~inventorytransactiontype EQ 'WE'
           AND b~supplier EQ @ls_data-vendor_no
           and b~GoodsMovementType eq '101'
          INTO TABLE @DATA(it_head).
    endif.

    if it_head is not initial.

        SELECT a~materialdocument,
               a~materialdocumentyear,
               b~materialdocumentitem,
               a~postingdate,
               a~referencedocument,
               a~documentdate,
               a~inventorytransactiontype,
               a~materialdocumentheadertext,
               b~supplier,
               b~ReversedMaterialDocument,
               b~ReversedMaterialDocumentYear,
               b~ReversedMaterialDocumentItem
          FROM i_materialdocumentheader_2 AS a
         INNER JOIN i_materialdocumentitem_2 AS b
            ON b~materialdocument EQ a~materialdocument
           AND b~materialdocumentyear EQ a~materialdocumentyear
           for all entries in @it_head"#EC CI_NO_TRANSFORM
         WHERE b~ReversedMaterialDocument eq @it_head-MaterialDocument
           AND b~ReversedMaterialDocumentYear eq @it_head-MaterialDocumentYear
           AND b~ReversedMaterialDocumentItem eq @it_head-MaterialDocumentItem
           AND b~supplier EQ @ls_data-vendor_no
           and b~GoodsMovementType eq '102'
          INTO TABLE @DATA(it_mcnl).

        if it_mcnl is initial.
            read table it_head into data(wa_head) index 1. "#EC CI_NOORDER
            ep_mblnr = wa_head-MaterialDocument.
            ep_xblnr = ls_data-vend_inv_no.
        endif.
        clear : wa_head.
    endif.

    clear : ls_data, lv_fdate, lv_ldate.
    free : it_head, rg_budat, it_mcnl.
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


  METHOD get_unit.
    if ip_unit is not initial.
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
    endif.
  ENDMETHOD.


  METHOD get_bom.
    data : ls_por_bom type ty_gr_bom,
           lt_por_bom type tt_gr_bom,
           ls_sch_bom type ty_gr_bom,
           lt_sch_bom type tt_gr_bom,
           ls_bom_inpt type ty_bom_input,
           lt_bom_inpt type standard table of ty_bom_input with default key.

    data : lv_bquan type menge_d,
           lv_blqty type menge_d,
           lv_cnqty type menge_d.

    if ip_dctyp eq 'POR'.

        ls_bom_inpt-fgmat = ip_data-material.
        ls_bom_inpt-plant = ip_data-plant.

        data(lt_bom_data) = zcl_mdoc_cret=>get_bom_data( ip_data = ls_bom_inpt ).

        select *
          from I_PurOrdScheduleLineAPI01"#EC CI_ALL_FIELDS_NEEDED
         where PurchaseOrder eq @ip_data-purord_no
           and PurchaseOrderItem eq @ip_data-purord_item
          into table @data(lt_pline).

        sort lt_pline by PurchaseOrder ASCENDING PurchaseOrderItem ASCENDING PurchaseOrderScheduleLine DESCENDING.
        delete ADJACENT DUPLICATES FROM lt_pline COMPARING PurchaseOrder PurchaseOrderItem.
        read table lt_pline into data(ls_pline) index 1.

        READ ENTITIES OF I_PurchaseOrderTP_2 ##EML_IN_LOOP_OK
        ENTITY PurchaseOrderScheduleLine
        BY \_SubcontractingComponent
        ALL FIELDS WITH VALUE #( ( %key-PurchaseOrder = ip_data-purord_no
                                   %key-PurchaseOrderItem = ip_data-purord_item
                                   %key-ScheduleLine = ls_pline-PurchaseOrderScheduleLine ) )
        RESULT DATA(lt_por_result)
        FAILED DATA(lt_por_failed)
        REPORTED DATA(lt_por_reported).

        if lt_por_result is not initial.
            select *
              from zi_mdoc_batch_stock
               for all entries in @lt_por_result
             where Material eq @lt_por_result-Material
               and Plant eq @lt_por_result-Plant
               and Supplier eq @ip_data-vendor_no
               and Batch is not initial
               and TotalStock gt 0
              into table @data(lt_chrg).

            sort lt_chrg by Material batch ASCENDING.

            loop at lt_por_result into data(ls_por_result).
                loop at lt_bom_data into data(ls_bom_data) where BillOfMaterialComponent eq ls_por_result-Material.
                    lv_bquan = ip_data-actual_qty * ls_bom_data-ComponentQuantityInCompUoM. "ls_bom_data-BillOfMaterialItemQuantity.

                    if lt_chrg is not initial.
                        if lv_bquan gt 0.
                            lv_blqty = lv_bquan.
                            loop at lt_chrg into data(ls_chrg) where Material = ls_por_result-Material
                                                                 and Supplier = ip_data-vendor_no.
                                if lv_blqty gt 0.
                                    ls_por_bom-sap_uuid = zcl_mdoc_cret=>get_uuid( ).
                                    ls_por_bom-material = ls_por_result-Material.
                                    ls_por_bom-mat_text = zcl_mdoc_cret=>get_mat_text( ip_matnr = ls_por_bom-material ).
                                    ls_por_bom-fg_uuid = ip_data-sap_uuid.
                                    ls_por_bom-fgmaterial = ip_data-material.
                                    ls_por_bom-fg_mat_text = ip_data-mat_text.
                                    ls_por_bom-batch = ls_chrg-Batch.
                                    ls_por_bom-bom_qty = COND #( WHEN lv_blqty lt ls_chrg-TotalStock THEN lv_blqty
                                                                 ELSE ls_chrg-TotalStock ).
                                    ls_por_bom-bom_unit = ls_chrg-MaterialBaseUnit. "ls_por_result-EntryUnit.
                                    ls_por_bom-gate_no = ip_data-gate_no.
                                    ls_por_bom-plant  = ls_chrg-Plant.
                                    ls_por_bom-str_loc = ip_data-str_loc. "ls_por_result-StorageLocation.
                                    ls_por_bom-purord_no = ip_data-purord_no.
                                    ls_por_bom-purord_item = ip_data-purord_item.
                                    ls_por_bom-vendor_no = ip_data-vendor_no.
                                    ls_por_bom-created_by = cl_abap_context_info=>get_user_technical_name( ).
                                    ls_por_bom-display_by = cl_abap_context_info=>get_user_technical_name( ).
                                    GET TIME STAMP FIELD ls_por_bom-created_at.


                                    lv_cnqty = lv_cnqty + ls_por_bom-bom_qty.

                                    lv_blqty = lv_blqty - ls_por_bom-bom_qty.

                                    append : ls_por_bom to lt_por_bom.
                                     clear : ls_por_bom, ls_chrg, ls_por_result.
                                endif.
                            endloop.
                        elseif lv_bquan lt 0.
                            ls_por_bom-sap_uuid = zcl_mdoc_cret=>get_uuid( ).
                            ls_por_bom-material = ls_por_result-Material.
                            ls_por_bom-mat_text = zcl_mdoc_cret=>get_mat_text( ip_matnr = ls_por_bom-material ).
                            ls_por_bom-fg_uuid = ip_data-sap_uuid.
                            ls_por_bom-fgmaterial = ip_data-material.
                            ls_por_bom-fg_mat_text = ip_data-mat_text.
                            ls_por_bom-bom_qty = lv_bquan.
                            ls_por_bom-bom_unit = zcl_mdoc_cret=>get_unit( ip_unit = ls_bom_data-BillOfMaterialItemUnit ). "ls_por_result-EntryUnit.
                            ls_por_bom-gate_no = ip_data-gate_no.
                            ls_por_bom-plant  = ls_chrg-Plant.
                            ls_por_bom-str_loc = ip_data-str_loc. "ls_por_result-StorageLocation.
*                            ls_por_bom-purord_no = ip_data-purord_no.
*                            ls_por_bom-purord_item = ip_data-purord_item.
                            ls_por_bom-vendor_no = ip_data-vendor_no.
                            ls_por_bom-created_by = cl_abap_context_info=>get_user_technical_name( ).
                            ls_por_bom-display_by = cl_abap_context_info=>get_user_technical_name( ).
                            GET TIME STAMP FIELD ls_por_bom-created_at.

                            append : ls_por_bom to lt_por_bom.
                             clear : ls_por_bom.
                        endif.
                    endif.
                    clear : lv_blqty, ls_bom_data.
                endloop.
                clear : ls_por_result.
            endloop.

            if lt_por_bom is not initial.
                rt_tabl = CORRESPONDING #( lt_por_bom ).
            endif.
        endif.

        free : lt_por_bom, lt_chrg, lt_por_result, lt_por_failed, lt_por_reported, lt_pline, lv_bquan, lv_cnqty.
    endif.

    if ip_dctyp eq 'SCH'.
        data(lt_date) = zcl_mdoc_cret=>get_month_dates( ip_sydate =  cl_abap_context_info=>get_system_date( ) ).

        ls_bom_inpt-fgmat = ip_data-material.
        ls_bom_inpt-plant = ip_data-plant.

        lt_bom_data = zcl_mdoc_cret=>get_bom_data( ip_data = ls_bom_inpt ).

        select *
          from I_SchedglineApi01
*           for all entries in @lt_resb
         where SchedulingAgreement eq @ip_data-purord_no "lt_resb-PurchasingDocument
           and SchedulingAgreementItem eq @ip_data-purord_item "lt_retsb-PurchasingDocumentItem
*           and ScheduleLineDeliveryDate in @lt_date
          into table @data(lt_s_schl).

        if lt_s_schl is not initial.
            sort lt_s_schl by SchedulingAgreement SchedulingAgreementItem ScheduleLineDeliveryDate DESCENDING.
            delete ADJACENT DUPLICATES FROM lt_s_schl COMPARING SchedulingAgreement SchedulingAgreementItem.

            read table lt_s_schl into data(ls_s_schl) index 1.

             READ ENTITIES OF I_SchedgAgrmtHdrTP_2 ##EML_IN_LOOP_OK
             ENTITY PurSchedgAgrmtItmScheduleLine
             BY \_SchedgAgrmtSubcontrgComp
             ALL FIELDS WITH VALUE #( ( %key-SchedulingAgreement = ip_data-purord_no
                                        %key-SchedulingAgreementItem = ip_data-purord_item
                                        %key-ScheduleLine = ls_s_schl-ScheduleLine ) )
             RESULT DATA(lt_sch_result)
             FAILED DATA(lt_sch_failed)
             REPORTED DATA(lt_sch_reported).

             if lt_sch_result is not initial.
                select *
                  from ZI_MDOC_BATCH_STOCK
                   for all entries in @lt_sch_result
                 where Material eq @lt_sch_result-Material
                   and Plant eq @lt_sch_result-Plant
                   and Supplier eq @ip_data-vendor_no
                   and Batch is not initial
                   and TotalStock gt 0
                  into table @lt_chrg.

                sort lt_chrg by Material batch ASCENDING.

                loop at lt_sch_result into data(ls_sch_result).
                    loop at lt_bom_data into ls_bom_data where BillOfMaterialComponent eq ls_sch_result-Material.
                        lv_bquan = ip_data-actual_qty * ls_bom_data-ComponentQuantityInCompUoM. "ls_bom_data-BillOfMaterialItemQuantity.
                        if lt_chrg is not initial.
                            if lv_bquan gt 0.
                                lv_blqty = lv_bquan.
                                loop at lt_chrg into ls_chrg where Material = ls_bom_data-BillOfMaterialComponent
                                                               and Supplier = ip_data-vendor_no.

                                    if lv_blqty gt 0.
                                        ls_sch_bom-sap_uuid = zcl_mdoc_cret=>get_uuid( ).
                                        ls_sch_bom-material = ls_sch_result-Material.
                                        ls_sch_bom-mat_text = zcl_mdoc_cret=>get_mat_text( ip_matnr = ls_sch_bom-material ).
                                        ls_sch_bom-fg_uuid = ip_data-sap_uuid.
                                        ls_sch_bom-fgmaterial = ip_data-material.
                                        ls_sch_bom-fg_mat_text = ip_data-mat_text.
                                        ls_sch_bom-batch = ls_chrg-Batch.
                                        ls_sch_bom-bom_qty = COND #( WHEN lv_blqty lt ls_chrg-TotalStock THEN lv_blqty
                                                                     ELSE ls_chrg-TotalStock ).
                                        ls_sch_bom-bom_unit = zcl_mdoc_cret=>get_unit( ip_unit = ls_chrg-MaterialBaseUnit ). "ls_sch_result-EntryUnit.
                                        ls_sch_bom-gate_no = ip_data-gate_no.
                                        ls_sch_bom-plant  = ls_chrg-Plant.
                                        ls_sch_bom-str_loc = ip_data-str_loc. "ls_sch_result-StorageLocation.
                                        ls_sch_bom-purord_no = ip_data-purord_no.
                                        ls_sch_bom-purord_item = ip_data-purord_item.
                                        ls_sch_bom-vendor_no = ip_data-vendor_no.
                                        ls_sch_bom-created_by = cl_abap_context_info=>get_user_technical_name( ).
                                        ls_sch_bom-display_by = cl_abap_context_info=>get_user_technical_name( ).
                                        GET TIME STAMP FIELD ls_sch_bom-created_at.

                                        lv_cnqty = lv_cnqty + ls_por_bom-bom_qty.

                                        lv_blqty = lv_blqty - ls_sch_bom-bom_qty.

                                        append : ls_sch_bom to lt_sch_bom.
                                         clear : ls_chrg, ls_sch_bom.
                                    endif.
                                endloop.
                            elseif lv_bquan lt 0.
                                ls_sch_bom-sap_uuid = zcl_mdoc_cret=>get_uuid( ).
                                ls_sch_bom-material = ls_sch_result-Material.
                                ls_sch_bom-mat_text = zcl_mdoc_cret=>get_mat_text( ip_matnr = ls_sch_bom-material ).
                                ls_sch_bom-fg_uuid = ip_data-sap_uuid.
                                ls_sch_bom-fgmaterial = ip_data-material.
                                ls_sch_bom-fg_mat_text = ip_data-mat_text.
                                ls_sch_bom-bom_qty = COND #( WHEN lv_bquan lt 0 THEN lv_bquan ).
                                ls_sch_bom-bom_unit = zcl_mdoc_cret=>get_unit( ip_unit =  ls_bom_data-BillOfMaterialItemUnit ). "ls_sch_result-EntryUnit.
                                ls_sch_bom-gate_no = ip_data-gate_no.
                                ls_sch_bom-plant  = ls_chrg-Plant.
                                ls_sch_bom-str_loc = ip_data-str_loc. "ls_sch_result-StorageLocation.
*                                ls_sch_bom-purord_no = ip_data-purord_no.
*                                ls_sch_bom-purord_item = ip_data-purord_item.
                                ls_sch_bom-vendor_no = ip_data-vendor_no.
                                ls_sch_bom-created_by = cl_abap_context_info=>get_user_technical_name( ).
                                ls_sch_bom-display_by = cl_abap_context_info=>get_user_technical_name( ).
                                GET TIME STAMP FIELD ls_sch_bom-created_at.

                                append : ls_sch_bom to lt_sch_bom.
                                 clear : ls_sch_bom.
                            endif.
                        endif.
                        clear : lv_blqty, ls_bom_data.
                    endloop.
                    clear : ls_sch_result.
                endloop.

                if lt_sch_bom is not initial.
                    rt_tabl = CORRESPONDING #( lt_sch_bom ).
                endif.
             endif.
        endif.
        free : lt_sch_bom, lt_chrg, lt_sch_result, lt_sch_failed, lt_sch_reported, lt_s_schl, lt_bom_data, lv_bquan, lv_cnqty.
    endif.
  ENDMETHOD.


  METHOD get_mat_text.
    select
    single *
      from I_ProductDescription
     where Product eq @ip_matnr
       and Language eq 'E'
      into @data(ls_text).

    if ls_text is not initial.
        rt_text = ls_text-ProductDescription.
    endif.

    clear : ls_text.
  ENDMETHOD.


  METHOD get_bom_data.

    data : ls_bom_table type ty_bom_table,
           lt_bom_table type tt_bom_table.

    select
    single *
      from I_ProductionVersionTP"#EC CI_ALL_FIELDS_NEEDED
     where Material eq @ip_data-fgmat
       and Plant eq @ip_data-plant
*       and BillOfOperationsGroup is initial
      into @data(ls_pver).

    READ ENTITIES OF i_productionversiontp ##EML_IN_LOOP_OK
    ENTITY ProductionVersion
    ALL FIELDS WITH VALUE #( (  Material = ls_pver-Material
                                Plant = ls_pver-Plant
                                ProductionVersion = ls_pver-ProductionVersion  ) )
    RESULT DATA(lt_pver_result)
    FAILED DATA(lt_pver_failed)
    REPORTED DATA(lt_pver_reported).

    if lt_pver_result is not initial.
        loop at lt_pver_result into data(ls_pver_result).
            READ ENTITIES OF I_BillOfMaterialTP_2  ##EML_IN_LOOP_OK
            ENTITY BillOfMaterial
            EXECUTE ExplodeBOM
            FROM VALUE #(   (   plant                    = ls_pver_result-Plant
                                material                 = ls_pver_result-Material
                                billofmaterialvariant    = ls_pver_result-billofmaterialvariant

                                %param-bomexplosionapplication = 'PP01'
                                %param-requiredquantity        = 1
                                %param-explodebomlevelvalue    = 0
                                %param-bomexplosionismultilevel = ' ' ) )
            RESULT DATA(lt_bom_result)
            FAILED DATA(lt_bom_failed)
            REPORTED DATA(lt_bom_reported).
        endloop.

        if lt_bom_result is not initial.
            loop at lt_bom_result into data(ls_bom_result).
                ls_bom_table = CORRESPONDING #( ls_bom_result-%param ).
                append : ls_bom_table to lt_bom_table.
                 clear : ls_bom_table.
            endloop.

            if lt_bom_result is not initial.
                rt_data = CORRESPONDING #( lt_bom_table ).
            endif.
        endif.
    endif.
  ENDMETHOD.


  METHOD recalculatebom.

  ENDMETHOD.


  METHOD CHECK_MCNL.
    SELECT a~materialdocument,
           a~materialdocumentyear,
           b~materialdocumentitem,
           a~postingdate,
           a~referencedocument,
           a~documentdate,
           a~inventorytransactiontype,
           a~materialdocumentheadertext,
           b~supplier,
           b~ReversedMaterialDocument,
           b~ReversedMaterialDocumentYear,
           b~ReversedMaterialDocumentItem
      FROM i_materialdocumentheader_2 AS a
     INNER JOIN i_materialdocumentitem_2 AS b
        ON b~materialdocument EQ a~materialdocument
       AND b~materialdocumentyear EQ a~materialdocumentyear
     WHERE b~ReversedMaterialDocument eq @ip_mblnr
       AND b~ReversedMaterialDocumentYear eq @ip_mjahr
       and b~GoodsMovementType eq '102'
      INTO TABLE @DATA(it_mcnl).

    if it_mcnl is not initial.
        rt_flag = 'X'.
    endif.

    free :it_mcnl.

  ENDMETHOD.
ENDCLASS.
