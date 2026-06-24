CLASS zcl_bom_sync DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    TYPES : tt_map_early  TYPE RESPONSE FOR MAPPED EARLY zi_bom_sync,
            tt_fail_early TYPE RESPONSE FOR FAILED EARLY zi_bom_sync,
            tt_rept_early TYPE RESPONSE FOR REPORTED EARLY zi_bom_sync.

    TYPES : BEGIN OF ty_keys,
              fgmat TYPE c LENGTH 40,
              chbox TYPE c LENGTH 1,
            END OF ty_keys.
    DATA : wa_keys TYPE ty_keys,
           it_keys TYPE STANDARD TABLE OF ty_keys.

    TYPES : ty_bom_sync TYPE zdt_bom_sync,
            tt_bom_sync TYPE STANDARD TABLE OF zdt_bom_sync WITH DEFAULT KEY.


    TYPES : tt_keys_getb TYPE TABLE FOR ACTION IMPORT zi_bom_sync~getbom,
            tt_post_keys TYPE TABLE FOR ACTION IMPORT zi_bom_sync~post,
            tt_post_rslt TYPE TABLE FOR ACTION RESULT zi_bom_sync~post..

    TYPES : BEGIN OF ty_jdat,
              compo TYPE string,
              cmuom TYPE string,
              cmqty TYPE string,
              bomno TYPE string,
              altbm TYPE string,
              itmnd TYPE string,
              count TYPE string,
              plant TYPE string,
              fgmat TYPE string,
              usage TYPE string,
              bsuom TYPE string,
              bsqty TYPE string,
              itmct TYPE string,
              crton TYPE string,
              crtby TYPE string,
            END OF ty_jdat,
            gt_jdat TYPE STANDARD TABLE OF ty_jdat WITH NON-UNIQUE DEFAULT KEY.

    TYPES : BEGIN OF ty_data,
              token TYPE string,
              data  TYPE gt_jdat,
            END OF ty_data.

    TYPES : tt_add  TYPE STANDARD TABLE OF string WITH EMPTY KEY,
            tt_updt TYPE STANDARD TABLE OF string WITH EMPTY KEY.

    TYPES : BEGIN OF ty_resp,
              status           TYPE string,
              add_bom_items    TYPE tt_add,
              update_bom_items TYPE tt_updt,
            END OF ty_resp.

    TYPES : BEGIN OF ty_split,
              fgmat TYPE matnr,
              compo TYPE matnr,
            END OF ty_split,
            tt_split TYPE STANDARD TABLE OF ty_split WITH DEFAULT KEY.

    CLASS-DATA : wa_jdat  TYPE ty_jdat,
                 it_jdat  TYPE gt_jdat,
                 wa_data  TYPE ty_data,
                 wa_json  TYPE string,
                 lv_resp  TYPE string,
                 wa_resp  TYPE ty_resp,
                 wa_split TYPE ty_split.


    METHODS : get_bom IMPORTING keys     TYPE tt_keys_getb
                      EXPORTING ep_tabl  TYPE tt_bom_sync
                      CHANGING  mapped   TYPE tt_map_early
                                failed   TYPE tt_fail_early
                                reported TYPE tt_rept_early,

      post   IMPORTING keys     TYPE tt_post_keys
             EXPORTING record   TYPE tt_bom_sync
             CHANGING  result   TYPE tt_post_rslt
                       mapped   TYPE tt_map_early
                       failed   TYPE tt_fail_early
                       reported TYPE tt_rept_early.

    CLASS-METHODS :  get_uuid    RETURNING VALUE(rt_uuid) TYPE sysuuid_x16,
      conv_data   IMPORTING keys    TYPE tt_post_keys
                  EXPORTING ep_resp TYPE string ,
      data_json   IMPORTING ip_data        TYPE ty_data
                  RETURNING VALUE(rt_json) TYPE string,
      json_data   IMPORTING ip_json TYPE string
                  CHANGING  ep_data TYPE ty_resp,
      split_resp  IMPORTING ip_data      TYPE ty_resp
                  EXPORTING ep_add_data  TYPE tt_split
                            ep_updt_data TYPE tt_split.
    .

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_BOM_SYNC IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
  ENDMETHOD.


  METHOD get_bom.
    DATA : it_bom TYPE STANDARD TABLE OF ty_bom_sync,
           wa_bom TYPE ty_bom_sync.

    IF keys IS NOT INITIAL.
      LOOP AT keys INTO DATA(ls_keys).
        wa_keys-fgmat = ls_keys-%param-fgmaterial.
        wa_keys-chbox = ls_keys-%param-chbox.
        APPEND : wa_keys TO it_keys.
        CLEAR : ls_keys, wa_keys.
      ENDLOOP.
      READ TABLE it_keys INTO wa_keys INDEX 1.

      IF wa_keys-fgmat IS NOT INITIAL AND wa_keys-chbox NE 'X'.
        SELECT a~product,
               a~producttype,
               b~plant
          FROM i_product AS a
          INNER JOIN i_productplantbasic AS b
          ON a~product = b~product
         WHERE a~product = @wa_keys-fgmat
           AND a~producttype IN ( 'FERT','HALB','ZASS','ROH' )
           AND a~ismarkedfordeletion = ''
          INTO TABLE @DATA(it_product).

      ELSEIF wa_keys-chbox EQ 'X'.

        SELECT a~product,
                a~producttype,
                b~plant
           FROM i_product AS a
           INNER JOIN i_productplantbasic AS b
           ON a~product = b~product
          WHERE a~producttype IN ( 'FERT','HALB','ZASS','ROH' )
            AND a~ismarkedfordeletion = ''
           INTO TABLE @it_product.
      ENDIF.

      IF it_product IS NOT INITIAL.
        SELECT material,
               plant,
               productionversion,
               billofmaterialvariant
          FROM i_productionversiontp               "#EC CI_NO_TRANSFORM
          FOR ALL ENTRIES IN @it_product
         WHERE material EQ @it_product-product
           AND plant    EQ @it_product-plant
          INTO TABLE @DATA(it_pver).

      ENDIF.

      IF it_pver IS NOT INITIAL.
        LOOP AT it_pver INTO DATA(wa_pver).
          READ ENTITIES OF i_billofmaterialtp_2 ##EML_IN_LOOP_OK
          ENTITY billofmaterial
          EXECUTE explodebom
          FROM VALUE #( ( plant                          = wa_pver-plant
                          material                       = wa_pver-material
                          billofmaterialvariant          = wa_pver-billofmaterialvariant
                          %param-bomexplosionapplication = 'PP01'
                          %param-requiredquantity        = 1
                          %param-explodebomlevelvalue    = 0
                          %param-bomexplosionismultilevel = ' ' ) )
          RESULT DATA(lt_bom_result)
          FAILED DATA(lt_bom_failed)
          REPORTED DATA(lt_bom_reported).

          LOOP AT lt_bom_result INTO DATA(wa_result).
            wa_bom-sap_uuid = zcl_bom_sync=>get_uuid( ).
            wa_bom-bomno    = wa_result-%param-billofmaterial.
            wa_bom-fgmat    = wa_result-%param-bomhdrrootmatlhiernode.
            wa_bom-altbom   = wa_result-%param-billofmaterialvariant.
            wa_bom-busage   = wa_result-%param-billofmaterialvariantusage.
            wa_bom-counter  = wa_result-%param-bomiteminternalchangecount.
            wa_bom-plant    = wa_result-%param-plant.
            wa_bom-quantity = wa_result-%param-bomheaderquantityinbaseunit.
            wa_bom-unit     = wa_result-%param-bomheaderbaseunit.
            wa_bom-itnode   = wa_result-%param-billofmaterialitemnodenumber.
            wa_bom-compo    = wa_result-%param-billofmaterialcomponent.
            wa_bom-cqty     = wa_result-%param-billofmaterialitemquantity.
            wa_bom-itcat    = wa_result-%param-billofmaterialitemcategory.
            wa_bom-cunit    = wa_result-%param-billofmaterialitemunit.
            wa_bom-erdat    = wa_result-%param-recordcreationdate.
            wa_bom-cmaktx   = wa_result-%param-componentdescription.
            wa_bom-fmaktx   = wa_result-%param-materialname.
            wa_bom-created_by = cl_abap_context_info=>get_user_technical_name( ).
            GET TIME STAMP FIELD wa_bom-created_at.
            APPEND : wa_bom TO it_bom.
            CLEAR : wa_bom,wa_result.
          ENDLOOP.
          CLEAR : wa_pver.
          FREE : lt_bom_result,lt_bom_failed,lt_bom_reported.
        ENDLOOP.
      ENDIF.
    ENDIF.


    IF it_bom IS NOT INITIAL.
      ep_tabl = CORRESPONDING #( it_bom ).
    ENDIF.


  ENDMETHOD.


  METHOD post.
    DATA : lt_tabl TYPE STANDARD TABLE OF zdt_bom_sync,
           ls_tabl TYPE zdt_bom_sync.

    DATA(lo_post) = NEW zcl_bom_sync(  ).

    FREE : lt_tabl.

    IF keys IS NOT INITIAL.

      SELECT *
      FROM zi_bom_sync
      FOR ALL ENTRIES IN @keys
      WHERE uuid  = @keys-uuid
        AND bomno = @keys-bomno
        AND fgmat = @keys-fgmat
        AND compo = @keys-compo
        AND plant = @keys-plant
        INTO TABLE @DATA(it_enty).

      IF it_enty IS NOT INITIAL.
        SELECT *
          FROM zdt_bom_sync                        "#EC CI_NO_TRANSFORM
          FOR ALL ENTRIES IN @it_enty
          WHERE sap_uuid  = @it_enty-uuid
            AND bomno = @it_enty-bomno
            AND fgmat = @it_enty-fgmat
            AND compo = @it_enty-compo
            AND plant = @it_enty-plant
            INTO TABLE @DATA(it_temp).
      ENDIF.

      CALL METHOD lo_post->conv_data
        EXPORTING
          keys    = keys
        IMPORTING
          ep_resp = DATA(lv_resp).

      IF lv_resp IS NOT INITIAL.
        FREE : wa_resp.
        CALL METHOD zcl_bom_sync=>json_data
          EXPORTING
            ip_json = lv_resp
          CHANGING
            ep_data = wa_resp.

        IF wa_resp IS NOT INITIAL.
          LOOP AT it_temp INTO DATA(wa_temp).
            IF wa_resp-status = '200' .

              CALL METHOD zcl_bom_sync=>split_resp
                EXPORTING
                  ip_data      = wa_resp
                IMPORTING
                  ep_add_data  = DATA(lt_add)
                  ep_updt_data = DATA(lt_updt).

              READ TABLE lt_add INTO DATA(wa_add) WITH KEY compo = wa_temp-compo.
              IF wa_add IS NOT INITIAL.
                wa_temp-status = wa_resp-status.
                wa_temp-message = |BOM data added| ##NO_TEXT.
                MODIFY : it_temp FROM wa_temp.
                CLEAR : wa_temp.
              ENDIF.

              READ TABLE lt_updt INTO DATA(wa_updt) WITH KEY compo = wa_temp-compo.
              IF wa_updt IS NOT INITIAL.
                wa_temp-status = wa_resp-status.
                wa_temp-message  = 'BOM data updated' ##NO_TEXT.
                MODIFY : it_temp FROM wa_temp.
                CLEAR : wa_temp.
              ENDIF.

            ELSE.
              IF wa_resp-status NE '200'.
                wa_temp-status = wa_resp-status.
                wa_temp-message  = 'BOM Data not synced' ##NO_TEXT.
                MODIFY : it_temp FROM wa_temp.
                CLEAR : wa_temp.
              ELSE.
                IF wa_resp-status EQ space.
                  wa_temp-status = wa_resp-status.
                  wa_temp-message  = 'Portal resp not in JSON' ##NO_TEXT.
                  MODIFY : it_temp FROM wa_temp.
                  CLEAR : wa_temp.
                ENDIF..
              ENDIF.
            ENDIF.
            CLEAR : wa_temp.
          ENDLOOP.
          record = CORRESPONDING #( it_temp ).


          READ ENTITIES OF zi_bom_sync
          ENTITY zi_bom_sync
          ALL FIELDS WITH CORRESPONDING #( keys )
          RESULT DATA(lt_result).
*
          IF lt_result IS NOT INITIAL.
            result = VALUE #( FOR ls_result IN lt_result (  %key   = ls_result-%key
                                                            %param = CORRESPONDING #( ls_result ) ) ).
          ENDIF.
        ENDIF.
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


  METHOD conv_data.
      DATA: exc    TYPE REF TO cx_web_http_client_error,
            lv_url TYPE string.

      IF keys IS NOT INITIAL.
        SELECT *
        FROM zi_bom_sync
        FOR ALL ENTRIES IN @keys
        WHERE uuid  = @keys-uuid
          AND bomno = @keys-bomno
          AND fgmat = @keys-fgmat
          AND compo = @keys-compo
         INTO TABLE @DATA(lt_data).

          LOOP AT lt_data INTO DATA(wa_bdata).
            wa_jdat-altbm = wa_bdata-altbom.
            wa_jdat-bomno = wa_bdata-bomno.
            wa_jdat-bsqty = wa_bdata-quantity.
            wa_jdat-bsuom = wa_bdata-unit.
            wa_jdat-cmqty = wa_bdata-cqty.
            wa_jdat-cmuom = wa_bdata-cunit.
            wa_jdat-compo = wa_bdata-compo.
            wa_jdat-count = wa_bdata-counter.
            wa_jdat-crtby = wa_bdata-createdby.
            CONCATENATE wa_bdata-erdat+0(4)
                        wa_bdata-erdat+4(2)
                        wa_bdata-erdat+6(2)
                   INTO wa_jdat-crton
              SEPARATED BY '-'.
            wa_jdat-fgmat = wa_bdata-fgmat.
            wa_jdat-itmct = wa_bdata-itcat.
            wa_jdat-itmnd = wa_bdata-itnode.
            wa_jdat-plant = wa_bdata-plant.
            wa_jdat-usage = wa_bdata-busage.
            APPEND : wa_jdat TO it_jdat.
            CLEAR : wa_jdat,wa_bdata.
          ENDLOOP.

          IF it_jdat IS NOT INITIAL.
            wa_data-token = zif_cons_var=>portal_tkn.
            wa_data-data = it_jdat.
          ENDIF.

          IF wa_data IS NOT INITIAL.
            wa_json = zcl_bom_sync=>data_json( ip_data = wa_data ).
            IF wa_json IS NOT INITIAL.
              TRY.
                  DATA(lv_cotx_url) = cl_abap_context_info=>get_system_url( ).

                  IF lv_cotx_url CS '434367' OR lv_cotx_url CS '437161' .
                    lv_url = zif_cons_var=>portal_dev.
                  ELSE.
                    lv_url = zif_cons_var=>portal_prd.
                  ENDIF.

                  lv_resp = zcl_api=>call_apip(
                              ip_data     = wa_json
                              ip_url      = lv_url "zif_cons_var=>portal_dev
                              ip_url_path = zif_cons_var=>bom_sync
                            ).
                  ep_resp = lv_resp.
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
  ENDMETHOD.


  METHOD data_json.
        rt_json = /ui2/cl_json=>serialize(  data        = wa_data
                                            compress    = abap_false
                                            pretty_name = /ui2/cl_json=>pretty_mode-user_low_case ).
  ENDMETHOD.


  METHOD json_data.
        /ui2/cl_json=>deserialize(  EXPORTING   json = ip_json
                                                pretty_name = /ui2/cl_json=>pretty_mode-user_low_case
                                    CHANGING    data = ep_data ).
  ENDMETHOD.


  METHOD split_resp.

    DATA : it_add     TYPE tt_add,
           it_updt    TYPE tt_updt,
           ls_add_bom TYPE ty_split,
           lt_add_bom TYPE tt_split.


    it_add  = ip_data-add_bom_items.
    it_updt = ip_data-update_bom_items.

    LOOP AT it_add INTO DATA(wa_add).
      SPLIT wa_add AT '-' INTO ls_add_bom-compo ls_add_bom-fgmat.
      APPEND : ls_add_bom TO lt_add_bom.
      CLEAR : ls_add_bom,wa_add.
    ENDLOOP.

    IF lt_add_bom IS NOT INITIAL.
      ep_add_data = CORRESPONDING #( lt_add_bom ).
      FREE : lt_add_bom.
    ENDIF.

    LOOP AT it_updt INTO DATA(wa_updt).
      SPLIT wa_updt AT '-' INTO ls_add_bom-compo ls_add_bom-fgmat.
      APPEND : ls_add_bom TO lt_add_bom.
      CLEAR : ls_add_bom,wa_add.
    ENDLOOP.

    IF lt_add_bom IS NOT INITIAL.
      ep_updt_data = CORRESPONDING #( lt_add_bom ).
      FREE : lt_add_bom.
    ENDIF.

    FREE : it_add,it_updt.
  ENDMETHOD.
ENDCLASS.
