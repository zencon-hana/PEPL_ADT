CLASS zcl_sa_schedule_soap DEFINITION PUBLIC FINAL CREATE PUBLIC.

  PUBLIC SECTION.
    METHODS send_schedule
      IMPORTING iv_xml_payload TYPE string
                iv_soap_action TYPE string OPTIONAL
      EXPORTING ev_status      TYPE i
                ev_response    TYPE string
      RAISING   cx_web_http_client_error
                cx_http_dest_provider_error.

ENDCLASS.


CLASS zcl_sa_schedule_soap IMPLEMENTATION.

  METHOD send_schedule.

    CLEAR: ev_status, ev_response.

    DATA(lo_destination) = cl_http_destination_provider=>create_by_comm_arrangement(
                             comm_scenario = 'Z_CS_SOAP_OUTBOUND'
                             service_id    = 'Z_OS_SOAP_OUTBOUND' ).   " your outbound service ID

    DATA(lo_http_client) = cl_web_http_client_manager=>create_by_http_destination( lo_destination ).

    TRY.
        DATA(lo_request) = lo_http_client->get_http_request( ).

        lo_request->set_header_field( i_name  = 'Content-Type'
                                      i_value = 'text/xml; charset=utf-8' ).

        IF iv_soap_action IS NOT INITIAL.
          lo_request->set_header_field( i_name  = 'SOAPAction'
                                        i_value = |"{ iv_soap_action }"| ).
        ENDIF.

        lo_request->set_text( iv_xml_payload ).

        DATA(lo_response) = lo_http_client->execute( if_web_http_client=>post ).

        ev_status   = lo_response->get_status( )-code.
        ev_response = lo_response->get_text( ).

      CLEANUP.
        lo_http_client->close( ).     " not reached on normal path
    ENDTRY.

    lo_http_client->close( ).

  ENDMETHOD.

ENDCLASS.
