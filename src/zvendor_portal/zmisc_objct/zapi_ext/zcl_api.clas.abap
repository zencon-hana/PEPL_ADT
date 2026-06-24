CLASS zcl_api DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    CLASS-METHODS : call_apip   IMPORTING ip_data        TYPE string
                                          ip_url         TYPE string OPTIONAL
                                          ip_url_path    TYPE string
                                RETURNING VALUE(rt_resp) TYPE string
                                RAISING   cx_web_http_client_error.
    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_API IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
  ENDMETHOD.


  METHOD call_apip.
    DATA : lv_json TYPE string,
           lv_stat TYPE string.


    FREE : lv_json, lv_stat.

    lv_json = ip_data.

    DATA : lo_clnt TYPE REF TO if_web_http_client,
           exc     TYPE REF TO cx_http_dest_provider_error,
           exc_1   TYPE REF TO cx_web_message_error,
           exc_2   TYPE REF TO cx_web_http_client_error.

    TRY.

        cl_http_destination_provider=>create_by_url(    EXPORTING i_url              = ip_url
                                                        RECEIVING r_http_destination = DATA(lo_dest)    ).

        cl_web_http_client_manager=>create_by_http_destination( EXPORTING i_destination = lo_dest
                                                                RECEIVING  r_client     = lo_clnt ).

        lo_clnt->get_http_request( RECEIVING r_http_request = DATA(lo_http_rqst) ).

        lo_http_rqst->set_uri_path( EXPORTING i_uri_path = ip_url_path
                                    RECEIVING r_value    = DATA(lo_http_url) ).

        lo_http_rqst->set_content_type( content_type = 'application/json' ).

        lo_http_rqst->set_header_field( EXPORTING i_name  = 'accept' i_value = 'application/json' ).

        lo_http_rqst->set_text( EXPORTING i_text   = lv_json ).

*        lo_clnt->execute(   EXPORTING i_method   = lo_clnt->post i_timeout  = 100
*                            RECEIVING r_response = DATA(lo_http_resp) ).
*
        lo_clnt->execute(   EXPORTING i_method   = lo_clnt->post
                            RECEIVING r_response = DATA(lo_http_resp) ).


        lo_http_resp->get_status( RECEIVING r_value = DATA(lo_resp_stat) ).

        lo_http_resp->get_text( RECEIVING r_value = DATA(lo_resp_text) ).

        rt_resp = lo_resp_text.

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
  ENDMETHOD.
ENDCLASS.
