CLASS zcl_qlty_sync DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    TYPES: tt_data_map_early  TYPE RESPONSE FOR MAPPED EARLY   zi_qlty_sync,
           tt_data_fail_early TYPE RESPONSE FOR FAILED EARLY   zi_qlty_sync,
           tt_data_rept_early TYPE RESPONSE FOR REPORTED EARLY zi_qlty_sync.

    TYPES: tt_data_read_keys   TYPE TABLE FOR READ IMPORT zi_qlty_sync,
           tt_data_read_result TYPE TABLE FOR READ RESULT zi_qlty_sync.

    TYPES: tt_data_post_keys   TYPE TABLE FOR ACTION IMPORT zi_qlty_sync~post,
           tt_data_post_result TYPE TABLE FOR ACTION RESULT zi_qlty_sync~post.

    TYPES : BEGIN OF ty_jdat,
              matnr TYPE string,
              matid TYPE string,
              lifnr TYPE string,
              werks TYPE string,
              rvlvl TYPE string,
              vldfm TYPE string,
              vldto TYPE string,
              block TYPE string,
            END OF ty_jdat,
            gt_jdat TYPE STANDARD TABLE OF ty_jdat WITH NON-UNIQUE DEFAULT KEY.

    TYPES : BEGIN OF ty_data,
              token TYPE string,
              data  TYPE gt_jdat,
            END OF ty_data.

    TYPES : ty_ent_data TYPE zi_qlty_sync,
            gt_ent_data TYPE STANDARD TABLE OF ty_ent_data WITH NON-UNIQUE DEFAULT KEY.

    TYPES : BEGIN OF ty_add,
              lifnr TYPE string,
            END OF ty_add,
            gt_add TYPE STANDARD TABLE OF ty_add WITH DEFAULT KEY.


    TYPES : BEGIN OF ty_resp,
              status                  TYPE string,
              add_qtyinforec_items    TYPE string_table, "gt_add,
              update_qtyinforec_items TYPE string_table, "gt_add,
            END OF ty_resp.

    TYPES : record TYPE STANDARD TABLE OF zdt_quality_info. "#EC CI_NOWHERE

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



CLASS ZCL_QLTY_SYNC IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
  ENDMETHOD.


  METHOD data_json.
    rt_json = /ui2/cl_json=>serialize(  data = wa_data
                                             compress = abap_false
                                             pretty_name = /ui2/cl_json=>pretty_mode-user_low_case ).
  ENDMETHOD.


  METHOD data_post.
    DATA : lv_resp          TYPE string,
           lv_vend          TYPE string,
           lv_url           TYPE string,
           lv_prev_valid_to TYPE d.

    FREE : it_edat, wa_data, wa_json, lv_resp.

*    CALL METHOD zcl_clear_table=>clean_qulty_sync_dt(  ).
    if keys is not initial.
      SELECT *
        FROM ZI_QLTY_SYNC
         FOR ALL ENTRIES IN @keys
       WHERE material EQ @keys-material
         AND qltyinprocmtintid EQ @keys-qltyinprocmtintid
         AND supplier EQ @keys-supplier
        INTO TABLE @DATA(it_temp).


        IF it_temp IS NOT INITIAL.
          it_edat = CORRESPONDING #( it_temp ).
          IF it_edat IS NOT INITIAL.
            wa_data = zcl_qlty_sync=>conv_data( ip_data = it_edat ).

            IF wa_data IS NOT INITIAL.
              wa_json = zcl_qlty_sync=>data_json( ip_data = wa_data ).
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
                              ip_url_path = zif_cons_var=>qlty_sync
                            ).
                  IF lv_resp IS NOT INITIAL.
                    CALL METHOD zcl_qlty_sync=>json_data
                      EXPORTING
                        ip_json = lv_resp
                      CHANGING
                        ep_data = wa_resp.

                    IF wa_resp IS NOT INITIAL.
                      LOOP AT it_temp INTO DATA(wa_temp).
                        IF wa_resp-status = '200'.
                          IF wa_resp-add_qtyinforec_items IS NOT INITIAL.
                            LOOP AT wa_resp-add_qtyinforec_items INTO DATA(ls_add).
                              IF ls_add CS wa_temp-Material and
                                 ls_add CS wa_temp-Qltyinprocmtintid and
                                 ls_add CS wa_temp-Supplier.
                                 wa_dtbl-material = wa_temp-Material.
                                 wa_dtbl-supplier = wa_temp-Supplier.
                                 wa_dtbl-qltyinprocmtintid = wa_temp-qltyinprocmtintid.
                                 wa_dtbl-status   = wa_resp-status.
                                 wa_dtbl-message  = 'Data Synced - Data Added'  ##NO_TEXT.
                                 APPEND : wa_dtbl TO it_dtbl.
                                 CLEAR  : wa_dtbl.
                              ENDIF.
                              CLEAR : ls_add.
                            ENDLOOP.
                          ELSE.
                            IF wa_resp-update_qtyinforec_items IS NOT INITIAL.
                              LOOP AT wa_resp-update_qtyinforec_items INTO DATA(ls_updt).
                                IF ls_updt CS wa_temp-Material and
                                   ls_updt CS wa_temp-Qltyinprocmtintid and
                                   ls_updt CS wa_temp-Supplier.                                .
                                   wa_dtbl-material = wa_temp-Material.
                                   wa_dtbl-supplier = wa_temp-Supplier.
                                   wa_dtbl-qltyinprocmtintid = wa_temp-qltyinprocmtintid.
                                   wa_dtbl-status   = wa_resp-status.
                                   wa_dtbl-message  = 'Data Synced - Data Updated'  ##NO_TEXT.
                                   APPEND : wa_dtbl TO it_dtbl.
                                   CLEAR  : wa_dtbl.
                                ENDIF.
                                CLEAR : ls_updt.
                              ENDLOOP.
                            ENDIF.
                          ENDIF.
                        ELSE.
                          IF wa_resp-status NE '200'.
                            wa_dtbl-material = wa_temp-material.
                            wa_dtbl-supplier = wa_temp-supplier.
                            wa_dtbl-qltyinprocmtintid = wa_temp-qltyinprocmtintid.
                            wa_dtbl-status   = wa_resp-status.
                            wa_dtbl-message  = 'Data not Synced'  ##NO_TEXT.
                            APPEND : wa_dtbl TO it_dtbl.
                            CLEAR  : wa_dtbl.
                          ELSE.
                            IF wa_resp-status EQ space.
                              wa_dtbl-material = wa_temp-material.
                              wa_dtbl-supplier = wa_temp-supplier.
                              wa_dtbl-qltyinprocmtintid = wa_temp-qltyinprocmtintid.
                              wa_dtbl-status   = wa_resp-status.
                              wa_dtbl-message  = 'Portal resp is not in JSON'  ##NO_TEXT.
                              APPEND : wa_dtbl TO it_dtbl.
                              CLEAR  : wa_dtbl.
                            ENDIF.
                          ENDIF.
                        ENDIF.
                        clear : wa_temp.
                      ENDLOOP.

                      record = CORRESPONDING #( it_dtbl ).  "#EC CI_NOWHERE

                      READ ENTITIES OF zi_qlty_sync
                      ENTITY zi_qlty_sync
                      ALL FIELDS WITH CORRESPONDING #( keys )
                      RESULT DATA(lt_result).

                      IF lt_result IS NOT INITIAL.
                        result = VALUE #( FOR ls_result IN lt_result ( %key-material = ls_result-material
                                                                       %key-qltyinprocmtintid = ls_result-qltyinprocmtintid
                                                                       %key-supplier  = ls_result-supplier
                                                                       %param = CORRESPONDING #( ls_result ) ) ).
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
    free : it_dtbl, lt_result.
  ENDMETHOD.


  METHOD data_read.
    if keys is not initial.
      SELECT *
        FROM ZI_QLTY_SYNC
         FOR ALL ENTRIES IN @keys
       WHERE material EQ @keys-material
         AND qltyinprocmtintid EQ @keys-qltyinprocmtintid
         AND supplier EQ @keys-supplier
        INTO TABLE @DATA(it_temp).

      result = CORRESPONDING #( it_temp ).
    endif.
  ENDMETHOD.


  METHOD json_data.
    /ui2/cl_json=>deserialize(  EXPORTING   json = ip_json
                                                 pretty_name = /ui2/cl_json=>pretty_mode-user_low_case
                                     CHANGING    data = ep_data ).
  ENDMETHOD.


  METHOD conv_data.
    DATA: wa_idat TYPE ty_ent_data,
          it_idat TYPE gt_ent_data,
          wa_odat TYPE ty_data.

    DATA: lv_vldfm TYPE string,
          lv_vldto TYPE string,
          lv_date  TYPE d,
          lv_count TYPE i.


    FREE : it_idat, wa_idat, wa_odat, wa_jdat, it_jdat.

    it_idat[] = ip_data.

    LOOP AT it_idat INTO wa_idat.

        select
        single *
          from  I_ChgMstrObMgReMaterialTP_2
         where Material = @wa_idat-Material
           and ObjMgmtRecdObjRevisionLevel = @wa_idat-Materialrevisionlevel
          into @data(ls_mat).

        if ls_mat is not initial.
            READ ENTITIES OF I_CHANGEMASTERTP_2
            ENTITY ChangeMaster
            ALL FIELDS WITH VALUE #( ( ChangeNumber = ls_mat-ChangeNumber ) )
            RESULT DATA(lt_result_mat)
            FAILED DATA(lt_failed_mat)
            REPORTED DATA(lt_reported_mat) ##EML_IN_LOOP_OK.
        endif.

      read table lt_result_mat into data(ls_result_mat) index 1.

      wa_jdat-matnr  = wa_idat-material .
      wa_jdat-matid  = wa_idat-qltyinprocmtintid   .
      wa_jdat-lifnr  = wa_idat-supplier .
      wa_jdat-werks  = wa_idat-plant .
      wa_jdat-rvlvl  = wa_idat-materialrevisionlevel.
*      wa_jdat-vldfm  = ls_result_mat-ChangeNumberValidFromDate. "wa_idat-CreationDate.
*      wa_jdat-vldto  = wa_idat-QltyInProcmtReleaseValidTo .
      wa_jdat-vldfm = |{ ls_result_mat-ChangeNumberValidFromDate+0(4) }-{ ls_result_mat-ChangeNumberValidFromDate+4(2) }-{ ls_result_mat-ChangeNumberValidFromDate+6(2) }|.
      wa_jdat-vldto = |{ wa_idat-QltyInProcmtReleaseValidTo+0(4) }-{ wa_idat-QltyInProcmtReleaseValidTo+4(2) }-{ wa_idat-QltyInProcmtReleaseValidTo+6(2) }|.

*      IF wa_idat-creationdate IS NOT INITIAL.
*        lv_vldfm = |{ wa_idat-creationdate+0(4) }-{ wa_idat-creationdate+4(2) }-{ wa_idat-creationdate+6(2) }|.
*      ENDIF.
*
*      IF wa_idat-qltyinprocmtreleasevalidto IS NOT INITIAL.
*        lv_vldto = |{ wa_idat-qltyinprocmtreleasevalidto+0(4) }-{ wa_idat-qltyinprocmtreleasevalidto+4(2) }-{ wa_idat-qltyinprocmtreleasevalidto+6(2) }|.
*      ENDIF.

*      wa_jdat-vldfm = lv_vldfm.
*      wa_jdat-vldto = lv_vldto.
      wa_jdat-block  = wa_idat-procurementblock .


      APPEND : wa_jdat TO it_jdat.
      CLEAR : wa_jdat,lv_vldfm,lv_vldto, ls_result_mat.
      free : lt_result_mat, lt_failed_mat, lt_reported_mat.
    ENDLOOP.


    IF it_jdat IS NOT INITIAL.
      wa_odat-token = zif_cons_var=>portal_tkn.
      wa_odat-data = it_jdat.
    ENDIF.

    IF wa_odat IS NOT INITIAL.
      rt_data = wa_odat.
    ENDIF.
  ENDMETHOD.
ENDCLASS.
