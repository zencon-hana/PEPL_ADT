CLASS zcl_pord_conf_f4 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    TYPES : ty_attnby        TYPE zdt_attend,
            tt_attnby        TYPE STANDARD TABLE OF zdt_attend WITH DEFAULT KEY,
            ty_shift         TYPE zdt_shift_code,
            tt_shift         TYPE STANDARD TABLE OF zdt_shift_code WITH DEFAULT KEY,
            ty_downtime      TYPE zdt_downtime,
            tt_downtime      TYPE STANDARD TABLE OF zdt_downtime WITH DEFAULT KEY,
            ty_rework        TYPE zdt_rework,
            tt_rework        TYPE STANDARD TABLE OF zdt_rework WITH DEFAULT KEY,
            ty_scrap         TYPE zdt_scrap,
            tt_scrap         TYPE STANDARD TABLE OF zdt_scrap WITH DEFAULT KEY,
            tt_read_attnby   TYPE TABLE OF zsc_pord_conf_attnby=>tys_yy_1_attendbytype,
            tt_read_shift    TYPE TABLE OF zsc_pord_conf_shift=>tys_yy_1_shift_codetype,
            tt_read_downtime TYPE TABLE OF zsc_pord_conf_downtime=>tys_yy_1_down_timetype,
            tt_read_rework   TYPE TABLE OF zsc_pord_conf_rework=>tys_yy_1_reworktype,
            tt_read_scrap    TYPE TABLE OF zsc_pord_conf_scrap=>tys_yy_1_scraptype.

    CLASS-DATA : ls_attnby   TYPE ty_attnby,
                 lt_attnby   TYPE tt_attnby,
                 ls_shift    TYPE ty_shift,
                 lt_shift    TYPE tt_shift,
                 ls_downtime TYPE ty_downtime,
                 lt_downtime TYPE tt_downtime,
                 ls_rework   TYPE ty_rework,
                 lt_rework   TYPE tt_rework,
                 ls_scrap    TYPE ty_scrap,
                 lt_scrap    TYPE tt_scrap.

    CLASS-DATA : lv_uname TYPE string,
                 lv_passd TYPE string.

    CLASS-METHODS: add_attnby_code importing frontend type abap_boolean optional
                                   RETURNING VALUE(rt_attn) type tt_attnby,
      add_shift_code importing frontend type abap_boolean optional
                     RETURNING VALUE(rt_shft) type tt_shift,
      add_downtime_code importing frontend type abap_boolean optional
                        RETURNING VALUE(rt_down) type tt_downtime,
      add_rework_code importing frontend type abap_boolean optional
                      RETURNING VALUE(rt_rewk) type tt_rework,
      add_scrap_code importing frontend type abap_boolean optional
                     RETURNING VALUE(rt_scrp) type tt_scrap.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
    CLASS-METHODS: read_attnby_code EXPORTING ep_attn TYPE tt_read_attnby,
      read_shift_code EXPORTING ep_shft TYPE tt_read_shift,
      read_downtime_code EXPORTING ep_down TYPE tt_read_downtime,
      read_rework_code EXPORTING ep_rewk TYPE tt_read_rework,
      read_scrap_code EXPORTING ep_scrp type tt_read_scrap.
ENDCLASS.



CLASS ZCL_PORD_CONF_F4 IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
    CALL METHOD zcl_pord_conf_f4=>add_attnby_code( ).
    CALL METHOD zcl_pord_conf_f4=>add_shift_code( ).
    CALL METHOD zcl_pord_conf_f4=>add_downtime_code( ).
    CALL METHOD zcl_pord_conf_f4=>add_rework_code( ).
    CALL METHOD zcl_pord_conf_f4=>add_scrap_code( ).
  ENDMETHOD.


  METHOD add_attnby_code.

    SELECT COUNT(*)
      FROM zdt_attend                                   "#EC CI_NOWHERE
      INTO @DATA(lv_tcount).

    CALL METHOD zcl_pord_conf_f4=>read_attnby_code
      IMPORTING
        ep_attn = DATA(lt_attn).

    DATA(lv_ccount) = lines( lt_attn ).

    IF lv_tcount NE lv_ccount.
*      CALL METHOD zcl_table_clear=>clear_attend_dt( ).

      IF lt_attn IS NOT INITIAL.
        LOOP AT lt_attn INTO DATA(ls_attn).
          ls_attnby-attnby = ls_attn-attended_by.
          ls_attnby-attnpr = ls_attn-attended_person.
          ls_attnby-plant = ls_attn-plant.
          ls_attnby-description = ls_attn-sap_description.

          APPEND : ls_attnby TO lt_attnby.
          CLEAR : ls_attnby.
        ENDLOOP.

        IF lt_attnby IS NOT INITIAL.
           if frontend eq abap_true.
            rt_attn = CORRESPONDING #( lt_attnby ).
           else.
              INSERT zdt_attend FROM TABLE @lt_attnby.
           endif.
        ENDIF.
      ENDIF.
    ENDIF.
    FREE : lt_attnby.
  ENDMETHOD.


  METHOD add_downtime_code.
    SELECT COUNT(*)
      FROM zdt_downtime                                 "#EC CI_NOWHERE
      INTO @DATA(lv_tcount).

    CALL METHOD zcl_pord_conf_f4=>read_downtime_code
      IMPORTING
        ep_down = DATA(lt_down).

    DATA(lv_ccount) = lines( lt_down ).

    IF lv_tcount NE lv_ccount.
*      CALL METHOD zcl_table_clear=>clear_downtime_dt( ).

      IF lt_down IS NOT INITIAL.
        LOOP AT lt_down INTO DATA(ls_down).
          ls_downtime-plant = ls_down-plant.
          ls_downtime-downtimecode = ls_down-downtime_code.
          ls_downtime-description = ls_down-description.

          if ls_downtime-description is initial.
            ls_downtime-description = ls_down-sap_description.
          endif.

          APPEND : ls_downtime TO lt_downtime.
          CLEAR : ls_downtime.
        ENDLOOP.

        IF lt_downtime IS NOT INITIAL.
            if frontend eq abap_true.
                rt_down = CORRESPONDING #( lt_downtime ).
            else.
                INSERT zdt_downtime FROM TABLE @lt_downtime.
            endif.
        ENDIF.
      ENDIF.
    ENDIF.
    FREE : lt_downtime.

  ENDMETHOD.


  METHOD add_rework_code.
    SELECT COUNT(*)
      FROM zdt_rework                                   "#EC CI_NOWHERE
      INTO @DATA(lv_tcount).

    CALL METHOD zcl_pord_conf_f4=>read_rework_code
      IMPORTING
        ep_rewk = DATA(lt_rewk).

    DATA(lv_ccount) = lines( lt_rewk ).

    IF lv_tcount NE lv_ccount.
*      CALL METHOD zcl_table_clear=>clear_rework_dt( ).

      IF lt_rewk IS NOT INITIAL.
        LOOP AT lt_rewk INTO DATA(ls_rewk).
          ls_rework-plant = ls_rewk-plant.
          ls_rework-reworkreason = ls_rewk-rewok_reason.
          ls_rework-workcenter = ls_rewk-work_center.
          ls_rework-description = ls_rewk-description.

          if ls_rework-description is initial.
            ls_rework-description = ls_rewk-sap_description.
          endif.

          APPEND : ls_rework TO lt_rework.
          CLEAR : ls_rework.
        ENDLOOP.

        IF lt_rework IS NOT INITIAL.
            if frontend eq abap_true.
                rt_rewk = CORRESPONDING #( lt_rework ).
            else.
              INSERT zdt_rework FROM TABLE @lt_rework.
            endif.
        ENDIF.
      ENDIF.
    ENDIF.
    FREE : lt_rework.

  ENDMETHOD.


  METHOD add_scrap_code.

    SELECT COUNT(*)
      FROM zdt_scrap                                   "#EC CI_NOWHERE
      INTO @DATA(lv_tcount).

    CALL METHOD zcl_pord_conf_f4=>read_scrap_code
      IMPORTING
        ep_scrp = data(lt_scrp).

    DATA(lv_ccount) = lines( lt_scrp ).

    IF lv_tcount NE lv_ccount.
*      CALL METHOD zcl_table_clear=>clear_scrap_dt( ).

      IF lt_scrp IS NOT INITIAL.
        LOOP AT lt_scrp INTO DATA(ls_scrp).
          ls_scrap-plant = ls_scrp-plant.
          ls_scrap-scrapreason = ls_scrp-scrap_reason.
          ls_scrap-workcenter = ls_scrp-workctr.
          ls_scrap-description = ls_scrp-sap_description.

          if ls_scrap-description is initial.
            ls_scrap-description = ls_scrp-scrap_rsn_desc.
          endif.

          APPEND : ls_scrap TO lt_scrap.
          CLEAR : ls_scrap.
        ENDLOOP.

        IF lt_scrap IS NOT INITIAL.
            if frontend eq abap_true.
                rt_scrp = CORRESPONDING #( lt_scrap ).
            else.
              INSERT zdt_scrap FROM TABLE @lt_scrap.
            endif.
        ENDIF.
      ENDIF.
    ENDIF.
    FREE : lt_scrap.
  ENDMETHOD.


  METHOD add_shift_code.

    SELECT COUNT(*)
      FROM zdt_shift_code                               "#EC CI_NOWHERE
      INTO @DATA(lv_tcount).

    CALL METHOD zcl_pord_conf_f4=>read_shift_code
      IMPORTING
        ep_shft = DATA(lt_shft).

    DATA(lv_ccount) = lines( lt_shft ).

    IF lv_tcount NE lv_ccount.
*      CALL METHOD zcl_table_clear=>clear_shift_dt( ).

      IF lt_shft IS NOT INITIAL.
        LOOP AT lt_shft INTO DATA(ls_shft).
          ls_shift-shiftcode = ls_shft-shiftcode.
          ls_shift-shifttime = ls_shft-shifttime.
          ls_shift-shiftstart = ls_shft-strttime.
          ls_shift-shiftend = ls_shft-endtime.
          ls_shift-breaktime = ls_shft-breaktime.

          APPEND : ls_shift TO lt_shift.
          CLEAR : ls_shift.
        ENDLOOP.

        IF lt_shift IS NOT INITIAL.
            if frontend eq abap_true.
                rt_shft = CORRESPONDING #( lt_shift ).
            else.
              INSERT zdt_shift_code FROM TABLE @lt_shift.
            endif.
        ENDIF.
      ENDIF.
    ENDIF.
    FREE : lt_shift.
  ENDMETHOD.


  METHOD read_attnby_code.
    DATA: lt_business_data TYPE TABLE OF zsc_pord_conf_attnby=>tys_yy_1_attendbytype,
          lo_http_client   TYPE REF TO if_web_http_client,
          lo_client_proxy  TYPE REF TO /iwbep/if_cp_client_proxy,
          lo_request       TYPE REF TO /iwbep/if_cp_request_read_list,
          lo_response      TYPE REF TO /iwbep/if_cp_response_read_lst.

    DATA: lo_filter_factory    TYPE REF TO /iwbep/if_cp_filter_factory,
          lo_filter_node_1     TYPE REF TO /iwbep/if_cp_filter_node,
          lo_filter_node_2     TYPE REF TO /iwbep/if_cp_filter_node,
          lo_filter_node_root  TYPE REF TO /iwbep/if_cp_filter_node,
          lt_range_SAP_UUID    TYPE RANGE OF sysuuid_x16,
          lt_range_ATTENDED_BY TYPE RANGE OF string.


    TRY.
        " Create http client
        SELECT *
         FROM zdt_comm_user
        WHERE uname EQ 'ZVP_USER'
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
                                                 proxy_model_id      = 'ZSC_PORD_CONF_ATTNBY'
                                                 proxy_model_version = '0001' )
            io_http_client             = lo_http_client
            iv_relative_service_root   = '/sap/opu/odata/sap/YY1_ATTENDBY_CDS' ).

        ASSERT lo_http_client IS BOUND.

        " Navigate to the resource and create a request for the read operation
        lo_request = lo_client_proxy->create_resource_for_entity_set( 'YY_1_ATTENDBY' )->create_request_for_read( ).

        lo_request->set_top( 50 )->set_skip( 0 ).

        " Execute the request and retrieve the business data
        lo_response = lo_request->execute( ).
        lo_response->get_business_data( IMPORTING et_business_data = lt_business_data ).

        IF lt_business_data IS NOT INITIAL.
          ep_attn = CORRESPONDING #( lt_business_data ).
        ENDIF.

      CATCH /iwbep/cx_cp_remote INTO DATA(lx_remote).
        " Handle remote Exception
        " It contains details about the problems of your http(s) connection
        DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( lx_remote )->if_message~get_longtext( ).
        RAISE SHORTDUMP lx_remote.

      CATCH /iwbep/cx_gateway INTO DATA(lx_gateway).
        " Handle Exception
        exception_message = cl_message_helper=>get_latest_t100_exception( lx_gateway )->if_message~get_longtext( ).
        RAISE SHORTDUMP lx_gateway.

      CATCH cx_web_http_client_error INTO DATA(lx_web_http_client_error).
        " Handle Exception
        exception_message = cl_message_helper=>get_latest_t100_exception( lx_web_http_client_error )->if_message~get_longtext( ).
        RAISE SHORTDUMP lx_web_http_client_error.

      CATCH cx_abap_context_info_error INTO DATA(lx_info_error).
        "handle exception
        exception_message = cl_message_helper=>get_latest_t100_exception( lx_info_error )->if_message~get_longtext( ).
        RAISE SHORTDUMP lx_info_error.

      CATCH cx_http_dest_provider_error INTO DATA(lx_dest_error).
        "handle exception
        exception_message = cl_message_helper=>get_latest_t100_exception( lx_dest_error )->if_message~get_longtext( ).
        RAISE SHORTDUMP lx_dest_error.
    ENDTRY.

    FREE : lt_business_data.
  ENDMETHOD.


  METHOD read_downtime_code.

    DATA: lt_business_data TYPE TABLE OF zsc_pord_conf_downtime=>tys_yy_1_down_timetype,
          lo_http_client   TYPE REF TO if_web_http_client,
          lo_client_proxy  TYPE REF TO /iwbep/if_cp_client_proxy,
          lo_request       TYPE REF TO /iwbep/if_cp_request_read_list,
          lo_response      TYPE REF TO /iwbep/if_cp_response_read_lst.

    DATA: lo_filter_factory      TYPE REF TO /iwbep/if_cp_filter_factory,
          lo_filter_node_1       TYPE REF TO /iwbep/if_cp_filter_node,
          lo_filter_node_2       TYPE REF TO /iwbep/if_cp_filter_node,
          lo_filter_node_root    TYPE REF TO /iwbep/if_cp_filter_node,
          lt_range_SAP_UUID      TYPE RANGE OF sysuuid_x16,
          lt_range_DOWNTIME_CODE TYPE RANGE OF string.

    TRY.
        " Create http client
        SELECT *
          FROM zdt_comm_user
         WHERE uname EQ 'ZVP_USER'
          INTO TABLE @DATA(it_user).                    "#EC CI_NOWHERE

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
                                                  proxy_model_id      = 'ZSC_PORD_CONF_DOWNTIME'
                                                  proxy_model_version = '0001' )
             io_http_client             = lo_http_client
             iv_relative_service_root   = '/sap/opu/odata/sap/YY1_DOWN_TIME_CDS' ).

        ASSERT lo_http_client IS BOUND.


        " Navigate to the resource and create a request for the read operation
        lo_request = lo_client_proxy->create_resource_for_entity_set( 'YY_1_DOWN_TIME' )->create_request_for_read( ).

        lo_request->set_top( 50 )->set_skip( 0 ).

        " Execute the request and retrieve the business data
        lo_response = lo_request->execute( ).
        lo_response->get_business_data( IMPORTING et_business_data = lt_business_data ).

        IF lt_business_data IS NOT INITIAL.
          ep_down = CORRESPONDING #( lt_business_data ).
        ENDIF.

      CATCH /iwbep/cx_cp_remote INTO DATA(lx_remote).
        " Handle remote Exception
        " It contains details about the problems of your http(s) connection
        DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( lx_remote )->if_message~get_longtext( ).
        RAISE SHORTDUMP lx_remote.

      CATCH /iwbep/cx_gateway INTO DATA(lx_gateway).
        " Handle Exception
        exception_message = cl_message_helper=>get_latest_t100_exception( lx_gateway )->if_message~get_longtext( ).
        RAISE SHORTDUMP lx_gateway.

      CATCH cx_web_http_client_error INTO DATA(lx_web_http_client_error).
        " Handle Exception
        exception_message = cl_message_helper=>get_latest_t100_exception( lx_web_http_client_error )->if_message~get_longtext( ).
        RAISE SHORTDUMP lx_web_http_client_error.

      CATCH cx_abap_context_info_error INTO DATA(lx_info_error).
        "handle exception
        exception_message = cl_message_helper=>get_latest_t100_exception( lx_info_error )->if_message~get_longtext( ).
        RAISE SHORTDUMP lx_info_error.

      CATCH cx_http_dest_provider_error INTO DATA(lx_dest_error).
        "handle exception
        exception_message = cl_message_helper=>get_latest_t100_exception( lx_dest_error )->if_message~get_longtext( ).
        RAISE SHORTDUMP lx_dest_error.
    ENDTRY.

    FREE : lt_business_data.
  ENDMETHOD.


  METHOD read_rework_code.

    DATA: lt_business_data TYPE TABLE OF zsc_pord_conf_rework=>tys_yy_1_reworktype,
          lo_http_client   TYPE REF TO if_web_http_client,
          lo_client_proxy  TYPE REF TO /iwbep/if_cp_client_proxy,
          lo_request       TYPE REF TO /iwbep/if_cp_request_read_list,
          lo_response      TYPE REF TO /iwbep/if_cp_response_read_lst.

    DATA: lo_filter_factory   TYPE REF TO /iwbep/if_cp_filter_factory,
          lo_filter_node_1    TYPE REF TO /iwbep/if_cp_filter_node,
          lo_filter_node_2    TYPE REF TO /iwbep/if_cp_filter_node,
          lo_filter_node_root TYPE REF TO /iwbep/if_cp_filter_node,
          lt_range_SAP_UUID   TYPE RANGE OF sysuuid_x16,
          lt_range_PLANT      TYPE RANGE OF string.

    TRY.
        " Create http client
        SELECT *
          FROM zdt_comm_user
         WHERE uname EQ 'ZVP_USER'
          INTO TABLE @DATA(it_user).                    "#EC CI_NOWHERE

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
                                                  proxy_model_id      = 'ZSC_PORD_CONF_REWORK'
                                                  proxy_model_version = '0001' )
             io_http_client             = lo_http_client
             iv_relative_service_root   = '/sap/opu/odata/sap/YY1_REWORK_CDS' ).

        ASSERT lo_http_client IS BOUND.

        " Navigate to the resource and create a request for the read operation
        lo_request = lo_client_proxy->create_resource_for_entity_set( 'YY_1_REWORK' )->create_request_for_read( ).

        lo_request->set_top( 50 )->set_skip( 0 ).

        " Execute the request and retrieve the business data
        lo_response = lo_request->execute( ).
        lo_response->get_business_data( IMPORTING et_business_data = lt_business_data ).

        IF lt_business_data IS NOT INITIAL.
          ep_rewk = CORRESPONDING #( lt_business_data ).
        ENDIF.

      CATCH /iwbep/cx_cp_remote INTO DATA(lx_remote).
        " Handle remote Exception
        " It contains details about the problems of your http(s) connection
        DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( lx_remote )->if_message~get_longtext( ).
        RAISE SHORTDUMP lx_remote.

      CATCH /iwbep/cx_gateway INTO DATA(lx_gateway).
        " Handle Exception
        exception_message = cl_message_helper=>get_latest_t100_exception( lx_gateway )->if_message~get_longtext( ).
        RAISE SHORTDUMP lx_gateway.

      CATCH cx_web_http_client_error INTO DATA(lx_web_http_client_error).
        " Handle Exception
        exception_message = cl_message_helper=>get_latest_t100_exception( lx_web_http_client_error )->if_message~get_longtext( ).
        RAISE SHORTDUMP lx_web_http_client_error.

      CATCH cx_abap_context_info_error INTO DATA(lx_info_error).
        "handle exception
        exception_message = cl_message_helper=>get_latest_t100_exception( lx_info_error )->if_message~get_longtext( ).
        RAISE SHORTDUMP lx_info_error.

      CATCH cx_http_dest_provider_error INTO DATA(lx_dest_error).
        "handle exception
        exception_message = cl_message_helper=>get_latest_t100_exception( lx_dest_error )->if_message~get_longtext( ).
        RAISE SHORTDUMP lx_dest_error.


    ENDTRY.
  ENDMETHOD.


  METHOD read_scrap_code.

    DATA:
      lt_business_data TYPE TABLE OF zsc_pord_conf_scrap=>tys_yy_1_scraptype,
      lo_http_client   TYPE REF TO if_web_http_client,
      lo_client_proxy  TYPE REF TO /iwbep/if_cp_client_proxy,
      lo_request       TYPE REF TO /iwbep/if_cp_request_read_list,
      lo_response      TYPE REF TO /iwbep/if_cp_response_read_lst.

    DATA:
     lo_filter_factory   TYPE REF TO /iwbep/if_cp_filter_factory,
     lo_filter_node_1    TYPE REF TO /iwbep/if_cp_filter_node,
     lo_filter_node_2    TYPE REF TO /iwbep/if_cp_filter_node,
     lo_filter_node_root TYPE REF TO /iwbep/if_cp_filter_node,
     lt_range_SAP_UUID TYPE RANGE OF sysuuid_x16,
     lt_range_PLANT TYPE RANGE OF string.



    TRY.
         " Create http client
        SELECT *
          FROM zdt_comm_user"#EC CI_NOORDER
         WHERE uname EQ 'ZVP_USER'
          INTO TABLE @DATA(it_user).                    "#EC CI_NOWHERE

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
                                                  proxy_model_id      = 'ZSC_PORD_CONF_SCRAP'
                                                  proxy_model_version = '0001' )
             io_http_client             = lo_http_client
             iv_relative_service_root   = '/sap/opu/odata/sap/YY1_SCRAP_CDS' ).

        ASSERT lo_http_client IS BOUND.


        " Navigate to the resource and create a request for the read operation
        lo_request = lo_client_proxy->create_resource_for_entity_set( 'YY_1_SCRAP' )->create_request_for_read( ).

        lo_request->set_top( 50 )->set_skip( 0 ).

        " Execute the request and retrieve the business data
        lo_response = lo_request->execute( ).
        lo_response->get_business_data( IMPORTING et_business_data = lt_business_data ).

        if lt_business_data is not initial.
            ep_scrp = CORRESPONDING #( lt_business_data ).
        endif.

      CATCH /iwbep/cx_cp_remote INTO DATA(lx_remote).
        " Handle remote Exception
        " It contains details about the problems of your http(s) connection
        DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( lx_remote )->if_message~get_longtext( ).
        RAISE SHORTDUMP lx_remote.

      CATCH /iwbep/cx_gateway INTO DATA(lx_gateway).
        " Handle Exception
        exception_message = cl_message_helper=>get_latest_t100_exception( lx_gateway )->if_message~get_longtext( ).
        RAISE SHORTDUMP lx_gateway.

      CATCH cx_web_http_client_error INTO DATA(lx_web_http_client_error).
        " Handle Exception
        exception_message = cl_message_helper=>get_latest_t100_exception( lx_web_http_client_error )->if_message~get_longtext( ).
        RAISE SHORTDUMP lx_web_http_client_error.

      CATCH cx_abap_context_info_error INTO DATA(lx_info_error).
        "handle exception
        exception_message = cl_message_helper=>get_latest_t100_exception( lx_info_error )->if_message~get_longtext( ).
        RAISE SHORTDUMP lx_info_error.

      CATCH cx_http_dest_provider_error INTO DATA(lx_dest_error).
        "handle exception
        exception_message = cl_message_helper=>get_latest_t100_exception( lx_dest_error )->if_message~get_longtext( ).
        RAISE SHORTDUMP lx_dest_error.


    ENDTRY.
  ENDMETHOD.


  METHOD read_shift_code.

    DATA:
      lt_business_data TYPE TABLE OF zsc_pord_conf_shift=>tys_yy_1_shift_codetype,
      lo_http_client   TYPE REF TO if_web_http_client,
      lo_client_proxy  TYPE REF TO /iwbep/if_cp_client_proxy,
      lo_request       TYPE REF TO /iwbep/if_cp_request_read_list,
      lo_response      TYPE REF TO /iwbep/if_cp_response_read_lst.

    DATA:
      lo_filter_factory   TYPE REF TO /iwbep/if_cp_filter_factory,
      lo_filter_node_1    TYPE REF TO /iwbep/if_cp_filter_node,
      lo_filter_node_2    TYPE REF TO /iwbep/if_cp_filter_node,
      lo_filter_node_root TYPE REF TO /iwbep/if_cp_filter_node,
      lt_range_SAP_UUID   TYPE RANGE OF sysuuid_x16,
      lt_range_SHIFTCODE  TYPE RANGE OF string.



    TRY.
        " Create http client
        SELECT *
          FROM zdt_comm_user"#EC CI_NOORDER
         WHERE uname EQ 'ZVP_USER'
          INTO TABLE @DATA(it_user).                    "#EC CI_NOWHERE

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
                                                  proxy_model_id      = 'ZSC_PORD_CONF_SHIFT'
                                                  proxy_model_version = '0001' )
             io_http_client             = lo_http_client
             iv_relative_service_root   = '/sap/opu/odata/sap/YY1_SHIFT_CODE_CDS' ).

        ASSERT lo_http_client IS BOUND.


        " Navigate to the resource and create a request for the read operation
        lo_request = lo_client_proxy->create_resource_for_entity_set( 'YY_1_SHIFT_CODE' )->create_request_for_read( ).

        lo_request->set_top( 50 )->set_skip( 0 ).

        " Execute the request and retrieve the business data
        lo_response = lo_request->execute( ).
        lo_response->get_business_data( IMPORTING et_business_data = lt_business_data ).

        IF lt_business_data IS NOT INITIAL.
          ep_shft = CORRESPONDING #( lt_business_data ).
        ENDIF.

      CATCH /iwbep/cx_cp_remote INTO DATA(lx_remote).
        " Handle remote Exception
        " It contains details about the problems of your http(s) connection
        DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( lx_remote )->if_message~get_longtext( ).
        RAISE SHORTDUMP lx_remote.

      CATCH /iwbep/cx_gateway INTO DATA(lx_gateway).
        " Handle Exception
        exception_message = cl_message_helper=>get_latest_t100_exception( lx_gateway )->if_message~get_longtext( ).
        RAISE SHORTDUMP lx_gateway.

      CATCH cx_web_http_client_error INTO DATA(lx_web_http_client_error).
        " Handle Exception
        exception_message = cl_message_helper=>get_latest_t100_exception( lx_web_http_client_error )->if_message~get_longtext( ).
        RAISE SHORTDUMP lx_web_http_client_error.

      CATCH cx_abap_context_info_error INTO DATA(lx_info_error).
        "handle exception
        exception_message = cl_message_helper=>get_latest_t100_exception( lx_info_error )->if_message~get_longtext( ).
        RAISE SHORTDUMP lx_info_error.

      CATCH cx_http_dest_provider_error INTO DATA(lx_dest_error).
        "handle exception
        exception_message = cl_message_helper=>get_latest_t100_exception( lx_dest_error )->if_message~get_longtext( ).
        RAISE SHORTDUMP lx_dest_error.
    ENDTRY.

    FREE : lt_business_data.
  ENDMETHOD.
ENDCLASS.
