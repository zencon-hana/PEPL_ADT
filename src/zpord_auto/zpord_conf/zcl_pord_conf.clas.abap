CLASS zcl_pord_conf DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    TYPES : tt_head      TYPE STANDARD TABLE OF zdt_pord_cf_head WITH DEFAULT KEY,
            tt_item      TYPE STANDARD TABLE OF zdt_pord_cf_item WITH DEFAULT KEY,
            ty_deep_head TYPE zsc_pord_conf_utl=>tys_prodn_ord_conf_2_type,
            ty_deep_item TYPE zsc_pord_conf_utl=>tys_prodn_ord_conf_matl_doc__2,
            tt_deep_item TYPE STANDARD TABLE OF zsc_pord_conf_utl=>tys_prodn_ord_conf_matl_doc__2 WITH DEFAULT KEY.

    TYPES : tt_read_keys TYPE TABLE FOR READ IMPORT zi_pord_conf,
            tt_read_rslt TYPE TABLE FOR READ RESULT zi_pord_conf,
            tt_gdat_keys TYPE TABLE FOR ACTION IMPORT zi_pord_conf~getprddata,
            tt_cret_keys TYPE TABLE FOR ACTION IMPORT zi_pord_conf~crtprdordconf,
            tt_cret_rslt TYPE TABLE FOR ACTION RESULT zi_pord_conf~crtprdordconf.

    TYPES : tt_map_early  TYPE RESPONSE FOR MAPPED EARLY zi_pord_conf,
            tt_fail_early TYPE RESPONSE FOR FAILED EARLY zi_pord_conf,
            tt_rept_early TYPE RESPONSE FOR REPORTED EARLY zi_pord_conf.

    TYPES : tt_mvt_result TYPE STANDARD TABLE OF d_prodnordconfgetgdsmvtprpslr WITH DEFAULT KEY,
            ty_mvt_result TYPE d_prodnordconfgetgdsmvtprpslr,
            lt_itm        TYPE STANDARD TABLE OF zdt_pord_cf_item.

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

    TYPES : BEGIN OF ty_results,
              ordertype                  TYPE string,
              orderid                    TYPE string,
              orderitem                  TYPE string,
              material                   TYPE string,
              plant                      TYPE string,
              batch                      TYPE string,
              reservation                TYPE string,
              reservationitem            TYPE string,
              storagelocation            TYPE string,
              goodsmovementtype          TYPE string,
*                GoodsMovementReasonCode                type string,
              goodsmovementrefdoctype    TYPE string,
              reservationisfinallyissued TYPE xsdboolean, "abap_boolean,
              iscompletelydelivered      TYPE xsdboolean, "abap_boolean,
              materialdocumentitemtext   TYPE string,
              entryunit                  TYPE string,
              quantityinentryunit        TYPE string,
            END OF ty_results,
            tt_results TYPE STANDARD TABLE OF ty_results WITH DEFAULT KEY.

    TYPES : BEGIN OF ty_item,
              results TYPE tt_results,
            END OF ty_item.

    TYPES : BEGIN OF ty_head,
              orderid                       TYPE string,
              sequence                      TYPE string,
              orderoperation                TYPE string,
              ordertype                     TYPE string,
*               ConfirmationText                         type string,
              material                      TYPE string,
*               OrderPlannedTotalQty                     type string,
              productionunit                TYPE string,
              finalconfirmationtype         TYPE string,
              isfinalconfirmation           TYPE xsdboolean, "abap_boolean,
              apiconfhasnogoodsmovements    TYPE xsdboolean, "abap_boolean,
              confirmationexternalentrydate TYPE string,
              confirmationexternalentrytime TYPE string,
              enteredbyexternaluser         TYPE string,
              plant                         TYPE string,
              postingdate                   TYPE string,
              confirmationunit              TYPE string,
              confirmationyieldquantity     TYPE string,
              confirmationscrapquantity     TYPE string,
              confirmationreworkquantity    TYPE string,
              yy1_attended_byatnby_cfm      TYPE string,
              yy1_attended_byatnpr_cfm      TYPE string,
              yy1_downtime1_cfm             TYPE string,
              yy1_downtime2_cfm             TYPE string,
              yy1_downtime3_cfm             TYPE string,
              yy1_downtime4_cfm             TYPE string,
              yy1_downtime5_cfm             TYPE string,
              yy1_downtime_cd2dncd2_cfm     TYPE string,
              yy1_downtime_cd2plnt2_cfm     TYPE string,
              yy1_downtime_cd3dncd3_cfm     TYPE string,
              yy1_downtime_cd3plnt3_cfm     TYPE string,
              yy1_downtime_cd4dncd4_cfm     TYPE string,
              yy1_downtime_cd4plnt4_cfm     TYPE string,
              yy1_downtime_cd5dncd5_cfm     TYPE string,
              yy1_downtime_cd5plnt5_cfm     TYPE string,
              yy1_downtime_codedncd1_cfm    TYPE string,
              yy1_downtime_codewerks_cfm    TYPE string,
              yy1_reworkcode1plant_cfm      TYPE string,
              yy1_reworkcode1reson_cfm      TYPE string,
              yy1_reworkcode2plant_cfm      TYPE string,
              yy1_reworkcode2reson_cfm      TYPE string,
              yy1_reworkcode3plant_cfm      TYPE string,
              yy1_reworkcode3reson_cfm      TYPE string,
              yy1_reworkcode4plant_cfm      TYPE string,
              yy1_reworkcode4reson_cfm      TYPE string,
              yy1_reworkcode5plant_cfm      TYPE string,
              yy1_reworkcode5reson_cfm      TYPE string,
              yy1_reworkcode6plant_cfm      TYPE string,
              yy1_reworkcode6reson_cfm      TYPE string,
              yy1_reworkcode7plant_cfm      TYPE string,
              yy1_reworkcode7reson_cfm      TYPE string,
              yy1_rework_quanity1_cfm       TYPE string,
              yy1_rework_quanity1_cfmu      TYPE string,
              yy1_rework_quantity2_cfm      TYPE string,
              yy1_rework_quantity2_cfmu     TYPE string,
              yy1_rework_quantity3_cfm      TYPE string,
              yy1_rework_quantity3_cfmu     TYPE string,
              yy1_rework_quantity4_cfm      TYPE string,
              yy1_rework_quantity4_cfmu     TYPE string,
              yy1_rework_quantity5_cfm      TYPE string,
              yy1_rework_quantity5_cfmu     TYPE string,
              yy1_rework_quantity6_cfm      TYPE string,
              yy1_rework_quantity6_cfmu     TYPE string,
              yy1_rework_quantity7_cfm      TYPE string,
              yy1_rework_quantity7_cfmu     TYPE string,
              yy1_scrapcode1plant_cfm       TYPE string,
              yy1_scrapcode1scrap_cfm       TYPE string,
              yy1_scrapcode2plant_cfm       TYPE string,
              yy1_scrapcode2scrap_cfm       TYPE string,
              yy1_scrapcode3plant_cfm       TYPE string,
              yy1_scrapcode3scrap_cfm       TYPE string,
              yy1_scrapcode4plant_cfm       TYPE string,
              yy1_scrapcode4scrap_cfm       TYPE string,
              yy1_scrapcode5plant_cfm       TYPE string,
              yy1_scrapcode5scrap_cfm       TYPE string,
              yy1_scrapcode6plant_cfm       TYPE string,
              yy1_scrapcode6scrap_cfm       TYPE string,
              yy1_scrapcode7plant_cfm       TYPE string,
              yy1_scrapcode7scrap_cfm       TYPE string,
              yy1_scrap_qty1_cfm            TYPE string,
              yy1_scrap_qty1_cfmu           TYPE string,
              yy1_scrap_qty2_cfm            TYPE string,
              yy1_scrap_qty2_cfmu           TYPE string,
              yy1_scrap_qty3_cfm            TYPE string,
              yy1_scrap_qty3_cfmu           TYPE string,
              yy1_scrap_qty4_cfm            TYPE string,
              yy1_scrap_qty4_cfmu           TYPE string,
              yy1_scap_qty5_cfm             TYPE string,
              yy1_scap_qty5_cfmu            TYPE string,
              yy1_scrap_quantity6_cfm       TYPE string,
              yy1_scrap_quantity6_cfmu      TYPE string,
              yy1_scrap_quantity7_cfm       TYPE string,
              yy1_scrap_quantity7_cfmu      TYPE string,
              yy1_shift_codeendtm_cfm       TYPE string,
              yy1_shift_codeshfcd_cfm       TYPE string,
              yy1_shift_codeshftm_cfm       TYPE string,
              yy1_shift_codestrtm_cfm       TYPE string,
              yy1_date_cfm                  TYPE string,
            END OF ty_head.

    TYPES : BEGIN OF ty_deep_conf_api.
              INCLUDE TYPE ty_head.
    TYPES :   to_prodnordconfmatldocitm TYPE ty_item,
            END OF ty_deep_conf_api.

    TYPES : BEGIN OF ty_metadata,
              id   TYPE string,
              uri  TYPE string,
              type TYPE string,
            END OF ty_metadata.

    TYPES : BEGIN OF ty_resp.
    TYPES : confirmationgroup         TYPE string,
            confirmationcount         TYPE string,
            __metadata                TYPE ty_metadata.
            INCLUDE TYPE ty_head.
    TYPES : to_prodnordconfmatldocitm TYPE ty_item,
            END OF ty_resp.

    TYPES : BEGIN OF ty_conf_resp,
              d TYPE ty_resp,
            END OF ty_conf_resp.

    TYPES : BEGIN OF ty_deep_conf.
              INCLUDE TYPE zsc_pord_conf_utl=>tys_prodn_ord_conf_2_type AS header.
    TYPES :   to_prodn_ord_conf_matl_doc TYPE STANDARD TABLE OF zsc_pord_conf_utl=>tys_prodn_ord_conf_matl_doc__2 WITH NON-UNIQUE DEFAULT KEY,
            END OF ty_deep_conf.

    TYPES : tt_tabl_read_item TYPE STANDARD TABLE OF zc_pord_conf_item WITH DEFAULT KEY.

    TYPES : BEGIN OF ty_check_mat,
              stats TYPE c LENGTH 1,
              compo TYPE matnr,
            END OF ty_check_mat,
            tt_check_mat TYPE STANDARD TABLE OF ty_check_mat WITH DEFAULT KEY.

    TYPES : ty_item_btch TYPE zdt_pord_cf_btch,
            tt_item_btch TYPE STANDARD TABLE OF zdt_pord_cf_btch WITH DEFAULT KEY.

    DATA : lt_head          TYPE tt_head,
           ls_head          TYPE zdt_pord_cf_head,
           lt_item          TYPE tt_item,
           ls_item          TYPE zdt_pord_cf_item,
           lt_item_btch     TYPE tt_item_btch,
           ls_item_btch     TYPE ty_item_btch,
           ls_deep_conf     TYPE ty_deep_conf,
           ls_deep_head     TYPE ty_deep_head,
           ls_deep_item     TYPE ty_deep_item,
           lt_deep_item     TYPE tt_deep_item,
           ls_deep_conf_api TYPE ty_deep_conf_api,
           ls_resp          TYPE ty_conf_resp.

    METHODS :
      read    IMPORTING keys     TYPE tt_read_keys
              CHANGING  result   TYPE tt_read_rslt
                        failed   TYPE tt_fail_early
                        reported TYPE tt_rept_early,

      getprddata  IMPORTING keys     TYPE tt_gdat_keys
                  EXPORTING ep_head  TYPE tt_head
                            ep_item  TYPE tt_item
                            ep_btch  TYPE tt_item_btch
                  CHANGING  mapped   TYPE tt_map_early
                            failed   TYPE tt_fail_early
                            reported TYPE tt_rept_early,

      crtprdordconf   IMPORTING keys       TYPE tt_cret_keys
                      EXPORTING ep_head    TYPE tt_head
                                ep_err_tab TYPE tt_message
                                ep_error   TYPE string_table
                      CHANGING  result     TYPE tt_cret_rslt
                                mapped     TYPE tt_map_early
                                failed     TYPE tt_fail_early
                                reported   TYPE tt_rept_early.

    CLASS-METHODS : time_out IMPORTING ip_gdate       TYPE d
                                       ip_gtime       TYPE t
                             RETURNING VALUE(rt_flag) TYPE string,
      updt_prop IMPORTING ip_head TYPE zdt_pord_cf_head
                EXPORTING ep_item TYPE tt_item
                          ep_btch TYPE tt_item_btch,
      updt_quan IMPORTING ip_item        TYPE tt_item
                RETURNING VALUE(rt_item) TYPE tt_item,
      chck_comp IMPORTING ip_aufnr       TYPE aufnr
                RETURNING VALUE(rt_comp) TYPE tt_check_mat,
      get_batch IMPORTING ip_data         TYPE tt_mvt_result
                RETURNING VALUE(rt_batch) TYPE tt_mvt_result.
    INTERFACES : if_oo_adt_classrun,
      if_sadl_exit_calc_element_read.
  PROTECTED SECTION.
  PRIVATE SECTION.
    CLASS-METHODS : get_date_time IMPORTING ip_date  TYPE d OPTIONAL
                                            ip_time  TYPE t OPTIONAL
                                  EXPORTING ep_pdate TYPE string
                                            ep_edate TYPE string
                                            ep_time  TYPE string
                                            ep_user  TYPE string,
      conv_date IMPORTING ip_date  TYPE d
                EXPORTING ep_pdate TYPE string
                          ep_ptime TYPE string,
      conv_time IMPORTING ip_time        TYPE t
                RETURNING VALUE(rt_time) TYPE string,
      data_json IMPORTING ip_data        TYPE ty_deep_conf_api
                RETURNING VALUE(rt_json) TYPE string,
      json_data IMPORTING ip_json TYPE string
                CHANGING  ep_data TYPE ty_conf_resp.
ENDCLASS.



CLASS zcl_pord_conf IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  ENDMETHOD.


  METHOD getprddata.
    TYPES : tt_mvt_result TYPE STANDARD TABLE OF d_prodnordconfgetgdsmvtprpslr WITH DEFAULT KEY,
            ty_mvt_result TYPE d_prodnordconfgetgdsmvtprpslr.

    TYPES : ty_mblb TYPE i_stockquantitycurrentvalue_2,
            tt_mblb TYPE STANDARD TABLE OF i_stockquantitycurrentvalue_2 WITH EMPTY KEY.

    DATA : lv_aufnr          TYPE aufnr,
           lv_count          TYPE i,
           lv_batch          TYPE charg_d,
           lv_matnr          TYPE matnr,
           lv_stock          TYPE p LENGTH 13 DECIMALS 3,
           lt_mvt_result     TYPE tt_mvt_result,
           ls_mvt_result     TYPE ty_mvt_result,
           ls_mvt_tmp_result TYPE ty_mvt_result,
           lt_mvt_tmp_result TYPE tt_mvt_result,
           ls_mblb_item      TYPE ty_mblb,
           lt_mblb_item      TYPE tt_mblb,
           ls_mblb           TYPE ty_mblb,
           lt_mblb           TYPE tt_mblb,
           lv_confgrp        TYPE n LENGTH 10.

    DATA(getprd_uuid) = cl_uuid_factory=>create_system_uuid( ).

    TRY.
        DATA(lv_sylang) = cl_abap_context_info=>get_user_language_abap_format( ).
        DATA(lv_user) = cl_abap_context_info=>get_user_technical_name( ).
      CATCH cx_abap_context_info_error INTO DATA(lx_lang).
        DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( lx_lang )->if_message~get_longtext( ).
    ENDTRY.

    IF keys IS NOT INITIAL.
      lv_aufnr = keys[ 1 ]-%param-prodorder.

      MODIFY ENTITIES OF zi_pord_conf ##EML_FAILED_MISSING_OK
      ENTITY zi_pord_conf
      EXECUTE getf4data
      FROM VALUE #( ( orderid = lv_aufnr ) ).

      IF lv_aufnr IS NOT INITIAL.
        SELECT *
          FROM i_productionorderitem AS a
         INNER JOIN i_productionorder AS b
            ON b~productionorder EQ a~productionorder
         WHERE b~productionorder EQ @lv_aufnr
          INTO TABLE @DATA(lt_pord_dat).

        IF lt_pord_dat IS NOT INITIAL.
          SELECT *
            FROM i_product AS a
           INNER JOIN i_productdescription AS b
              ON b~product EQ a~product
             AND b~language EQ @lv_sylang
             FOR ALL ENTRIES IN @lt_pord_dat
           WHERE a~product EQ @lt_pord_dat-a-product
            INTO TABLE @DATA(lt_mat).
        ENDIF.

        READ ENTITIES OF i_productionordertp
        ENTITY productionorder
        BY \_component
        ALL FIELDS WITH VALUE #( ( %key-productionorder = lv_aufnr ) )
        RESULT DATA(lt_comp_result)
        FAILED DATA(lt_comp_failed)
        REPORTED DATA(lt_comp_reported).

        READ ENTITIES OF i_productionordertp
        ENTITY productionorder
        BY \_operation
        ALL FIELDS WITH VALUE #( ( productionorder = lv_aufnr ) )
        RESULT   DATA(lt_opr_result)
        FAILED   DATA(lt_opr_failed)
        REPORTED DATA(lt_opr_reported).

        SORT lt_opr_result DESCENDING BY productionorderoperation.
        READ TABLE lt_opr_result INTO DATA(ls_opr_result) INDEX 1.
        DELETE lt_opr_result WHERE productionorderoperation NE ls_opr_result-productionorderoperation.

        READ ENTITIES OF i_productionordconfirmationtp
        ENTITY productionorderconfirmation
        EXECUTE getconfproposal
        FROM VALUE #( ( %param-orderid = lt_opr_result[ 1 ]-productionorder %param-orderoperation = lt_opr_result[ 1 ]-productionorderoperation %param-sequence = lt_opr_result[ 1 ]-productionordersequence ) )
        RESULT DATA(res_confprop)
        FAILED DATA(fail_confprop)
        REPORTED DATA(rpt_confprop).

        IF res_confprop IS NOT INITIAL.
          LOOP AT res_confprop INTO DATA(ls_confprop).
            READ TABLE lt_pord_dat INTO DATA(ls_pord_dat) WITH KEY b-productionorder = ls_confprop-%param-orderid.
            READ TABLE lt_mat INTO DATA(ls_mat) WITH KEY a-product = ls_pord_dat-a-product.
            READ TABLE lt_opr_result INTO ls_opr_result WITH KEY productionorder = ls_confprop-%param-orderid.

            ls_head = CORRESPONDING #( ls_confprop-%param ).
            ls_head-material = ls_mat-a-product.
            ls_head-description = ls_mat-b-productdescription.
            ls_head-ordertype = ls_confprop-%param-ordertype.
            ls_head-ernam = cl_abap_context_info=>get_user_technical_name( ).
            ls_head-ezeit = cl_abap_context_info=>get_system_time( ).
            ls_head-postingdate = cl_abap_context_info=>get_system_date( ).

            TRY.
                ls_head-sap_uuid    = getprd_uuid->create_uuid_x16( ).
              CATCH cx_uuid_error INTO DATA(lx_uuid) .
                exception_message = cl_message_helper=>get_latest_t100_exception( lx_uuid )->if_message~get_longtext( ).
                ##NO_HANDLER
            ENDTRY.

            ls_head-apiconfhasnogoodsmovements = abap_false.
            ls_head-confirmationquantity = ls_confprop-%param-confirmationyieldquantity.
            IF ls_head-orderplannedtotalqty EQ 0.
              ls_head-orderplannedtotalqty = ls_confprop-%param-confirmationyieldquantity.
            ENDIF.
            ls_head-ordertype = ls_pord_dat-a-productionordertype.
            IF ls_head-sequence IS INITIAL.
              ls_head-sequence = '000000'.
            ENDIF.

            IF ls_head-productionunit IS INITIAL.
              ls_head-productionunit = ls_head-confirmationunit.
            ENDIF.

            IF ls_head-confirmationgroup IS NOT INITIAL.
              lv_confgrp = ls_head-confirmationgroup.
              ls_head-confirmationgroup = space.
            ENDIF.

            CASE ls_head-ordertype.
              WHEN 'DISM'.
                READ ENTITIES OF i_productionordconfirmationtp  ##EML_IN_LOOP_OK
                ENTITY productionorderconfirmation
                EXECUTE getgdsmvtproposal
                FROM VALUE #( ( confirmationgroup = ls_confprop-confirmationgroup
                                %param-confirmationreworkquantity = ls_confprop-%param-confirmationyieldquantity    ) )
                RESULT DATA(lt_movement_result)
                FAILED DATA(lt_movement_failed)
                REPORTED DATA(lt_movement_reported).

                IF lt_movement_result IS NOT INITIAL.
                  DELETE lt_movement_result WHERE %param-goodsmovementtype EQ '101'.
                ENDIF.
              WHEN 'REWK'.
                READ ENTITIES OF i_productionordconfirmationtp  ##EML_IN_LOOP_OK
                ENTITY productionorderconfirmation
                EXECUTE getgdsmvtproposal
                FROM VALUE #( ( confirmationgroup = ls_confprop-confirmationgroup
                                %param-confirmationyieldquantity = ls_confprop-%param-confirmationyieldquantity  ) )
                RESULT lt_movement_result
                FAILED lt_movement_failed
                REPORTED lt_movement_reported.
              WHEN OTHERS.
                IF ls_confprop-%param-confirmationreworkquantity GT 0.
                  READ ENTITIES OF i_productionordconfirmationtp  ##EML_IN_LOOP_OK
                  ENTITY productionorderconfirmation
                  EXECUTE getgdsmvtproposal
                  FROM VALUE #( ( confirmationgroup = ls_confprop-confirmationgroup
                                  %param-confirmationyieldquantity = ls_confprop-%param-confirmationyieldquantity
                                  %param-confirmationreworkquantity = ls_confprop-%param-confirmationreworkquantity    ) )
                  RESULT lt_movement_result
                  FAILED lt_movement_failed
                  REPORTED lt_movement_reported.
                ELSEIF ls_confprop-%param-confirmationreworkquantity EQ 0.
                  READ ENTITIES OF i_productionordconfirmationtp  ##EML_IN_LOOP_OK
                  ENTITY productionorderconfirmation
                  EXECUTE getgdsmvtproposal
                  FROM VALUE #( ( confirmationgroup = ls_confprop-confirmationgroup
                                  %param-confirmationyieldquantity = ls_confprop-%param-confirmationyieldquantity    ) )
                  RESULT lt_movement_result
                  FAILED lt_movement_failed
                  REPORTED lt_movement_reported.
                ENDIF.
            ENDCASE.

            IF lt_movement_result IS NOT INITIAL.
              LOOP AT lt_movement_result INTO DATA(ls_movement_result).
                IF ls_movement_result-%param-goodsmovementtype EQ '101'.
                  ls_mvt_result = CORRESPONDING #( ls_movement_result-%param ).
                  APPEND : ls_mvt_result TO lt_mvt_result.
                ELSEIF ls_movement_result-%param-goodsmovementtype EQ '261' OR ls_movement_result-%param-goodsmovementtype EQ '531'.
                  ls_mvt_tmp_result = CORRESPONDING #( ls_movement_result-%param ).
                  APPEND : ls_mvt_tmp_result TO lt_mvt_tmp_result.
                ENDIF.

                CLEAR : ls_mvt_result, ls_movement_result,ls_mvt_tmp_result.
              ENDLOOP.

              IF lt_mvt_tmp_result IS NOT INITIAL.
                DATA(lt_btch) = zcl_pord_conf=>get_batch( ip_data = lt_mvt_tmp_result ).
                APPEND LINES OF lt_mvt_tmp_result TO lt_mvt_result.
              ENDIF.

              IF lt_btch IS NOT INITIAL.
*                           append lines of lt_btch to lt_mvt_result.
                SELECT *
                  FROM i_product AS a
                 INNER JOIN i_productdescription AS b
                    ON b~product EQ a~product
                   AND b~language EQ @lv_sylang
                   FOR ALL ENTRIES IN @lt_btch "@lt_movement_result
                 WHERE a~product EQ @lt_btch-material "@lt_movement_result-%param-Material
                  INTO TABLE @DATA(lt_mat_item_btch).

                SELECT *
                  FROM i_stockquantitycurrentvalue_2( p_displaycurrency = 'INR' ) "#EC CI_ALL_FIELDS_NEEDED
                   FOR ALL ENTRIES IN @lt_btch
                 WHERE product EQ @lt_btch-material
                   AND plant EQ @lt_btch-plant
                   AND storagelocation EQ @lt_btch-storagelocation
                   AND batch EQ @lt_btch-batch
                   AND supplier EQ ''
                   AND inventorystocktype EQ '01'
                   AND valuationareatype EQ '1'
                  INTO TABLE @lt_mblb_item.

*                             select *
*                               from zi_pord_mat_stock
*                                for all entries in @lt_btch
*                              where Product eq @lt_btch-Material
*                                and Plant eq @lt_btch-Plant
*                                and StorageLocation eq @lt_btch-StorageLocation
*                                and Batch eq @lt_btch-Batch
*                               into table @data(lt_mblb_total).

                IF lt_mblb_item IS NOT INITIAL.
                  lt_mblb = CORRESPONDING #( lt_mblb_item ).
                ENDIF.
*                            free : lt_mvt_tmp_result,lt_btch.
              ENDIF.

              IF lt_mvt_result IS NOT INITIAL.

                SELECT *
                  FROM zi_pord_mat_stock
                   FOR ALL ENTRIES IN @lt_mvt_result
                 WHERE material EQ @lt_mvt_result-material
                   AND plant EQ @lt_mvt_result-plant
                   AND storagelocation EQ @lt_mvt_result-storagelocation
                  INTO TABLE @DATA(lt_mblb_total).

                SELECT *
                  FROM i_product AS a         "#EC CI_FAE_LINES_ENSURED
                 INNER JOIN i_productdescription AS b
                    ON b~product EQ a~product
                   AND b~language EQ @lv_sylang
                   FOR ALL ENTRIES IN @lt_mvt_result "@lt_movement_result
                 WHERE a~product EQ @lt_mvt_result-material "@lt_movement_result-%param-Material
                  INTO TABLE @DATA(lt_mat_item).

                SELECT product,
                       plant,
                       isbatchmanagementrequired
                  FROM i_productplantbasic
                   FOR ALL ENTRIES IN @lt_mvt_result
                 WHERE product EQ @lt_mvt_result-material
                   AND plant   EQ @lt_mvt_result-plant
                   AND ismarkedfordeletion EQ ''
                  INTO TABLE @DATA(lt_marc).

              ENDIF.

              lv_count = 0.

              LOOP AT lt_mvt_result INTO ls_mvt_result.
                READ TABLE lt_comp_result INTO DATA(ls_comp_result) WITH KEY material = ls_mvt_result-material.
                READ TABLE lt_mat_item INTO DATA(ls_mat_item) WITH KEY a-product = ls_mvt_result-material. "ls_mvt_result-%param-Material.
                READ TABLE lt_marc INTO DATA(ls_marc) WITH KEY product = ls_mvt_result-material
                                                               plant = ls_mvt_result-plant.


                LOOP AT lt_mblb_total INTO DATA(ls_mblb_total) WHERE material        EQ ls_mvt_result-material
                                                                 AND plant           EQ ls_mvt_result-plant
                                                                 AND storagelocation EQ ls_mvt_result-storagelocation.

                  IF ls_mblb_total-totalstock GT 0.
                    LOOP AT lt_btch INTO DATA(ls_btch) WHERE material EQ ls_mvt_result-material
                                                         AND plant    EQ ls_mvt_result-plant
                                                         AND storagelocation EQ ls_mvt_result-storagelocation
                                                         AND reservation EQ ls_mvt_result-reservation
                                                         AND reservationitem EQ ls_mvt_result-reservationitem.

                      lv_stock = lv_stock + ls_btch-quantityinentryunit.

*                                            loop at lt_mblb_item into ls_mblb_item where Product eq ls_btch-Material
*                                                                                     and Plant    eq ls_btch-Plant
*                                                                                     and StorageLocation eq ls_btch-StorageLocation
*                                                                                     and Batch eq ls_btch-Batch.
*
*                                                ls_item-availableqty = ls_item-availableqty + COND #( WHEN lv_stock lt ls_mblb_item-MatlWrhsStkQtyInMatlBaseUnit THEN lv_stock
*                                                                                                      ELSE ls_mblb_item-MatlWrhsStkQtyInMatlBaseUnit ).
*
*        *                                        ls_item-availableqty = ls_item-availableqty + ls_mblb_item-MatlWrhsStkQtyInMatlBaseUnit.
*                                                ls_item-qtyunit = ls_mblb_item-MaterialBaseUnit.
*
*                                                ls_mblb_item-MatlWrhsStkQtyInMatlBaseUnit = ls_mblb_item-MatlWrhsStkQtyInMatlBaseUnit - lv_stock.
*
*                                                modify : lt_mblb_item from ls_mblb_item.
*
*                                                if lv_stock lt ls_mblb_item-MatlWrhsStkQtyInMatlBaseUnit.
*                                                    clear : ls_mblb_item.
*                                                    exit.
*                                                else.
*                                                    clear : ls_mblb_item.
*                                                endif.
*                                            endloop.
                      CLEAR : ls_btch.
                    ENDLOOP.
                  ENDIF.

                  ls_item-availableqty = ls_mblb_total-totalstock.
                  ls_item-qtyunit = ls_mblb_total-materialbaseunit.

                  IF lv_stock LT 0.
                    lv_stock = lv_stock * -1.
                  ENDIF.

                  ls_mblb_total-totalstock = ls_mblb_total-totalstock - lv_stock.

                  MODIFY : lt_mblb_total FROM ls_mblb_total.
                  CLEAR : ls_mblb_total, lv_stock.
                ENDLOOP.

                lv_count = lv_count + 1.
                ls_item-sr_no = lv_count.
                ls_item-userid = ls_head-ernam.
                ls_item-batch  = COND #( WHEN ls_mvt_result-goodsmovementtype EQ '261' AND ls_marc-isbatchmanagementrequired EQ 'X' THEN 'X'
                                         ELSE '' ).
                ls_item-confirmationgroup = ls_mvt_result-confirmationgroup.
                ls_item-customer = ls_mvt_result-customer.
                ls_item-description = ls_mat_item-b-productdescription.
                ls_item-entryunit = ls_mvt_result-entryunit.
                ls_item-entryunitisocode = ls_mvt_result-entryunitisocode.
                ls_item-entryunitsapcode = ls_mvt_result-entryunitsapcode.
                ls_item-ewmstoragebin = ls_mvt_result-ewmstoragebin.
                ls_item-ewmwarehouse = ls_mvt_result-ewmwarehouse.
                ls_item-fgmaterial = ls_head-material.
                ls_item-fg_uuid = ls_head-sap_uuid.
                ls_item-goodsmovementreasoncode = ls_mvt_result-goodsmovementreasoncode.
                ls_item-goodsmovementrefdoctype = ls_mvt_result-goodsmovementrefdoctype.
                ls_item-goodsmovementtype = ls_mvt_result-goodsmovementtype.
                ls_item-inventoryspecialstocktype = ls_mvt_result-inventoryspecialstocktype.
                ls_item-inventoryusabilitycode = ls_mvt_result-inventoryusabilitycode.
                ls_item-inventoryvaluationtype = ls_mvt_result-inventoryvaluationtype.
                ls_item-iscompletelydelivered = ls_mvt_result-iscompletelydelivered.
                ls_item-manufacturedate = ls_mvt_result-manufacturedate.
                ls_item-manufacturingordercategory = ls_mvt_result-manufacturingordercategory.
                ls_item-material = ls_mvt_result-material.
                ls_item-orderid = ls_mvt_result-orderid.
                ls_item-orderitem = ls_mvt_result-orderitem.
                ls_item-ordertype = ls_head-ordertype.
                ls_item-plant = ls_mvt_result-plant.
                ls_item-quantityinentryunit = COND #( WHEN  ls_head-ordertype EQ 'DISM' AND
                                                            ls_item-material NE ls_head-material
                                                      THEN ( ls_mvt_result-quantityinentryunit * -1 )
                                                      ELSE ls_mvt_result-quantityinentryunit ).
                ls_item-reservation = ls_mvt_result-reservation.
                ls_item-reservationisfinallyissued = ls_mvt_result-reservationisfinallyissued.
                ls_item-reservationitem = ls_mvt_result-reservationitem.
                ls_item-salesorder = ls_mvt_result-salesorder.
                ls_item-salesorderitem = ls_mvt_result-salesorderitem.
                TRY.
                    ls_item-sap_uuid    = getprd_uuid->create_uuid_x16( ).
                  CATCH cx_uuid_error INTO lx_uuid .
                    exception_message = cl_message_helper=>get_latest_t100_exception( lx_uuid )->if_message~get_longtext( ).
                    ##NO_HANDLER
                ENDTRY.
                ls_item-shelflifeexpirationdate = ls_mvt_result-shelflifeexpirationdate.
                ls_item-storagebin = ls_mvt_result-storagebin.
                ls_item-storagelocation = ls_mvt_result-storagelocation.
                ls_item-storagetype = ls_mvt_result-storagetype.
                ls_item-supplier = ls_mvt_result-supplier.
                ls_item-wbselementexternalid = ls_mvt_result-wbselementexternalid.

                APPEND : ls_item TO lt_item.
                CLEAR : ls_item, ls_mvt_result, ls_comp_result, ls_mblb_item.
              ENDLOOP.

              LOOP AT lt_btch INTO ls_btch.
                LOOP AT lt_mblb INTO ls_mblb WHERE product EQ ls_btch-material
                                               AND plant    EQ ls_btch-plant
                                               AND storagelocation EQ ls_btch-storagelocation
                                               AND batch EQ ls_btch-batch.
                  READ TABLE lt_comp_result INTO ls_comp_result WITH KEY material = ls_btch-material.
                  READ TABLE lt_mat_item_btch INTO DATA(ls_mat_item_btch) WITH KEY a-product = ls_btch-material. "ls_btch-%param-Material.



                  lv_count = lv_count + 1.
                  ls_item_btch-sr_no = lv_count.
                  ls_item_btch-userid = ls_head-ernam.
                  ls_item_btch-batch  = ls_btch-batch.

                  ls_item_btch-availableqty = ls_mblb-matlwrhsstkqtyinmatlbaseunit.
                  ls_mblb-matlwrhsstkqtyinmatlbaseunit = ls_mblb-matlwrhsstkqtyinmatlbaseunit - ls_btch-quantityinentryunit.

                  ls_item_btch-qtyunit = ls_mblb-materialbaseunit.
                  ls_item_btch-confirmationgroup = ls_btch-confirmationgroup.
                  ls_item_btch-customer = ls_btch-customer.
                  ls_item_btch-description = ls_mat_item_btch-b-productdescription.
                  ls_item_btch-entryunit = ls_btch-entryunit.
                  ls_item_btch-entryunitisocode = ls_btch-entryunitisocode.
                  ls_item_btch-entryunitsapcode = ls_btch-entryunitsapcode.
                  ls_item_btch-ewmstoragebin = ls_btch-ewmstoragebin.
                  ls_item_btch-ewmwarehouse = ls_btch-ewmwarehouse.
                  ls_item_btch-fgmaterial = ls_head-material.
                  ls_item_btch-fg_uuid = ls_head-sap_uuid.
                  ls_item_btch-goodsmovementreasoncode = ls_btch-goodsmovementreasoncode.
                  ls_item_btch-goodsmovementrefdoctype = ls_btch-goodsmovementrefdoctype.
                  ls_item_btch-goodsmovementtype = ls_btch-goodsmovementtype.
                  ls_item_btch-inventoryspecialstocktype = ls_btch-inventoryspecialstocktype.
                  ls_item_btch-inventoryusabilitycode = ls_btch-inventoryusabilitycode.
                  ls_item_btch-inventoryvaluationtype = ls_btch-inventoryvaluationtype.
                  ls_item_btch-iscompletelydelivered = ls_btch-iscompletelydelivered.
                  ls_item_btch-manufacturedate = ls_btch-manufacturedate.
                  ls_item_btch-manufacturingordercategory = ls_btch-manufacturingordercategory.
                  ls_item_btch-material = ls_btch-material.
                  ls_item_btch-orderid = ls_btch-orderid.
                  ls_item_btch-orderitem = ls_btch-orderitem.
                  ls_item_btch-ordertype = ls_head-ordertype.
                  ls_item_btch-plant = ls_btch-plant.
                  ls_item_btch-quantityinentryunit = COND #( WHEN  ls_head-ordertype EQ 'DISM' AND
                                                              ls_item_btch-material NE ls_head-material
                                                        THEN ( ls_btch-quantityinentryunit * -1 )
                                                        ELSE ls_btch-quantityinentryunit ).
                  ls_item_btch-reservation = ls_btch-reservation.
                  ls_item_btch-reservationisfinallyissued = ls_btch-reservationisfinallyissued.
                  ls_item_btch-reservationitem = ls_btch-reservationitem.
                  ls_item_btch-salesorder = ls_btch-salesorder.
                  ls_item_btch-salesorderitem = ls_btch-salesorderitem.
                  TRY.
                      ls_item_btch-sap_uuid    = getprd_uuid->create_uuid_x16( ).
                    CATCH cx_uuid_error INTO lx_uuid .
                      exception_message = cl_message_helper=>get_latest_t100_exception( lx_uuid )->if_message~get_longtext( ).
                      ##NO_HANDLER
                  ENDTRY.
                  ls_item_btch-shelflifeexpirationdate = ls_btch-shelflifeexpirationdate.
                  ls_item_btch-storagebin = ls_btch-storagebin.
                  ls_item_btch-storagelocation = ls_btch-storagelocation.
                  ls_item_btch-storagetype = ls_btch-storagetype.
                  ls_item_btch-supplier = ls_btch-supplier.
                  ls_item_btch-wbselementexternalid = ls_btch-wbselementexternalid.

                  APPEND : ls_item_btch TO lt_item_btch.
                  MODIFY : lt_mblb FROM ls_mblb.
                  CLEAR : ls_item_btch, ls_btch, ls_comp_result, ls_mblb, ls_mat_item_btch,ls_mblb.
                ENDLOOP.
              ENDLOOP.
              FREE : lt_mat_item, lt_mat_item_btch, lt_mvt_result, lt_mvt_tmp_result, lt_btch, lt_movement_result.
            ENDIF.

            APPEND : ls_head TO lt_head.
            CLEAR : ls_head, ls_confprop, ls_pord_dat, ls_mat.
          ENDLOOP.

          IF lt_head IS NOT INITIAL.
            ep_head = CORRESPONDING #( lt_head ).
          ENDIF.

          IF lt_item IS NOT INITIAL.
            ep_item = CORRESPONDING #( lt_item ).
          ENDIF.

          IF lt_item_btch IS NOT INITIAL.
            ep_btch = CORRESPONDING #( lt_item_btch ).
          ENDIF.
        ENDIF.
      ENDIF.
    ENDIF.

    FREE : lt_head, lt_item, lt_pord_dat, lt_mat, ls_mblb, lv_confgrp, lt_mblb_item, lt_mblb, lt_mblb_total.
  ENDMETHOD.


  METHOD crtprdordconf.
    DATA : ls_head_data TYPE zdt_pord_cf_head,
           lt_head_data TYPE STANDARD TABLE OF zdt_pord_cf_head,
           ls_item_data TYPE zdt_pord_cf_item,
           lt_item_data TYPE STANDARD TABLE OF zdt_pord_cf_item,
           ls_btch_data TYPE zdt_pord_cf_btch,
           lt_btch_data TYPE STANDARD TABLE OF zdt_pord_cf_btch,
           ls_item_api  TYPE ty_item,
           lt_item      TYPE tt_results,
           ls_item      TYPE ty_results.

    IF keys IS NOT INITIAL.
      DATA(lv_data_user) = cl_abap_context_info=>get_user_technical_name( ).

      SELECT *
        FROM zdt_pord_cf_head
         FOR ALL ENTRIES IN @keys
       WHERE sap_uuid EQ @keys-sapuuid
         AND orderid EQ @keys-orderid
         AND ernam EQ @lv_data_user
        INTO TABLE @lt_head_data.

      IF lt_head_data IS NOT INITIAL.
        SELECT *
          FROM zdt_pord_cf_item                    "#EC CI_NO_TRANSFORM
           FOR ALL ENTRIES IN @lt_head_data
         WHERE fg_uuid EQ @lt_head_data-sap_uuid
           AND orderid EQ @lt_head_data-orderid
           AND fgmaterial EQ @lt_head_data-material
           AND userid EQ @lv_data_user
          INTO TABLE @lt_item_data.

        IF lt_item_data IS NOT INITIAL.
          SELECT *
            FROM zdt_pord_cf_btch                  "#EC CI_NO_TRANSFORM
             FOR ALL ENTRIES IN @lt_item_data
           WHERE material EQ @lt_item_data-material
             AND plant EQ @lt_item_data-plant
             AND storagelocation EQ @lt_item_data-storagelocation
             AND orderid EQ @lt_item_data-orderid
             AND orderitem EQ @lt_item_data-orderitem
             AND userid EQ @lv_data_user
            INTO TABLE @lt_btch_data.

          SORT lt_item_data ASCENDING BY reservation reservationitem.
          SORT lt_btch_data ASCENDING BY reservation reservationitem.

          CALL METHOD zcl_pord_conf=>get_date_time
            IMPORTING
              ep_pdate = DATA(lv_date)
              ep_edate = DATA(lv_date_e)
              ep_time  = DATA(lv_time)
              ep_user  = DATA(lv_user).

          LOOP AT lt_head_data INTO ls_head_data.
            SELECT
            SINGLE COUNT(*)
              FROM i_productionorderconfirmation
             WHERE productionorder EQ @ls_head_data-orderid
              INTO @DATA(ls_conf_cnt).

            LOOP AT lt_item_data INTO ls_item_data WHERE fg_uuid = ls_head_data-sap_uuid
                                                     AND fgmaterial = ls_head_data-material
                                                     AND orderid = ls_head_data-orderid
                                                     AND batch = ''.
              IF ls_item_data-batch IS INITIAL.
                ls_item-ordertype = ls_head_data-ordertype.
                ls_item-orderid = ls_item_data-orderid.
                ls_item-orderitem = COND #( WHEN ls_item_data-orderitem GT 0 THEN CONV i( ls_item_data-orderitem )
                                            ELSE '' ).
                ls_item-material = ls_item_data-material.
                ls_item-plant = ls_item_data-plant.
                ls_item-reservation = COND #( WHEN ls_item_data-reservation GT 0  THEN ls_item_data-reservation
                                              ELSE '' ) .
                ls_item-reservationitem = COND #( WHEN ls_item_data-reservationitem GT 0 THEN ls_item_data-reservationitem
                                                  ELSE '' ).
                ls_item-storagelocation = ls_item_data-storagelocation.
                ls_item-goodsmovementtype = ls_item_data-goodsmovementtype.
*                          ls_item-goodsmovementreasoncode = ls_item_data-goodsmovementreasoncode.
                ls_item-goodsmovementrefdoctype = COND #( WHEN ls_item_data-goodsmovementrefdoctype IS NOT INITIAL THEN ls_item_data-goodsmovementrefdoctype
                                                          ELSE '' ).
                ls_item-reservationisfinallyissued = ls_item_data-reservationisfinallyissued.
                ls_item-iscompletelydelivered = ls_item_data-iscompletelydelivered.
*                          ls_item-materialdocumentitemtext = |{ ls_item-orderid } - { ls_item-orderitem }|.
                ls_item-entryunit = ls_item_data-entryunit.
                ls_item-quantityinentryunit = COND #( WHEN ls_item_data-quantityinentryunit LT 0
                                                      THEN ( ls_item_data-quantityinentryunit * -1 )
                                                      ELSE ls_item_data-quantityinentryunit ).
                ls_item-materialdocumentitemtext = |{ ls_item_data-confirmationgroup }-{ ls_conf_cnt + 1 }|.
                APPEND : ls_item TO lt_item.
                CLEAR : ls_item, ls_item_data.
              ENDIF.
            ENDLOOP.

            LOOP AT lt_item_data INTO ls_item_data WHERE fg_uuid = ls_head_data-sap_uuid
                                                     AND fgmaterial = ls_head_data-material
                                                     AND orderid = ls_head_data-orderid
                                                     AND batch = 'X'.

              LOOP AT lt_btch_data INTO ls_btch_data WHERE material = ls_item_data-material
                                                       AND plant = ls_item_data-plant
                                                       AND storagelocation = ls_item_data-storagelocation
                                                       AND reservation = ls_item_data-reservation
                                                       AND reservationitem = ls_item_data-reservationitem.

                ls_item-ordertype = ls_head_data-ordertype.
                ls_item-orderid = ls_btch_data-orderid.
                ls_item-orderitem = COND #( WHEN ls_btch_data-orderitem GT 0 THEN CONV i( ls_btch_data-orderitem )
                                            ELSE '' ).
                ls_item-material = ls_btch_data-material.
                ls_item-plant = ls_btch_data-plant.
                IF ls_item-goodsmovementtype NE '101'.
                  ls_item-batch = ls_btch_data-batch.
                ENDIF.
                ls_item-reservation = COND #( WHEN ls_btch_data-reservation GT 0  THEN ls_btch_data-reservation
                                              ELSE '' ) .
                ls_item-reservationitem = COND #( WHEN ls_btch_data-reservationitem GT 0 THEN ls_btch_data-reservationitem
                                                  ELSE '' ).
                ls_item-storagelocation = ls_btch_data-storagelocation.
                ls_item-goodsmovementtype = ls_btch_data-goodsmovementtype.
*                          ls_item-goodsmovementreasoncode = ls_item_data-goodsmovementreasoncode.
                ls_item-goodsmovementrefdoctype = COND #( WHEN ls_btch_data-goodsmovementrefdoctype IS NOT INITIAL THEN ls_btch_data-goodsmovementrefdoctype
                                                          ELSE '' ).
                ls_item-reservationisfinallyissued = ls_btch_data-reservationisfinallyissued.
                ls_item-iscompletelydelivered = ls_btch_data-iscompletelydelivered.
*                          ls_item-materialdocumentitemtext = |{ ls_item-orderid } - { ls_item-orderitem }|.
                ls_item-entryunit = ls_btch_data-entryunit.
                ls_item-quantityinentryunit = COND #( WHEN ls_btch_data-quantityinentryunit LT 0
                                                      THEN ( ls_btch_data-quantityinentryunit * -1 )
                                                      ELSE ls_btch_data-quantityinentryunit ).
                ls_item-materialdocumentitemtext = |{ ls_btch_data-confirmationgroup }-{ ls_conf_cnt + 1 }|.
                APPEND : ls_item TO lt_item.
                CLEAR : ls_item, ls_btch_data.
              ENDLOOP.
            ENDLOOP.

            IF lt_item IS NOT INITIAL.
              ls_item_api-results = CORRESPONDING #( lt_item ).
            ENDIF.

            ls_deep_conf_api-orderid = ls_head_data-orderid.
            ls_deep_conf_api-sequence = ls_head_data-sequence.
            ls_deep_conf_api-orderoperation = ls_head_data-orderoperation.
            ls_deep_conf_api-ordertype = ls_head_data-ordertype.
*                    ls_deep_conf_api-confirmationtext = ls_head_data-confirmationtext.
            ls_deep_conf_api-material = ls_head_data-material.
*                    ls_deep_conf_api-orderplannedtotalqty = COND #( WHEN ls_head_data-orderplannedtotalqty gt 0 THEN ls_head_data-orderplannedtotalqty
*                                                                    ELSE |0| ).
            ls_deep_conf_api-productionunit = ls_head_data-productionunit.
            ls_deep_conf_api-finalconfirmationtype = COND #(    WHEN ls_head_data-orderplannedtotalqty EQ ls_head_data-confirmationquantity THEN 'X'
                                                                ELSE '' ).
            ls_deep_conf_api-isfinalconfirmation = COND #(  WHEN ls_head_data-orderplannedtotalqty EQ ls_head_data-confirmationquantity THEN abap_true
                                                            ELSE abap_false ).
            ls_deep_conf_api-apiconfhasnogoodsmovements = abap_false.
            ls_deep_conf_api-confirmationexternalentrydate = lv_date_e.
            ls_deep_conf_api-confirmationexternalentrytime = lv_time.
            ls_deep_conf_api-enteredbyexternaluser = lv_user.
            ls_deep_conf_api-plant = ls_head_data-plant.

            CALL METHOD zcl_pord_conf=>conv_date
              EXPORTING
                ip_date  = ls_head_data-postingdate
              IMPORTING
                ep_pdate = ls_deep_conf_api-postingdate.

            ls_deep_conf_api-confirmationunit = ls_head_data-confirmationunit.
            ls_deep_conf_api-confirmationyieldquantity   = COND #(  WHEN    ls_head_data-ordertype EQ 'SORD' OR
                                                                            ls_head_data-ordertype EQ 'ZJBW' OR
                                                                            ls_head_data-ordertype EQ 'REWK' AND
                                                                            ls_head_data-confirmationquantity GT 0 THEN ls_head_data-confirmationquantity
                                                                    ELSE |0| ).
            ls_deep_conf_api-confirmationreworkquantity   = COND #( WHEN ls_head_data-ordertype EQ 'DISM' AND
                                                                         ls_head_data-confirmationquantity GT 0 THEN ls_head_data-confirmationquantity
                                                                    WHEN ls_head_data-confirmationreworkquantity GT 0 THEN ls_head_data-confirmationreworkquantity
                                                                    ELSE |0| ).
            ls_deep_conf_api-confirmationscrapquantity    = 0.
            ls_deep_conf_api-yy1_attended_byatnby_cfm     = ls_head_data-yy1_attended_byatnby_cfm.
            ls_deep_conf_api-yy1_attended_byatnpr_cfm     = ls_head_data-yy1_attended_byatnpr_cfm.
            ls_deep_conf_api-yy1_shift_codeshfcd_cfm      = ls_head_data-yy1_shift_codeshfcd_cfm.
            ls_deep_conf_api-yy1_shift_codeshftm_cfm      = ls_head_data-yy1_shift_codeshftm_cfm.
            ls_deep_conf_api-yy1_shift_codestrtm_cfm      = zcl_pord_conf=>conv_time( ip_time = ls_head_data-yy1_shift_codestrtm_cfm ).
            ls_deep_conf_api-yy1_shift_codeendtm_cfm      = zcl_pord_conf=>conv_time( ip_time = ls_head_data-yy1_shift_codeendtm_cfm ).
            ls_deep_conf_api-yy1_downtime_codedncd1_cfm   = ls_head_data-yy1_downtime_codedncd1_cfm.
            ls_deep_conf_api-yy1_downtime_codewerks_cfm   = ls_head_data-yy1_downtime_codewerks_cfm.
            ls_deep_conf_api-yy1_downtime_cd2dncd2_cfm    = ls_head_data-yy1_downtime_cd2dncd2_cfm.
            ls_deep_conf_api-yy1_downtime_cd2plnt2_cfm    = ls_head_data-yy1_downtime_cd2plnt2_cfm.
            ls_deep_conf_api-yy1_downtime_cd3dncd3_cfm    = ls_head_data-yy1_downtime_cd3dncd3_cfm.
            ls_deep_conf_api-yy1_downtime_cd3plnt3_cfm    = ls_head_data-yy1_downtime_cd3plnt3_cfm.
            ls_deep_conf_api-yy1_downtime_cd4dncd4_cfm    = ls_head_data-yy1_downtime_cd4dncd4_cfm.
            ls_deep_conf_api-yy1_downtime_cd4plnt4_cfm    = ls_head_data-yy1_downtime_cd4plnt4_cfm.
            ls_deep_conf_api-yy1_downtime_cd5dncd5_cfm    = ls_head_data-yy1_downtime_cd5dncd5_cfm.
            ls_deep_conf_api-yy1_downtime_cd5plnt5_cfm    = ls_head_data-yy1_downtime_cd5plnt5_cfm.
            ls_deep_conf_api-yy1_downtime1_cfm            = COND #( WHEN ls_head_data-yy1_downtime1_cfm GT 0 THEN ls_head_data-yy1_downtime1_cfm
                                                                    ELSE '0' ).
            ls_deep_conf_api-yy1_downtime2_cfm            = COND #( WHEN ls_head_data-yy1_downtime2_cfm GT 0 THEN ls_head_data-yy1_downtime2_cfm
                                                                    ELSE '0' ).
            ls_deep_conf_api-yy1_downtime3_cfm            = COND #( WHEN ls_head_data-yy1_downtime3_cfm GT 0 THEN ls_head_data-yy1_downtime3_cfm
                                                                    ELSE '0' ).
            ls_deep_conf_api-yy1_downtime4_cfm            = COND #( WHEN ls_head_data-yy1_downtime4_cfm GT 0 THEN ls_head_data-yy1_downtime4_cfm
                                                                    ELSE '0' ).
            ls_deep_conf_api-yy1_downtime5_cfm            = COND #( WHEN ls_head_data-yy1_downtime5_cfm GT 0 THEN ls_head_data-yy1_downtime5_cfm
                                                                    ELSE '0' ).
            ls_deep_conf_api-yy1_reworkcode1reson_cfm     = ls_head_data-yy1_reworkcode1reson_cfm.
            ls_deep_conf_api-yy1_reworkcode1plant_cfm     = ls_head_data-yy1_reworkcode1plant_cfm.
            ls_deep_conf_api-yy1_reworkcode2reson_cfm     = ls_head_data-yy1_reworkcode2reson_cfm.
            ls_deep_conf_api-yy1_reworkcode2plant_cfm     = ls_head_data-yy1_reworkcode2plant_cfm.
            ls_deep_conf_api-yy1_reworkcode3reson_cfm     = ls_head_data-yy1_reworkcode3reson_cfm.
            ls_deep_conf_api-yy1_reworkcode3plant_cfm     = ls_head_data-yy1_reworkcode3plant_cfm.
            ls_deep_conf_api-yy1_reworkcode4reson_cfm     = ls_head_data-yy1_reworkcode4reson_cfm.
            ls_deep_conf_api-yy1_reworkcode4plant_cfm     = ls_head_data-yy1_reworkcode4plant_cfm.
            ls_deep_conf_api-yy1_reworkcode5reson_cfm     = ls_head_data-yy1_reworkcode5reson_cfm.
            ls_deep_conf_api-yy1_reworkcode5plant_cfm     = ls_head_data-yy1_reworkcode5plant_cfm.
            ls_deep_conf_api-yy1_reworkcode6reson_cfm     = ls_head_data-yy1_reworkcode6reson_cfm.
            ls_deep_conf_api-yy1_reworkcode6plant_cfm     = ls_head_data-yy1_reworkcode6plant_cfm.
            ls_deep_conf_api-yy1_reworkcode7reson_cfm     = ls_head_data-yy1_reworkcode7reson_cfm.
            ls_deep_conf_api-yy1_reworkcode7plant_cfm     = ls_head_data-yy1_reworkcode7plant_cfm.
            ls_deep_conf_api-yy1_rework_quanity1_cfm      = COND #( WHEN ls_head_data-yy1_rework_quanity1_cfm GT 0 THEN ls_head_data-yy1_rework_quanity1_cfm
                                                                    ELSE '0.00' ).
            ls_deep_conf_api-yy1_rework_quanity1_cfmu     = ls_head_data-yy1_rework_quanity1_cfmu.
            ls_deep_conf_api-yy1_rework_quantity2_cfm     = COND #( WHEN ls_head_data-yy1_rework_quantity2_cfm GT 0 THEN ls_head_data-yy1_rework_quantity2_cfm
                                                                    ELSE '0.00' ).
            ls_deep_conf_api-yy1_rework_quantity2_cfmu    = ls_head_data-yy1_rework_quantity2_cfmu.
            ls_deep_conf_api-yy1_rework_quantity3_cfm     = COND #( WHEN ls_head_data-yy1_rework_quantity3_cfm GT 0 THEN ls_head_data-yy1_rework_quantity3_cfm
                                                                    ELSE '0.00' ).
            ls_deep_conf_api-yy1_rework_quantity3_cfmu    = ls_head_data-yy1_rework_quantity3_cfmu.
            ls_deep_conf_api-yy1_rework_quantity4_cfm     = COND #( WHEN ls_head_data-yy1_rework_quantity4_cfm GT 0 THEN ls_head_data-yy1_rework_quantity4_cfm
                                                                    ELSE '0.00' ).
            ls_deep_conf_api-yy1_rework_quantity4_cfmu    = ls_head_data-yy1_rework_quantity4_cfmu.
            ls_deep_conf_api-yy1_rework_quantity5_cfm     = COND #( WHEN ls_head_data-yy1_rework_quantity5_cfm GT 0 THEN ls_head_data-yy1_rework_quantity5_cfm
                                                                    ELSE '0.00' ).
            ls_deep_conf_api-yy1_rework_quantity5_cfmu    = ls_head_data-yy1_rework_quantity5_cfmu.
            ls_deep_conf_api-yy1_rework_quantity6_cfm     = COND #( WHEN ls_head_data-yy1_rework_quantity6_cfm GT 0 THEN ls_head_data-yy1_rework_quantity6_cfm
                                                                    ELSE '0.00' ).
            ls_deep_conf_api-yy1_rework_quantity6_cfmu    = ls_head_data-yy1_rework_quantity6_cfmu.
            ls_deep_conf_api-yy1_rework_quantity7_cfm     = COND #( WHEN ls_head_data-yy1_rework_quantity7_cfm GT 0 THEN ls_head_data-yy1_rework_quantity7_cfm
                                                                    ELSE '0.00' ).
            ls_deep_conf_api-yy1_rework_quantity7_cfmu    = ls_head_data-yy1_rework_quantity7_cfmu.
            ls_deep_conf_api-yy1_scrapcode1scrap_cfm      = ls_head_data-yy1_scrapcode1scrap_cfm.
            ls_deep_conf_api-yy1_scrapcode1plant_cfm      = ls_head_data-yy1_scrapcode1plant_cfm.
            ls_deep_conf_api-yy1_scrapcode2scrap_cfm      = ls_head_data-yy1_scrapcode2scrap_cfm.
            ls_deep_conf_api-yy1_scrapcode2plant_cfm      = ls_head_data-yy1_scrapcode2plant_cfm.
            ls_deep_conf_api-yy1_scrapcode3scrap_cfm      = ls_head_data-yy1_scrapcode3scrap_cfm.
            ls_deep_conf_api-yy1_scrapcode3plant_cfm      = ls_head_data-yy1_scrapcode3plant_cfm.
            ls_deep_conf_api-yy1_scrapcode4scrap_cfm      = ls_head_data-yy1_scrapcode4scrap_cfm.
            ls_deep_conf_api-yy1_scrapcode4plant_cfm      = ls_head_data-yy1_scrapcode4plant_cfm.
            ls_deep_conf_api-yy1_scrapcode5scrap_cfm      = ls_head_data-yy1_scrapcode5scrap_cfm.
            ls_deep_conf_api-yy1_scrapcode5plant_cfm      = ls_head_data-yy1_scrapcode5plant_cfm.
            ls_deep_conf_api-yy1_scrapcode6scrap_cfm      = ls_head_data-yy1_scrapcode6scrap_cfm.
            ls_deep_conf_api-yy1_scrapcode6plant_cfm      = ls_head_data-yy1_scrapcode6plant_cfm.
            ls_deep_conf_api-yy1_scrapcode7scrap_cfm      = ls_head_data-yy1_scrapcode7scrap_cfm.
            ls_deep_conf_api-yy1_scrapcode7plant_cfm      = ls_head_data-yy1_scrapcode7plant_cfm.
            ls_deep_conf_api-yy1_scrap_qty1_cfm           = COND #( WHEN ls_head_data-yy1_scrap_qty1_cfm GT 0 THEN ls_head_data-yy1_scrap_qty1_cfm
                                                                    ELSE '0.00' ).
            ls_deep_conf_api-yy1_scrap_qty1_cfmu          = ls_head_data-yy1_scrap_qty1_cfmu.
            ls_deep_conf_api-yy1_scrap_qty2_cfm           = COND #( WHEN ls_head_data-yy1_scrap_qty2_cfm GT 0 THEN ls_head_data-yy1_scrap_qty2_cfm
                                                                    ELSE '0.00' ).
            ls_deep_conf_api-yy1_scrap_qty2_cfmu          = ls_head_data-yy1_scrap_qty2_cfmu.
            ls_deep_conf_api-yy1_scrap_qty3_cfm           = COND #( WHEN ls_head_data-yy1_scrap_qty3_cfm GT 0 THEN ls_head_data-yy1_scrap_qty3_cfm
                                                                    ELSE '0.00' ).
            ls_deep_conf_api-yy1_scrap_qty3_cfmu          = ls_head_data-yy1_scrap_qty3_cfmu.
            ls_deep_conf_api-yy1_scrap_qty4_cfm           = COND #( WHEN ls_head_data-yy1_scrap_qty4_cfm GT 0 THEN ls_head_data-yy1_scrap_qty4_cfm
                                                                    ELSE '0.00' ).
            ls_deep_conf_api-yy1_scrap_qty4_cfmu          = ls_head_data-yy1_scrap_qty4_cfmu.
            ls_deep_conf_api-yy1_scap_qty5_cfm           = COND #( WHEN ls_head_data-yy1_scrap_qty5_cfm GT 0 THEN ls_head_data-yy1_scrap_qty5_cfm
                                                                    ELSE '0.00' ).
            ls_deep_conf_api-yy1_scap_qty5_cfmu          = ls_head_data-yy1_scrap_qty5_cfmu.
            ls_deep_conf_api-yy1_scrap_quantity6_cfm      = COND #( WHEN ls_head_data-yy1_scrap_quantity6_cfm GT 0 THEN ls_head_data-yy1_scrap_quantity6_cfm
                                                                    ELSE '0.00' ).
            ls_deep_conf_api-yy1_scrap_quantity6_cfmu     = ls_head_data-yy1_scrap_quantity6_cfmu.
            ls_deep_conf_api-yy1_scrap_quantity7_cfm      = COND #( WHEN ls_head_data-yy1_scrap_quantity7_cfm GT 0 THEN ls_head_data-yy1_scrap_quantity7_cfm
                                                                    ELSE '0.00' ).
            ls_deep_conf_api-yy1_scrap_quantity7_cfmu     = ls_head_data-yy1_scrap_quantity7_cfmu.
*            ls_deep_conf_api-yy1_date_cfm                 = ls_head_data-yy1_date_cfm.
*            CALL METHOD zcl_pord_conf=>conv_date
*              EXPORTING
*                ip_date  = ls_head_data-yy1_date_cfm
*              IMPORTING
*                ep_pdate = ls_deep_conf_api-yy1_date_cfm.

            IF ls_head_data-yy1_date_cfm IS NOT INITIAL.
              DATA(lv_date_days) = CONV int8( CONV d( ls_head_data-yy1_date_cfm ) - CONV d( '19700101' ) ).
              ls_deep_conf_api-yy1_date_cfm = |/Date({ lv_date_days * 86400000 })/|.
            ELSE.
              " Fallback so the API never receives an empty date: use the posting date
              DATA(lv_post_days) = CONV int8( CONV d( ls_head_data-postingdate ) - CONV d( '19700101' ) ).
              ls_deep_conf_api-yy1_date_cfm = |/Date({ lv_post_days * 86400000 })/|.
            ENDIF.

            ls_deep_conf_api-to_prodnordconfmatldocitm-results    = CORRESPONDING #( ls_item_api-results ).

            CLEAR : ls_head_data, ls_item, ls_conf_cnt.
            FREE : lt_item, ls_item_api-results.
          ENDLOOP.

          IF ls_deep_conf_api IS NOT INITIAL.
            DATA(lv_json) = zcl_pord_conf=>data_json( ip_data = ls_deep_conf_api ).
            CONDENSE lv_json NO-GAPS.

            IF lv_json IS NOT INITIAL.
              TRY.
                  CALL METHOD zcl_pord_doc_cret=>post_conf_api
                    EXPORTING
                      ip_data    = lv_json
                    IMPORTING
                      ep_err_tab = DATA(lt_error)
                      ep_eror    = DATA(lt_err_msg)
                    RECEIVING
                      rt_resp    = DATA(lv_resp).

                  IF lt_error IS INITIAL AND lt_err_msg IS INITIAL AND lv_resp IS NOT INITIAL.
                    CALL METHOD zcl_pord_conf=>json_data
                      EXPORTING
                        ip_json = lv_resp-text
                      CHANGING
                        ep_data = ls_resp.

                    IF ls_resp IS NOT INITIAL.
                      LOOP AT lt_head_data INTO ls_head_data.
                        ls_head_data-confirmationgroup = ls_resp-d-confirmationgroup.
                        MODIFY : lt_head_data FROM ls_head_data.
                        CLEAR : ls_head_data.
                      ENDLOOP.

                      ep_head = CORRESPONDING #( lt_head_data ).
                    ENDIF.
                  ELSEIF lt_error IS NOT INITIAL OR lt_err_msg IS NOT INITIAL.
                    ep_err_tab = CORRESPONDING #( lt_error ).
                    ep_error = CORRESPONDING #( lt_err_msg ).
                  ENDIF.
*                            CATCH cx_web_http_client_error.

                CATCH cx_web_http_client_error INTO DATA(lx_web_error).
                  DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( lx_web_error )->if_message~get_longtext( ).
              ENDTRY.
            ENDIF.
          ENDIF.
        ENDIF.
      ENDIF.

      READ TABLE keys INTO DATA(ls_key) INDEX 1.

      READ ENTITIES OF zi_pord_conf
      ENTITY zi_pord_conf
      ALL FIELDS WITH CORRESPONDING #( keys )
      RESULT DATA(lt_result)
      FAILED DATA(lt_failed)
      REPORTED DATA(lt_reported).

      result = VALUE #( FOR ls_rslt_data IN lt_head_data (    %key-sapuuid = ls_rslt_data-sap_uuid
                                                              %key-orderid = ls_rslt_data-orderid
                                                              %param-sapuuid                         = ls_rslt_data-sap_uuid
                                                              %param-orderid                          = ls_rslt_data-orderid
                                                              %param-confirmationgroup                = ls_rslt_data-confirmationgroup
                                                              %param-orderoperation                   = ls_rslt_data-orderoperation
                                                              %param-ordertype                        = ls_rslt_data-ordertype
                                                              %param-orderoperationinternalid         = ls_rslt_data-orderoperationinternalid
                                                              %param-confirmationtext                 = ls_rslt_data-confirmationtext
                                                              %param-material                         = ls_rslt_data-material
                                                              %param-description                      = ls_rslt_data-description
                                                              %param-postingdate                      = ls_rslt_data-postingdate
                                                              %param-confirmationunit                 = ls_rslt_data-confirmationunit
                                                              %param-productionunit                   = ls_rslt_data-productionunit
                                                              %param-confirmationquantity             = ls_rslt_data-confirmationquantity
                                                              %param-confirmationyieldquantity        = ls_rslt_data-confirmationyieldquantity
                                                              %param-confirmationscrapquantity        = ls_rslt_data-confirmationscrapquantity
                                                              %param-confirmationreworkquantity       = ls_rslt_data-confirmationreworkquantity
                                                              %param-orderplannedtotalqty             = ls_rslt_data-orderplannedtotalqty
                                                              %param-plant                            = ls_rslt_data-plant
                                                              %param-workcenter                       = ls_rslt_data-workcenter
                                                              %param-apiconfhasnogoodsmovements       = ls_rslt_data-apiconfhasnogoodsmovements
                                                              %param-orderconfirmationrecordtype      = ls_rslt_data-orderconfirmationrecordtype
                                                              %param-confirmationentrydate            = ls_rslt_data-confirmationentrydate
                                                              %param-confirmationentrytime            = ls_rslt_data-confirmationentrytime
                                                              %param-enteredbyuser                    = ls_rslt_data-enteredbyuser
                                                              %param-yy1attendedbyatnbycfm            = ls_rslt_data-yy1_attended_byatnby_cfm
                                                              %param-yy1attendedbyatnprcfm            = ls_rslt_data-yy1_attended_byatnpr_cfm
                                                              %param-yy1shiftcodeshfcdcfm             = ls_rslt_data-yy1_shift_codeshfcd_cfm
                                                              %param-yy1shiftcodeshftmcfm             = ls_rslt_data-yy1_shift_codeshftm_cfm
                                                              %param-yy1shiftcodestrtmcfm             = ls_rslt_data-yy1_shift_codestrtm_cfm
                                                              %param-yy1shiftcodeendtmcfm             = ls_rslt_data-yy1_shift_codeendtm_cfm
                                                              %param-yy1downtimecodedncd1cfm          = ls_rslt_data-yy1_downtime_codedncd1_cfm
                                                              %param-yy1downtimecodewerkscfm          = ls_rslt_data-yy1_downtime_codewerks_cfm
                                                              %param-yy1downtimecd2dncd2cfm           = ls_rslt_data-yy1_downtime_cd2dncd2_cfm
                                                              %param-yy1downtimecd2plnt2cfm           = ls_rslt_data-yy1_downtime_cd2plnt2_cfm
                                                              %param-yy1downtimecd3dncd3cfm           = ls_rslt_data-yy1_downtime_cd3dncd3_cfm
                                                              %param-yy1downtimecd3plnt3cfm           = ls_rslt_data-yy1_downtime_cd3plnt3_cfm
                                                              %param-yy1downtimecd4dncd4cfm           = ls_rslt_data-yy1_downtime_cd4dncd4_cfm
                                                              %param-yy1downtimecd4plnt4cfm           = ls_rslt_data-yy1_downtime_cd4plnt4_cfm
                                                              %param-yy1downtimecd5dncd5cfm           = ls_rslt_data-yy1_downtime_cd5dncd5_cfm
                                                              %param-yy1downtimecd5plnt5cfm           = ls_rslt_data-yy1_downtime_cd5plnt5_cfm
                                                              %param-yy1downtime1cfm                  = ls_rslt_data-yy1_downtime1_cfm
                                                              %param-yy1downtime2cfm                  = ls_rslt_data-yy1_downtime2_cfm
                                                              %param-yy1downtime3cfm                  = ls_rslt_data-yy1_downtime3_cfm
                                                              %param-yy1downtime4cfm                  = ls_rslt_data-yy1_downtime4_cfm
                                                              %param-yy1downtime5cfm                  = ls_rslt_data-yy1_downtime5_cfm
                                                              %param-yy1reworkcode1resoncfm           = ls_rslt_data-yy1_reworkcode1reson_cfm
                                                              %param-yy1reworkcode1plantcfm           = ls_rslt_data-yy1_reworkcode1plant_cfm
                                                              %param-yy1reworkcode2resoncfm           = ls_rslt_data-yy1_reworkcode2reson_cfm
                                                              %param-yy1reworkcode2plantcfm           = ls_rslt_data-yy1_reworkcode2plant_cfm
                                                              %param-yy1reworkcode3resoncfm           = ls_rslt_data-yy1_reworkcode3reson_cfm
                                                              %param-yy1reworkcode3plantcfm           = ls_rslt_data-yy1_reworkcode3plant_cfm
                                                              %param-yy1reworkcode4resoncfm           = ls_rslt_data-yy1_reworkcode4reson_cfm
                                                              %param-yy1reworkcode4plantcfm           = ls_rslt_data-yy1_reworkcode4plant_cfm
                                                              %param-yy1reworkcode5resoncfm           = ls_rslt_data-yy1_reworkcode5reson_cfm
                                                              %param-yy1reworkcode5plantcfm           = ls_rslt_data-yy1_reworkcode5plant_cfm
                                                              %param-yy1reworkcode6resoncfm           = ls_rslt_data-yy1_reworkcode6reson_cfm
                                                              %param-yy1reworkcode6plantcfm           = ls_rslt_data-yy1_reworkcode6plant_cfm
                                                              %param-yy1reworkcode7resoncfm           = ls_rslt_data-yy1_reworkcode7reson_cfm
                                                              %param-yy1reworkcode7plantcfm           = ls_rslt_data-yy1_reworkcode7plant_cfm
                                                              %param-yy1reworkquanity1cfm             = ls_rslt_data-yy1_rework_quanity1_cfm
                                                              %param-yy1reworkquanity1cfmu            = ls_rslt_data-yy1_rework_quanity1_cfmu
                                                              %param-yy1reworkquantity2cfm            = ls_rslt_data-yy1_rework_quantity2_cfm
                                                              %param-yy1reworkquantity2cfmu           = ls_rslt_data-yy1_rework_quantity2_cfmu
                                                              %param-yy1reworkquantity3cfm            = ls_rslt_data-yy1_rework_quantity3_cfm
                                                              %param-yy1reworkquantity3cfmu           = ls_rslt_data-yy1_rework_quantity3_cfmu
                                                              %param-yy1reworkquantity4cfm            = ls_rslt_data-yy1_rework_quantity4_cfm
                                                              %param-yy1reworkquantity4cfmu           = ls_rslt_data-yy1_rework_quantity4_cfmu
                                                              %param-yy1reworkquantity5cfm            = ls_rslt_data-yy1_rework_quantity5_cfm
                                                              %param-yy1reworkquantity5cfmu           = ls_rslt_data-yy1_rework_quantity5_cfmu
                                                              %param-yy1reworkquantity6cfm            = ls_rslt_data-yy1_rework_quantity6_cfm
                                                              %param-yy1reworkquantity6cfmu           = ls_rslt_data-yy1_rework_quantity6_cfmu
                                                              %param-yy1reworkquantity7cfm            = ls_rslt_data-yy1_rework_quantity7_cfm
                                                              %param-yy1reworkquantity7cfmu           = ls_rslt_data-yy1_rework_quantity7_cfmu
                                                              %param-yy1scrapcode1scrapcfm            = ls_rslt_data-yy1_scrapcode1scrap_cfm
                                                              %param-yy1scrapcode1plantcfm            = ls_rslt_data-yy1_scrapcode1plant_cfm
                                                              %param-yy1scrapcode2scrapcfm            = ls_rslt_data-yy1_scrapcode2scrap_cfm
                                                              %param-yy1scrapcode2plantcfm            = ls_rslt_data-yy1_scrapcode2plant_cfm
                                                              %param-yy1scrapcode3scrapcfm            = ls_rslt_data-yy1_scrapcode3scrap_cfm
                                                              %param-yy1scrapcode3plantcfm            = ls_rslt_data-yy1_scrapcode3plant_cfm
                                                              %param-yy1scrapcode4scrapcfm            = ls_rslt_data-yy1_scrapcode4scrap_cfm
                                                              %param-yy1scrapcode4plantcfm            = ls_rslt_data-yy1_scrapcode4plant_cfm
                                                              %param-yy1scrapcode5scrapcfm            = ls_rslt_data-yy1_scrapcode5scrap_cfm
                                                              %param-yy1scrapcode5plantcfm            = ls_rslt_data-yy1_scrapcode5plant_cfm
                                                              %param-yy1scrapcode6scrapcfm            = ls_rslt_data-yy1_scrapcode6scrap_cfm
                                                              %param-yy1scrapcode6plantcfm            = ls_rslt_data-yy1_scrapcode6plant_cfm
                                                              %param-yy1scrapcode7scrapcfm            = ls_rslt_data-yy1_scrapcode7scrap_cfm
                                                              %param-yy1scrapcode7plantcfm            = ls_rslt_data-yy1_scrapcode7plant_cfm
                                                              %param-yy1scrapqty1cfm                  = ls_rslt_data-yy1_scrap_qty1_cfm
                                                              %param-yy1scrapqty1cfmu                 = ls_rslt_data-yy1_scrap_qty1_cfmu
                                                              %param-yy1scrapqty2cfm                  = ls_rslt_data-yy1_scrap_qty2_cfm
                                                              %param-yy1scrapqty2cfmu                 = ls_rslt_data-yy1_scrap_qty2_cfmu
                                                              %param-yy1scrapqty3cfm                  = ls_rslt_data-yy1_scrap_qty3_cfm
                                                              %param-yy1scrapqty3cfmu                 = ls_rslt_data-yy1_scrap_qty3_cfmu
                                                              %param-yy1scrapqty4cfm                  = ls_rslt_data-yy1_scrap_qty4_cfm
                                                              %param-yy1scrapqty4cfmu                 = ls_rslt_data-yy1_scrap_qty4_cfmu
                                                              %param-yy1scrapqty5cfm                  = ls_rslt_data-yy1_scrap_qty5_cfm
                                                              %param-yy1scrapqty5cfmu                 = ls_rslt_data-yy1_scrap_qty5_cfmu
                                                              %param-yy1scrapquantity6cfm             = ls_rslt_data-yy1_scrap_quantity6_cfm
                                                              %param-yy1scrapquantity6cfmu            = ls_rslt_data-yy1_scrap_quantity6_cfmu
                                                              %param-yy1scrapquantity7cfm             = ls_rslt_data-yy1_scrap_quantity7_cfm
                                                              %param-yy1scrapquantity7cfmu            = ls_rslt_data-yy1_scrap_quantity7_cfmu
                                                              %param-yy1_date_cfm                     = ls_rslt_data-yy1_date_cfm ) ).


    ENDIF.

    FREE : lt_head_data, ls_head_data, lt_item_data, ls_item_data, ls_deep_conf,
           ls_deep_head, lt_deep_item, ls_deep_item, ls_item, lt_item, ls_item_api, lv_data_user.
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

      CATCH cx_abap_context_info_error INTO DATA(lx_error).
        DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( lx_error )->if_message~get_longtext( ).
        "handle exception
    ENDTRY.

    IF lv_date EQ ip_gdate.

      lv_sec1 = ( lv_time(2) * 3600 ) + ( lv_time+2(2) * 60 ) + ( lv_time+4(2) ).

      lv_sec2 = ( ip_gtime(2) * 3600 ) + ( ip_gtime+2(2) * 60 ) + ( ip_gtime+4(2) ).

      DATA(lv_btime) = lv_sec1 - lv_sec2.

      lv_diff_min = lv_btime / 60 .

      IF lv_diff_min LT 7.
        rt_flag = 'X'.
      ENDIF.
    ELSEIF lv_date LT ip_gdate.
      rt_flag = 'X'.
    ELSEIF lv_date GT ip_gdate.
      rt_flag = space.
    ENDIF.

    CLEAR : lv_tims, lv_sec1, lv_sec2, lv_btime, lv_diff_min.
  ENDMETHOD.


  METHOD get_date_time.
    DATA: lv_tims       TYPE timestamp,
          lv_epoch_ms_p TYPE p LENGTH 16 DECIMALS 0,
          lv_epoch_ms_e TYPE p LENGTH 16 DECIMALS 0.

    ep_user = cl_abap_context_info=>get_user_technical_name( ).

    GET TIME STAMP FIELD lv_tims.

    TRY.
        CONVERT TIME STAMP lv_tims TIME ZONE cl_abap_context_info=>get_user_time_zone( )
                INTO DATE DATA(lv_cnv_date)
                     TIME DATA(lv_cnv_time).

        CALL METHOD cl_abap_tstmp=>systemtstmp_syst2utc
          EXPORTING
            syst_date = lv_cnv_date
            syst_time = lv_cnv_time
*           pendantic_check = ' '
          IMPORTING
            utc_tstmp = DATA(lv_utc_tims).

        CALL METHOD cl_abap_tstmp=>subtract
          EXPORTING
            tstmp1 = lv_utc_tims
            tstmp2 = cl_abap_tstmp=>unix_zero
          RECEIVING
            r_secs = DATA(lv_msec_e).

        CALL METHOD cl_abap_tstmp=>subtract
          EXPORTING
            tstmp1 = lv_tims
            tstmp2 = cl_abap_tstmp=>unix_zero
          RECEIVING
            r_secs = DATA(lv_msec_p).

      CATCH cx_parameter_invalid_type INTO DATA(lx_invalid_type).
        DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( lx_invalid_type )->if_message~get_longtext( ).
      CATCH cx_parameter_invalid_range INTO DATA(lx_invalid_range).
        exception_message = cl_message_helper=>get_latest_t100_exception( lx_invalid_range )->if_message~get_longtext( ).
      CATCH cx_abap_context_info_error INTO DATA(lx_info_error).
        exception_message = cl_message_helper=>get_latest_t100_exception( lx_info_error )->if_message~get_longtext( ).
        "handle exception
    ENDTRY.

    lv_epoch_ms_e = lv_msec_e * 1000.

    lv_epoch_ms_p = lv_msec_p * 1000.

    ep_edate = |/Date({ lv_epoch_ms_e })/|.

    ep_pdate = |/Date({ lv_epoch_ms_p })/|.

    ep_time = |PT{ lv_cnv_time(2) }H{ lv_cnv_time+2(2) }M{ lv_cnv_time+4(2) }S|.

    CLEAR : lv_tims, lv_cnv_date, lv_cnv_time, lv_utc_tims, lv_epoch_ms_e, lv_epoch_ms_p.

  ENDMETHOD.


  METHOD conv_time.
    rt_time = |PT{ ip_time(2) }H{ ip_time+2(2) }M{ ip_time+4(2) }S|.
  ENDMETHOD.


  METHOD data_json.

    DATA : lt_name_map TYPE /ui2/cl_json=>name_mappings.

    lt_name_map = VALUE #(  ( abap = 'ORDERID'                          json = 'OrderID'                          )
                                ( abap = 'SEQUENCE'                         json = 'Sequence'                         ) ##NO_TEXT
                                ( abap = 'ORDEROPERATION'                   json = 'OrderOperation'                   )
                                ( abap = 'ORDERTYPE'                        json = 'OrderType'                        )
                                ( abap = 'CONFIRMATIONTEXT'                 json = 'ConfirmationText'                 )
                                ( abap = 'MATERIAL'                         json = 'Material'                         ) ##NO_TEXT
                                ( abap = 'ORDERPLANNEDTOTALQTY'             json = 'OrderPlannedTotalQty'             )
                                ( abap = 'PRODUCTIONUNIT'                   json = 'ProductionUnit'                   )
                                ( abap = 'FINALCONFIRMATIONTYPE'            json = 'FinalConfirmationType'            )
                                ( abap = 'ISFINALCONFIRMATION'              json = 'IsFinalConfirmation'              )
                                ( abap = 'APICONFHASNOGOODSMOVEMENTS'       json = 'APIConfHasNoGoodsMovements'       )
                                ( abap = 'CONFIRMATIONEXTERNALENTRYDATE'    json = 'ConfirmationExternalEntryDate'    )
                                ( abap = 'CONFIRMATIONEXTERNALENTRYTIME'    json = 'ConfirmationExternalEntryTime'    )
                                ( abap = 'ENTEREDBYEXTERNALUSER'            json = 'EnteredByExternalUser'            )
                                ( abap = 'PLANT'                            json = 'Plant'                            ) ##NO_TEXT
                                ( abap = 'POSTINGDATE'                      json = 'PostingDate'                      )
                                ( abap = 'CONFIRMATIONUNIT'                 json = 'ConfirmationUnit'                 )
                                ( abap = 'CONFIRMATIONYIELDQUANTITY'        json = 'ConfirmationYieldQuantity'        )
                                ( abap = 'CONFIRMATIONSCRAPQUANTITY'        json = 'ConfirmationScrapQuantity'        )
                                ( abap = 'CONFIRMATIONREWORKQUANTITY'       json = 'ConfirmationReworkQuantity'       )
                                ( abap = 'YY1_ATTENDED_BYATNBY_CFM'         json = 'YY1_ATTENDED_BYATNBY_CFM'         )
                                ( abap = 'YY1_ATTENDED_BYATNPR_CFM'         json = 'YY1_ATTENDED_BYATNPR_CFM'         )
                                ( abap = 'YY1_DOWNTIME1_CFM'                json = 'YY1_DOWNTIME_01_CFM'                )
                                ( abap = 'YY1_DOWNTIME2_CFM'                json = 'YY1_DOWNTIME_02_CFM'                )
                                ( abap = 'YY1_DOWNTIME3_CFM'                json = 'YY1_DOWNTIME_03_CFM'                )
                                ( abap = 'YY1_DOWNTIME4_CFM'                json = 'YY1_DOWNTIME_04_CFM'                )
                                ( abap = 'YY1_DOWNTIME5_CFM'                json = 'YY1_DOWNTIME_05_CFM'                )
                                ( abap = 'YY1_DOWNTIME_CD2DNCD2_CFM'        json = 'YY1_DOWNTIME_CD2DNCD2_CFM'        )
                                ( abap = 'YY1_DOWNTIME_CD2PLNT2_CFM'        json = 'YY1_DOWNTIME_CD2PLNT2_CFM'        )
                                ( abap = 'YY1_DOWNTIME_CD3DNCD3_CFM'        json = 'YY1_DOWNTIME_CD3dncd3_CFM'        )
                                ( abap = 'YY1_DOWNTIME_CD3PLNT3_CFM'        json = 'YY1_DOWNTIME_CD3plnt3_CFM'        )
                                ( abap = 'YY1_DOWNTIME_CD4DNCD4_CFM'        json = 'YY1_DOWNTIME_CD4dncd4_CFM'        )
                                ( abap = 'YY1_DOWNTIME_CD4PLNT4_CFM'        json = 'YY1_DOWNTIME_CD4plnt4_CFM'        )
                                ( abap = 'YY1_DOWNTIME_CD5DNCD5_CFM'        json = 'YY1_DOWNTIME_CD5dncd5_CFM'        )
                                ( abap = 'YY1_DOWNTIME_CD5PLNT5_CFM'        json = 'YY1_DOWNTIME_CD5plnt5_CFM'        )
                                ( abap = 'YY1_DOWNTIME_CODEDNCD1_CFM'       json = 'YY1_DOWNTIME_CODEdncd1_CFM'       )
                                ( abap = 'YY1_DOWNTIME_CODEWERKS_CFM'       json = 'YY1_DOWNTIME_CODEwerks_CFM'       )
                                ( abap = 'YY1_REWORKCODE1PLANT_CFM'         json = 'YY1_REWORKCODE1plant_CFM'         )
                                ( abap = 'YY1_REWORKCODE1RESON_CFM'         json = 'YY1_REWORKCODE1reson_CFM'         )
                                ( abap = 'YY1_REWORKCODE2PLANT_CFM'         json = 'YY1_REWORKCODE2PLANT_CFM'         )
                                ( abap = 'YY1_REWORKCODE2RESON_CFM'         json = 'YY1_REWORKCODE2RESON_CFM'         )
                                ( abap = 'YY1_REWORKCODE3PLANT_CFM'         json = 'YY1_REWORKCODE3PLANT_CFM'         )
                                ( abap = 'YY1_REWORKCODE3RESON_CFM'         json = 'YY1_REWORKCODE3RESON_CFM'         )
                                ( abap = 'YY1_REWORKCODE4PLANT_CFM'         json = 'YY1_REWORKCODE4PLANT_CFM'         )
                                ( abap = 'YY1_REWORKCODE4RESON_CFM'         json = 'YY1_REWORKCODE4RESON_CFM'         )
                                ( abap = 'YY1_REWORKCODE5PLANT_CFM'         json = 'YY1_REWORKCODE5PLANT_CFM'         )
                                ( abap = 'YY1_REWORKCODE5RESON_CFM'         json = 'YY1_REWORKCODE5RESON_CFM'         )
                                ( abap = 'YY1_REWORKCODE6PLANT_CFM'         json = 'YY1_REWORKCODE6PLANT_CFM'         )
                                ( abap = 'YY1_REWORKCODE6RESON_CFM'         json = 'YY1_REWORKCODE6RESON_CFM'         )
                                ( abap = 'YY1_REWORKCODE7PLANT_CFM'         json = 'YY1_REWORKCODE7PLANT_CFM'         )
                                ( abap = 'YY1_REWORKCODE7RESON_CFM'         json = 'YY1_REWORKCODE7RESON_CFM'         )
                                ( abap = 'YY1_REWORK_QUANITY1_CFM '         json = 'YY1_REWORKQUANTITY1_CFM'          )
                                ( abap = 'YY1_REWORK_QUANITY1_CFMU'         json = 'YY1_REWORKQUANTITY1_CFMU'         )
                                ( abap = 'YY1_REWORK_QUANTITY2_CFM'         json = 'YY1_REWORKQUANTITY2_CFM'         )
                                ( abap = 'YY1_REWORK_QUANTITY2_CFMU'        json = 'YY1_REWORKQUANTITY2_CFMU'        )
                                ( abap = 'YY1_REWORK_QUANTITY3_CFM'         json = 'YY1_REWORKQUANTITY3_CFM'         )
                                ( abap = 'YY1_REWORK_QUANTITY3_CFMU'        json = 'YY1_REWORKQUANTITY3_CFMU'        )
                                ( abap = 'YY1_REWORK_QUANTITY4_CFM'         json = 'YY1_REWORKQUANTITY4_CFM'         )
                                ( abap = 'YY1_REWORK_QUANTITY4_CFMU'        json = 'YY1_REWORKQUANTITY4_CFMU'        )
                                ( abap = 'YY1_REWORK_QUANTITY5_CFM'         json = 'YY1_REWORKQUANTITY5_CFM'         )
                                ( abap = 'YY1_REWORK_QUANTITY5_CFMU'        json = 'YY1_REWORKQUANTITY5_CFMU'        )
                                ( abap = 'YY1_REWORK_QUANTITY6_CFM'         json = 'YY1_REWORKQUANTITY6_CFM'         )
                                ( abap = 'YY1_REWORK_QUANTITY6_CFMU'        json = 'YY1_REWORKQUANTITY6_CFMU'        )
                                ( abap = 'YY1_REWORK_QUANTITY7_CFM'         json = 'YY1_REWORKQUANTITY7_CFM'         )
                                ( abap = 'YY1_REWORK_QUANTITY7_CFMU'        json = 'YY1_REWORKQUANTITY7_CFMU'        )
                                ( abap = 'YY1_SCRAPCODE1PLANT_CFM'          json = 'YY1_SCRAPCODE1PLANT_CFM'          )
                                ( abap = 'YY1_SCRAPCODE1SCRAP_CFM'          json = 'YY1_SCRAPCODE1SCRAP_CFM'          )
                                ( abap = 'YY1_SCRAPCODE2PLANT_CFM'          json = 'YY1_SCRAPCODE2PLANT_CFM'          )
                                ( abap = 'YY1_SCRAPCODE2SCRAP_CFM'          json = 'YY1_SCRAPCODE2SCRAP_CFM'          )
                                ( abap = 'YY1_SCRAPCODE3PLANT_CFM'          json = 'YY1_SCRAPCODE3PLANT_CFM'          )
                                ( abap = 'YY1_SCRAPCODE3SCRAP_CFM'          json = 'YY1_SCRAPCODE3SCRAP_CFM'          )
                                ( abap = 'YY1_SCRAPCODE4PLANT_CFM'          json = 'YY1_SCRAPCODE4PLANT_CFM'          )
                                ( abap = 'YY1_SCRAPCODE4SCRAP_CFM'          json = 'YY1_SCRAPCODE4SCRAP_CFM'          )
                                ( abap = 'YY1_SCRAPCODE5PLANT_CFM'          json = 'YY1_SCRAPCODE5PLANT_CFM'          )
                                ( abap = 'YY1_SCRAPCODE5SCRAP_CFM'          json = 'YY1_SCRAPCODE5SCRAP_CFM'          )
                                ( abap = 'YY1_SCRAPCODE6PLANT_CFM'          json = 'YY1_SCRAPCODE6PLANT_CFM'          )
                                ( abap = 'YY1_SCRAPCODE6SCRAP_CFM'          json = 'YY1_SCRAPCODE6SCRAP_CFM'          )
                                ( abap = 'YY1_SCRAPCODE7PLANT_CFM'          json = 'YY1_SCRAPCODE7PLANT_CFM'          )
                                ( abap = 'YY1_SCRAPCODE7SCRAP_CFM'          json = 'YY1_SCRAPCODE7SCRAP_CFM'          )
                                ( abap = 'YY1_SCRAP_QTY1_CFM'               json = 'YY1_SCRAPQUANTITY_CFM'               )
                                ( abap = 'YY1_SCRAP_QTY1_CFMU'              json = 'YY1_SCRAPQUANTITY_CFMU'              )
                                ( abap = 'YY1_SCRAP_QTY2_CFM'               json = 'YY1_SCRAPQUANTITY2_CFM'               )
                                ( abap = 'YY1_SCRAP_QTY2_CFMU'              json = 'YY1_SCRAPQUANTITY2_CFMU'              )
                                ( abap = 'YY1_SCRAP_QTY3_CFM'               json = 'YY1_SCRAPQUANTITY3_CFM'               )
                                ( abap = 'YY1_SCRAP_QTY3_CFMU'              json = 'YY1_SCRAPQUANTITY3_CFMU'              )
                                ( abap = 'YY1_SCRAP_QTY4_CFM'               json = 'YY1_SCRAPQUANTITY4_CFM'               )
                                ( abap = 'YY1_SCRAP_QTY4_CFMU'              json = 'YY1_SCRAPQUANTITY4_CFMU'              )
                                ( abap = 'YY1_SCAP_QTY5_CFM'                json = 'YY1_SCRAPQUANTITY5_CFM'                )
                                ( abap = 'YY1_SCAP_QTY5_CFMU'               json = 'YY1_SCRAPQUANTITY5_CFMU'               )
                                ( abap = 'YY1_SCRAP_QUANTITY6_CFM'          json = 'YY1_SCRAPQUANTITY6_CFM'          )
                                ( abap = 'YY1_SCRAP_QUANTITY6_CFMU'         json = 'YY1_SCRAPQUANTITY6_CFMU'         )
                                ( abap = 'YY1_SCRAP_QUANTITY7_CFM'          json = 'YY1_SCRAPQUANTITY7_CFM'          )
                                ( abap = 'YY1_SCRAP_QUANTITY7_CFMU'         json = 'YY1_SCRAPQUANTITY7_CFMU'         )
                                ( abap = 'YY1_SHIFT_CODEENDTM_CFM'          json = 'YY1_SHIFT_CODEENDTM_CFM'          )
                                ( abap = 'YY1_SHIFT_CODESHFCD_CFM'          json = 'YY1_SHIFT_CODESHFCD_CFM'          )
                                ( abap = 'YY1_SHIFT_CODESHFTM_CFM'          json = 'YY1_SHIFT_CODESHFTM_CFM'          )
                                ( abap = 'YY1_SHIFT_CODESTRTM_CFM'          json = 'YY1_SHIFT_CODESTRTM_CFM'          )
                                ( abap = 'YY1_DATE_CFM'                     json = 'YY1_Date_CFM'                     )
                                ( abap = 'TO_PRODNORDCONFMATLDOCITM'        json = 'to_ProdnOrdConfMatlDocItm'        )
                                ( abap = 'RESULTS'                          json = 'results'                          )
                                ( abap = 'ORDERITEM'                        json = 'OrderItem'                        )
                                ( abap = 'RESERVATION'                      json = 'Reservation'                      ) ##NO_TEXT
                                ( abap = 'RESERVATIONITEM'                  json = 'ReservationItem'                  )
                                ( abap = 'STORAGELOCATION'                  json = 'StorageLocation'                  )
                                ( abap = 'BATCH'                            json = 'Batch'                            )
                                ( abap = 'GOODSMOVEMENTTYPE'                json = 'GoodsMovementType'                )
                                ( abap = 'GOODSMOVEMENTREASONCODE'          json = 'GoodsMovementReasonCode'          )
                                ( abap = 'GOODSMOVEMENTREFDOCTYPE'          json = 'GoodsMovementRefDocType'          )
                                ( abap = 'RESERVATIONISFINALLYISSUED'       json = 'ReservationIsFinallyIssued'       )
                                ( abap = 'ISCOMPLETELYDELIVERED'            json = 'IsCompletelyDelivered'            )
                                ( abap = 'MATERIALDOCUMENTITEMTEXT'         json = 'MaterialDocumentItemText'         )
                                ( abap = 'ENTRYUNIT'                        json = 'EntryUnit'                        )
                                ( abap = 'QUANTITYINENTRYUNIT'              json = 'QuantityInEntryUnit'     ) ).

    rt_json = /ui2/cl_json=>serialize(  data = ip_data
                                        compress = abap_false
                                        name_mappings = lt_name_map
                                        pretty_name = /ui2/cl_json=>pretty_mode-none ).
  ENDMETHOD.


  METHOD json_data.
    /ui2/cl_json=>deserialize(  EXPORTING   json = ip_json
                                            pretty_name = /ui2/cl_json=>pretty_mode-user_low_case
                                CHANGING    data = ep_data ).
  ENDMETHOD.


  METHOD read.
    IF keys IS NOT INITIAL.
      SELECT *
        FROM zi_pord_conf
         FOR ALL ENTRIES IN @keys
       WHERE sapuuid EQ @keys-sapuuid
         AND orderid EQ @keys-orderid
        INTO TABLE @DATA(lt_head_data).

      IF lt_head_data IS NOT INITIAL.
        result = CORRESPONDING #( lt_head_data ).
      ENDIF.
      FREE : lt_head_data.
    ENDIF.
  ENDMETHOD.


  METHOD updt_prop.
    TYPES : tt_updt TYPE TABLE FOR UPDATE zi_pord_conf_item,
            ty_updt TYPE LINE OF tt_updt.

    DATA : lt_mvt_result     TYPE tt_mvt_result,
           ls_mvt_result     TYPE ty_mvt_result,
           ls_mvt_tmp_result TYPE ty_mvt_result,
           lt_mvt_tmp_result TYPE tt_mvt_result.

    DATA: lt_head          TYPE STANDARD TABLE OF zdt_pord_cf_head,
          ls_head          TYPE zdt_pord_cf_head,
          lt_item          TYPE STANDARD TABLE OF zdt_pord_cf_item,
          ls_item          TYPE zdt_pord_cf_item,
          lt_item_btch     TYPE STANDARD TABLE OF zdt_pord_cf_btch,
          ls_item_btch     TYPE zdt_pord_cf_btch,
          lt_item_btch_tmp TYPE STANDARD TABLE OF zdt_pord_cf_btch,
          ls_item_btch_tmp TYPE zdt_pord_cf_btch,
          lt_updt          TYPE tt_updt,
          ls_updt          TYPE ty_updt,
          lv_count         TYPE i.

    DATA : lv_stock TYPE p LENGTH 13 DECIMALS 3.

    ls_head = ip_head.

    IF ls_head IS NOT INITIAL.
      DATA(lv_user) = cl_abap_context_info=>get_user_technical_name( ).

      SELECT *
        FROM zdt_pord_cf_item
       WHERE fg_uuid EQ @ls_head-sap_uuid
         AND orderid EQ @ls_head-orderid
         AND fgmaterial EQ @ls_head-material
         AND userid EQ @lv_user
        INTO TABLE @lt_item.

      IF lt_item IS NOT INITIAL.
        SELECT *
          FROM zdt_pord_cf_btch
           FOR ALL ENTRIES IN @lt_item
         WHERE material EQ @lt_item-material
           AND plant EQ @lt_item-plant
           AND storagelocation EQ @lt_item-storagelocation
           AND userid EQ @lv_user
          INTO TABLE @lt_item_btch_tmp.

        READ TABLE lt_item INTO ls_item INDEX 1.        "#EC CI_NOORDER

        CASE ls_head-ordertype.
          WHEN 'DISM'.
            READ ENTITIES OF i_productionordconfirmationtp
            ENTITY productionorderconfirmation
            EXECUTE getgdsmvtproposal
            FROM VALUE #( ( confirmationgroup = ls_item-confirmationgroup
                            %param-confirmationreworkquantity = ls_head-confirmationquantity    ) )
            RESULT DATA(lt_movement_result)
            FAILED DATA(lt_movement_failed)
            REPORTED DATA(lt_movement_reported).

            IF lt_movement_result IS NOT INITIAL.
              DELETE lt_movement_result WHERE %param-goodsmovementtype EQ '101'.
            ENDIF.
          WHEN OTHERS.
            IF ls_head-confirmationreworkquantity GT 0.
              READ ENTITIES OF i_productionordconfirmationtp
              ENTITY productionorderconfirmation
              EXECUTE getgdsmvtproposal
              FROM VALUE #( ( confirmationgroup = ls_item-confirmationgroup
                              %param-confirmationyieldquantity = ls_head-confirmationquantity
                              %param-confirmationreworkquantity = ls_head-confirmationreworkquantity  ) )
              RESULT lt_movement_result
              FAILED lt_movement_failed
              REPORTED lt_movement_reported.
            ELSE.
              READ ENTITIES OF i_productionordconfirmationtp
              ENTITY productionorderconfirmation
              EXECUTE getgdsmvtproposal
              FROM VALUE #( ( confirmationgroup = ls_item-confirmationgroup
                              %param-confirmationyieldquantity = ls_head-confirmationquantity    ) )
              RESULT lt_movement_result
              FAILED lt_movement_failed
              REPORTED lt_movement_reported.
            ENDIF.
        ENDCASE.

        IF lt_movement_result IS NOT INITIAL.
          LOOP AT lt_movement_result INTO DATA(ls_movement_result).
            IF ls_movement_result-%param-goodsmovementtype EQ '101'.
              ls_mvt_result = CORRESPONDING #( ls_movement_result-%param ).
              APPEND : ls_mvt_result TO lt_mvt_result.
            ELSEIF ls_movement_result-%param-goodsmovementtype EQ '261' OR ls_movement_result-%param-goodsmovementtype EQ '531'.
              ls_mvt_tmp_result = CORRESPONDING #( ls_movement_result-%param ).
              APPEND : ls_mvt_tmp_result TO lt_mvt_tmp_result.
            ENDIF.

            CLEAR : ls_mvt_result, ls_movement_result,ls_mvt_tmp_result.
          ENDLOOP.

          IF lt_mvt_tmp_result IS NOT INITIAL.
            DATA(lt_btch) = zcl_pord_conf=>get_batch( ip_data = lt_mvt_tmp_result ).
            APPEND LINES OF lt_mvt_tmp_result TO lt_mvt_result.
          ENDIF.

          IF lt_btch IS NOT INITIAL.
            SELECT *
              FROM i_stockquantitycurrentvalue_2( p_displaycurrency = 'INR' ) "#EC CI_ALL_FIELDS_NEEDED
               FOR ALL ENTRIES IN @lt_btch
             WHERE product EQ @lt_btch-material
               AND plant EQ @lt_btch-plant
               AND storagelocation EQ @lt_btch-storagelocation
               AND batch EQ @lt_btch-batch
               AND supplier EQ ''
               AND inventorystocktype EQ '01'
               AND valuationareatype EQ '1'
              INTO TABLE @DATA(lt_mblb).

          ENDIF.

          IF lt_mvt_result IS NOT INITIAL.
*                    select *
*                      from zi_pord_mat_stock
*                       for all entries in @lt_mvt_result
*                     where Material eq @lt_mvt_result-Material
*                       and Plant eq @lt_mvt_result-Plant
*                       and StorageLocation eq @lt_mvt_result-StorageLocation
*                      into table @data(lt_mblb_total).

            SELECT *
              FROM zi_pord_mat_stock
               FOR ALL ENTRIES IN @lt_item
             WHERE material EQ @lt_item-material
               AND plant EQ @lt_item-plant
               AND storagelocation EQ @lt_item-storagelocation
              INTO TABLE @DATA(lt_mblb_total).

            LOOP AT lt_mvt_result INTO ls_mvt_result.
              LOOP AT lt_item INTO ls_item WHERE material           EQ ls_mvt_result-material
                                             AND plant              EQ ls_mvt_result-plant
*                                                       and StorageLocation    eq ls_mvt_result-StorageLocation
                                             AND reservation        EQ ls_mvt_result-reservation
                                             AND reservationitem    EQ ls_mvt_result-reservationitem.

                ls_item-quantityinentryunit = COND #( WHEN ls_item-ordertype EQ 'DISM' AND
                                                           ls_item-material NE ls_item-fgmaterial
                                                      THEN ( ls_mvt_result-quantityinentryunit * -1 )
                                                      ELSE ls_mvt_result-quantityinentryunit ).

                " To Modify the Updated Qty for Mvt Typ 101 or Material Which do not have stock.
                MODIFY : lt_item FROM ls_item.

                "Because availableqty is getting recalculated.
                ls_item-availableqty = 0.


                LOOP AT lt_mblb_total INTO DATA(ls_mblb_total) WHERE material        EQ ls_item-material
                                                                 AND plant           EQ ls_item-plant
                                                                 AND storagelocation EQ ls_item-storagelocation.

                  LOOP AT lt_btch INTO DATA(ls_btch) WHERE material           EQ ls_item-material
                                                       AND plant              EQ ls_item-plant
                                                       AND storagelocation    EQ ls_item-storagelocation
                                                       AND reservation        EQ ls_item-reservation
                                                       AND reservationitem    EQ ls_item-reservationitem.
*                                    loop at lt_mblb into data(ls_mblb) where Product eq ls_btch-Material
*                                                                         and Plant    eq ls_btch-Plant
*                                                                         and StorageLocation eq ls_btch-StorageLocation
*                                                                         and Batch eq ls_btch-Batch.

*                                        ls_item-availableqty = ls_item-availableqty + COND #( WHEN ls_item-quantityinentryunit lt ls_mblb_item-MatlWrhsStkQtyInMatlBaseUnit THEN ls_item-quantityinentryunit
*                                                                                              ELSE ls_mblb_item-MatlWrhsStkQtyInMatlBaseUnit ).


*                                    endloop.
                    lv_stock = lv_stock + ls_btch-quantityinentryunit.

                    CLEAR : ls_btch.
                  ENDLOOP.
*                                ls_item-availableqty = ls_mblb-MatlWrhsStkQtyInMatlBaseUnit.
                  ls_item-availableqty = ls_mblb_total-totalstock.
*                                ls_item-qtyunit = ls_mblb_total-MaterialBaseUnit.

                  ls_mblb_total-totalstock = ls_mblb_total-totalstock - lv_stock.

                  MODIFY : lt_mblb_total FROM ls_mblb_total.

                  MODIFY : lt_item FROM ls_item.
                  CLEAR : ls_updt, ls_mblb_total, lv_stock.
                ENDLOOP.
                CLEAR : ls_item.
              ENDLOOP.
              CLEAR : ls_mvt_result.
            ENDLOOP.
          ENDIF.

          IF lt_item_btch_tmp IS NOT INITIAL.
            SELECT *
              FROM i_stockquantitycurrentvalue_2( p_displaycurrency = 'INR' ) "#EC CI_ALL_FIELDS_NEEDED
               FOR ALL ENTRIES IN @lt_item_btch_tmp "#EC CI_NO_TRANSFORM
             WHERE product EQ @lt_item_btch_tmp-material
               AND plant EQ @lt_item_btch_tmp-plant
               AND storagelocation EQ @lt_item_btch_tmp-storagelocation
               AND batch    EQ @lt_item_btch_tmp-batch
               AND supplier EQ ''
               AND inventorystocktype EQ '01'
               AND valuationareatype EQ '1'
              INTO TABLE @DATA(lt_mblb_btch).
          ENDIF.

***********************************************************************************************
* To add new Batch Data
***********************************************************************************************
          SORT lt_item_btch_tmp ASCENDING BY orderid orderitem material plant storagelocation.
          DELETE ADJACENT DUPLICATES FROM lt_item_btch_tmp COMPARING orderid
                                                                     orderitem
                                                                     material
                                                                     plant
                                                                     storagelocation.

          lv_count = 0.

          DATA(getprd_uuid) = cl_uuid_factory=>create_system_uuid( ).

          LOOP AT lt_btch INTO ls_btch.
            READ TABLE lt_item_btch_tmp INTO ls_item_btch_tmp WITH KEY material = ls_btch-material
                                                                       plant    = ls_btch-plant
                                                                       storagelocation = ls_btch-storagelocation.
            lv_count = lv_count + 1.
            ls_item_btch-sr_no = lv_count.
            ls_item_btch-userid = ls_item_btch_tmp-userid.
            ls_item_btch-batch  = ls_btch-batch.
            ls_item_btch-availableqty = ls_item_btch_tmp-availableqty.
            ls_item_btch-qtyunit = ls_item_btch_tmp-qtyunit.
            ls_item_btch-confirmationgroup = ls_btch-confirmationgroup.
            ls_item_btch-customer = ls_btch-customer.
            ls_item_btch-description = ls_item_btch_tmp-description.
            ls_item_btch-entryunit = ls_item_btch_tmp-entryunit.
            ls_item_btch-entryunitisocode = ls_btch-entryunitisocode.
            ls_item_btch-entryunitsapcode = ls_btch-entryunitsapcode.
            ls_item_btch-ewmstoragebin = ls_btch-ewmstoragebin.
            ls_item_btch-ewmwarehouse = ls_btch-ewmwarehouse.
            ls_item_btch-fgmaterial = ls_item_btch_tmp-fgmaterial.
            ls_item_btch-fg_uuid = ls_item_btch_tmp-fg_uuid.
            ls_item_btch-goodsmovementreasoncode = ls_btch-goodsmovementreasoncode.
            ls_item_btch-goodsmovementrefdoctype = ls_btch-goodsmovementrefdoctype.
            ls_item_btch-goodsmovementtype = ls_btch-goodsmovementtype.
            ls_item_btch-inventoryspecialstocktype = ls_btch-inventoryspecialstocktype.
            ls_item_btch-inventoryusabilitycode = ls_btch-inventoryusabilitycode.
            ls_item_btch-inventoryvaluationtype = ls_btch-inventoryvaluationtype.
            ls_item_btch-iscompletelydelivered = ls_btch-iscompletelydelivered.
            ls_item_btch-manufacturedate = ls_btch-manufacturedate.
            ls_item_btch-manufacturingordercategory = ls_btch-manufacturingordercategory.
            ls_item_btch-material = ls_btch-material.
            ls_item_btch-orderid = ls_btch-orderid.
            ls_item_btch-orderitem = ls_btch-orderitem.
            ls_item_btch-ordertype = ls_head-ordertype.
            ls_item_btch-plant = ls_btch-plant.
            ls_item_btch-quantityinentryunit = ls_item_btch_tmp-quantityinentryunit.
            ls_item_btch-reservation = ls_btch-reservation.
            ls_item_btch-reservationisfinallyissued = ls_btch-reservationisfinallyissued.
            ls_item_btch-reservationitem = ls_btch-reservationitem.
            ls_item_btch-salesorder = ls_btch-salesorder.
            ls_item_btch-salesorderitem = ls_btch-salesorderitem.
            TRY.
                ls_item_btch-sap_uuid    = getprd_uuid->create_uuid_x16( ).
              CATCH cx_uuid_error INTO DATA(lx_uuid) .
                DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( lx_uuid )->if_message~get_longtext( ).
                ##NO_HANDLER
            ENDTRY.
            ls_item_btch-shelflifeexpirationdate = ls_btch-shelflifeexpirationdate.
            ls_item_btch-storagebin = ls_btch-storagebin.
            ls_item_btch-storagelocation = ls_btch-storagelocation.
            ls_item_btch-storagetype = ls_btch-storagetype.
            ls_item_btch-supplier = ls_btch-supplier.
            ls_item_btch-wbselementexternalid = ls_btch-wbselementexternalid.

            APPEND : ls_item_btch TO lt_item_btch.
            CLEAR : ls_item_btch, ls_btch, ls_item_btch_tmp.
          ENDLOOP.

***********************************************************************************************
* To remove Unwanted Batch Data
***********************************************************************************************
*               loop at lt_item_btch into ls_item_btch.
*                   read table lt_btch into ls_btch with key Material = ls_item_btch-material
*                                                            Plant    = ls_item_btch-plant
*                                                            Batch    = ls_item_btch-batch
*                                                            Reservation = ls_item_btch-reservation
*                                                            ReservationItem = ls_item_btch-reservationitem.
*                   if ls_btch is initial.
*                       delete lt_item_btch where material = ls_item_btch-material
*                                             and Plant    = ls_item_btch-plant
*                                             and Batch    = ls_item_btch-batch.
*                   endif.
*                   clear : ls_btch,ls_item_btch.
*               endloop.



          LOOP AT lt_btch INTO ls_btch.
            LOOP AT lt_item_btch INTO ls_item_btch WHERE material           = ls_btch-material
                                                     AND plant              = ls_btch-plant
                                                     AND storagelocation    = ls_btch-storagelocation
                                                     AND batch              = ls_btch-batch
                                                     AND reservation        = ls_btch-reservation
                                                     AND reservationitem    = ls_btch-reservationitem.
              LOOP AT lt_mblb_btch INTO DATA(ls_mblb_btch) WHERE product         EQ ls_btch-material
                                                             AND plant           EQ ls_btch-plant
                                                             AND storagelocation EQ ls_btch-storagelocation
                                                             AND batch           EQ ls_btch-batch.
                ls_item_btch-quantityinentryunit = COND #( WHEN ls_item_btch-ordertype EQ 'DISM' AND
                                                                ls_item_btch-material NE ls_item_btch-fgmaterial
                                                           THEN ( ls_btch-quantityinentryunit * -1 )
                                                           ELSE ls_btch-quantityinentryunit ).



                ls_item_btch-availableqty = ls_mblb_btch-matlwrhsstkqtyinmatlbaseunit.
                ls_mblb_btch-matlwrhsstkqtyinmatlbaseunit = ls_mblb_btch-matlwrhsstkqtyinmatlbaseunit - ls_item_btch-quantityinentryunit.
                MODIFY : lt_item_btch FROM ls_item_btch,
                         lt_mblb_btch FROM ls_mblb_btch.
                CLEAR : ls_item_btch, ls_mblb_btch.
              ENDLOOP.
            ENDLOOP.
            CLEAR : ls_btch.
          ENDLOOP.

*                loop at lt_item_btch into ls_item_btch.
*                   read table lt_btch into ls_btch with key Material = ls_item_btch-material
*                                                            Plant    = ls_item_btch-plant
*                                                            Batch    = ls_item_btch-batch
*                                                            Reservation = ls_item_btch-reservation
*                                                            ReservationItem = ls_item_btch-reservationitem.
*                   if ls_btch is initial.
*                       delete lt_item_btch where material = ls_item_btch-material
*                                             and Plant    = ls_item_btch-plant
*                                             and Batch    = ls_item_btch-batch.
*                   endif.
*                   clear : ls_btch,ls_item_btch.
*                endloop.

          ep_item = CORRESPONDING #( lt_item ).
          ep_btch = CORRESPONDING #( lt_item_btch ).
        ENDIF.
      ENDIF.
    ENDIF.

    FREE : lt_item, ls_item, lt_updt, ls_updt, lt_mvt_result, lt_mvt_tmp_result, lt_btch,
           lt_item_btch, ls_item_btch,lt_item_btch_tmp, lt_movement_result, lt_movement_failed, lt_movement_reported.

  ENDMETHOD.


  METHOD if_sadl_exit_calc_element_read~calculate.
    DATA : lt_tabl_read_item TYPE tt_tabl_read_item.

    lt_tabl_read_item = CORRESPONDING #( it_original_data ).

    IF lt_tabl_read_item IS NOT INITIAL.
      LOOP AT lt_tabl_read_item INTO DATA(ls_tabl_read_item).
        SELECT
        SINGLE *
          FROM zdt_pord_cf_item                         "#EC CI_NOORDER
         WHERE sap_uuid EQ @ls_tabl_read_item-sapuuid
           AND sr_no EQ @ls_tabl_read_item-srno
           AND orderid EQ @ls_tabl_read_item-orderid
           AND orderitem EQ @ls_tabl_read_item-orderitem
           AND material EQ @ls_tabl_read_item-material
          INTO @DATA(ls_item).

        IF ls_item IS NOT INITIAL.
          SELECT
          SINGLE *
            FROM i_stockquantitycurrentvalue_2( p_displaycurrency = 'INR' )
           WHERE product EQ @ls_item-material
             AND plant EQ @ls_item-plant
             AND storagelocation EQ @ls_item-storagelocation
             AND supplier EQ ''
             AND inventorystocktype EQ '01'
             AND valuationareatype EQ '1'
            INTO @DATA(ls_mblb).

          ls_tabl_read_item-quantityinentryunit = ls_item-quantityinentryunit.
          ls_tabl_read_item-compqty = ls_item-quantityinentryunit.

          IF ls_mblb IS NOT INITIAL.
            ls_tabl_read_item-availableqty = ls_mblb-matlwrhsstkqtyinmatlbaseunit.
            ls_tabl_read_item-unrsqty = ls_mblb-matlwrhsstkqtyinmatlbaseunit.
          ENDIF.

          MODIFY : lt_tabl_read_item FROM ls_tabl_read_item.
          CLEAR : ls_tabl_read_item.
        ENDIF.

        CLEAR : ls_tabl_read_item, ls_mblb, ls_item.
      ENDLOOP.

      ct_calculated_data = CORRESPONDING #( lt_tabl_read_item ).
    ENDIF.
  ENDMETHOD.


  METHOD if_sadl_exit_calc_element_read~get_calculation_info.

  ENDMETHOD.


  METHOD conv_date.
    DATA: lv_tims       TYPE timestamp,
          lv_epoch_ms_p TYPE p LENGTH 16 DECIMALS 0,
          lv_epoch_ms_e TYPE p LENGTH 16 DECIMALS 0.

    GET TIME STAMP FIELD lv_tims.

    TRY.

        CALL METHOD cl_abap_tstmp=>systemtstmp_syst2utc
          EXPORTING
            syst_date = ip_date
            syst_time = cl_abap_context_info=>get_system_time( )
*           pendantic_check = ' '
          IMPORTING
            utc_tstmp = DATA(lv_utc_tims).

        CALL METHOD cl_abap_tstmp=>subtract
          EXPORTING
            tstmp1 = lv_utc_tims
            tstmp2 = cl_abap_tstmp=>unix_zero
          RECEIVING
            r_secs = DATA(lv_msec_p).

      CATCH cx_parameter_invalid_type INTO DATA(lx_invalid_type).
        DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( lx_invalid_type )->if_message~get_longtext( ).
      CATCH cx_parameter_invalid_range INTO DATA(lx_invalid_range).
        exception_message = cl_message_helper=>get_latest_t100_exception( lx_invalid_range )->if_message~get_longtext( ).
      CATCH cx_abap_context_info_error INTO DATA(lx_info_error).
        exception_message = cl_message_helper=>get_latest_t100_exception( lx_info_error )->if_message~get_longtext( ).
        "handle exception
    ENDTRY.

    lv_epoch_ms_p = lv_msec_p * 1000.

    ep_pdate = |/Date({ lv_epoch_ms_p })/|.

    DATA(lv_cnv_time) = cl_abap_context_info=>get_system_time( ).

    ep_ptime = |PT{ lv_cnv_time(2) }H{ lv_cnv_time+2(2) }M{ lv_cnv_time+4(2) }S|.

    CLEAR : lv_tims, lv_cnv_time, lv_utc_tims, lv_epoch_ms_e, lv_epoch_ms_p.
  ENDMETHOD.


  METHOD updt_quan.
    TYPES : tt_updt TYPE TABLE FOR UPDATE zi_pord_conf_item,
            ty_updt TYPE LINE OF tt_updt.

    DATA: lt_head TYPE STANDARD TABLE OF zdt_pord_cf_head,
          ls_head TYPE zdt_pord_cf_head,
          lt_item TYPE STANDARD TABLE OF zdt_pord_cf_item,
          ls_item TYPE zdt_pord_cf_item,
          lt_updt TYPE tt_updt,
          ls_updt TYPE ty_updt.

    lt_item = ip_item.

    IF lt_item IS NOT INITIAL.
      LOOP AT lt_item INTO ls_item.
        SELECT
        SINGLE *
          FROM i_stockquantitycurrentvalue_2( p_displaycurrency = 'INR' )
         WHERE product EQ @ls_item-material
           AND plant EQ @ls_item-plant
           AND storagelocation EQ @ls_item-storagelocation
           AND supplier EQ ''
           AND inventorystocktype EQ '01'
           AND valuationareatype EQ '1'
          INTO @DATA(ls_mblb).

        ls_updt-sapuuid = ls_item-sap_uuid.
        ls_updt-srno = ls_item-sr_no.
        ls_updt-orderid = ls_item-orderid.
        ls_updt-orderitem = ls_item-orderitem.
        ls_updt-material = ls_item-material.

        IF ls_mblb IS NOT INITIAL.
          IF ls_mblb-matlwrhsstkqtyinmatlbaseunit GT 0.
            ls_updt-availableqty = ls_mblb-matlwrhsstkqtyinmatlbaseunit.
            ls_item-availableqty = ls_mblb-matlwrhsstkqtyinmatlbaseunit.

            ls_updt-%control-availableqty = if_abap_behv=>mk-on.

            APPEND : ls_updt TO lt_updt.

            MODIFY ENTITIES OF zi_pord_conf ##EML_IN_LOOP_OK
            ENTITY zi_pord_conf_item
            UPDATE FROM lt_updt
            FAILED DATA(lt_updt_failed)
            REPORTED DATA(lt_updt_reported).
          ENDIF.
        ENDIF.
        CLEAR : ls_item, ls_mblb, ls_updt.
        FREE : lt_updt.
      ENDLOOP.
    ENDIF.

    rt_item = lt_item.

    FREE : ls_item, ls_mblb, ls_updt, lt_updt, lt_item.
  ENDMETHOD.


  METHOD chck_comp.
    DATA : lt_check_mat TYPE tt_check_mat.

    SELECT
    SINGLE productionorder,
           productionordertype
      FROM i_productionorder
     WHERE productionorder EQ @ip_aufnr
      INTO @DATA(ls_pord_dat).

    READ ENTITIES OF i_productionordertp
    ENTITY productionorder
    BY \_component
    ALL FIELDS WITH VALUE #( ( %key-productionorder = ip_aufnr ) )
    RESULT DATA(lt_comp_result)
    FAILED DATA(lt_comp_failed)
    REPORTED DATA(lt_comp_reported).

    READ ENTITIES OF i_productionordertp
    ENTITY productionorder
    BY \_operation
    ALL FIELDS WITH VALUE #( ( productionorder = ip_aufnr ) )
    RESULT   DATA(lt_opr_result)
    FAILED   DATA(lt_opr_failed)
    REPORTED DATA(lt_opr_reported).

    SORT lt_opr_result DESCENDING BY productionorderoperation.
    READ TABLE lt_opr_result INTO DATA(ls_opr_result) INDEX 1.
    DELETE lt_opr_result WHERE productionorderoperation NE ls_opr_result-productionorderoperation.

    READ ENTITIES OF i_productionordconfirmationtp
    ENTITY productionorderconfirmation
    EXECUTE getconfproposal
    FROM VALUE #( ( %param-orderid = lt_opr_result[ 1 ]-productionorder %param-orderoperation = lt_opr_result[ 1 ]-productionorderoperation %param-sequence = lt_opr_result[ 1 ]-productionordersequence ) )
    RESULT DATA(res_confprop)
    FAILED DATA(fail_confprop)
    REPORTED DATA(rpt_confprop).

    IF res_confprop IS NOT INITIAL.
      LOOP AT res_confprop INTO DATA(ls_confprop).
        CASE ls_pord_dat-productionordertype.
          WHEN 'DISM'.
            READ ENTITIES OF i_productionordconfirmationtp  ##EML_IN_LOOP_OK
            ENTITY productionorderconfirmation
            EXECUTE getgdsmvtproposal
            FROM VALUE #( ( confirmationgroup = ls_confprop-confirmationgroup
                            %param-confirmationreworkquantity = ls_confprop-%param-confirmationyieldquantity    ) )
            RESULT DATA(lt_movement_result)
            FAILED DATA(lt_movement_failed)
            REPORTED DATA(lt_movement_reported).

            IF lt_movement_result IS NOT INITIAL.
              DELETE lt_movement_result WHERE %param-goodsmovementtype EQ '101'.
            ENDIF.
          WHEN 'REWK'.
            READ ENTITIES OF i_productionordconfirmationtp  ##EML_IN_LOOP_OK
            ENTITY productionorderconfirmation
            EXECUTE getgdsmvtproposal
            FROM VALUE #( ( confirmationgroup = ls_confprop-confirmationgroup
                            %param-confirmationyieldquantity = ls_confprop-%param-confirmationyieldquantity  ) )
            RESULT lt_movement_result
            FAILED lt_movement_failed
            REPORTED lt_movement_reported.
          WHEN OTHERS.
            IF ls_confprop-%param-confirmationreworkquantity GT 0.
              READ ENTITIES OF i_productionordconfirmationtp  ##EML_IN_LOOP_OK
              ENTITY productionorderconfirmation
              EXECUTE getgdsmvtproposal
              FROM VALUE #( ( confirmationgroup = ls_confprop-confirmationgroup
                              %param-confirmationyieldquantity = ls_confprop-%param-confirmationyieldquantity
                              %param-confirmationreworkquantity = ls_confprop-%param-confirmationreworkquantity    ) )
              RESULT lt_movement_result
              FAILED lt_movement_failed
              REPORTED lt_movement_reported.
            ELSEIF ls_confprop-%param-confirmationreworkquantity EQ 0.
              READ ENTITIES OF i_productionordconfirmationtp  ##EML_IN_LOOP_OK
              ENTITY productionorderconfirmation
              EXECUTE getgdsmvtproposal
              FROM VALUE #( ( confirmationgroup = ls_confprop-confirmationgroup
                              %param-confirmationyieldquantity = ls_confprop-%param-confirmationyieldquantity    ) )
              RESULT lt_movement_result
              FAILED lt_movement_failed
              REPORTED lt_movement_reported.
            ENDIF.
        ENDCASE.
      ENDLOOP.

      IF lt_movement_result IS NOT INITIAL AND lt_comp_result IS NOT INITIAL.
        DELETE lt_movement_result WHERE %param-goodsmovementtype EQ '101'.

        DATA(lv_comp) = lines( lt_comp_result ).
        DATA(lv_gmvt) = lines( lt_movement_result ).

        IF lv_comp NE lv_gmvt.
          LOOP AT lt_comp_result INTO DATA(ls_comp_result).
            READ TABLE lt_movement_result INTO DATA(ls_movement_result) WITH KEY %param-material = ls_comp_result-material.
            IF ls_movement_result IS INITIAL.
              rt_comp = VALUE #( ( stats = 'X' compo = ls_comp_result-material ) ).
            ENDIF.
            CLEAR : ls_movement_result, ls_comp_result.
          ENDLOOP.
        ENDIF.
      ENDIF.
    ENDIF.
    FREE : lv_comp, lv_gmvt, lt_comp_result, lt_movement_result, res_confprop, lt_opr_result.
  ENDMETHOD.


  METHOD get_batch.
    TYPES : BEGIN OF ty_data_indx.
              INCLUDE TYPE ty_mvt_result.
    TYPES :   index TYPE i,
              srnum TYPE i,
            END OF ty_data_indx,
            tt_data_indx TYPE STANDARD TABLE OF ty_data_indx WITH EMPTY KEY.

    DATA : ls_data      TYPE ty_data_indx,
           lt_data      TYPE tt_data_indx,
           ls_btch      TYPE ty_mvt_result,
           lt_btch      TYPE tt_mvt_result,
           ls_data_indx TYPE ty_data_indx,
           lt_data_indx TYPE tt_data_indx.

    DATA : lv_bquan TYPE menge_d,
           lv_blqty TYPE menge_d,
           lv_cnqty TYPE menge_d,
           lv_matnr TYPE matnr,
           lv_index TYPE i,
           lv_srnum TYPE i.

    lt_data = CORRESPONDING #( ip_data ).

    IF lt_data IS NOT INITIAL.
      SORT lt_data BY material ASCENDING.

      lv_index = 0.
      lv_srnum = 0.

      LOOP AT lt_data INTO ls_data.
        IF lv_matnr NE ls_data-material.
          CLEAR : lv_matnr, lv_srnum.
          lv_index = lv_index + 1.
          lv_matnr = ls_data-material.
        ENDIF.
        lv_srnum = lv_srnum + 1.
        ls_data-index = lv_index.
        ls_data-srnum = lv_srnum.

        MODIFY : lt_data FROM ls_data.
        CLEAR : ls_data.
      ENDLOOP.

      lt_data_indx = CORRESPONDING #( lt_data ).

      DELETE lt_data_indx WHERE srnum NE 1.

      SELECT product,
             plant,
             isbatchmanagementrequired
        FROM i_productplantbasic
         FOR ALL ENTRIES IN @lt_data
       WHERE product EQ @lt_data-material
         AND plant   EQ @lt_data-plant
         AND ismarkedfordeletion EQ ''
        INTO TABLE @DATA(lt_marc).

      SELECT *
        FROM zi_pord_batch_stock
         FOR ALL ENTRIES IN @lt_data
       WHERE material EQ @lt_data-material
         AND plant    EQ @lt_data-plant
         AND storagelocation EQ @lt_data-storagelocation
         AND batch IS NOT INITIAL
         AND totalstock GT 0
        INTO TABLE @DATA(lt_chrg).

      SORT lt_chrg BY material plant storagelocation batch ASCENDING.

      LOOP AT lt_data_indx INTO ls_data_indx.
        LOOP AT lt_data INTO ls_data WHERE index EQ ls_data_indx-index.
          READ TABLE lt_marc INTO DATA(ls_marc) WITH KEY product = ls_data_indx-material
                                                         plant   = ls_data_indx-plant.
          READ TABLE lt_chrg INTO DATA(ls_csloc) WITH KEY material = ls_data_indx-material
                                                          plant = ls_data_indx-plant
                                                          storagelocation = ls_data_indx-storagelocation.
          IF ls_marc-isbatchmanagementrequired = 'X'.
            lv_bquan = ls_data-quantityinentryunit.
            IF lt_chrg IS NOT INITIAL.
              IF ls_csloc IS NOT INITIAL.
                IF lv_bquan GT 0.
                  lv_blqty = lv_bquan.
                  LOOP AT lt_chrg INTO DATA(ls_chrg) WHERE material = ls_data-material.
                    IF lv_blqty GT 0 AND ls_chrg-totalstock GT 0.
                      ls_btch       = CORRESPONDING #( ls_data ).
                      ls_btch-batch = ls_chrg-batch.
                      ls_btch-quantityinentryunit = COND #( WHEN lv_blqty LT ls_chrg-totalstock THEN lv_blqty
                                                            ELSE ls_chrg-totalstock ).
                      lv_blqty = lv_blqty - ls_btch-quantityinentryunit.
                      APPEND : ls_btch TO lt_btch.
                      ls_chrg-totalstock = ls_chrg-totalstock - ls_btch-quantityinentryunit.
                      MODIFY : lt_chrg FROM ls_chrg.

                      IF lv_blqty EQ 0.
                        EXIT.
                      ENDIF.
                    ENDIF.
                    CLEAR : ls_chrg,ls_btch.
                  ENDLOOP.
                ENDIF.
              ELSEIF ls_csloc IS INITIAL.
                ls_btch  = CORRESPONDING #( ls_data ).
                APPEND : ls_btch TO lt_btch.
              ENDIF.
            ENDIF.
          ELSE.
            ls_btch  = CORRESPONDING #( ls_data ).
            APPEND : ls_btch TO lt_btch.
          ENDIF.
          CLEAR : ls_data,lv_bquan,lv_blqty,ls_marc, ls_csloc.
        ENDLOOP.
      ENDLOOP.

      IF lt_btch IS NOT INITIAL.
        SORT lt_btch BY reservation reservationitem ASCENDING.
        rt_batch = CORRESPONDING #( lt_btch ).
      ENDIF.
    ENDIF.
    FREE : lt_btch,lt_chrg,lt_data, lt_marc.
  ENDMETHOD.
ENDCLASS.
