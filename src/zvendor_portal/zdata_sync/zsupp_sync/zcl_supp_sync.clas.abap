CLASS zcl_supp_sync DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    TYPES: tt_data_map_early  TYPE RESPONSE FOR MAPPED EARLY   zi_supp_sync,
           tt_data_fail_early TYPE RESPONSE FOR FAILED EARLY   zi_supp_sync,
           tt_data_rept_early TYPE RESPONSE FOR REPORTED EARLY zi_supp_sync.

    TYPES: tt_data_read_keys   TYPE TABLE FOR READ IMPORT zi_supp_sync,
           tt_data_read_result TYPE TABLE FOR READ RESULT zi_supp_sync.

    TYPES: tt_data_post_keys   TYPE TABLE FOR ACTION IMPORT zi_supp_sync~post,
           tt_data_post_result TYPE TABLE FOR ACTION RESULT zi_supp_sync~post.

    TYPES : BEGIN OF ty_jdat,
              lifnr TYPE string,
              name1 TYPE string,
              name2 TYPE string,
              name4 TYPE string,
              land1 TYPE string,
              ort01 TYPE string,
              ort02 TYPE string,
              pstlz TYPE string,
              ktokk TYPE string,
              kunnr TYPE string,
              spras TYPE string,
            END OF ty_jdat,
            gt_jdat TYPE STANDARD TABLE OF ty_jdat WITH NON-UNIQUE DEFAULT KEY.

    TYPES : BEGIN OF ty_data,
              token TYPE string,
              data  TYPE gt_jdat,
            END OF ty_data.

    TYPES : ty_ent_data TYPE zi_supp_sync,
            gt_ent_data TYPE STANDARD TABLE OF ty_ent_data WITH NON-UNIQUE DEFAULT KEY.

    TYPES : BEGIN OF ty_add,
              lifnr TYPE string,
            END OF ty_add,
            gt_add TYPE STANDARD TABLE OF ty_add WITH DEFAULT KEY.

    TYPES : BEGIN OF ty_resp,
              status           TYPE string,
              add_user_list    TYPE string_table, "gt_add,
              update_user_list TYPE string_table, "gt_add,
            END OF ty_resp.

    TYPES : record TYPE STANDARD TABLE OF zdt_vend_sync. "#EC CI_NOWHERE

    DATA : lv_resp TYPE string.

    CLASS-DATA : wa_jdat TYPE ty_jdat,
                 it_jdat TYPE gt_jdat,
                 wa_edat TYPE ty_ent_data,
                 it_edat TYPE gt_ent_data,
                 wa_resp TYPE ty_resp,
                 it_dtbl TYPE record,
                 wa_dtbl TYPE LINE OF record.

    CLASS-DATA : wa_data TYPE ty_data.

    CLASS-DATA : wa_json TYPE string.

    METHODS:
      data_read   IMPORTING keys     TYPE tt_data_read_keys
                  CHANGING  result   TYPE tt_data_read_result
                            failed   TYPE tt_data_fail_early
                            reported TYPE tt_data_rept_early,

      data_post   IMPORTING keys     TYPE tt_data_post_keys
                  EXPORTING record   TYPE record
                  CHANGING  result   TYPE tt_data_post_result
                            mapped   TYPE tt_data_map_early
                            failed   TYPE tt_data_fail_early
                            reported TYPE tt_data_rept_early.

    INTERFACES : zif_cons_var.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
    CLASS-METHODS :   data_json   IMPORTING ip_data        TYPE ty_data
                                  RETURNING VALUE(rt_json) TYPE string,
      json_data   IMPORTING ip_json TYPE string
                  CHANGING  ep_data TYPE ty_resp,
      conv_data   IMPORTING ip_data        TYPE gt_ent_data
                  RETURNING VALUE(rt_data) TYPE ty_data.
ENDCLASS.



CLASS ZCL_SUPP_SYNC IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
  ENDMETHOD.


  METHOD data_post.
    DATA : lv_resp TYPE string,
           lv_vend TYPE string,
           lv_url  TYPE string.

    FREE : it_edat, wa_data, wa_json, lv_resp.

    CALL METHOD zcl_clear_table=>clean_supp_sync_dt
      RECEIVING
        rt_resp = DATA(lv_tabl).

    if keys is not initial.
        SELECT *
          FROM zi_supp_sync
           FOR ALL ENTRIES IN @keys
         WHERE Supplier EQ @keys-Supplier
          INTO TABLE @DATA(it_temp).

        IF it_temp IS NOT INITIAL.
          it_edat = CORRESPONDING #( it_temp ).
          IF it_edat IS NOT INITIAL.
            wa_data = zcl_supp_sync=>conv_data( ip_data = it_edat ).

            IF wa_data IS NOT INITIAL.
              wa_json = zcl_supp_sync=>data_json( ip_data = wa_data ).
            ENDIF.

            IF wa_json IS NOT INITIAL.
              TRY.
                  REPLACE ALL OCCURRENCES OF 'null' IN wa_json WITH space.

                  DATA(lv_cotx_url) = cl_abap_context_info=>get_system_url( ).

                  IF lv_cotx_url CS '434367' OR lv_cotx_url CS '437161' .
                    lv_url = zif_cons_var=>portal_dev.
                  ELSE.
                    lv_url = zif_cons_var=>portal_prd.
                  ENDIF.

                  lv_resp = zcl_api=>call_apip(
                              ip_data     = wa_json
                              ip_url      = lv_url "zif_cons_var=>portal_dev
                              ip_url_path = zif_cons_var=>vendor_sync
                            ).
                  IF lv_resp IS NOT INITIAL.
                    CALL METHOD zcl_supp_sync=>json_data
                      EXPORTING
                        ip_json = lv_resp
                      CHANGING
                        ep_data = wa_resp.

                    IF wa_resp IS NOT INITIAL.
                      LOOP AT it_temp INTO DATA(wa_temp).
                        IF wa_resp-status = '200'.
                          "IF wa_resp-add_user_list IS NOT INITIAL.
                          LOOP AT wa_resp-add_user_list INTO DATA(ls_add).
                            IF ls_add CS wa_temp-SupplierName.
                              wa_dtbl-supplier = wa_temp-Supplier.
                              wa_dtbl-suppliername = wa_temp-SupplierName.
                              wa_dtbl-status   = wa_resp-status.
                              wa_dtbl-message  = 'Data Synced - Data Added'  ##NO_TEXT.
                              APPEND : wa_dtbl TO it_dtbl.
                              CLEAR  : wa_dtbl.
                            ENDIF.
                            CLEAR : ls_add.
                          ENDLOOP.
                          "ELSE.
                          "IF wa_resp-update_user_list IS NOT INITIAL.
                          LOOP AT wa_resp-update_user_list INTO DATA(ls_updt).
                            IF ls_updt CS wa_temp-SupplierName.
                              wa_dtbl-supplier = wa_temp-Supplier.
                              wa_dtbl-suppliername = wa_temp-SupplierName.
                              wa_dtbl-status   = wa_resp-status.
                              wa_dtbl-message  = 'Data Synced - Data Updated'  ##NO_TEXT.
                              APPEND : wa_dtbl TO it_dtbl.
                              CLEAR  : wa_dtbl.
                            ENDIF.
                            CLEAR : ls_updt.
                          ENDLOOP.
                          "ENDIF.
                          "ENDIF.
                        ELSE.
                          IF wa_resp-status NE '200'.
                            wa_dtbl-supplier = wa_temp-Supplier.
                            wa_dtbl-suppliername = wa_temp-SupplierName.
                            wa_dtbl-status   = wa_resp-status.
                            wa_dtbl-message  = 'Data not Synced'  ##NO_TEXT.
                            APPEND : wa_dtbl TO it_dtbl.
                            CLEAR  : wa_dtbl.
                          ELSE.
                            IF wa_resp-status EQ space.
                              wa_dtbl-supplier = wa_temp-Supplier.
                              wa_dtbl-suppliername = wa_temp-SupplierName.
                              wa_dtbl-status   = wa_resp-status.
                              wa_dtbl-message  = 'Portal resp is not in JSON'  ##NO_TEXT.
                              APPEND : wa_dtbl TO it_dtbl.
                              CLEAR  : wa_dtbl.
                            ENDIF.
                          ENDIF.
                        ENDIF.
                      ENDLOOP.
                      record = CORRESPONDING #( it_dtbl ).  "#EC CI_NOWHERE
                      READ ENTITIES OF zi_supp_sync
                        ENTITY zi_supp_sync
                        ALL FIELDS WITH CORRESPONDING #( keys )
                        RESULT DATA(lt_result).

                      IF lt_result IS NOT INITIAL.
                        result = VALUE #( FOR ls_result IN lt_result ( Supplier = ls_result-Supplier %param = CORRESPONDING #( ls_result ) ) ).
                        DATA: exc TYPE REF TO cx_web_http_client_error.
                      ENDIF.

                    ENDIF.
                  ENDIF.
                CATCH cx_web_http_client_error INTO exc.
                  DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( exc )->if_message~get_longtext( ).
                  ##NO_HANDLER

                CATCH cx_abap_context_info_error INTO DATA(lx_context).
                  exception_message = cl_message_helper=>get_latest_t100_exception( lx_context )->if_message~get_longtext( ).
                  ##NO_HANDLER
                  "handle exception
              ENDTRY.

              CLEAR : lv_cotx_url, lv_url.
            ENDIF.
          ENDIF.
        ENDIF.
    endif.
  ENDMETHOD.


  METHOD data_read.
    if keys is not initial.
        SELECT *
             FROM zi_supp_sync
              FOR ALL ENTRIES IN @keys
            WHERE Supplier EQ @keys-Supplier
             INTO TABLE @DATA(it_temp).

        result = CORRESPONDING #( it_temp ).
    endif.
  ENDMETHOD.


  METHOD conv_data.
    DATA: wa_idat TYPE ty_ent_data,
          it_idat TYPE gt_ent_data,
          wa_odat TYPE ty_data.

    FREE : it_idat, wa_idat, wa_odat, wa_jdat, it_jdat.

    it_idat[] = ip_data.

    LOOP AT it_idat INTO wa_idat.
      wa_jdat-lifnr = wa_idat-Supplier.
      wa_jdat-name1 = wa_idat-SupplierName.
      wa_jdat-name2 = wa_idat-SupplierName.
      wa_jdat-name4 = wa_idat-SupplierName.
      wa_jdat-land1 = wa_idat-country.
      wa_jdat-ort01 = wa_idat-cityname.
      wa_jdat-ort02 = wa_idat-cityname.
      wa_jdat-pstlz = wa_idat-postalcode.
      wa_jdat-ktokk = wa_idat-SupplierAccountGroup.
      wa_jdat-kunnr = wa_idat-customer.
      wa_jdat-spras = wa_idat-supplierlanguage.

      APPEND : wa_jdat TO it_jdat.
      CLEAR : wa_jdat.
    ENDLOOP.

    IF it_jdat IS NOT INITIAL.
      wa_odat-token = zif_cons_var=>portal_tkn.
      wa_odat-data = it_jdat.
    ENDIF.

    IF wa_odat IS NOT INITIAL.
      rt_data = wa_odat.
    ENDIF.
  ENDMETHOD.


  METHOD data_json.
    rt_json = /ui2/cl_json=>serialize(  data = wa_data
                                         compress = abap_false
                                         pretty_name = /ui2/cl_json=>pretty_mode-user_low_case ).
  ENDMETHOD.


  METHOD json_data.
    /ui2/cl_json=>deserialize(  EXPORTING   json = ip_json
                                             pretty_name = /ui2/cl_json=>pretty_mode-user_low_case
                                 CHANGING    data = ep_data ).
  ENDMETHOD.
ENDCLASS.
