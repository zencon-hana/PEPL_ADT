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
            tt_keys_rbom TYPE TABLE FOR ACTION IMPORT zi_mdoc_cret~recalculatebom.

    TYPES : ty_gr_cret TYPE zdt_gr_cret,
            tt_gr_cret TYPE STANDARD TABLE OF zdt_gr_cret WITH DEFAULT KEY,
            ty_gr_bom  TYPE zdt_gr_bom,
            tt_gr_bom  TYPE STANDARD TABLE OF zdt_gr_bom WITH DEFAULT KEY,
            ty_mdnno   TYPE c LENGTH 10.

    TYPES : BEGIN OF ty_gr_cret_tmp.
              INCLUDE TYPE ty_gr_cret.
    TYPES :   doctyp TYPE c LENGTH 3,
            END OF ty_gr_cret_tmp,
            tt_gr_cret_tmp TYPE STANDARD TABLE OF ty_gr_cret_tmp WITH EMPTY KEY.

    TYPES : BEGIN OF ty_cqty,
              material TYPE matnr,
              req_qty  TYPE menge_d,
              avl_qty  TYPE menge_d,
            END OF ty_cqty,
            tt_cqty TYPE STANDARD TABLE OF ty_cqty WITH DEFAULT KEY.

    TYPES : BEGIN OF ty_message,
              msgid TYPE sy-msgid,
              msgno TYPE sy-msgno,
              msgty TYPE sy-msgty,
              msgv1 TYPE sy-msgv1,
              msgv2 TYPE sy-msgv2,
              msgv3 TYPE sy-msgv3,
              msgv4 TYPE sy-msgv4,
              mesag TYPE string,
            END OF ty_message,
            tt_message TYPE STANDARD TABLE OF ty_message WITH DEFAULT KEY.

    TYPES : BEGIN OF ty_deep.
              INCLUDE TYPE zsc_mdoc_cret=>tys_a_material_document_head_2.
    TYPES :   to_material_document_item TYPE STANDARD TABLE OF zsc_mdoc_cret=>tys_a_material_document_item_t WITH NON-UNIQUE DEFAULT KEY,
            END OF ty_deep.

    TYPES: BEGIN OF ty_mes,
             lang  TYPE string,
             value TYPE string,
           END OF ty_mes.

    TYPES: BEGIN OF ty_application,
             component_id      TYPE string,
             service_namespace TYPE string,
             service_id        TYPE string,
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
             application      TYPE ty_application,
             transactionid    TYPE string,
             timestamp        TYPE string,
             error_resolution TYPE ty_error_resolution,
             errordetails     TYPE TABLE OF ty_errordetail WITH DEFAULT KEY,
           END OF ty_innererror.

    TYPES: BEGIN OF ty_error,
             code       TYPE string,
             message    TYPE ty_mes,
             innererror TYPE ty_innererror,
           END OF ty_error.

    TYPES: BEGIN OF ty_json_error,
             error TYPE ty_error,
           END OF ty_json_error.

    TYPES: BEGIN OF ty_mdoc,
             mblnr TYPE i_materialdocumentheader_2-materialdocument,
             mjahr TYPE i_materialdocumentheader_2-materialdocumentyear,
           END OF ty_mdoc.

    TYPES : ty_head TYPE zsc_mdoc_cret=>tys_a_material_document_head_2,
            ty_item TYPE zsc_mdoc_cret=>tys_a_material_document_item_t,
            tt_item TYPE STANDARD TABLE OF zsc_mdoc_cret=>tys_a_material_document_item_t  WITH DEFAULT KEY.

    TYPES : tt_range_month TYPE RANGE OF budat,
            ty_main_enty   TYPE zi_mdoc_cret,
            tt_main_enty   TYPE STANDARD TABLE OF zi_mdoc_cret WITH DEFAULT KEY.

    TYPES : BEGIN OF ty_keys,
              mdnno TYPE c LENGTH 10,
              gatno TYPE c LENGTH 10,
            END OF ty_keys.

    TYPES : ty_matnr TYPE c LENGTH 18,
            ty_werks TYPE c LENGTH 4,
            ty_lifnr TYPE c LENGTH 10,
            ty_dctyp TYPE c LENGTH 3.

    TYPES : BEGIN OF ty_bom_input,
              fgmat TYPE matnr,
              plant TYPE werks_d,
            END OF ty_bom_input.

*    types : ty_bom_table type d_billofmaterialexplodebomr,
*            tt_bom_table type standard table of d_billofmaterialexplodebomr with default key.

    TYPES : BEGIN OF ty_bom_table.
              INCLUDE TYPE d_billofmaterialexplodebomr.
    TYPES :   fgmat TYPE matnr,
            END OF ty_bom_table,
            tt_bom_table TYPE STANDARD TABLE OF ty_bom_table WITH DEFAULT KEY.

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

    CLASS-DATA : ls_head          TYPE ty_head,
                 lt_item          TYPE tt_item,
                 wa_data          TYPE ty_head,
                 wa_mkpf          TYPE ty_head,
                 lt_property      TYPE STANDARD TABLE OF string,
                 lt_deep_property TYPE STANDARD TABLE OF string,
                 wa_mdoc          TYPE ty_mdoc,
                 it_mdoc          TYPE STANDARD TABLE OF ty_mdoc WITH DEFAULT KEY.


    METHODS : getmdn    IMPORTING keys     TYPE tt_keys_getm
                        EXPORTING ep_tabl  TYPE tt_gr_cret
                                  ep_bom   TYPE tt_gr_bom
                        CHANGING  mapped   TYPE tt_map_early
                                  failed   TYPE tt_fail_early
                                  reported TYPE tt_rept_early,

      postgr    IMPORTING keys     TYPE tt_keys_post
                EXPORTING ep_tabl  TYPE tt_gr_cret
                          error    TYPE string_table
                          err_tab  TYPE tt_message
                CHANGING  result   TYPE tt_rslt_post
                          mapped   TYPE tt_map_early
                          failed   TYPE tt_fail_early
                          reported TYPE tt_rept_early,

      recalculatebom    IMPORTING keys     TYPE    tt_keys_rbom
                        EXPORTING ep_tabl  TYPE    tt_gr_cret
                        CHANGING  mapped   TYPE    tt_map_early
                                  failed   TYPE    tt_fail_early
                                  reported TYPE    tt_rept_early.

    CLASS-METHODS : post_mdoc      IMPORTING ip_deep    TYPE ty_deep
                                             ip_mdnno   TYPE ty_mdnno OPTIONAL
                                   EXPORTING ep_data    TYPE zsc_mdoc_cret=>tys_a_material_document_head_2
                                             ep_msg     TYPE string_table
                                             ep_err_tab TYPE tt_message
                                             ep_eror    TYPE string,

      get_error_message IMPORTING ip_data    TYPE string
                        EXPORTING ep_message TYPE string_table
                                  ep_mes_tab TYPE tt_message,
      get_uuid RETURNING VALUE(rt_uuid) TYPE sysuuid_x16,

      time_out IMPORTING ip_gtime       TYPE abp_creation_tstmpl
               RETURNING VALUE(rt_flag) TYPE string,

      check_bom IMPORTING ip_tabl        TYPE ty_main_enty
                RETURNING VALUE(rt_flag) TYPE string,

      get_bom IMPORTING ip_data        TYPE tt_gr_cret_tmp
                        ip_dctyp       TYPE ty_dctyp OPTIONAL
              RETURNING VALUE(rt_tabl) TYPE tt_gr_bom,
      get_bom_data IMPORTING ip_data        TYPE ty_bom_input
                   RETURNING VALUE(rt_data) TYPE tt_bom_table,
      check_mcnl IMPORTING ip_mblnr       TYPE mblnr
                           ip_mjahr       TYPE mjahr
                 RETURNING VALUE(rt_flag) TYPE string,
      get_dupl_gr_tabl  IMPORTING ip_data  TYPE ty_gr_cret
                        EXPORTING ep_mblnr TYPE mblnr
                                  ep_xblnr TYPE string, "This is to Check Duplicate GR from Place holder Table
      get_fiscal_dates  IMPORTING ip_zxdat TYPE budat
                        EXPORTING ep_fdate TYPE budat
                                  ep_ldate TYPE budat,
      get_unit IMPORTING ip_unit        TYPE meins OPTIONAL
               RETURNING VALUE(rt_unit) TYPE meins.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
    CLASS-METHODS : json_data   IMPORTING ip_json TYPE string
                                CHANGING  ep_data TYPE ty_json_error,
      get_month_dates IMPORTING ip_sydate      TYPE d
                      RETURNING VALUE(rt_date) TYPE tt_range_month,
      get_soqty IMPORTING ip_ebeln        TYPE ebeln
                          ip_ebelp        TYPE ebelp
                RETURNING VALUE(rt_soqty) TYPE menge_d,
      get_mat_text IMPORTING ip_matnr       TYPE ty_matnr
                   RETURNING VALUE(rt_text) TYPE txz01.
ENDCLASS.



CLASS ZCL_MDOC_CRET IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
  ENDMETHOD.


  METHOD getmdn.

    DATA : wa_gr       TYPE ty_gr_cret,
           it_gr       TYPE tt_gr_cret,
           wa_gr_tmp   TYPE ty_gr_cret_tmp,
           it_gr_tmp   TYPE tt_gr_cret_tmp,
           ls_bom_data TYPE ty_gr_bom,
           lt_bom_data TYPE tt_gr_bom.

    DATA : lv_factor TYPE p LENGTH 13 DECIMALS 3.

    FREE : it_keys.

    IF keys IS NOT INITIAL.
      LOOP AT keys INTO DATA(ls_keys).
        wa_keys-gatno = ls_keys-%param-gatno.
        wa_keys-mdnno = ls_keys-%param-mdnno.

        APPEND : wa_keys TO it_keys.
        CLEAR : ls_keys, wa_keys.
      ENDLOOP.

      READ TABLE it_keys INTO wa_keys INDEX 1.

      IF wa_keys-gatno IS NOT INITIAL.
        SELECT *
          FROM zdt_gate_entry
         WHERE gate_no EQ @wa_keys-gatno
           AND stat_ind EQ ''
          INTO TABLE @DATA(it_gate).

      ELSEIF wa_keys-mdnno IS NOT INITIAL.
        SELECT *
          FROM zdt_gate_entry
         WHERE mdn_no  EQ @wa_keys-mdnno
           AND stat_ind EQ ''
          INTO TABLE @it_gate.
      ENDIF.

      CLEAR : wa_keys.


      IF it_gate IS NOT INITIAL.
        LOOP AT it_gate INTO DATA(wa_gate).

          SELECT
          SINGLE schedulingagreement,
                 schedulingagreementitem,
                 subcontractor,
                 supplierissubcontractor,
                 purchasingdocumentitemcategory
            FROM i_schedgagrmtitmtp_2
           WHERE schedulingagreement EQ @wa_gate-purord_no
             AND schedulingagreementitem EQ @wa_gate-purord_item
*               and SupplierIsSubcontractor eq 'X'
            INTO @DATA(ls_vend_sch).

          IF ls_vend_sch IS NOT INITIAL.
            SELECT
            SINGLE *
              FROM i_schedgagrmtitmapi01
             WHERE schedulingagreement EQ @wa_gate-purord_no
               AND schedulingagreementitem EQ @wa_gate-purord_item
               AND material IS NOT INITIAL
               AND purchasingdocumentdeletioncode EQ ''
              INTO @DATA(wa_schd).

            IF wa_schd IS NOT INITIAL.
*********** Added by amrut 18.09.2026

               SELECT *
              FROM i_schedgagrmtitmcndnapi01
             WHERE SchedulingAgreement = @wa_schd-SchedulingAgreement
               AND ConditionRecord IS NOT INITIAL
              INTO table @DATA(lt_schd_cond).
*
            SORT lt_schd_cond BY SCHEDULINGAGREEMENT ASCENDING
                                 SCHEDULINGAGREEMENTITEM ASCENDING
                                 ConditionRecord   DESCENDING.

            DELETE ADJACENT DUPLICATES FROM lt_schd_cond COMPARING SCHEDULINGAGREEMENT SCHEDULINGAGREEMENTITEM.
            read table lt_schd_cond into data(ls_schd_cond) WITH key SCHEDULINGAGREEMENT = wa_gate-purord_no
                                                                     SCHEDULINGAGREEMENTITEM = wa_gate-purord_item.
********************
              SELECT
              SINGLE product,
                     alternativeunit,
                     quantitynumerator,
                     quantitydenominator,
                     baseunit
                FROM i_productunitsofmeasure
               WHERE product EQ @wa_schd-material
                 AND alternativeunit NE @wa_schd-orderquantityunit
                INTO @DATA(ls_schd_mat).

              SELECT
               SINGLE *
              FROM zz1_tax_code1
              WHERE tax_code =  @wa_schd-taxcode
              INTO @DATA(ls_sch_tax).
            ENDIF.

          ELSEIF ls_vend_sch IS INITIAL.
            SELECT
            SINGLE purchaseorder,
                   purchaseorderitem,
                   subcontractor,
                   supplierissubcontractor,
                   purchaseorderitemcategory
              FROM i_purchaseorderitemapi01
             WHERE purchaseorder EQ @wa_gate-purord_no
               AND purchaseorderitem EQ @wa_gate-purord_item
*                   and SupplierIsSubcontractor eq 'X'
              INTO @DATA(ls_vend_por).

            IF ls_vend_por IS NOT INITIAL.
              SELECT
              SINGLE *
                FROM i_purchaseorderitemapi01
               WHERE purchaseorder EQ @wa_gate-purord_no
                 AND purchaseorderitem EQ @wa_gate-purord_item
                 AND material IS NOT INITIAL
                 AND purchasingdocumentdeletioncode EQ ''
                INTO @DATA(wa_pord).


              IF wa_pord IS NOT INITIAL.

                SELECT
                 SINGLE *
                 FROM zz1_tax_code1
                WHERE tax_code =  @wa_pord-taxcode
                 INTO  @DATA(ls_por_tax).

                SELECT
                SINGLE product,
                       alternativeunit,
                       quantitynumerator,
                       quantitydenominator,
                       baseunit
                  FROM i_productunitsofmeasure
                 WHERE product EQ @wa_pord-material
                   AND alternativeunit NE @wa_pord-purchaseorderquantityunit
                  INTO @DATA(ls_pord_mat).
              ENDIF.

            ENDIF.
          ENDIF.

          SELECT
          SINGLE product,
                 isbatchmanagementrequired
            FROM i_productplantbasic
           WHERE product EQ @wa_gate-material
             AND isbatchmanagementrequired EQ 'X'
            INTO @DATA(ls_batch).

          SELECT
          SINGLE product,
                 plant,
                 consumptiontaxctrlcode
            FROM i_productplantbasic
           WHERE product EQ @wa_gate-material
             AND plant EQ @wa_gate-plant
            INTO @DATA(ls_hsn).

          SELECT
          SINGLE product,
                 externalproductgroup
            FROM i_product
           WHERE product EQ @wa_gate-material
            INTO @DATA(ls_extgrp).

          IF ls_schd_mat IS NOT INITIAL.
            DATA(lv_unit_flag) = COND #( WHEN ls_schd_mat-baseunit NE ls_schd_mat-alternativeunit THEN 'X'
                                         ELSE '' ).

            DATA(lv_unit) = ls_schd_mat-alternativeunit.

            lv_factor = COND #( WHEN wa_gate-del_note_unit EQ ls_schd_mat-alternativeunit THEN ( ls_schd_mat-quantitynumerator / ls_schd_mat-quantitydenominator )
                                ELSE COND #( WHEN wa_gate-del_note_unit EQ ls_schd_mat-baseunit THEN ( ls_schd_mat-quantitydenominator / ls_schd_mat-quantitynumerator ) ) ).

          ELSEIF ls_pord_mat IS NOT INITIAL.
            lv_unit_flag = COND #( WHEN ls_pord_mat-baseunit NE ls_pord_mat-alternativeunit THEN 'X'
                                   ELSE '' ).

            lv_unit = ls_pord_mat-alternativeunit.

            lv_factor = COND #( WHEN wa_gate-del_note_unit EQ ls_pord_mat-alternativeunit THEN ( ls_pord_mat-quantitynumerator / ls_pord_mat-quantitydenominator )
                                ELSE COND #( WHEN wa_gate-del_note_unit EQ ls_pord_mat-baseunit THEN ( ls_pord_mat-quantitydenominator / ls_pord_mat-quantitynumerator ) ) ).
          ENDIF.

          wa_gr-sap_uuid              = zcl_mdoc_cret=>get_uuid( ).
          wa_gr-gate_no               = wa_gate-gate_no.
          wa_gr-mdn_no                = wa_gate-mdn_no.
          wa_gr-gate_cret_at          = wa_gate-created_at.
          wa_gr-created_by            = cl_abap_context_info=>get_user_technical_name( ).
          wa_gr-display_by            = cl_abap_context_info=>get_user_technical_name( ).
*            GET TIME STAMP FIELD wa_gr-created_at.
          wa_gr-vendor_no             = wa_gate-vend_no.
          wa_gr-material              = wa_gate-material.
          wa_gr-mat_grp               = ls_extgrp-externalproductgroup.
          wa_gr-item_cat              = COND #( WHEN ls_vend_por IS NOT INITIAL THEN ls_vend_por-purchaseorderitemcategory
                                                ELSE COND #( WHEN ls_vend_sch IS NOT INITIAL THEN ls_vend_sch-purchasingdocumentitemcategory
                                                             ELSE '' ) ).
          wa_gr-hsn_code              = ls_hsn-consumptiontaxctrlcode.
          wa_gr-purord_no             = wa_gate-purord_no.
          wa_gr-purord_item           = wa_gate-purord_item.
          wa_gr-comp_code             = wa_gate-comp_code.
          wa_gr-plant                 = wa_gate-plant.
          wa_gr-str_loc               = wa_gate-str_loc.
          wa_gr-sch_open_qty          = zcl_mdoc_cret=>get_soqty( ip_ebeln = wa_gr-purord_no ip_ebelp = wa_gr-purord_item ).
          wa_gr-actual_qty            = wa_gate-del_note_qty.
          wa_gr-quantity              = ''.
          wa_gr-unit                  = COND #( WHEN wa_schd IS NOT INITIAL THEN wa_schd-orderquantityunit
                                                ELSE COND #( WHEN wa_pord IS NOT INITIAL THEN wa_pord-purchaseorderquantityunit ) ). "wa_gate-del_note_unit.
          wa_gr-qty_alt_unit          = COND #( WHEN lv_unit_flag EQ 'X' THEN ( wa_gr-actual_qty * lv_factor )
                                                ELSE '' ).
          wa_gr-qty_alt_unit          = ceil( wa_gr-qty_alt_unit ).

          wa_gr-alt_unit              = COND #( WHEN lv_unit_flag EQ 'X' THEN lv_unit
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
          wa_gr-net_amount            = COND #( WHEN wa_schd IS NOT INITIAL THEN ls_schd_cond-ConditionRateAmount
                                                ELSE wa_pord-netpriceamount ).
          wa_gr-qty_per               = COND #( WHEN wa_schd IS NOT INITIAL THEN ls_schd_cond-ConditionQuantity
                                                ELSE wa_pord-netpricequantity ).
*          wa_gr-net_amount            = COND #( WHEN wa_schd IS NOT INITIAL THEN wa_schd-netpriceamount
*                                                ELSE wa_pord-netpriceamount ).
*          wa_gr-qty_per               = COND #( WHEN wa_schd IS NOT INITIAL THEN wa_schd-netpricequantity
*                                                ELSE wa_pord-netpricequantity ).
          IF  wa_gr-qty_per   = 0.
            wa_gr-qty_per   = 1.
          ENDIF.
          wa_gr-cgst_amount = COND #( WHEN ls_sch_tax IS NOT INITIAL THEN ls_sch_tax-cgst
                                      ELSE COND #( WHEN ls_por_tax IS NOT INITIAL THEN ls_por_tax-cgst
                                                   ELSE ' ' )   ).
          wa_gr-igst_amount = COND #( WHEN ls_sch_tax IS NOT INITIAL THEN ls_sch_tax-igst
                                      ELSE COND #( WHEN ls_por_tax IS NOT INITIAL THEN ls_por_tax-igst
                                                   ELSE ' ' )   ).
          wa_gr-sgst_amount = COND #( WHEN ls_sch_tax IS NOT INITIAL THEN ls_sch_tax-sgst
                                      ELSE COND #( WHEN ls_por_tax IS NOT INITIAL THEN ls_por_tax-sgst
                                                   ELSE ' ' )   ).


          wa_gr-total_amount          = (  ( wa_gr-del_note_qty * wa_gr-net_amount  ) / wa_gr-qty_per ).
           data(lv_cgstamt) = wa_gr-total_amount * ( wa_gr-cgst_amount / 100 ).
           data(lv_sgstamt) = wa_gr-total_amount * ( wa_gr-cgst_amount / 100 ).
           data(lv_igstamt) = wa_gr-total_amount * ( wa_gr-cgst_amount / 100 ).
          wa_gr-total_amount  = wa_gr-total_amount + lv_cgstamt + lv_Sgstamt + lv_Igstamt.

          wa_gr-doc_curr    = COND #( WHEN wa_schd IS NOT INITIAL THEN wa_schd-documentcurrency
                                                ELSE wa_pord-documentcurrency ).

          IF wa_gr-matdoc_no IS NOT INITIAL.
            DATA(lv_flag) = zcl_mdoc_cret=>check_mcnl( ip_mblnr = wa_gr-matdoc_no ip_mjahr = CONV #( wa_gr-matdoc_yr ) ).

            IF lv_flag EQ 'X'.
              wa_gr-matdoc_no             = space.
              wa_gr-matdoc_yr             = space.
              wa_gr-matdoc_item           = space.
            ENDIF.
          ENDIF.

          IF ls_vend_sch IS NOT INITIAL.
            IF ls_vend_sch-purchasingdocumentitemcategory EQ 3.
*                    data(lt_bom) = zcl_mdoc_cret=>get_bom(  ip_data  = wa_gr  ip_dctyp = 'SCH' ).
              wa_gr_tmp  = CORRESPONDING #( wa_gr ).
              wa_gr_tmp-doctyp = 'SCH'.
            ENDIF.
          ELSEIF ls_vend_por IS NOT INITIAL.
            IF ls_vend_por-purchaseorderitemcategory EQ 3.
*                    lt_bom = zcl_mdoc_cret=>get_bom(  ip_data  = wa_gr  ip_dctyp = 'POR' ).
              wa_gr_tmp  = CORRESPONDING #( wa_gr ).
              wa_gr_tmp-doctyp = 'POR'.
            ENDIF.
          ENDIF.

*            if lt_bom is not initial.
*                APPEND LINES OF lt_bom to ep_bom.
*            endif.

          APPEND : wa_gr TO it_gr,
                   wa_gr_tmp TO it_gr_tmp.
          CLEAR  : wa_gr,wa_gate, lv_flag, ls_schd_mat, ls_pord_mat, lv_unit_flag, lv_unit,
                   wa_schd, wa_pord, wa_gr_tmp,ls_schd_cond,lv_cgstamt,lv_Sgstamt,lv_Igstamt.
*            free : lt_bom, ls_vend_sch, ls_vend_por, ls_batch.
          FREE : ls_vend_sch, ls_vend_por, ls_batch,lt_schd_cond.
        ENDLOOP.

        IF it_gr_tmp IS NOT INITIAL.
          DATA(lt_bom) = zcl_mdoc_cret=>get_bom(  ip_data  = it_gr_tmp ).
        ENDIF.

        IF lt_bom IS NOT INITIAL.
          APPEND LINES OF lt_bom TO ep_bom.
        ENDIF.

        IF it_gr IS NOT INITIAL.
          ep_tabl = CORRESPONDING #( it_gr ).
        ENDIF.
      ENDIF.
    ENDIF."if keys not initial

    FREE : it_gr, it_gr_tmp, lt_bom.
  ENDMETHOD.


  METHOD postgr.
    TYPES : ty_head TYPE zsc_mdoc_cret=>tys_a_material_document_head_2,
            ty_item TYPE zsc_mdoc_cret=>tys_a_material_document_item_t,
            tt_item TYPE STANDARD TABLE OF ty_item WITH DEFAULT KEY.

    DATA : wa_head      TYPE ty_head,
           wa_item      TYPE ty_item,
           it_item      TYPE tt_item,
           wa_ibom      TYPE ty_item,
           it_ibom      TYPE tt_item,
           wa_resp      TYPE ty_head,
           wa_head_ptop TYPE ty_head,
           wa_item_ptop TYPE ty_item,
           it_item_ptop TYPE tt_item,
           gs_message   TYPE ty_message,
           gt_message   TYPE tt_message,
           ls_cond      TYPE i_purchaseorderitemapi01,
           ls_tax       TYPE zz1_tax_code1.

    DATA : lv_cnt        TYPE i,
           lv_cnt_bom    TYPE i,
           lv_lcnt       TYPE i,
           lv_plcnt      TYPE i,
           lv_cnt_ptop   TYPE i,
           lv_lcnt_ptop  TYPE i,
           lv_plcnt_ptop TYPE i,
           lv_atime      TYPE t,
           lv_matnr      TYPE n LENGTH 18.

    DATA(lv_user) = cl_abap_context_info=>get_user_technical_name( ).

    IF keys IS NOT INITIAL.
      SELECT *
        FROM zdt_gr_cret
        FOR ALL ENTRIES IN @keys
        WHERE gate_no EQ @keys-gateno
          AND matdoc_no EQ ''
          AND created_by EQ @lv_user
        INTO TABLE @DATA(it_temp).

      IF it_temp IS NOT INITIAL.

        SELECT *
          FROM zdt_gr_bom                          "#EC CI_NO_TRANSFORM
           FOR ALL ENTRIES IN @it_temp
         WHERE fg_uuid EQ @it_temp-sap_uuid
           AND fgmaterial EQ @it_temp-material
           AND created_by EQ @lv_user
          INTO TABLE @DATA(lt_bom).


        lv_cnt = 0.
        lv_lcnt = 0.
        lv_plcnt = 0.
        lv_cnt_ptop = 0.
        lv_lcnt_ptop = 0.
        lv_plcnt_ptop = 0.

        DATA(lv_tims) = cl_abap_context_info=>get_system_time( ).
        lv_atime = 053000.

        LOOP AT it_temp INTO DATA(wa_temp).
          CALL METHOD zcl_mdoc_cret=>get_dupl_gr_tabl
            EXPORTING
              ip_data  = wa_temp
            IMPORTING
              ep_mblnr = DATA(gv_mblnr)
              ep_xblnr = DATA(gv_xblnr).
*
          IF gv_mblnr IS INITIAL.


            lv_cnt = lv_cnt + 1.

            wa_head-document_date = wa_temp-vend_inv_date.
            TRY.
                CONVERT TIME STAMP wa_temp-created_at
                        TIME ZONE  cl_abap_context_info=>get_user_time_zone( )
                        INTO DATE DATA(lv_date)
                             TIME DATA(lv_time).

              CATCH cx_abap_context_info_error INTO DATA(lx_error).
                DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( lx_error )->if_message~get_longtext( ).
                "handle exception
            ENDTRY.

*                    wa_head-posting_date = COND #( WHEN ( lv_tims ge '183000' and lv_tims le '235959' ) THEN ( lv_date + 1 )
*                                                   ELSE lv_date ).
            wa_head-posting_date = lv_date.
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
            wa_item-yy1_item_rate1_mmi          = ( wa_temp-net_amount / wa_temp-qty_per ) .
            wa_item-yy1_item_rate1_mmic         = wa_temp-doc_curr.
            wa_item-yy1_migo_cgst1_mmi          = wa_temp-cgst_amount.
            wa_item-yy1_migo_cgst1_mmic         = wa_temp-doc_curr.
            wa_item-yy1_migo_sgst1_mmi          = wa_temp-sgst_amount.
            wa_item-yy1_migo_sgst1_mmic         = wa_temp-doc_curr.
            wa_item-yy1_migo_igst1_mmi          = wa_temp-igst_amount.
            wa_item-yy1_migo_igst1_mmic         = wa_temp-doc_curr.
            wa_item-goods_movement_ref_doc_typ  = 'B'.
            wa_item-material_document_parent_l  = 0.
            wa_item-material_document_line      = lv_cnt.

            APPEND : wa_item TO it_item.
            CLEAR : wa_item.

          ELSEIF gv_mblnr IS NOT INITIAL.

            gs_message-msgid = 'ZMCL_MDOC_CRET'.
            gs_message-msgno = '004'.
            gs_message-msgty = 'E'.
            gs_message-msgv1 = gv_mblnr.
            gs_message-msgv2 = gv_xblnr.

            APPEND : gs_message TO gt_message.
            CLEAR : gs_message.


          ENDIF.
          CLEAR : gv_mblnr, gv_xblnr.
        ENDLOOP.

        lv_cnt_bom = 0.

        IF it_item IS NOT INITIAL AND lt_bom IS NOT INITIAL.
          lv_cnt_bom = lv_cnt. "This is important to get last count of wa_item.
          LOOP AT it_item INTO wa_item.
            IF lt_bom IS NOT INITIAL.
              LOOP AT lt_bom INTO DATA(ls_bom) WHERE fgmaterial   EQ wa_item-material
                                                 AND purord_no    EQ wa_item-purchase_order
                                                 AND purord_item  EQ wa_item-purchase_order_item.
                lv_cnt_bom = lv_cnt_bom + 1.

                wa_ibom-material                    = ls_bom-material.
                wa_ibom-plant                       = wa_item-plant.
                wa_ibom-storage_location            = wa_item-storage_location.
                wa_ibom-batch                       = ls_bom-batch.
                wa_ibom-goods_movement_type         = COND #( WHEN ls_bom-bom_qty LT 0 THEN '545'
                                                              ELSE '543' ).
                wa_ibom-inventory_special_stock_ty  = 'O'.
                wa_ibom-supplier                    = wa_item-supplier.
                wa_ibom-purchase_order              = COND #( WHEN wa_ibom-goods_movement_type EQ '543' THEN wa_item-purchase_order
                                                              ELSE '' ).
                wa_ibom-purchase_order_item         = COND #( WHEN wa_ibom-goods_movement_type EQ '543' THEN wa_item-purchase_order_item
                                                              ELSE '' ).
                wa_ibom-entry_unit                  = zcl_mdoc_cret=>get_unit( ip_unit = ls_bom-bom_unit ).
                wa_ibom-quantity_in_entry_unit      = COND #( WHEN ls_bom-bom_qty LT 0 THEN ( ls_bom-bom_qty * -1 )
                                                              ELSE ls_bom-bom_qty ).
                wa_ibom-yy1_gate_entry_no_mmi       = wa_item-yy1_gate_entry_no_mmi.
                wa_ibom-goods_movement_ref_doc_typ  = ''.
                wa_ibom-material_document_parent_l = wa_item-material_document_line.
                wa_ibom-material_document_line = lv_cnt_bom.

                APPEND : wa_ibom TO it_ibom.
                CLEAR : wa_ibom, ls_bom.
              ENDLOOP.

              LOOP AT lt_bom INTO ls_bom WHERE fgmaterial EQ wa_item-material
                                           AND bom_qty LT 0.
                lv_cnt_bom = lv_cnt_bom + 1.

                wa_ibom-material                    = ls_bom-material.
                wa_ibom-plant                       = wa_item-plant.
                wa_ibom-storage_location            = wa_item-storage_location.
                wa_ibom-batch                       = ls_bom-batch.
                wa_ibom-goods_movement_type         = COND #( WHEN ls_bom-bom_qty LT 0 THEN '545'
                                                              ELSE '543' ).
                wa_ibom-inventory_special_stock_ty  = 'O'.
                wa_ibom-supplier                    = wa_item-supplier.
                wa_ibom-purchase_order              = COND #( WHEN wa_ibom-goods_movement_type EQ '543' THEN wa_item-purchase_order
                                                              ELSE '' ).
                wa_ibom-purchase_order_item         = COND #( WHEN wa_ibom-goods_movement_type EQ '543' THEN wa_item-purchase_order_item
                                                              ELSE '' ).
                wa_ibom-entry_unit                  = zcl_mdoc_cret=>get_unit( ip_unit = ls_bom-bom_unit ).
                wa_ibom-quantity_in_entry_unit      = COND #( WHEN ls_bom-bom_qty LT 0 THEN ( ls_bom-bom_qty * -1 )
                                                              ELSE ls_bom-bom_qty ).
                wa_ibom-yy1_gate_entry_no_mmi       = wa_item-yy1_gate_entry_no_mmi.
                wa_ibom-goods_movement_ref_doc_typ  = ''.
                wa_ibom-material_document_parent_l = wa_item-material_document_line.
                wa_ibom-material_document_line = lv_cnt_bom.

                APPEND : wa_ibom TO it_ibom.
                CLEAR : wa_ibom, ls_bom.
              ENDLOOP.
            ENDIF.
          ENDLOOP.

          IF it_ibom IS NOT INITIAL.
            APPEND LINES OF it_ibom TO it_item.
          ENDIF.
        ENDIF.

        IF gt_message IS NOT INITIAL.
          err_tab = CORRESPONDING #( gt_message ).
        ENDIF.

        FREE : gt_message, gs_message.

*-------Clear Count Variables--------*
        lv_cnt = 0.
        lv_lcnt = 0.
        lv_plcnt = 0.
        lv_cnt_ptop = 0.
        lv_lcnt_ptop = 0.
        lv_plcnt_ptop = 0.
*------------------------------------*

        IF err_tab IS INITIAL.
          wa_deep = CORRESPONDING #( DEEP wa_head ).
          wa_deep-to_material_document_item = CORRESPONDING #( DEEP it_item ).

          IF wa_deep IS NOT INITIAL.
            CALL METHOD zcl_mdoc_cret=>post_mdoc
              EXPORTING
                ip_deep    = wa_deep
              IMPORTING
                ep_data    = wa_mkpf
                ep_msg     = DATA(lt_eror)
                ep_err_tab = DATA(lt_etab).
          ENDIF.

          IF lt_eror IS NOT INITIAL.
            error = CORRESPONDING #( lt_eror ).
          ENDIF.

          IF lt_etab IS NOT INITIAL.
            err_tab = CORRESPONDING #( lt_etab ).
          ENDIF.


          IF wa_mkpf IS NOT INITIAL.
            wa_mdoc-mblnr = wa_mkpf-material_document.
            wa_mdoc-mjahr = wa_mkpf-material_document_year.

            APPEND : wa_mdoc TO it_mdoc.
            CLEAR : wa_mdoc.

            CALL METHOD zcl_data_sync=>mdoc_sync
              EXPORTING
                ip_mdoc = it_mdoc
                ip_gate = keys[ 1 ]-gateno
              IMPORTING
                ep_resp = DATA(lv_gr_resp).

            SELECT materialdocument,
                   materialdocumentyear,
                   materialdocumentitem,
                   purchaseorder,
                   purchaseorderitem,
                   goodsmovementtype,
                   material,
                   supplier,
                   plant,
                   batch
              FROM i_materialdocumentitem_2
             WHERE materialdocument     = @wa_mkpf-material_document
               AND materialdocumentyear = @wa_mkpf-material_document_year
              INTO TABLE @DATA(lt_mseg).

            LOOP AT it_temp INTO wa_temp.
              READ TABLE lt_mseg INTO DATA(ls_mseg) WITH KEY purchaseorder     = wa_temp-purord_no
                                                             purchaseorderitem = wa_temp-purord_item
                                                             material          = wa_temp-material.
              wa_temp-matdoc_no   = ls_mseg-materialdocument.
              wa_temp-matdoc_yr   = ls_mseg-materialdocumentyear.
              wa_temp-matdoc_item = ls_mseg-materialdocumentitem.
              wa_temp-batch = ls_mseg-batch.

              MODIFY : it_temp FROM wa_temp.
              CLEAR : wa_temp,ls_mseg.
            ENDLOOP.

            LOOP AT lt_mseg INTO ls_mseg.

              IF ls_mseg-goodsmovementtype NE '101'.
                CALL METHOD zcl_data_sync=>mblb_sync
                  EXPORTING
                    ip_matnr = ls_mseg-material
                    ip_lifnr = ls_mseg-supplier
                    ip_werks = ls_mseg-plant
                  RECEIVING
                    rt_resp  = DATA(lv_mblb_resp).

              ELSEIF ls_mseg-goodsmovementtype EQ '101'.
                CALL METHOD zcl_data_sync=>mat_sync
                  EXPORTING
                    ip_matnr = ls_mseg-material
                    ip_werks = ls_mseg-plant
                  RECEIVING
                    rt_resp  = DATA(lv_mat_resp).
              ENDIF.

              CLEAR : ls_mseg, lv_mblb_resp.
            ENDLOOP.
          ENDIF.

          FREE : it_mdoc,lt_mseg.

          FREE : it_item, it_ibom.
          CLEAR : wa_head, wa_resp, wa_deep,wa_mkpf.
          ep_tabl = CORRESPONDING #( it_temp ).
        ENDIF.

        READ ENTITIES OF zi_mdoc_cret
        ENTITY zi_mdoc_cret
        ALL FIELDS WITH CORRESPONDING #( keys )
        RESULT DATA(lt_result).

        IF lt_result IS NOT INITIAL.
          result = VALUE #( FOR ls_result IN lt_result ( %key = ls_result-%key
                                                         %param = CORRESPONDING #( DEEP ls_result ) ) ).
        ENDIF.
      ENDIF.
    ENDIF.
    CLEAR : lv_user.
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

        READ TABLE it_user INTO DATA(wa_user) INDEX 1.  "#EC CI_NOORDER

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
                                     ( CONV string( 'YY1_HSN_CODE1_MMI' ) )
                                     ( CONV string( 'YY1_MIGO_SGST1_MMI' ) )
                                     ( CONV string( 'YY1_MIGO_SGST1_MMIC' ) )
                                     ( CONV string( 'YY1_MIGO_IGST1_MMI' ) )
                                     ( CONV string( 'YY1_MIGO_IGST1_MMIC' ) )
                                     ( CONV string( 'YY1_MIGO_CGST1_MMI' ) )
                                     ( CONV string( 'YY1_MIGO_CGST1_MMIC' ) )
                                     ( CONV string( 'YY1_DEL_NOTE_QTY_MMI' ) )
                                     ( CONV string( 'YY1_DEL_NOTE_QTY_MMIU' ) )
                                     ( CONV string( 'YY1_ITEM_RATE1_MMI' ) )
                                     ( CONV string( 'YY1_ITEM_RATE1_MMIC' ) )
                                     ( CONV string( 'YY1_DEL_NOTE_QTY_MMIT' ) )
                                     ( CONV string( 'YY1_ERFMG_MMIT' ) )
                                     ( CONV string( 'YY1_ITEM_RATE1_MMIT' ) )
                                     ( CONV string( 'YY1_MIGO_CGST1_MMIT' ) )
                                     ( CONV string( 'YY1_MIGO_IGST1_MMIT' ) )
                                     ( CONV string( 'YY1_MIGO_SGST1_MMIT' ) ) ).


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
        DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( lx_remote )->if_message~get_longtext( ).

        IF ls_business_data IS INITIAL.
          DATA(http_scode) = lx_remote->http_status_code.
          IF http_scode EQ 400.
            DATA(http_err) = lx_remote->http_error_body.

            CALL METHOD zcl_mdoc_cret=>get_error_message
              EXPORTING
                ip_data    = http_err
              IMPORTING
                ep_message = DATA(lt_err_msg)
                ep_mes_tab = DATA(lt_msg_tab).

            IF lt_err_msg IS NOT INITIAL.
              ep_msg = CORRESPONDING #( lt_err_msg ).
            ENDIF.
          ENDIF.
          ep_err_tab = CORRESPONDING #( lt_msg_tab ).
          ep_eror = exception_message.
          CLEAR : http_scode, http_err.
          FREE : lt_err_msg, lt_msg_tab.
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
          IF http_scode EQ 400.
            http_err = lx_remote->http_error_body.
            CALL METHOD zcl_mdoc_cret=>get_error_message
              EXPORTING
                ip_data    = http_err
              IMPORTING
                ep_message = lt_err_msg
                ep_mes_tab = lt_msg_tab.

            IF lt_err_msg IS NOT INITIAL.
              ep_msg = CORRESPONDING #( lt_err_msg ).
            ENDIF.
          ENDIF.
          ep_eror = exception_message.
          ep_err_tab = CORRESPONDING #( lt_msg_tab ).
          CLEAR : http_scode, http_err.
          FREE : lt_err_msg, lt_msg_tab.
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
          IF http_scode EQ 400.
            http_err = lx_remote->http_error_body.
            CALL METHOD zcl_mdoc_cret=>get_error_message
              EXPORTING
                ip_data    = http_err
              IMPORTING
                ep_message = lt_err_msg
                ep_mes_tab = lt_msg_tab.

            IF lt_err_msg IS NOT INITIAL.
              ep_msg = CORRESPONDING #( lt_err_msg ).
            ENDIF.
          ENDIF.
          ep_eror = exception_message.
          ep_err_tab = CORRESPONDING #( lt_msg_tab ).
          CLEAR : http_scode, http_err.
          FREE : lt_err_msg, lt_msg_tab.
        ELSE.
          IF ls_business_data IS NOT INITIAL.
            ep_data = ls_business_data.
          ENDIF.
        ENDIF.

      CATCH cx_abap_context_info_error INTO exc.
        exception_message = cl_message_helper=>get_latest_t100_exception( exc )->if_message~get_longtext( ).
        ##NO_HANDLER

      CATCH cx_http_dest_provider_error INTO DATA(lx_dest).
        ##NO_HANDLER
        exception_message = cl_message_helper=>get_latest_t100_exception( lx_dest )->if_message~get_longtext( ).
        IF ls_business_data IS INITIAL.
          http_scode = lx_remote->http_status_code.
          IF http_scode EQ 400.
            http_err = lx_remote->http_error_body.
            CALL METHOD zcl_mdoc_cret=>get_error_message
              EXPORTING
                ip_data    = http_err
              IMPORTING
                ep_message = lt_err_msg
                ep_mes_tab = lt_msg_tab.

            IF lt_err_msg IS NOT INITIAL.
              ep_msg = CORRESPONDING #( lt_err_msg ).
            ENDIF.
          ENDIF.
          ep_eror = exception_message.
          ep_err_tab = CORRESPONDING #( lt_msg_tab ).
          CLEAR : http_scode, http_err.
          FREE : lt_err_msg, lt_msg_tab.
        ELSE.
          IF ls_business_data IS NOT INITIAL.
            ep_data = ls_business_data.
          ENDIF.
        ENDIF.
    ENDTRY.
    FREE : lv_uname, lv_passd, wa_user,it_user, ls_message, lt_err_msg, lt_msg_tab.
  ENDMETHOD.


  METHOD get_error_message.
    DATA : lt_message       TYPE string_table,
           ls_mes_tab       TYPE ty_message,
           lt_mes_tab       TYPE tt_message,
           wa_error         TYPE ty_json_error,
           lv_regex_pattern TYPE string,
           lo_regex         TYPE REF TO cl_abap_regex,
           lo_match         TYPE REF TO cl_abap_matcher,
           lv_find          TYPE abap_bool.


    IF ip_data IS NOT INITIAL.
      CALL METHOD zcl_mdoc_cret=>json_data
        EXPORTING
          ip_json = ip_data
        CHANGING
          ep_data = wa_error.

      IF wa_error IS NOT INITIAL.
        IF wa_error-error-innererror-errordetails IS NOT INITIAL.
          LOOP AT wa_error-error-innererror-errordetails INTO DATA(ls_error).
            APPEND : ls_error-message TO ep_message.
            CLEAR : ls_error.
          ENDLOOP.

          IF sy-batch EQ abap_false.
            LOOP AT wa_error-error-innererror-errordetails INTO ls_error.
              TRY.

                  IF ls_error-longtext_url CS '%20'.
                    REPLACE ALL OCCURRENCES OF '%20' IN ls_error-longtext_url WITH ` `.
                  ENDIF.

                  IF ls_error-longtext_url CS '%2F'.
                    REPLACE ALL OCCURRENCES OF '%2F' IN ls_error-longtext_url WITH '.'.
                  ENDIF.

                  IF ls_error-longtext_url CS '%3A'.
                    REPLACE ALL OCCURRENCES OF '%3A' IN ls_error-longtext_url WITH ':'.
                  ENDIF.

                  IF ls_error-longtext_url CS '%2C'.
                    REPLACE ALL OCCURRENCES OF '%2C' IN ls_error-longtext_url WITH ','.
                  ENDIF.

                  lv_regex_pattern = |MSGID='([^']*)'|.

                  lo_regex = cl_abap_regex=>create_pcre( pattern  = lv_regex_pattern ).
                  lo_match = lo_regex->create_matcher( text   = ls_error-longtext_url ).

                  lv_find = lo_match->find_next( ).

                  IF lv_find EQ 'X'.
                    ls_mes_tab-msgty = 'E'.
                    ls_mes_tab-msgid = lo_match->get_submatch( index = 1 ).
                  ENDIF.

                  CLEAR : lv_regex_pattern, lo_regex, lo_match, lv_find.

                  lv_regex_pattern = |MSGNO='([^']*)'|.

                  lo_regex = cl_abap_regex=>create_pcre( pattern  = lv_regex_pattern ).
                  lo_match = lo_regex->create_matcher( text   = ls_error-longtext_url ).

                  lv_find = lo_match->find_next( ).

                  IF lv_find EQ 'X'.
                    ls_mes_tab-msgno = lo_match->get_submatch( index = 1 ).
                  ENDIF.

                  CLEAR : lv_regex_pattern, lo_regex, lo_match, lv_find.

                  lv_regex_pattern = |MESSAGE_V1='([^']*)'|.

                  lo_regex = cl_abap_regex=>create_pcre( pattern  = lv_regex_pattern ).
                  lo_match = lo_regex->create_matcher( text   = ls_error-longtext_url ).

                  lv_find = lo_match->find_next( ).

                  IF lv_find EQ 'X'.
                    ls_mes_tab-msgv1 = lo_match->get_submatch( index = 1 ).
                  ENDIF.

                  CLEAR : lv_regex_pattern, lo_regex, lo_match, lv_find.

                  lv_regex_pattern = |MESSAGE_V2='([^']*)'|.

                  lo_regex = cl_abap_regex=>create_pcre( pattern  = lv_regex_pattern ).
                  lo_match = lo_regex->create_matcher( text   = ls_error-longtext_url ).

                  lv_find = lo_match->find_next( ).

                  IF lv_find EQ 'X'.
                    ls_mes_tab-msgv2 = lo_match->get_submatch( index = 1 ).
                  ENDIF.

                  CLEAR : lv_regex_pattern, lo_regex, lo_match, lv_find.

                  lv_regex_pattern = |MESSAGE_V3='([^']*)'|.

                  lo_regex = cl_abap_regex=>create_pcre( pattern  = lv_regex_pattern ).
                  lo_match = lo_regex->create_matcher( text   = ls_error-longtext_url ).

                  lv_find = lo_match->find_next( ).

                  IF lv_find EQ 'X'.
                    ls_mes_tab-msgv3 = lo_match->get_submatch( index = 1 ).
                  ENDIF.

                  CLEAR : lv_regex_pattern, lo_regex, lo_match, lv_find.

                  lv_regex_pattern = |MESSAGE_V4='([^']*)'|.

                  lo_regex = cl_abap_regex=>create_pcre( pattern  = lv_regex_pattern ).
                  lo_match = lo_regex->create_matcher( text   = ls_error-longtext_url ).

                  lv_find = lo_match->find_next( ).

                  IF lv_find EQ 'X'.
                    DATA(lv_msg3) = lo_match->get_submatch( index = 1 ).

                    SPLIT lv_msg3 AT '%20' INTO DATA(lv_str1) DATA(lv_str2).
                    CONCATENATE lv_str1 lv_str2 INTO ls_mes_tab-msgv4 SEPARATED BY space.
                  ENDIF.

                  CLEAR : lv_regex_pattern, lo_regex, lo_match, lv_msg3, lv_str1, lv_str2.

                  IF ls_mes_tab IS NOT INITIAL.
                    APPEND : ls_mes_tab TO lt_mes_tab.
                    CLEAR : ls_mes_tab.
                  ENDIF.

                CATCH cx_root INTO DATA(lx_regex_error).
                  DATA(regex_exception) = cl_message_helper=>get_latest_t100_exception( lx_regex_error )->if_message~get_longtext( ).
              ENDTRY.
              CLEAR: ls_error.
            ENDLOOP.

            IF lt_mes_tab IS NOT INITIAL.
              ep_mes_tab = CORRESPONDING #( lt_mes_tab ).
            ENDIF.

            FREE : lt_mes_tab.
          ENDIF.
        ELSE.
          APPEND : | { wa_error-error-message-value } | TO ep_message.
          APPEND : | { wa_error-error-code } | TO ep_message.
        ENDIF.
        FREE : wa_error.
      ENDIF.
    ENDIF.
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
    DATA: lv_tims     TYPE timestamp,
          lv_sec1     TYPE i,
          lv_sec2     TYPE i,
          lv_diff_sec TYPE i,
          lv_diff_min TYPE i.

    GET TIME STAMP FIELD lv_tims.

    TRY.
        CONVERT TIME STAMP lv_tims
                TIME ZONE cl_abap_context_info=>get_user_time_zone( )
                INTO DATE DATA(lv_date)
                     TIME DATA(lv_time).

        CONVERT TIME STAMP ip_gtime
                TIME ZONE cl_abap_context_info=>get_user_time_zone( )
                INTO DATE DATA(lv_gdate)
                     TIME DATA(lv_gtime).

      CATCH cx_abap_context_info_error INTO DATA(lx_error).
        DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( lx_error )->if_message~get_longtext( ).
        "handle exception
    ENDTRY.

    lv_sec1 = ( lv_time(2) * 3600 ) + ( lv_time+2(2) * 60 ) + ( lv_time+4(2) ).

    lv_sec2 = ( lv_gtime(2) * 3600 ) + ( lv_gtime+2(2) * 60 ) + ( lv_gtime+4(2) ).

    DATA(lv_btime) = lv_sec1 - lv_sec2.

    lv_diff_min = lv_btime / 60 .

    IF lv_diff_min LT 7.
      rt_flag = 'X'.
    ENDIF.
  ENDMETHOD.


  METHOD check_bom.
    DATA(ls_tabl) = ip_tabl.

    SELECT
    SINGLE schedulingagreement,
           schedulingagreementitem,
           subcontractor,
           supplierissubcontractor,
           purchasingdocumentitemcategory
      FROM i_schedgagrmtitmtp_2
     WHERE schedulingagreement EQ @ls_tabl-purordno
       AND schedulingagreementitem EQ @ls_tabl-purorditem
*       and SupplierIsSubcontractor eq 'X'
      INTO @DATA(ls_vend_sch).

    IF ls_vend_sch IS INITIAL.
      SELECT
      SINGLE purchaseorder,
             purchaseorderitem,
             subcontractor,
             supplierissubcontractor,
             purchaseorderitemcategory
        FROM i_purchaseorderitemapi01
       WHERE purchaseorder EQ @ls_tabl-purordno
         AND purchaseorderitem EQ @ls_tabl-purorditem
*               and SupplierIsSubcontractor eq 'X'
        INTO @DATA(ls_vend_por).
    ENDIF.

    IF ls_vend_sch IS NOT INITIAL.
      DATA(lt_date) = zcl_mdoc_cret=>get_month_dates( ip_sydate =  cl_abap_context_info=>get_system_date( ) ).

      IF ls_vend_sch-purchasingdocumentitemcategory EQ 3.
        SELECT *
          FROM i_schedglineapi01
         WHERE schedulingagreement EQ @ls_vend_sch-schedulingagreement
           AND schedulingagreementitem EQ @ls_vend_sch-schedulingagreementitem
           AND schedulelinedeliverydate IN @lt_date
          INTO TABLE @DATA(lt_s_schl).

        IF lt_s_schl IS NOT INITIAL.
          SORT lt_s_schl BY schedulingagreement schedulingagreementitem scheduleline DESCENDING.
          DELETE ADJACENT DUPLICATES FROM lt_s_schl COMPARING schedulingagreement schedulingagreementitem.

          READ TABLE lt_s_schl INTO DATA(ls_s_schl) WITH KEY schedulingagreement = ls_vend_sch-schedulingagreement
                                                             schedulingagreementitem = ls_vend_sch-schedulingagreementitem.

          IF ls_s_schl IS NOT INITIAL.

            READ ENTITIES OF i_schedgagrmthdrtp_2
            ENTITY purschedgagrmtitmscheduleline
            BY \_schedgagrmtsubcontrgcomp
            ALL FIELDS WITH VALUE #( ( %key-schedulingagreement = ls_vend_sch-schedulingagreement
                                       %key-schedulingagreementitem = ls_vend_sch-schedulingagreementitem
                                       %key-scheduleline = ls_s_schl-scheduleline ) )
            RESULT DATA(lt_sch_result)
            FAILED DATA(lt_sch_failed)
            REPORTED DATA(lt_sch_reported).

            IF lt_sch_result IS INITIAL.
              rt_flag = 'X'.
            ENDIF.
          ENDIF.
        ENDIF.

        FREE : lt_sch_result, lt_sch_failed, lt_sch_reported, ls_s_schl,lt_s_schl, ls_vend_sch.
      ENDIF.
    ENDIF.

    IF ls_vend_por IS NOT INITIAL.
      IF ls_vend_por-purchaseorderitemcategory EQ 3.
        SELECT *
          FROM i_purordschedulelineapi01
         WHERE purchaseorder EQ @ls_vend_por-purchaseorder
           AND purchaseorderitem EQ @ls_vend_por-purchaseorderitem
          INTO TABLE @DATA(lt_pline).

        IF lt_pline IS NOT INITIAL.
          SORT lt_pline BY purchaseorder ASCENDING purchaseorderitem ASCENDING purchaseorderscheduleline DESCENDING.
          DELETE ADJACENT DUPLICATES FROM lt_pline COMPARING purchaseorder purchaseorderitem.
          READ TABLE lt_pline INTO DATA(ls_pline) INDEX 1.

          READ ENTITIES OF i_purchaseordertp_2
          ENTITY purchaseorderscheduleline
          BY \_subcontractingcomponent
          ALL FIELDS WITH VALUE #( ( %key-purchaseorder = ls_vend_por-purchaseorder
                                     %key-purchaseorderitem = ls_vend_por-purchaseorderitem
                                     %key-scheduleline = ls_pline-purchaseorderscheduleline ) )
          RESULT DATA(lt_por_result)
          FAILED DATA(lt_por_failed)
          REPORTED DATA(lt_por_reported).

          IF lt_por_result IS INITIAL.
            rt_flag = 'X'.
          ENDIF.
        ENDIF.
      ENDIF.

      FREE : lt_por_result, lt_por_failed, lt_pline, ls_pline, ls_vend_por.
    ENDIF.

    FREE : lt_date.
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


  METHOD get_soqty.
    DATA : lv_squan TYPE menge_d,
           lv_gquan TYPE menge_d.

    DATA(lt_dates) = zcl_mdoc_cret=>get_month_dates( ip_sydate =  cl_abap_context_info=>get_system_date( ) ).

    SELECT *
      FROM i_purordschedulelineapi01
     WHERE purchaseorder EQ @ip_ebeln
       AND purchaseorderitem EQ @ip_ebelp
*       and ScheduleLineDeliveryDate in @lt_dates
      INTO TABLE @DATA(it_p_schl).

    IF it_p_schl IS INITIAL.
      SELECT *
         FROM i_schedglineapi01
        WHERE schedulingagreement EQ @ip_ebeln
          AND schedulingagreementitem EQ @ip_ebelp
          AND schedulelinedeliverydate IN @lt_dates
         INTO TABLE @DATA(it_s_schl).
    ENDIF.

    IF it_p_schl IS NOT INITIAL.
      LOOP AT it_p_schl INTO DATA(wa_p_schl).
        CASE wa_p_schl-delivdatecategory.
          WHEN '1'.
            IF wa_p_schl-schedulelineorderquantity GT wa_p_schl-roughgoodsreceiptqty.
              rt_soqty = rt_soqty + ( wa_p_schl-schedulelineorderquantity - wa_p_schl-roughgoodsreceiptqty ).
            ENDIF.
          WHEN OTHERS.
            IF wa_p_schl-schedulelineorderquantity GT wa_p_schl-roughgoodsreceiptqty.
              IF rt_soqty GT 0.
                rt_soqty = rt_soqty + ( wa_p_schl-schedulelineorderquantity - wa_p_schl-roughgoodsreceiptqty ).
              ELSE.
                rt_soqty = wa_p_schl-schedulelineorderquantity - wa_p_schl-roughgoodsreceiptqty.
              ENDIF.
            ENDIF.
        ENDCASE.
      ENDLOOP.
    ENDIF.

    IF it_s_schl IS NOT INITIAL.
      LOOP AT it_s_schl INTO DATA(wa_s_schl).
        CASE wa_s_schl-delivdatecategory.
          WHEN '1'.
            IF wa_s_schl-schedulelineorderquantity GT wa_s_schl-roughgoodsreceiptqty.
              rt_soqty = rt_soqty + ( wa_s_schl-schedulelineorderquantity - wa_s_schl-roughgoodsreceiptqty ).
            ENDIF.
          WHEN OTHERS.
            IF wa_s_schl-schedulelineorderquantity GT wa_s_schl-roughgoodsreceiptqty.
              IF rt_soqty GT 0.
                rt_soqty = rt_soqty + ( wa_s_schl-schedulelineorderquantity - wa_s_schl-roughgoodsreceiptqty ).
              ELSE.
                rt_soqty = wa_s_schl-schedulelineorderquantity - wa_s_schl-roughgoodsreceiptqty.
              ENDIF.
            ENDIF.
        ENDCASE.
      ENDLOOP.
    ENDIF.

    FREE : it_s_schl, it_p_schl.
    CLEAR : wa_s_schl, wa_p_schl.
  ENDMETHOD.


  METHOD get_dupl_gr_tabl.
    DATA : rg_budat TYPE RANGE OF budat.

    DATA(ls_data) = ip_data.

    CALL METHOD zcl_mdoc_cret=>get_fiscal_dates
      EXPORTING
        ip_zxdat = ls_data-vend_inv_date
      IMPORTING
        ep_fdate = DATA(lv_fdate)
        ep_ldate = DATA(lv_ldate).

    IF lv_fdate IS NOT INITIAL AND lv_ldate IS NOT INITIAL.
      APPEND VALUE #( sign = 'I' option = 'BT' low = lv_fdate high = lv_ldate ) TO rg_budat.
    ENDIF.

    IF ls_data IS NOT INITIAL.
      SELECT a~materialdocument,
             a~materialdocumentyear,
             b~materialdocumentitem,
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
         AND b~goodsmovementtype EQ '101'
        INTO TABLE @DATA(it_head).
    ENDIF.

    IF it_head IS NOT INITIAL.

      SELECT a~materialdocument,
             a~materialdocumentyear,
             b~materialdocumentitem,
             a~postingdate,
             a~referencedocument,
             a~documentdate,
             a~inventorytransactiontype,
             a~materialdocumentheadertext,
             b~supplier,
             b~reversedmaterialdocument,
             b~reversedmaterialdocumentyear,
             b~reversedmaterialdocumentitem
        FROM i_materialdocumentheader_2 AS a
       INNER JOIN i_materialdocumentitem_2 AS b
          ON b~materialdocument EQ a~materialdocument
         AND b~materialdocumentyear EQ a~materialdocumentyear
         FOR ALL ENTRIES IN @it_head               "#EC CI_NO_TRANSFORM
       WHERE b~reversedmaterialdocument EQ @it_head-materialdocument
         AND b~reversedmaterialdocumentyear EQ @it_head-materialdocumentyear
         AND b~reversedmaterialdocumentitem EQ @it_head-materialdocumentitem
         AND b~supplier EQ @ls_data-vendor_no
         AND b~goodsmovementtype EQ '102'
        INTO TABLE @DATA(it_mcnl).

      IF it_mcnl IS INITIAL.
        READ TABLE it_head INTO DATA(wa_head) INDEX 1.  "#EC CI_NOORDER
        ep_mblnr = wa_head-materialdocument.
        ep_xblnr = ls_data-vend_inv_no.
      ENDIF.
      CLEAR : wa_head.
    ENDIF.

    CLEAR : ls_data, lv_fdate, lv_ldate.
    FREE : it_head, rg_budat, it_mcnl.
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
    IF ip_unit IS NOT INITIAL.
      SELECT
      SINGLE unitofmeasure,
             unitofmeasureisocode,
             unitofmeasure_e
        FROM i_unitofmeasure
       WHERE unitofmeasure EQ @ip_unit
        INTO @DATA(ls_punit).

      rt_unit = ls_punit-unitofmeasure_e.
      CONDENSE rt_unit NO-GAPS.
      CLEAR : ls_punit.
    ENDIF.
  ENDMETHOD.


  METHOD get_bom.
    TYPES : tt_por_result TYPE TABLE FOR READ RESULT i_purchaseordertp_2\\purchaseorderscheduleline\_subcontractingcomponent,
            tt_sch_result TYPE TABLE FOR READ RESULT i_schedgagrmthdrtp_2\\purschedgagrmtitmscheduleline\_schedgagrmtsubcontrgcomp.

    DATA : ls_por_bom        TYPE ty_gr_bom,
           lt_por_bom        TYPE tt_gr_bom,
           ls_sch_bom        TYPE ty_gr_bom,
           lt_sch_bom        TYPE tt_gr_bom,
           lt_bom_por_data   TYPE tt_bom_table,
           lt_bom_sch_data   TYPE tt_bom_table,
           lt_bom_data       TYPE tt_bom_table,
           ls_dat_inpt       TYPE ty_gr_cret_tmp,
           lt_dat_inpt       TYPE tt_gr_cret_tmp,
           ls_bom_inpt       TYPE ty_bom_input,
           lt_bom_inpt       TYPE STANDARD TABLE OF ty_bom_input WITH DEFAULT KEY,
           lt_por_result_tmp TYPE tt_por_result,
           lt_por_result     TYPE tt_por_result,
           lt_sch_result_tmp TYPE tt_sch_result,
           lt_sch_result     TYPE tt_sch_result.

    DATA : lv_bquan TYPE menge_d,
           lv_blqty TYPE menge_d,
           lv_cnqty TYPE menge_d.

    lt_dat_inpt = CORRESPONDING #( ip_data ).

    IF lt_dat_inpt IS NOT INITIAL.
      LOOP AT lt_dat_inpt INTO ls_dat_inpt.
        CASE ls_dat_inpt-doctyp.
          WHEN 'POR'.
            ls_bom_inpt-fgmat = ls_dat_inpt-material.
            ls_bom_inpt-plant = ls_dat_inpt-plant.

            lt_bom_por_data = zcl_mdoc_cret=>get_bom_data( ip_data = ls_bom_inpt ).

            IF lt_bom_por_data IS NOT INITIAL.
              APPEND LINES OF lt_bom_por_data TO lt_bom_data.
            ENDIF.

            SELECT *
              FROM i_purordschedulelineapi01  "#EC CI_ALL_FIELDS_NEEDED
             WHERE purchaseorder EQ @ls_dat_inpt-purord_no
               AND purchaseorderitem EQ @ls_dat_inpt-purord_item
              INTO TABLE @DATA(lt_p_schl).

            IF lt_p_schl IS NOT INITIAL.
              SORT lt_p_schl BY purchaseorder ASCENDING purchaseorderitem ASCENDING purchaseorderscheduleline DESCENDING.
              DELETE ADJACENT DUPLICATES FROM lt_p_schl COMPARING purchaseorder purchaseorderitem.
              READ TABLE lt_p_schl INTO DATA(ls_p_schl) INDEX 1.

              READ ENTITIES OF i_purchaseordertp_2 ##EML_IN_LOOP_OK
              ENTITY purchaseorderscheduleline
              BY \_subcontractingcomponent
              ALL FIELDS WITH VALUE #( ( %key-purchaseorder = ls_dat_inpt-purord_no
                                         %key-purchaseorderitem = ls_dat_inpt-purord_item
                                         %key-scheduleline = ls_p_schl-purchaseorderscheduleline ) )

              LINK DATA(lt_por_result_lnk)
              RESULT lt_por_result_tmp
              FAILED DATA(lt_por_failed)
              REPORTED DATA(lt_por_reported).

              IF lt_por_result_tmp IS NOT INITIAL.
                APPEND LINES OF lt_por_result_tmp TO lt_por_result.
              ENDIF.
            ENDIF.

            FREE : lt_por_result_tmp, lt_por_failed, lt_por_reported, lt_p_schl, lt_bom_por_data.
          WHEN 'SCH'.

            DATA(lt_date) = zcl_mdoc_cret=>get_month_dates( ip_sydate =  cl_abap_context_info=>get_system_date( ) ).

            ls_bom_inpt-fgmat = ls_dat_inpt-material.
            ls_bom_inpt-plant = ls_dat_inpt-plant.

            lt_bom_sch_data = zcl_mdoc_cret=>get_bom_data( ip_data = ls_bom_inpt ).

            IF lt_bom_sch_data IS NOT INITIAL.
              APPEND LINES OF lt_bom_sch_data TO lt_bom_data.
            ENDIF.

            SELECT *
              FROM i_schedglineapi01
*                       for all entries in @lt_resb
             WHERE schedulingagreement EQ @ls_dat_inpt-purord_no "lt_resb-PurchasingDocument
               AND schedulingagreementitem EQ @ls_dat_inpt-purord_item "lt_retsb-PurchasingDocumentItem
*                       and ScheduleLineDeliveryDate in @lt_date
              INTO TABLE @DATA(lt_s_schl).

            IF lt_s_schl IS NOT INITIAL.
              SORT lt_s_schl BY schedulingagreement schedulingagreementitem schedulelinedeliverydate DESCENDING.
              DELETE ADJACENT DUPLICATES FROM lt_s_schl COMPARING schedulingagreement schedulingagreementitem.

              READ TABLE lt_s_schl INTO DATA(ls_s_schl) INDEX 1.

              READ ENTITIES OF i_schedgagrmthdrtp_2 ##EML_IN_LOOP_OK
              ENTITY purschedgagrmtitmscheduleline
              BY \_schedgagrmtsubcontrgcomp
              ALL FIELDS WITH VALUE #( ( %key-schedulingagreement = ls_dat_inpt-purord_no
                                         %key-schedulingagreementitem = ls_dat_inpt-purord_item
                                         %key-scheduleline = ls_s_schl-scheduleline ) )
              RESULT lt_sch_result_tmp
              FAILED DATA(lt_sch_failed)
              REPORTED DATA(lt_sch_reported).

              IF lt_sch_result_tmp IS NOT INITIAL.
                APPEND LINES OF lt_sch_result_tmp TO lt_sch_result.
              ENDIF.
            ENDIF.

            FREE : lt_sch_result_tmp, lt_sch_failed, lt_sch_reported, lt_s_schl, lt_bom_sch_data.
        ENDCASE.
        CLEAR : ls_dat_inpt.
      ENDLOOP.

      IF lt_por_result IS NOT INITIAL.
        SELECT *
          FROM zi_mdoc_batch_stock
           FOR ALL ENTRIES IN @lt_por_result
         WHERE material EQ @lt_por_result-material
           AND plant EQ @lt_por_result-plant
           AND supplier IS NOT INITIAL
           AND batch IS NOT INITIAL
           AND totalstock GT 0
          INTO TABLE @DATA(lt_chrg).

        SELECT *
          FROM zi_mdoc_stock
           FOR ALL ENTRIES IN @lt_por_result
         WHERE material EQ @lt_por_result-material
           AND plant EQ @lt_por_result-plant
           AND supplier IS NOT INITIAL
          INTO TABLE @DATA(lt_chrg_total).

        SORT lt_chrg BY material ASCENDING plant ASCENDING storagelocation ASCENDING batch ASCENDING.
        SORT lt_chrg_total BY material ASCENDING plant ASCENDING storagelocation ASCENDING.


        LOOP AT lt_por_result INTO DATA(ls_por_result).
          READ TABLE lt_dat_inpt INTO ls_dat_inpt WITH KEY doctyp = 'POR'
                                                           purord_no = ls_por_result-purchaseorder
                                                           purord_item = ls_por_result-purchaseorderitem
                                                           plant = ls_por_result-plant.
          READ TABLE lt_bom_data INTO DATA(ls_bom_data) WITH KEY billofmaterialcomponent = ls_por_result-material
                                                                 bomhdrrootmatlhiernode = ls_dat_inpt-material.

          IF ls_bom_data IS NOT INITIAL.
            lv_bquan = ls_dat_inpt-actual_qty * ls_bom_data-componentquantityincompuom. "ls_bom_data-BillOfMaterialItemQuantity.

            IF lt_chrg IS NOT INITIAL.
              IF lv_bquan GT 0.
                lv_blqty = lv_bquan.
                LOOP AT lt_chrg INTO DATA(ls_chrg) WHERE material = ls_por_result-material
                                                     AND supplier = ls_dat_inpt-vendor_no.
                  IF lv_blqty GT 0 AND ls_chrg-totalstock GT 0.
                    ls_por_bom-sap_uuid = zcl_mdoc_cret=>get_uuid( ).
                    ls_por_bom-material = ls_por_result-material.
                    ls_por_bom-mat_text = zcl_mdoc_cret=>get_mat_text( ip_matnr = ls_por_bom-material ).
                    ls_por_bom-fg_uuid = ls_dat_inpt-sap_uuid.
                    ls_por_bom-fgmaterial = ls_dat_inpt-material.
                    ls_por_bom-fg_mat_text = ls_dat_inpt-mat_text.
                    ls_por_bom-batch = ls_chrg-batch.
                    ls_por_bom-bom_qty = COND #( WHEN lv_blqty LT ls_chrg-totalstock THEN lv_blqty
                                                 ELSE ls_chrg-totalstock ).
                    ls_por_bom-bom_unit = ls_chrg-materialbaseunit. "ls_por_result-EntryUnit.
                    ls_por_bom-gate_no = ls_dat_inpt-gate_no.
                    ls_por_bom-plant  = ls_chrg-plant.
                    ls_por_bom-str_loc = ls_dat_inpt-str_loc. "ls_por_result-StorageLocation.
                    ls_por_bom-purord_no = ls_dat_inpt-purord_no.
                    ls_por_bom-purord_item = ls_dat_inpt-purord_item.
                    ls_por_bom-vendor_no = ls_dat_inpt-vendor_no.
                    ls_por_bom-created_by = cl_abap_context_info=>get_user_technical_name( ).
                    ls_por_bom-display_by = cl_abap_context_info=>get_user_technical_name( ).
                    GET TIME STAMP FIELD ls_por_bom-created_at.

                    lv_cnqty = lv_cnqty + ls_por_bom-bom_qty.
                    lv_blqty = lv_blqty - ls_por_bom-bom_qty.
                    ls_chrg-totalstock = ls_chrg-totalstock - ls_por_bom-bom_qty.

                    APPEND : ls_por_bom TO lt_por_bom.
                    MODIFY : lt_chrg FROM ls_chrg.
                    CLEAR : ls_por_bom, ls_chrg.
                    IF lv_blqty EQ 0.
                      EXIT.
                    ENDIF.
                  ENDIF.
                ENDLOOP.
              ELSEIF lv_bquan LT 0.
                ls_por_bom-sap_uuid = zcl_mdoc_cret=>get_uuid( ).
                ls_por_bom-material = ls_por_result-material.
                ls_por_bom-mat_text = zcl_mdoc_cret=>get_mat_text( ip_matnr = ls_por_bom-material ).
                ls_por_bom-fg_uuid = ls_dat_inpt-sap_uuid.
                ls_por_bom-fgmaterial = ls_dat_inpt-material.
                ls_por_bom-fg_mat_text = ls_dat_inpt-mat_text.
                ls_por_bom-bom_qty = lv_bquan.
                ls_por_bom-bom_unit = zcl_mdoc_cret=>get_unit( ip_unit = ls_bom_data-billofmaterialitemunit ). "ls_por_result-EntryUnit.
                ls_por_bom-gate_no = ls_dat_inpt-gate_no.
                ls_por_bom-plant  = ls_dat_inpt-plant.
                ls_por_bom-str_loc = ls_dat_inpt-str_loc. "ls_por_result-StorageLocation.
*                            ls_por_bom-purord_no = ip_data-purord_no.
*                            ls_por_bom-purord_item = ip_data-purord_item.
                ls_por_bom-vendor_no = ls_dat_inpt-vendor_no.
                ls_por_bom-created_by = cl_abap_context_info=>get_user_technical_name( ).
                ls_por_bom-display_by = cl_abap_context_info=>get_user_technical_name( ).
                GET TIME STAMP FIELD ls_por_bom-created_at.

                APPEND : ls_por_bom TO lt_por_bom.
                CLEAR : ls_por_bom.
              ENDIF.
            ENDIF.
          ENDIF.
          CLEAR : ls_por_result, ls_dat_inpt, lv_blqty, ls_bom_data.
        ENDLOOP.

        IF lt_por_bom IS NOT INITIAL.
          rt_tabl = CORRESPONDING #( lt_por_bom ).
        ENDIF.
      ENDIF.

      IF lt_sch_result IS NOT INITIAL.
        SELECT *
          FROM zi_mdoc_batch_stock
           FOR ALL ENTRIES IN @lt_sch_result
         WHERE material EQ @lt_sch_result-material
           AND plant EQ @lt_sch_result-plant
           AND supplier IS NOT INITIAL
           AND batch IS NOT INITIAL
           AND totalstock GT 0
          INTO TABLE @lt_chrg.

        SELECT *
          FROM zi_mdoc_stock
           FOR ALL ENTRIES IN @lt_sch_result
         WHERE material EQ @lt_sch_result-material
           AND plant EQ @lt_sch_result-plant
           AND supplier IS NOT INITIAL
          INTO TABLE @lt_chrg_total.

        SORT lt_chrg BY material ASCENDING plant ASCENDING storagelocation ASCENDING batch ASCENDING.
        SORT lt_chrg_total BY material ASCENDING plant ASCENDING storagelocation ASCENDING.

        LOOP AT lt_sch_result INTO DATA(ls_sch_result).
          READ TABLE lt_dat_inpt INTO ls_dat_inpt WITH KEY doctyp = 'SCH'
                                                           purord_no = ls_sch_result-schedulingagreement
                                                           purord_item = ls_sch_result-schedulingagreementitem
                                                           plant = ls_sch_result-plant.
          READ TABLE lt_bom_data INTO ls_bom_data WITH KEY billofmaterialcomponent = ls_sch_result-material
                                                           bomhdrrootmatlhiernode = ls_dat_inpt-material.
          lv_bquan = ls_dat_inpt-actual_qty * ls_bom_data-componentquantityincompuom. "ls_bom_data-BillOfMaterialItemQuantity.
          IF lt_chrg IS NOT INITIAL.
            IF lv_bquan GT 0.
              lv_blqty = lv_bquan.
              LOOP AT lt_chrg INTO ls_chrg WHERE material = ls_sch_result-material
                                             AND supplier = ls_dat_inpt-vendor_no.

                IF lv_blqty GT 0 AND ls_chrg-totalstock GT 0.
                  ls_sch_bom-sap_uuid = zcl_mdoc_cret=>get_uuid( ).
                  ls_sch_bom-material = ls_sch_result-material.
                  ls_sch_bom-mat_text = zcl_mdoc_cret=>get_mat_text( ip_matnr = ls_sch_bom-material ).
                  ls_sch_bom-fg_uuid = ls_dat_inpt-sap_uuid.
                  ls_sch_bom-fgmaterial = ls_dat_inpt-material.
                  ls_sch_bom-fg_mat_text = ls_dat_inpt-mat_text.
                  ls_sch_bom-batch = ls_chrg-batch.
                  ls_sch_bom-bom_qty = COND #( WHEN lv_blqty LT ls_chrg-totalstock THEN lv_blqty
                                               ELSE ls_chrg-totalstock ).
                  ls_sch_bom-bom_unit = zcl_mdoc_cret=>get_unit( ip_unit = ls_chrg-materialbaseunit ). "ls_sch_result-EntryUnit.
                  ls_sch_bom-gate_no = ls_dat_inpt-gate_no.
                  ls_sch_bom-plant  = ls_chrg-plant.
                  ls_sch_bom-str_loc = ls_dat_inpt-str_loc. "ls_sch_result-StorageLocation.
                  ls_sch_bom-purord_no = ls_dat_inpt-purord_no.
                  ls_sch_bom-purord_item = ls_dat_inpt-purord_item.
                  ls_sch_bom-vendor_no = ls_dat_inpt-vendor_no.
                  ls_sch_bom-created_by = cl_abap_context_info=>get_user_technical_name( ).
                  ls_sch_bom-display_by = cl_abap_context_info=>get_user_technical_name( ).
                  GET TIME STAMP FIELD ls_sch_bom-created_at.

                  lv_cnqty = lv_cnqty + ls_por_bom-bom_qty.

                  lv_blqty = lv_blqty - ls_sch_bom-bom_qty.

                  ls_chrg-totalstock = ls_chrg-totalstock - ls_sch_bom-bom_qty.

                  APPEND : ls_sch_bom TO lt_sch_bom.
                  MODIFY : lt_chrg FROM ls_chrg.
                  CLEAR : ls_chrg, ls_sch_bom.

                  IF lv_blqty EQ 0.
                    EXIT.
                  ENDIF.
                ENDIF.
              ENDLOOP.
            ELSEIF lv_bquan LT 0.
              ls_sch_bom-sap_uuid = zcl_mdoc_cret=>get_uuid( ).
              ls_sch_bom-material = ls_sch_result-material.
              ls_sch_bom-mat_text = zcl_mdoc_cret=>get_mat_text( ip_matnr = ls_sch_bom-material ).
              ls_sch_bom-fg_uuid = ls_dat_inpt-sap_uuid.
              ls_sch_bom-fgmaterial = ls_dat_inpt-material.
              ls_sch_bom-fg_mat_text = ls_dat_inpt-mat_text.
              ls_sch_bom-bom_qty = COND #( WHEN lv_bquan LT 0 THEN lv_bquan ).
              ls_sch_bom-bom_unit = zcl_mdoc_cret=>get_unit( ip_unit =  ls_bom_data-billofmaterialitemunit ). "ls_sch_result-EntryUnit.
              ls_sch_bom-gate_no = ls_dat_inpt-gate_no.
              ls_sch_bom-plant  = ls_chrg-plant.
              ls_sch_bom-str_loc = ls_dat_inpt-str_loc. "ls_sch_result-StorageLocation.
*                        ls_sch_bom-purord_no = ls_dat_inpt-purord_no.
*                        ls_sch_bom-purord_item = ls_dat_inpt-purord_item.
              ls_sch_bom-vendor_no = ls_dat_inpt-vendor_no.
              ls_sch_bom-created_by = cl_abap_context_info=>get_user_technical_name( ).
              ls_sch_bom-display_by = cl_abap_context_info=>get_user_technical_name( ).
              GET TIME STAMP FIELD ls_sch_bom-created_at.

              APPEND : ls_sch_bom TO lt_sch_bom.
              CLEAR : ls_sch_bom.
            ENDIF.
          ENDIF.
          CLEAR : ls_sch_result, ls_dat_inpt, lv_blqty, ls_bom_data.
        ENDLOOP.

        IF lt_sch_bom IS NOT INITIAL.
          rt_tabl = CORRESPONDING #( lt_sch_bom ).
        ENDIF.
      ENDIF.

      FREE : lt_por_result, lt_chrg, lt_chrg_total, lt_dat_inpt, lt_bom_data,
             lt_sch_result, lv_bquan, lv_cnqty.
    ENDIF.
  ENDMETHOD.


  METHOD get_mat_text.
    SELECT
    SINGLE *
      FROM i_productdescription
     WHERE product EQ @ip_matnr
       AND language EQ 'E'
      INTO @DATA(ls_text).

    IF ls_text IS NOT INITIAL.
      rt_text = ls_text-productdescription.
    ENDIF.

    CLEAR : ls_text.
  ENDMETHOD.


  METHOD get_bom_data.

    DATA : ls_bom_table TYPE ty_bom_table,
           lt_bom_table TYPE tt_bom_table.

    SELECT
    SINGLE *
      FROM i_productionversiontp              "#EC CI_ALL_FIELDS_NEEDED
     WHERE material EQ @ip_data-fgmat
       AND plant EQ @ip_data-plant
*       and BillOfOperationsGroup is initial
      INTO @DATA(ls_pver).

    READ ENTITIES OF i_productionversiontp ##EML_IN_LOOP_OK
    ENTITY productionversion
    ALL FIELDS WITH VALUE #( (  material = ls_pver-material
                                plant = ls_pver-plant
                                productionversion = ls_pver-productionversion  ) )
    RESULT DATA(lt_pver_result)
    FAILED DATA(lt_pver_failed)
    REPORTED DATA(lt_pver_reported).

    IF lt_pver_result IS NOT INITIAL.
      LOOP AT lt_pver_result INTO DATA(ls_pver_result).
        READ ENTITIES OF i_billofmaterialtp_2  ##EML_IN_LOOP_OK
        ENTITY billofmaterial
        EXECUTE explodebom
        FROM VALUE #(   (   plant                    = ls_pver_result-plant
                            material                 = ls_pver_result-material
                            billofmaterialvariant    = ls_pver_result-billofmaterialvariant

                            %param-bomexplosionapplication = 'PP01'
                            %param-requiredquantity        = 1
                            %param-explodebomlevelvalue    = 0
                            %param-bomexplosionismultilevel = ' ' ) )
        RESULT DATA(lt_bom_result)
        FAILED DATA(lt_bom_failed)
        REPORTED DATA(lt_bom_reported).
      ENDLOOP.

      IF lt_bom_result IS NOT INITIAL.
        LOOP AT lt_bom_result INTO DATA(ls_bom_result).
          ls_bom_table = CORRESPONDING #( ls_bom_result-%param ).
          ls_bom_table-fgmat = ls_bom_result-material.
          APPEND : ls_bom_table TO lt_bom_table.
          CLEAR : ls_bom_table.
        ENDLOOP.

        IF lt_bom_result IS NOT INITIAL.
          rt_data = CORRESPONDING #( lt_bom_table ).
        ENDIF.
      ENDIF.
    ENDIF.
  ENDMETHOD.


  METHOD recalculatebom.

  ENDMETHOD.


  METHOD check_mcnl.
    SELECT a~materialdocument,
           a~materialdocumentyear,
           b~materialdocumentitem,
           a~postingdate,
           a~referencedocument,
           a~documentdate,
           a~inventorytransactiontype,
           a~materialdocumentheadertext,
           b~supplier,
           b~reversedmaterialdocument,
           b~reversedmaterialdocumentyear,
           b~reversedmaterialdocumentitem
      FROM i_materialdocumentheader_2 AS a
     INNER JOIN i_materialdocumentitem_2 AS b
        ON b~materialdocument EQ a~materialdocument
       AND b~materialdocumentyear EQ a~materialdocumentyear
     WHERE b~reversedmaterialdocument EQ @ip_mblnr
       AND b~reversedmaterialdocumentyear EQ @ip_mjahr
       AND b~goodsmovementtype EQ '102'
      INTO TABLE @DATA(it_mcnl).

    IF it_mcnl IS NOT INITIAL.
      rt_flag = 'X'.
    ENDIF.

    FREE :it_mcnl.

  ENDMETHOD.
ENDCLASS.
