CLASS zcl_mat_sync DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    types : ty_tabl type zdt_mat_sync,
            tt_tabl type standard table of zdt_mat_sync with default key.

    types : tt_map_early type response for mapped early zi_mat_sync,
            tt_fail_early type response for failed early zi_mat_sync,
            tt_rept_early type response for reported early zi_mat_sync.

    types : tt_keys_sync type table for action import zi_mat_sync~syncdata,
            tt_rslt_sync type table for action result zi_mat_sync~syncdata.

    TYPES : BEGIN OF ty_json_data,
              matnr TYPE string,
              lifnr TYPE string,
              maktx TYPE string,
              name1 TYPE string,
              meins TYPE string,
              menge TYPE string,
              maxstock type string,
              werks type string,
            END OF ty_json_data,
            tt_json_data TYPE TABLE OF ty_json_data WITH DEFAULT KEY.

    TYPES : BEGIN OF ty_json_body,
              token TYPE string,
              data  TYPE tt_json_data,
            END OF ty_json_body.

    TYPES : BEGIN OF ty_resp,
              status       TYPE string,
              add_items    TYPE string_table,
              update_items TYPE string_table,
            END OF ty_resp.

    TYPES : ty_data TYPE zi_mat_sync,
            tt_data TYPE STANDARD TABLE OF zi_mat_sync WITH DEFAULT KEY.

    DATA : ls_json_data TYPE ty_json_data,
           lt_json_data TYPE tt_json_data,
           ls_json_body TYPE ty_json_body.

    DATA : ls_data        TYPE ty_tabl,
           lt_data        TYPE tt_tabl,
           lt_resp        TYPE ty_resp,
           lv_top         TYPE i,
           lv_start       TYPE i,
           lv_skip        TYPE i,
           lv_json        TYPE string,
           lv_url         TYPE string,
           lv_resp        TYPE string,
           lv_matnr       type matnr.

    METHODS :   syncdata    importing   keys        TYPE    tt_keys_sync
                            EXPORTING   ep_tabl     type    tt_tabl
                            changing    result      type    tt_rslt_sync
                                        mapped      type    tt_map_early
                                        failed      type    tt_fail_early
                                        reported    type    tt_rept_early.

    CLASS-METHODS : get_uuid RETURNING VALUE(rt_uuid) TYPE sysuuid_x16.
    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
    CLASS-METHODS: data_json   IMPORTING ip_data        TYPE ty_json_body
                               RETURNING VALUE(rt_json) TYPE string,
      json_data   IMPORTING ip_json TYPE string
                  CHANGING  ep_data TYPE ty_resp.
ENDCLASS.



CLASS ZCL_MAT_SYNC IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
  ENDMETHOD.


  METHOD syncdata.
    if keys is not initial.
        select *
          from zi_mat_sync
           for all entries in @keys
         where Product eq @keys-Product
           and Plant eq @keys-Plant
          into table @data(lt_enty).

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
                    lv_json = zcl_mat_sync=>data_json( ip_data = ls_json_body ).
                    CONDENSE lv_json NO-GAPS.
                    if lv_json is not initial.
                      TRY.
                          DATA(lv_cotx_url) = cl_abap_context_info=>get_system_url( ).

                          IF lv_cotx_url CS '434367' OR lv_cotx_url CS '437161' .
                            lv_url = zif_cons_var=>portal_dev.
                          ELSE.
                            lv_url = zif_cons_var=>portal_prd.
                          ENDIF.

                          lv_resp = zcl_api=>call_apip(
                                      ip_data     = lv_json
                                      ip_url      = lv_url
                                      ip_url_path = zif_cons_var=>substk_sync
                                    ).

                          IF lv_resp IS NOT INITIAL.
                            CALL METHOD zcl_mat_sync=>json_data
                              EXPORTING
                                ip_json = lv_resp
                              CHANGING
                                ep_data = lt_resp.

                            IF lt_resp IS NOT INITIAL.
                              IF lt_resp-status EQ '200'.
                                if lt_resp-add_items is not initial.
                                    delete ADJACENT DUPLICATES FROM lt_resp-add_items COMPARING ALL FIELDS.
                                    if lt_resp-add_items is not initial.
                                        loop at lt_resp-add_items into data(ls_resp_add).
                                            lv_matnr = CONV #( ls_resp_add ).

                                            loop at lt_enty into ls_enty where Product eq lv_matnr.
                                                ls_data-product = ls_enty-Product.
                                                ls_data-plant   = ls_enty-Plant.
                                                ls_data-status  = lt_resp-status.
                                                ls_data-message = |Data Synced - Data Added| ##NO_TEXT.

                                                append : ls_data to lt_data.
                                                 clear : ls_enty.
                                            endloop.
                                            clear : lv_matnr, ls_resp_add.
                                        endloop.
                                    endif.
                                endif.

                                if lt_resp-update_items is not initial.
                                    delete ADJACENT DUPLICATES FROM lt_resp-update_items COMPARING ALL FIELDS.

                                    if lt_resp-update_items is not initial.
                                        loop at lt_resp-update_items into data(ls_resp_updt).
                                            lv_matnr = CONV #( ls_resp_updt ).

                                            loop at lt_enty into ls_enty where Product eq lv_matnr.
                                                ls_data-product = ls_enty-Product.
                                                ls_data-plant   = ls_enty-Plant.
                                                ls_data-status  = lt_resp-status.
                                                ls_data-message = |Data Synced - Data Updated| ##NO_TEXT.

                                                append : ls_data to lt_data.
                                                 clear : ls_enty.
                                            endloop.
                                            clear : lv_matnr, ls_resp_add.

                                        endloop.
                                    endif.
                                endif.
                              else.
                                loop at lt_enty into ls_enty.
                                    ls_data-product = ls_enty-Product.
                                    ls_data-plant   = ls_enty-Plant.
                                    ls_data-status  = lt_resp-status.
                                    ls_data-message = |Data Not Synced| ##NO_TEXT.

                                    append : ls_data to lt_data.
                                     clear : ls_enty.
                                endloop.
                              ENDIF.
                            ENDIF.
                          ENDIF.
                        CATCH cx_abap_context_info_error INTO data(lx_context_error).
                            data(exception_message) = cl_message_helper=>get_latest_t100_exception( lx_context_error )->if_message~get_longtext( ).
                          "handle exception
                        CATCH cx_web_http_client_error into data(lx_client_error).
                            exception_message = cl_message_helper=>get_latest_t100_exception( lx_client_error )->if_message~get_longtext( ).
                          "handle exception
                      ENDTRY.
                    endif.
                endif.

                if lt_data is not initial.
                    ep_tabl = CORRESPONDING #( lt_data ).
                endif.
            endif.

            READ ENTITIES OF zi_mat_sync
            ENTITY zi_mat_sync
            ALL FIELDS WITH CORRESPONDING #( keys )
            RESULT DATA(lt_result)
            FAILED DATA(lt_failed)
            REPORTED DATA(lt_reported).

            result = VALUE #( FOR ls_result IN lt_result ( %key = ls_result-%key
                                                           %param = CORRESPONDING #( ls_result ) ) ).
        endif.
    endif.

    free : lt_enty, lt_data, lt_result, lt_failed, lt_reported, lt_resp,
           lv_resp, ls_json_body, lt_json_data, lv_json, lv_url.
  ENDMETHOD.


  METHOD data_json.
    rt_json = /ui2/cl_json=>serialize(  data        = ip_data
                                        compress    = abap_false
                                        pretty_name = /ui2/cl_json=>pretty_mode-user_low_case ).
  ENDMETHOD.


  METHOD json_data.
    /ui2/cl_json=>deserialize(  EXPORTING   json        = ip_json
                                            pretty_name = /ui2/cl_json=>pretty_mode-user_low_case
                                CHANGING    data        = ep_data ).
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
ENDCLASS.
