CLASS zcl_pord_doc_cret DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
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

    TYPES : ty_conf_head TYPE zsc_pord_conf_utl=>tys_prodn_ord_conf_2_type,
            ty_conf_item TYPE zsc_pord_conf_utl=>tys_prodn_ord_conf_matl_doc__2,
            tt_conf_item TYPE STANDARD TABLE OF zsc_pord_conf_utl=>tys_prodn_ord_conf_matl_doc__2 WITH DEFAULT KEY.

    TYPES : BEGIN OF ty_prop_param,
              order_id                   TYPE string,
              order_operation            TYPE string,
              sequence                   TYPE string,
              confirmation_yield_quantit TYPE string,
            END OF ty_prop_param.

    TYPES : BEGIN OF ty_deep_conf.
              INCLUDE TYPE zsc_pord_conf_utl=>tys_prodn_ord_conf_2_type AS header.
    TYPES :   to_prodn_ord_conf_matl_doc TYPE STANDARD TABLE OF zsc_pord_conf_utl=>tys_prodn_ord_conf_matl_doc__2 WITH NON-UNIQUE DEFAULT KEY,
            END OF ty_deep_conf.

    TYPES : BEGIN OF ty_conf,
              confgrp TYPE co_rueck,
              confcnt TYPE cim_count,
            END OF ty_conf.

    TYPES : begin of ty_token,
                token type string,
                cookie type string,
            end of ty_token.

    TYPES : tt_business_data TYPE STANDARD TABLE OF zsc_pord_conf_utl=>tys_aprodnordconfmatldocitem,
            ty_gm_prop       TYPE zsc_pord_conf_utl=>tys_parameters_3.

    TYPES : ty_conf_prop    TYPE zsc_pord_conf_utl=>tys_parameters_2,
            ty_buss_data    TYPE zsc_pord_conf_utl=>tys_aproductionorderconf_2,
            tt_conf_gm_item TYPE STANDARD TABLE OF zsc_pord_conf_utl=>tys_aprodnordconfmatldocitem WITH DEFAULT KEY.

    TYPES : BEGIN OF ty_conf_resp,
                code type string,
                reason type string,
                text type string,
            END OF ty_conf_resp.


    CLASS-DATA : wa_conf    TYPE ty_deep_conf,
                 wa_gm_prop TYPE ty_gm_prop,
                 ls_message TYPE zdt_message.

    CLASS-DATA : lv_uname TYPE string,
                 lv_passd TYPE string.

    CLASS-DATA : lt_business_data TYPE STANDARD TABLE OF zsc_pord_conf_utl=>tys_aprodnordconfmatldocitem,
                 ls_buss_data     TYPE zsc_pord_conf_utl=>tys_aproductionorderconf_2,
                 ls_head          TYPE ty_conf_head,
                 ls_item          type ty_conf_item,
                 lt_item          TYPE tt_conf_item,
                 ls_deep          TYPE ty_deep_conf,
                 ls_prop_param    TYPE ty_prop_param.

    CLASS-DATA : lt_head_desc_node TYPE STANDARD TABLE OF string,
                 lt_item_desc_node TYPE STANDARD TABLE OF string,
                 ls_data           TYPE ty_deep_conf,
                 lv_aufnr          TYPE aufnr.

    CLASS-DATA : ls_business_data TYPE zsc_pord_conf_utl=>tys_prodn_ord_conf_2_type,
                 lo_http_client   TYPE REF TO if_web_http_client,
                 lo_client_proxy  TYPE REF TO /iwbep/if_cp_client_proxy,
                 lo_request       TYPE REF TO /iwbep/if_cp_request_create,
                 lo_response      TYPE REF TO /iwbep/if_cp_response_create.

    CLASS-METHODS:  get_conf_prop,
      get_conf_gmvt,
      post_conf   IMPORTING ip_data        TYPE ty_deep_conf "zsc_pord_conf_utl=>tys_prodn_ord_conf_2_type
                  RETURNING VALUE(rt_conf) TYPE zsc_pord_conf_utl=>tys_prodn_ord_conf_2_type,
      post_conf_api IMPORTING ip_data        TYPE string
                    exporting ep_err_tab     type tt_message
                              ep_eror        type string_table
                    RETURNING VALUE(rt_resp) TYPE ty_conf_resp
                    RAISING   cx_web_http_client_error,
      get_error_message importing ip_data type string
                        exporting ep_message type string_table
                                  ep_mes_tab type tt_message.

    INTERFACES if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
  CLASS-METHODS : get_token   importing ip_clnt TYPE REF TO if_web_http_client
                                          ip_rqst type ref to if_web_http_request
                                returning value(rt_token) type ty_token,
                    json_data   IMPORTING ip_json TYPE string
                                CHANGING  ep_data TYPE ty_json_error.
ENDCLASS.



CLASS ZCL_PORD_DOC_CRET IMPLEMENTATION.


METHOD if_oo_adt_classrun~main.
  ENDMETHOD.


  METHOD get_conf_gmvt.

  ENDMETHOD.


  METHOD get_conf_prop.

  ENDMETHOD.


  METHOD post_conf.
    TRY.
        " Create http client

        CLEAR : wa_gm_prop, ls_data.

        ls_data = ip_data.

        SELECT *
         FROM zdt_comm_user"#EC CI_NOORDER
        WHERE uname EQ 'ZGATE_CBO'
         INTO TABLE @DATA(it_user).                     "#EC CI_NOWHERE

        CLEAR : lv_uname , lv_passd.

        READ TABLE it_user INTO DATA(wa_user) INDEX 1."#EC CI_NOORDER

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
                                                 proxy_model_id      = 'ZSC_PORD_CONF_UTL'
                                                 proxy_model_version = '0001' )
            io_http_client             = lo_http_client
            iv_relative_service_root   = '/sap/opu/odata/sap/API_PROD_ORDER_CONFIRMATION_2_SRV' ).

        ASSERT lo_http_client IS BOUND.

        " Navigate to the resource and create a request for the create operation
        lo_request = lo_client_proxy->create_resource_for_entity_set( 'PRODN_ORD_CONF_2' )->create_request_for_create( ).

**        DATA(lo_struc_head) = CAST cl_abap_structdescr( cl_abap_typedescr=>describe_by_name( 'TYS_PRODN_ORD_CONF_2_TYPE' ) ).
*
*        DATA(lo_struc_head) = CAST cl_abap_structdescr( cl_abap_typedescr=>describe_by_name( 'ZCL_PORD_DOC_CRET=>TY_CONF_HEAD' ) ).
*
*        data(lt_comp) = lo_struc_head->components.
*
*        free : lt_head_desc_node.
*
*        if lt_comp is not initial.
*            loop at lt_comp into data(ls_comp).
*                data(lv_comp) = ls_comp-name.
*                CONDENSE lv_comp NO-GAPS.
*                lv_comp = to_upper( lv_comp ).
*                APPEND : lv_comp to lt_head_desc_node.
*                clear : ls_comp, lv_comp.
*            endloop.
*        endif.
*
*        free : lt_comp, lv_comp.
*
**        DATA(lo_struc_item) = CAST cl_abap_structdescr( cl_abap_typedescr=>describe_by_name( 'TYS_PRODN_ORD_CONF_MATL_DOC__2' ) ).
*
*        DATA(lo_struc_item) = CAST cl_abap_structdescr( cl_abap_typedescr=>describe_by_name( 'ZCL_PORD_DOC_CRET=>TY_CONF_ITEM' ) ).
*
*        lt_comp = lo_struc_head->components.
*
*        free : lt_item_desc_node.
*
*        if lt_comp is not initial.
*            loop at lt_comp into ls_comp.
*                lv_comp = ls_comp-name.
*                CONDENSE lv_comp NO-GAPS.
*                lv_comp = to_upper( lv_comp ).
*                APPEND : lv_comp to lt_item_desc_node.
*                clear : ls_comp, lv_comp.
*            endloop.
*        endif.


        lt_head_desc_node = VALUE #(   ( CONV STRING( 'CONFIRMATION_GROUP' ) )
                                       ( CONV STRING( 'CONFIRMATION_COUNT' ) )
                                       ( CONV STRING( 'ORDER_ID' ) )
                                       ( CONV STRING( 'SEQUENCE' ) )
                                       ( CONV STRING( 'ORDER_OPERATION' ) )
                                       ( CONV STRING( 'ORDER_SUBOPERATION' ) )
                                       ( CONV STRING( 'ORDER_TYPE' ) )
                                       ( CONV STRING( 'ORDER_OPERATION_INTERNAL_I' ) )
                                       ( CONV STRING( 'CONFIRMATION_TEXT' ) )
                                       ( CONV STRING( 'LANGUAGE' ) )
                                       ( CONV STRING( 'MATERIAL' ) )
                                       ( CONV STRING( 'ORDER_PLANNED_TOTAL_QTY' ) )
                                       ( CONV STRING( 'PRODUCTION_UNIT' ) )
                                       ( CONV STRING( 'FINAL_CONFIRMATION_TYPE' ) )
                                       ( CONV STRING( 'IS_FINAL_CONFIRMATION' ) )
                                       ( CONV STRING( 'OPEN_RESERVATIONS_IS_CLEAR' ) )
                                       ( CONV STRING( 'IS_REVERSED' ) )
                                       ( CONV STRING( 'IS_REVERSAL' ) )
                                       ( CONV STRING( 'APICONF_HAS_NO_GOODS_MOVEM' ) )
                                       ( CONV STRING( 'ORDER_CONFIRMATION_RECORD' ) )
                                       ( CONV STRING( 'CONFIRMATION_ENTRY_DATE' ) )
                                       ( CONV STRING( 'CONFIRMATION_ENTRY_TIME' ) )
                                       ( CONV STRING( 'ENTERED_BY_USER' ) )
                                       ( CONV STRING( 'LAST_CHANGE_DATE' ) )
                                       ( CONV STRING( 'LAST_CHANGED_BY_USER' ) )
                                       ( CONV STRING( 'CONFIRMATION_EXTERNAL_ENTR' ) )
                                       ( CONV STRING( 'CONFIRMATION_EXTERNAL_EN_2' ) )
                                       ( CONV STRING( 'ENTERED_BY_EXTERNAL_USER' ) )
                                       ( CONV STRING( 'EXTERNAL_SYSTEM_CONFIRMATI' ) )
                                       ( CONV STRING( 'PLANT' ) )
                                       ( CONV STRING( 'WORK_CENTER_TYPE_CODE' ) )
                                       ( CONV STRING( 'WORK_CENTER' ) )
                                       ( CONV STRING( 'CAPACITY_CATEGORY_CODE' ) )
                                       ( CONV STRING( 'CAPACITY_REQUIREMENT_SPLIT' ) )
                                       ( CONV STRING( 'SHIFT_GROUPING' ) )
                                       ( CONV STRING( 'SHIFT_DEFINITION' ) )
                                       ( CONV STRING( 'PERSONNEL' ) )
                                       ( CONV STRING( 'TIME_RECORDING' ) )
                                       ( CONV STRING( 'EMPLOYEE_WAGE_TYPE' ) )
                                       ( CONV STRING( 'EMPLOYEE_WAGE_GROUP' ) )
                                       ( CONV STRING( 'BREAK_DURATION_UNIT' ) )
                                       ( CONV STRING( 'BREAK_DURATION_UNIT_ISOCOD' ) )
                                       ( CONV STRING( 'BREAK_DURATION_UNIT_SAPCOD' ) )
                                       ( CONV STRING( 'CONFIRMED_BREAK_DURATION' ) )
                                       ( CONV STRING( 'EMPLOYEE_SUITABILITY' ) )
                                       ( CONV STRING( 'NUMBER_OF_EMPLOYEES' ) )
                                       ( CONV STRING( 'POSTING_DATE' ) )
                                       ( CONV STRING( 'CONFIRMED_EXECUTION_START' ) )
                                       ( CONV STRING( 'CONFIRMED_EXECUTION_STAR_2' ) )
                                       ( CONV STRING( 'CONFIRMED_SETUP_END_DATE' ) )
                                       ( CONV STRING( 'CONFIRMED_SETUP_END_TIME' ) )
                                       ( CONV STRING( 'CONFIRMED_PROCESSING_START' ) )
                                       ( CONV STRING( 'CONFIRMED_PROCESSING_STA_2' ) )
                                       ( CONV STRING( 'CONFIRMED_PROCESSING_END_D' ) )
                                       ( CONV STRING( 'CONFIRMED_PROCESSING_END_T' ) )
                                       ( CONV STRING( 'CONFIRMED_TEARDOWN_START_D' ) )
                                       ( CONV STRING( 'CONFIRMED_TEARDOWN_START_T' ) )
                                       ( CONV STRING( 'CONFIRMED_EXECUTION_END_DA' ) )
                                       ( CONV STRING( 'CONFIRMED_EXECUTION_END_TI' ) )
                                       ( CONV STRING( 'CONFIRMATION_UNIT' ) )
                                       ( CONV STRING( 'CONFIRMATION_UNIT_ISOCODE' ) )
                                       ( CONV STRING( 'CONFIRMATION_UNIT_SAPCODE' ) )
                                       ( CONV STRING( 'CONFIRMATION_YIELD_QUANTIT' ) )
                                       ( CONV STRING( 'CONFIRMATION_SCRAP_QUANTIT' ) )
                                       ( CONV STRING( 'CONFIRMATION_REWORK_QUANTI' ) )
                                       ( CONV STRING( 'VARIANCE_REASON_CODE' ) )
                                       ( CONV STRING( 'OP_WORK_QUANTITY_UNIT_1' ) )
                                       ( CONV STRING( 'WORK_QUANTITY_UNIT_1_ISOCO' ) )
                                       ( CONV STRING( 'WORK_QUANTITY_UNIT_1_SAPCO' ) )
                                       ( CONV STRING( 'OP_CONFIRMED_WORK_QUANTITY' ) )
                                       ( CONV STRING( 'NO_FURTHER_OP_WORK_QUANTIT' ) )
                                       ( CONV STRING( 'OP_WORK_QUANTITY_UNIT_2' ) )
                                       ( CONV STRING( 'WORK_QUANTITY_UNIT_2_ISOCO' ) )
                                       ( CONV STRING( 'WORK_QUANTITY_UNIT_2_SAPCO' ) )
                                       ( CONV STRING( 'OP_CONFIRMED_WORK_QUANTI_2' ) )
                                       ( CONV STRING( 'NO_FURTHER_OP_WORK_QUANT_2' ) )
                                       ( CONV STRING( 'OP_WORK_QUANTITY_UNIT_3' ) )
                                       ( CONV STRING( 'WORK_QUANTITY_UNIT_3_ISOCO' ) )
                                       ( CONV STRING( 'WORK_QUANTITY_UNIT_3_SAPCO' ) )
                                       ( CONV STRING( 'OP_CONFIRMED_WORK_QUANTI_3' ) )
                                       ( CONV STRING( 'NO_FURTHER_OP_WORK_QUANT_3' ) )
                                       ( CONV STRING( 'OP_WORK_QUANTITY_UNIT_4' ) )
                                       ( CONV STRING( 'WORK_QUANTITY_UNIT_4_ISOCO' ) )
                                       ( CONV STRING( 'WORK_QUANTITY_UNIT_4_SAPCO' ) )
                                       ( CONV STRING( 'OP_CONFIRMED_WORK_QUANTI_4' ) )
                                       ( CONV STRING( 'NO_FURTHER_OP_WORK_QUANT_4' ) )
                                       ( CONV STRING( 'OP_WORK_QUANTITY_UNIT_5' ) )
                                       ( CONV STRING( 'WORK_QUANTITY_UNIT_5_ISOCO' ) )
                                       ( CONV STRING( 'WORK_QUANTITY_UNIT_5_SAPCO' ) )
                                       ( CONV STRING( 'OP_CONFIRMED_WORK_QUANTI_5' ) )
                                       ( CONV STRING( 'NO_FURTHER_OP_WORK_QUANT_5' ) )
                                       ( CONV STRING( 'OP_WORK_QUANTITY_UNIT_6' ) )
                                       ( CONV STRING( 'WORK_QUANTITY_UNIT_6_ISOCO' ) )
                                       ( CONV STRING( 'WORK_QUANTITY_UNIT_6_SAPCO' ) )
                                       ( CONV STRING( 'OP_CONFIRMED_WORK_QUANTI_6' ) )
                                       ( CONV STRING( 'NO_FURTHER_OP_WORK_QUANT_6' ) )
                                       ( CONV STRING( 'BUSINESS_PROCESS_ENTRY_UNI' ) )
                                       ( CONV STRING( 'BUS_PROCESS_ENTR_UNIT_ISOC' ) )
                                       ( CONV STRING( 'BUS_PROCESS_ENTRY_UNIT_SAP' ) )
                                       ( CONV STRING( 'BUSINESS_PROCESS_CONFIRMED' ) )
                                       ( CONV STRING( 'NO_FURTHER_BUSINESS_PROC_Q' ) )
                                       ( CONV STRING( 'YY1_ATTENDED_BYATNBY_CFM' ) )
                                       ( CONV STRING( 'YY1_ATTENDED_BYATNPR_CFM' ) )
                                       ( CONV STRING( 'YY1_DOWNTIME1_CFM' ) )
                                       ( CONV STRING( 'YY1_DOWNTIME2_CFM' ) )
                                       ( CONV STRING( 'YY1_DOWNTIME3_CFM' ) )
                                       ( CONV STRING( 'YY1_DOWNTIME4_CFM' ) )
                                       ( CONV STRING( 'YY1_DOWNTIME5_CFM' ) )
                                       ( CONV STRING( 'YY1_DOWNTIME_CD2DNCD2_CFM' ) )
                                       ( CONV STRING( 'YY1_DOWNTIME_CD2PLNT2_CFM' ) )
                                       ( CONV STRING( 'YY1_DOWNTIME_CD3DNCD3_CFM' ) )
                                       ( CONV STRING( 'YY1_DOWNTIME_CD3PLNT3_CFM' ) )
                                       ( CONV STRING( 'YY1_DOWNTIME_CD4DNCD4_CFM' ) )
                                       ( CONV STRING( 'YY1_DOWNTIME_CD4PLNT4_CFM' ) )
                                       ( CONV STRING( 'YY1_DOWNTIME_CD5DNCD5_CFM' ) )
                                       ( CONV STRING( 'YY1_DOWNTIME_CD5PLNT5_CFM' ) )
                                       ( CONV STRING( 'YY1_DOWNTIME_CODEDNCD1_CFM' ) )
                                       ( CONV STRING( 'YY1_DOWNTIME_CODEWERKS_CFM' ) )
                                       ( CONV STRING( 'YY1_REWORKCODE1PLANT_CFM' ) )
                                       ( CONV STRING( 'YY1_REWORKCODE1RESON_CFM ' ) )
                                       ( CONV STRING( 'YY1_REWORKCODE2PLANT_CFM' ) )
                                       ( CONV STRING( 'YY1_REWORKCODE2RESON_CFM' ) )
                                       ( CONV STRING( 'YY1_REWORKCODE3PLANT_CFM' ) )
                                       ( CONV STRING( 'YY1_REWORKCODE3RESON_CFM' ) )
                                       ( CONV STRING( 'YY1_REWORKCODE4PLANT_CFM' ) )
                                       ( CONV STRING( 'YY1_REWORKCODE4RESON_CFM' ) )
                                       ( CONV STRING( 'YY1_REWORKCODE5PLANT_CFM' ) )
                                       ( CONV STRING( 'YY1_REWORKCODE5RESON_CFM' ) )
                                       ( CONV STRING( 'YY1_REWORKCODE6PLANT_CFM' ) )
                                       ( CONV STRING( 'YY1_REWORKCODE6RESON_CFM' ) )
                                       ( CONV STRING( 'YY1_REWORKCODE7PLANT_CFM' ) )
                                       ( CONV STRING( 'YY1_REWORKCODE7RESON_CFM' ) )
                                       ( CONV STRING( 'YY1_REWORK_QUANITY1_CFM'   ) )
                                       ( CONV STRING( 'YY1_REWORK_QUANITY1_CFMU'  ) )
                                       ( CONV STRING( 'YY1_REWORK_QUANTITY2_CFM'  ) )
                                       ( CONV STRING( 'YY1_REWORK_QUANTITY2_CFMU' ) )
                                       ( CONV STRING( 'YY1_REWORK_QUANTITY3_CFM'  ) )
                                       ( CONV STRING( 'YY1_REWORK_QUANTITY3_CFMU' ) )
                                       ( CONV STRING( 'YY1_REWORK_QUANTITY4_CFM'  ) )
                                       ( CONV STRING( 'YY1_REWORK_QUANTITY4_CFMU' ) )
                                       ( CONV STRING( 'YY1_REWORK_QUANTITY5_CFM'  ) )
                                       ( CONV STRING( 'YY1_REWORK_QUANTITY5_CFMU' ) )
                                       ( CONV STRING( 'YY1_REWORK_QUANTITY6_CFM'  ) )
                                       ( CONV STRING( 'YY1_REWORK_QUANTITY6_CFMU' ) )
                                       ( CONV STRING( 'YY1_REWORK_QUANTITY7_CFM'  ) )
                                       ( CONV STRING( 'YY1_REWORK_QUANTITY7_CFMU' ) )
                                       ( CONV STRING( 'YY1_SCRAPCODE1PLANT_CFM' ) )
                                       ( CONV STRING( 'YY1_SCRAPCODE1SCRAP_CFM' ) )
                                       ( CONV STRING( 'YY1_SCRAPCODE2PLANT_CFM' ) )
                                       ( CONV STRING( 'YY1_SCRAPCODE2SCRAP_CFM' ) )
                                       ( CONV STRING( 'YY1_SCRAPCODE3PLANT_CFM' ) )
                                       ( CONV STRING( 'YY1_SCRAPCODE3SCRAP_CFM' ) )
                                       ( CONV STRING( 'YY1_SCRAPCODE4PLANT_CFM' ) )
                                       ( CONV STRING( 'YY1_SCRAPCODE4SCRAP_CFM' ) )
                                       ( CONV STRING( 'YY1_SCRAPCODE5PLANT_CFM' ) )
                                       ( CONV STRING( 'YY1_SCRAPCODE5SCRAP_CFM' ) )
                                       ( CONV STRING( 'YY1_SCRAPCODE6PLANT_CFM' ) )
                                       ( CONV STRING( 'YY1_SCRAPCODE6SCRAP_CFM' ) )
                                       ( CONV STRING( 'YY1_SCRAPCODE7PLANT_CFM' ) )
                                       ( CONV STRING( 'YY1_SCRAPCODE7SCRAP_CFM' ) )
                                       ( CONV STRING( 'YY1_SCRAP_QTY1_CFM'  ) )
                                       ( CONV STRING( 'YY1_SCRAP_QTY1_CFMU' ) )
                                       ( CONV STRING( 'YY1_SCRAP_QTY2_CFM'  ) )
                                       ( CONV STRING( 'YY1_SCRAP_QTY2_CFMU' ) )
                                       ( CONV STRING( 'YY1_SCRAP_QTY3_CFM'  ) )
                                       ( CONV STRING( 'YY1_SCRAP_QTY3_CFMU' ) )
                                       ( CONV STRING( 'YY1_SCRAP_QTY4_CFM'  ) )
                                       ( CONV STRING( 'YY1_SCRAP_QTY4_CFMU' ) )
                                       ( CONV STRING( 'YY1_SCRAP_QTY5_CFM'  ) )
                                       ( CONV STRING( 'YY1_SCRAP_QTY5_CFMU' ) )
                                       ( CONV STRING( 'YY1_SCRAP_QUANTITY6_CFM'  ) )
                                       ( CONV STRING( 'YY1_SCRAP_QUANTITY6_CFMU' ) )
                                       ( CONV STRING( 'YY1_SCRAP_QUANTITY7_CFM'  ) )
                                       ( CONV STRING( 'YY1_SCRAP_QUANTITY7_CFMU' ) )
                                       ( CONV STRING( 'YY1_SHIFT_CODEENDTM_CFM'  ) )
                                       ( CONV STRING( 'YY1_SHIFT_CODESHFCD_CFM'  ) )
                                       ( CONV STRING( 'YY1_SHIFT_CODESHFTM_CFM'  ) )
                                       ( CONV STRING( 'YY1_SHIFT_CODESTRTM_CFM'  ) )
                                       ( CONV STRING( 'YY1_DATE_CFM'  ) ) ).

        lt_item_desc_node = VALUE #(    ( CONV string( 'CONFIRMATION_GROUP' ) )
                                        ( CONV string( 'CONFIRMATION_COUNT' ) )
                                        ( CONV string( 'MATERIAL_DOCUMENT' ) )
                                        ( CONV string( 'MATERIAL_DOCUMENT_ITEM' ) )
                                        ( CONV string( 'MATERIAL_DOCUMENT_YEAR' ) )
                                        ( CONV string( 'ORDER_TYPE' ) )
                                        ( CONV string( 'ORDER_ID' ) )
                                        ( CONV string( 'ORDER_ITEM' ) )
                                        ( CONV string( 'MANUFACTURING_ORDER_CATEGO' ) )
                                        ( CONV string( 'MATERIAL' ) )
                                        ( CONV string( 'PLANT' ) )
                                        ( CONV string( 'RESERVATION' ) )
                                        ( CONV string( 'RESERVATION_ITEM' ) )
                                        ( CONV string( 'STORAGE_LOCATION' ) )
                                        ( CONV string( 'PRODUCTION_SUPPLY_AREA' ) )
                                        ( CONV string( 'BATCH' ) )
                                        ( CONV string( 'INVENTORY_VALUATION_TYPE' ) )
                                        ( CONV string( 'GOODS_MOVEMENT_TYPE' ) )
                                        ( CONV string( 'GOODS_MOVEMENT_REASON_CODE' ) )
                                        ( CONV string( 'GOODS_MOVEMENT_REF_DOC_TYP' ) )
                                        ( CONV string( 'INVENTORY_USABILITY_CODE' ) )
                                        ( CONV string( 'INVENTORY_SPECIAL_STOCK_TY' ) )
                                        ( CONV string( 'SALES_ORDER' ) )
                                        ( CONV string( 'SALES_ORDER_ITEM' ) )
                                        ( CONV string( 'WBSELEMENT_EXTERNAL_ID' ) )
                                        ( CONV string( 'SUPPLIER' ) )
                                        ( CONV string( 'CUSTOMER' ) )
                                        ( CONV string( 'RESERVATION_IS_FINALLY_ISS' ) )
                                        ( CONV string( 'IS_COMPLETELY_DELIVERED' ) )
                                        ( CONV string( 'SHELF_LIFE_EXPIRATION_DATE' ) )
                                        ( CONV string( 'MANUFACTURE_DATE' ) )
                                        ( CONV string( 'STORAGE_TYPE' ) )
                                        ( CONV string( 'STORAGE_BIN' ) )
                                        ( CONV string( 'EWMWAREHOUSE' ) )
                                        ( CONV string( 'EWMSTORAGE_BIN' ) )
                                        ( CONV string( 'HANDLING_UNIT_EXTERNAL_ID' ) )
                                        ( CONV string( 'MATERIAL_DOCUMENT_ITEM_TEX' ) )
                                        ( CONV string( 'ENTRY_UNIT' ) )
                                        ( CONV string( 'ENTRY_UNIT_ISOCODE' ) )
                                        ( CONV string( 'ENTRY_UNIT_SAPCODE' ) )
                                        ( CONV string( 'QUANTITY_IN_ENTRY_UNIT' ) ) ).


        DATA(lo_data_desc_node) = lo_request->create_data_descripton_node( ).

        lo_data_desc_node->set_properties( lt_head_desc_node ).

        lo_data_desc_node->add_child( 'TO_PRODN_ORD_CONF_MATL_DOC' )->set_properties( lt_item_desc_node ).
        " Prepare business data
        lo_request->set_deep_business_data(
          EXPORTING
            is_business_data            = ls_data
            io_data_description         = lo_data_desc_node  ).

*        ls_business_data = CORRESPONDING #( ls_data ).

        " Execute the request
        lo_response = lo_request->execute( ).

        " Get the after image
        lo_response->get_business_data( IMPORTING es_business_data = ls_business_data ).

        if ls_business_data is not initial.
            rt_conf = CORRESPONDING #( ls_business_data ).
        endif.

      CATCH /iwbep/cx_cp_remote INTO DATA(lx_remote).
        " Handle remote Exception
        " It contains details about the problems of your http(s) connection
        DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( lx_remote )->if_message~get_longtext( ).
*        RAISE SHORTDUMP lx_remote.
        if ls_business_data is not initial.
            rt_conf = CORRESPONDING #( ls_business_data ).
        endif.

      CATCH /iwbep/cx_gateway INTO DATA(lx_gateway).
        " Handle Exception
        exception_message = cl_message_helper=>get_latest_t100_exception( lx_gateway )->if_message~get_longtext( ).
*        RAISE SHORTDUMP lx_gateway.

      CATCH cx_web_http_client_error INTO DATA(lx_web_http_client_error).
        " Handle Exception
        exception_message = cl_message_helper=>get_latest_t100_exception( lx_web_http_client_error )->if_message~get_longtext( ).

      CATCH cx_http_dest_provider_error INTO DATA(lx_dest).
        "handle exception
        exception_message = cl_message_helper=>get_latest_t100_exception( lx_dest )->if_message~get_longtext( ).

      CATCH cx_abap_context_info_error INTO DATA(lx_cntx).
        exception_message = cl_message_helper=>get_latest_t100_exception( lx_cntx )->if_message~get_longtext( ).
        ##NO_HANDLER
    ENDTRY.
    FREE : lv_uname, lv_passd, wa_user, it_user, ls_message.
  ENDMETHOD.


  METHOD post_conf_api.
    DATA : lv_json TYPE string,
           lv_stat TYPE string.


    FREE : lv_json, lv_stat.

    lv_json = ip_data.

    DATA : lo_clnt TYPE REF TO if_web_http_client,
           exc     TYPE REF TO cx_http_dest_provider_error,
           exc_1   TYPE REF TO cx_web_message_error,
           exc_2   TYPE REF TO cx_web_http_client_error.

    TRY.

       SELECT *
         FROM zdt_comm_user"#EC CI_NOORDER
        WHERE uname EQ 'ZVP_USER'
         INTO TABLE @DATA(it_user).                     "#EC CI_NOWHERE

        CLEAR : lv_uname , lv_passd.

        READ TABLE it_user INTO DATA(wa_user) INDEX 1."#EC CI_NOORDER

        lv_uname = wa_user-uname.
        lv_passd = wa_user-passd.


        DATA(lv_cotx_url) = cl_abap_context_info=>get_system_url( ).
        CONCATENATE 'https://' lv_cotx_url INTO DATA(lv_url).

        cl_http_destination_provider=>create_by_url(    EXPORTING i_url              = lv_url
                                                        RECEIVING r_http_destination = DATA(lo_dest)    ).

        cl_web_http_client_manager=>create_by_http_destination( EXPORTING i_destination = lo_dest
                                                                RECEIVING  r_client     = lo_clnt ).

        lo_clnt->get_http_request( RECEIVING r_http_request = DATA(lo_http_rqst) ).

        data(lv_token) = zcl_pord_doc_cret=>get_token( ip_clnt = lo_clnt ip_rqst = lo_http_rqst ).

        free : lo_http_rqst.

        lo_clnt->get_http_request( RECEIVING r_http_request = lo_http_rqst ).

        lo_http_rqst->set_uri_path( EXPORTING i_uri_path = '/sap/opu/odata/sap/API_PROD_ORDER_CONFIRMATION_2_SRV/ProdnOrdConf2'
                                    RECEIVING r_value    = DATA(lo_http_url) ).

        lo_http_rqst->set_authorization_basic( EXPORTING i_username = lv_uname i_password = lv_passd ).

        lo_http_rqst->set_content_type( content_type = 'application/json' ).

        lo_http_rqst->set_header_field( EXPORTING i_name  = 'accept' i_value = 'application/json' ).

        lo_http_rqst->set_header_field( EXPORTING i_name  = 'x-csrf-token' i_value = lv_token-token ).

        lo_http_rqst->set_header_field( EXPORTING i_name  = 'cookie' i_value = lv_token-cookie ).

        lo_http_rqst->set_text( EXPORTING i_text   = lv_json ).

        lo_clnt->execute(   EXPORTING i_method   = lo_clnt->post
                            RECEIVING r_response = DATA(lo_http_resp) ).

        lo_http_resp->get_status( RECEIVING r_value = DATA(lo_resp_stat) ).

        lo_http_resp->get_text( RECEIVING r_value = DATA(lo_resp_text) ).

        if lo_resp_stat-code eq '201' or lo_resp_stat-code eq '200'.
            rt_resp-code = lo_resp_stat-code.
            rt_resp-reason = lo_resp_stat-reason.
            rt_resp-text = lo_resp_text.
        else.
            call method zcl_pord_doc_cret=>get_error_message
              EXPORTING
                ip_data    = lo_resp_text
              IMPORTING
                ep_message = data(lt_err_msg)
                ep_mes_tab = data(lt_msg_tab).

            if lt_msg_tab is not initial.
              ep_err_tab = CORRESPONDING #( lt_msg_tab ).
              ep_eror = VALUE #( ( lo_resp_stat-reason ) ).
              free : lt_err_msg, lt_msg_tab.
            endif.

            if lt_err_msg is not initial.
                ep_eror = CORRESPONDING #( lt_err_msg ).
            endif.
        endif.

      CATCH cx_http_dest_provider_error INTO exc.
        DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( exc )->if_message~get_longtext( ).
        ##NO_HANDLER
      CATCH cx_web_message_error INTO exc_1 .
        exception_message = cl_message_helper=>get_latest_t100_exception( exc_1 )->if_message~get_longtext( ).
        ##NO_HANDLER
      CATCH cx_web_http_client_error INTO exc_2 .
        exception_message = cl_message_helper=>get_latest_t100_exception( exc_2 )->if_message~get_longtext( ).
        ##NO_HANDLER
      CATCH cx_abap_context_info_error.
        "handle exception
    ENDTRY.
    clear : lv_token.
  ENDMETHOD.


  METHOD get_token.
    DATA : lv_json TYPE string,
           lv_stat TYPE string.

    DATA : lo_clnt TYPE REF TO if_web_http_client,
           lo_http_rqst type ref to if_web_http_request,
           exc     TYPE REF TO cx_http_dest_provider_error,
           exc_1   TYPE REF TO cx_web_message_error,
           exc_2   TYPE REF TO cx_web_http_client_error.

    TRY.
        SELECT *
         FROM zdt_comm_user"#EC CI_NOORDER
        WHERE uname EQ 'ZVP_USER'
         INTO TABLE @DATA(it_user).                     "#EC CI_NOWHERE

        CLEAR : lv_uname , lv_passd.

        READ TABLE it_user INTO DATA(wa_user) INDEX 1."#EC CI_NOORDER

        lv_uname = wa_user-uname.
        lv_passd = wa_user-passd.

        lo_clnt = ip_clnt.
        lo_http_rqst = ip_rqst.

*        DATA(lv_cotx_url) = cl_abap_context_info=>get_system_url( ).
*        CONCATENATE 'https://' lv_cotx_url INTO DATA(lv_url)  .
*
*        cl_http_destination_provider=>create_by_url(    EXPORTING i_url              = lv_url
*                                                        RECEIVING r_http_destination = DATA(lo_dest)    ).
*
*        cl_web_http_client_manager=>create_by_http_destination( EXPORTING i_destination = lo_dest
*                                                                RECEIVING  r_client     = lo_clnt ).

*        lo_clnt->get_http_request( RECEIVING r_http_request = DATA(lo_http_rqst) ).

        lo_http_rqst->set_uri_path( EXPORTING i_uri_path = '/sap/opu/odata/sap/API_PROD_ORDER_CONFIRMATION_2_SRV/'
                                    RECEIVING r_value    = DATA(lo_http_url_token) ).

        lo_http_rqst->set_authorization_basic( EXPORTING i_username = lv_uname i_password = lv_passd ).

*        lo_http_rqst->set_content_type( content_type = 'application/json' ).

        lo_http_rqst->set_header_field( EXPORTING i_name  = 'accept' i_value = 'application/json' ).

        lo_http_rqst->set_header_field( EXPORTING i_name  = 'x-csrf-token' i_value = 'fetch' ).

        lo_clnt->execute(   EXPORTING i_method   = lo_clnt->get
                            RECEIVING r_response = DATA(lo_http_resp) ).

        lo_http_resp->get_status( RECEIVING r_value = DATA(lo_resp_stat) ).

        lo_http_resp->get_text( RECEIVING r_value = DATA(lo_resp_text) ).

        data(lv_token) = lo_http_resp->get_header_field( i_name = 'x-csrf-token' ).

        data(lv_cookie) = lo_http_resp->get_header_field( i_name = 'set-cookie' ).

        split lv_cookie at ';' into table data(lt_cookie).

        read table lt_cookie into data(ls_cookie) index 1.

        CONDENSE ls_cookie NO-GAPS.

        rt_token-token = lv_token.
        rt_token-cookie = ls_cookie.

      CATCH cx_http_dest_provider_error INTO exc.
        DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( exc )->if_message~get_longtext( ).
        ##NO_HANDLER
      CATCH cx_web_message_error INTO exc_1 .
        exception_message = cl_message_helper=>get_latest_t100_exception( exc_1 )->if_message~get_longtext( ).
        ##NO_HANDLER
      CATCH cx_web_http_client_error INTO exc_2 .
        exception_message = cl_message_helper=>get_latest_t100_exception( exc_2 )->if_message~get_longtext( ).
        ##NO_HANDLER
      CATCH cx_abap_context_info_error.
        "handle exception
    ENDTRY.

    free : lv_token, lv_uname, lv_passd, it_user, wa_user, lv_cookie.
  ENDMETHOD.


  METHOD json_data.
    /ui2/cl_json=>deserialize(  EXPORTING   json = ip_json
                                            pretty_name = /ui2/cl_json=>pretty_mode-user_low_case
                                CHANGING    data = ep_data ).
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
        call method zcl_pord_doc_cret=>json_data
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
                free : wa_error.
            else.

                ep_message = VALUE #( ( wa_error-error-message-value  ) ).
            endif.
        endif.
     endif.
  ENDMETHOD.
ENDCLASS.
