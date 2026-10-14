class ZCL_SPAY_XML_HTTP definition
  public
  create public .

public section.

  interfaces IF_HTTP_SERVICE_EXTENSION .
protected section.
private section.
ENDCLASS.



CLASS ZCL_SPAY_XML_HTTP IMPLEMENTATION.


  method IF_HTTP_SERVICE_EXTENSION~HANDLE_REQUEST.
    DATA(lv_uuid_str) = request->get_form_field( i_name = 'uuid' ).

    IF lv_uuid_str IS INITIAL.
      response->set_status( if_web_http_status=>bad_request ).
      response->set_text( 'Missing tracking UUID.' ) ##NO_TEXT.
      RETURN.
    else.
        SELECT
        SINGLE filename,
               mimetype,
               attachment
          FROM zdt_xml_stage
         WHERE export_uuid = @lv_uuid_str
          INTO @DATA(ls_file).

        if ls_file is not initial.
           " Force browser save dialog behavior
            response->set_header_field( i_name  = 'content-disposition'
                                        i_value = |attachment; filename="{ ls_file-filename }"| ) ##NO_TEXT.

            response->set_header_field( i_name  = 'content-type'
                                        i_value = |{ ls_file-mimetype } charset=utf-8| ) ##NO_TEXT.

            " Stream raw bytes directly to the adapter wire
            response->set_binary( ls_file-attachment ).
        else.
            response->set_status( if_web_http_status=>not_found ).
            response->set_text( 'File record not found.' ) ##NO_TEXT.
            RETURN.
        endif.

    ENDIF.

  endmethod.
ENDCLASS.
