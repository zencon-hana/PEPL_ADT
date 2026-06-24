CLASS zcl_mblb_subc DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    TYPES : tt_map_early  TYPE RESPONSE FOR MAPPED EARLY zi_mblb_subc,
            tt_fail_early TYPE RESPONSE FOR FAILED EARLY zi_mblb_subc,
            tt_rept_early TYPE RESPONSE FOR REPORTED EARLY zi_mblb_subc.

    TYPES : tt_read_keys TYPE TABLE FOR READ IMPORT zi_mblb_subc,
            tt_read_rslt TYPE TABLE FOR READ RESULT zi_mblb_subc,
            tt_post_keys TYPE TABLE FOR ACTION IMPORT zi_mblb_subc~post,
            tt_post_rslt TYPE TABLE FOR ACTION RESULT zi_mblb_subc~post.

    TYPES : tt_range_rdata TYPE RANGE OF string.

    TYPES : ty_data TYPE zi_mblb_subc,
            tt_data TYPE STANDARD TABLE OF zi_mblb_subc WITH DEFAULT KEY.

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

    types : begin of ty_temp_mblb.
                INCLUDE type I_StockQuantityCurrentValue_2.
    types :     index type i,
                srnum type i,
            end of ty_temp_mblb,
            tt_temp_mblb type standard table of ty_temp_mblb with default key.

    DATA : lv_matnr       TYPE I_StockQuantityCurrentValue_2-Product,
           lv_lifnr       TYPE I_StockQuantityCurrentValue_2-Supplier,
           lv_plant       type I_StockQuantityCurrentValue_2-Plant,
           lv_field_name  TYPE string,
           lv_field_value TYPE string,
           ls_temp_mblb   type ty_temp_mblb,
           lt_temp_mblb   type tt_temp_mblb,
           lv_index       type i,
           lv_srnum       type i.

    DATA : lt_range_matnr TYPE tt_range_rdata,
           ls_range_matnr TYPE LINE OF tt_range_rdata,
           lt_range_lifnr TYPE tt_range_rdata,
           ls_range_lifnr TYPE LINE OF tt_range_rdata,
           lt_range_plant type tt_range_rdata,
           ls_range_plant type line of tt_range_rdata,
           ls_data        TYPE ty_data,
           lt_data        TYPE tt_data,
           lt_resp        TYPE ty_resp,
           lv_top         TYPE i,
           lv_start       TYPE i,
           lv_skip        TYPE i,
           lv_json        TYPE string,
           lv_url         TYPE string,
           lv_resp        TYPE string.

    DATA : ls_json_data TYPE ty_json_data,
           lt_json_data TYPE tt_json_data,
           ls_json_body TYPE ty_json_body.

    METHODS :   read    IMPORTING keys     TYPE    tt_read_keys
                        CHANGING  result   TYPE    tt_read_rslt
                                  failed   TYPE    tt_fail_early
                                  reported TYPE    tt_rept_early,
      post    IMPORTING keys     TYPE    tt_post_keys
              EXPORTING resp_tab TYPE    ty_resp
                        response TYPE    string
              CHANGING  result   TYPE    tt_post_rslt
                        mapped   TYPE    tt_map_early
                        failed   TYPE    tt_fail_early
                        reported TYPE    tt_rept_early.

    INTERFACES : if_rap_query_provider,
      if_oo_adt_classrun,
      zif_cons_var.
  PROTECTED SECTION.
  PRIVATE SECTION.
    CLASS-METHODS: data_json   IMPORTING ip_data        TYPE ty_json_body
                               RETURNING VALUE(rt_json) TYPE string,
      json_data   IMPORTING ip_json TYPE string
                  CHANGING  ep_data TYPE ty_resp.
ENDCLASS.



CLASS ZCL_MBLB_SUBC IMPLEMENTATION.


  METHOD data_json.
    rt_json = /ui2/cl_json=>serialize(  data        = ip_data
                                        compress    = abap_false
                                        pretty_name = /ui2/cl_json=>pretty_mode-user_low_case ).
  ENDMETHOD.


  METHOD if_oo_adt_classrun~main.

  ENDMETHOD.


  METHOD if_rap_query_provider~select.

    FIELD-SYMBOLS : <fs_field_name>  TYPE any,
                    <fs_field_value> TYPE any.
    TRY.
        IF io_request->is_data_requested( ).
          lv_top = io_request->get_paging( )->get_page_size( ).
          IF lv_top GT 0.
            lv_skip = io_request->get_paging( )->get_offset( ).

*                if lv_skip gt 0.
*                    lv_skip = lv_skip + 1.
*                endif.

            DATA(lt_elements) = io_request->get_requested_elements( ).

            DATA(lt_ranges) = io_request->get_filter( )->get_as_ranges( ).

            DATA(lt_sort) = io_request->get_sort_elements( ).

            DATA(lt_sort_crt) = VALUE string_table( FOR ls_sort IN lt_sort ( ls_sort-element_name && COND #( WHEN ls_sort-descending = abap_true
                                                                                                                  THEN ` descending`
                                                                                                                  ELSE ` ascending` ) ) ).
            DATA(lv_sort_str) = COND #( WHEN lt_sort_crt IS INITIAL THEN 'PRODUCT'
                                                                    ELSE concat_lines_of( table = lt_sort_crt sep = `, ` )  ).

            IF lt_ranges IS NOT INITIAL.
              LOOP AT lt_ranges INTO DATA(ls_ranges).
                CASE ls_ranges-name.
                  WHEN 'PRODUCT'.
                    lt_range_matnr = CORRESPONDING #( ls_ranges-range ).
                    LOOP AT lt_range_matnr INTO DATA(ls_range_matnr).
                      lv_matnr = ls_range_matnr-low.
                      ls_range_matnr-low = lv_matnr.
                      MODIFY : lt_range_matnr FROM ls_range_matnr.
                      CLEAR : ls_range_matnr, lv_matnr.
                    ENDLOOP.
                  WHEN 'SUPPLIER'.
                    lt_range_lifnr = CORRESPONDING #( ls_ranges-range ).
                    LOOP AT lt_range_lifnr INTO DATA(ls_range_lifnr).
                      lv_lifnr = ls_range_lifnr-low.
                      ls_range_lifnr-low = lv_lifnr.
                      MODIFY : lt_range_lifnr FROM ls_range_lifnr.
                      CLEAR : ls_range_lifnr, lv_lifnr.
                    ENDLOOP.
                  WHEN 'PLANT'.
                    lt_range_plant = CORRESPONDING #( ls_ranges-range ).
                    LOOP AT lt_range_plant INTO DATA(ls_range_plant).
                      lv_plant = ls_range_plant-low.
                      ls_range_plant-low = lv_plant.
                      MODIFY : lt_range_plant FROM ls_range_plant.
                      CLEAR : ls_range_plant, lv_plant.
                    ENDLOOP.
                ENDCASE.
              ENDLOOP.
            ENDIF.

            IF lt_range_matnr IS NOT INITIAL AND lt_range_lifnr IS NOT INITIAL and lt_range_plant is not initial.
              SELECT *
                FROM I_StockQuantityCurrentValue_2( p_displaycurrency = 'INR' )
               WHERE Product IN @lt_range_matnr
                 AND Supplier IN @lt_range_lifnr
                 and Plant in @lt_range_plant
                 and InventoryStockType = '01'
                 and ValuationAreaType = '1'
               ORDER BY (lv_sort_str)
                INTO TABLE @DATA(lt_mblb).

*              IF lt_mblb IS NOT INITIAL.
*                DELETE ADJACENT DUPLICATES FROM lt_mblb COMPARING Product Supplier.
*              ENDIF.
            ELSEIF lt_range_matnr IS NOT INITIAL AND lt_range_lifnr IS NOT INITIAL and lt_range_plant is initial.
              SELECT *
                FROM I_StockQuantityCurrentValue_2( p_displaycurrency = 'INR' )
               WHERE Product IN @lt_range_matnr
                 AND Supplier IS NOT INITIAL
                 and InventoryStockType = '01'
                 and ValuationAreaType = '1'
               ORDER BY (lv_sort_str)
                INTO TABLE @lt_mblb.
            ELSEIF lt_range_matnr IS NOT INITIAL AND lt_range_lifnr IS INITIAL and lt_range_plant is initial.
              SELECT *
                FROM I_StockQuantityCurrentValue_2( p_displaycurrency = 'INR' )
               WHERE Product IN @lt_range_matnr
                 AND Supplier IS NOT INITIAL
                 and InventoryStockType = '01'
                 and ValuationAreaType = '1'
               ORDER BY (lv_sort_str)
                INTO TABLE @lt_mblb.
            ELSEIF lt_range_matnr IS NOT INITIAL AND lt_range_lifnr IS INITIAL and lt_range_plant is not initial.
              SELECT *
                FROM I_StockQuantityCurrentValue_2( p_displaycurrency = 'INR' )
               WHERE Product IN @lt_range_matnr
                 and Plant in @lt_range_plant
                 AND Supplier IS NOT INITIAL
                 and InventoryStockType = '01'
                 and ValuationAreaType = '1'
               ORDER BY (lv_sort_str)
                INTO TABLE @lt_mblb.
            ELSEIF lt_range_lifnr IS NOT INITIAL AND lt_range_matnr IS INITIAL and lt_range_plant is initial.
              SELECT *
                FROM I_StockQuantityCurrentValue_2( p_displaycurrency = 'INR' )
               WHERE Supplier IN @lt_range_lifnr
                 and InventoryStockType = '01'
                 and ValuationAreaType = '1'
               ORDER BY (lv_sort_str)
                INTO TABLE @lt_mblb
              OFFSET @lv_skip UP TO @lv_top ROWS.
            ELSEIF lt_range_lifnr IS NOT INITIAL AND lt_range_matnr IS INITIAL and lt_range_plant is not initial.
              SELECT *
                FROM I_StockQuantityCurrentValue_2( p_displaycurrency = 'INR' )
               WHERE Supplier IN @lt_range_lifnr
                 and Plant in @lt_range_plant
                 and InventoryStockType = '01'
                 and ValuationAreaType = '1'
               ORDER BY (lv_sort_str)
                INTO TABLE @lt_mblb
              OFFSET @lv_skip UP TO @lv_top ROWS.
            ELSEIF lt_range_lifnr IS INITIAL AND lt_range_matnr IS INITIAL and lt_range_plant is not initial.
              SELECT *
                FROM I_StockQuantityCurrentValue_2( p_displaycurrency = 'INR' )
               WHERE Plant in @lt_range_plant
                 and InventoryStockType = '01'
                 and ValuationAreaType = '1'
               ORDER BY (lv_sort_str)
                INTO TABLE @lt_mblb.
            ELSE.
              SELECT *
                FROM I_StockQuantityCurrentValue_2( p_displaycurrency = 'INR' )
               WHERE Supplier IS NOT INITIAL
                 and InventoryStockType = '01'
                 and ValuationAreaType = '1'
               ORDER BY (lv_sort_str)
                INTO TABLE @lt_mblb
              OFFSET @lv_skip UP TO @lv_top ROWS.
            ENDIF.

            IF lt_mblb IS NOT INITIAL.

              SORT lt_mblb BY Product ASCENDING Supplier ASCENDING.

*              DELETE ADJACENT DUPLICATES FROM lt_mblb COMPARING Product Supplier.

              clear : lv_lifnr, lv_matnr, lv_plant.
              lv_index = 0.
              lv_srnum = 0.

              loop at lt_mblb into data(ls_mblb).
                if lv_matnr ne ls_mblb-Product or
                   lv_lifnr ne ls_mblb-Supplier or
                   lv_plant ne ls_mblb-Plant.
                   clear : lv_matnr, lv_lifnr, lv_srnum, lv_plant.
                   lv_matnr = ls_mblb-Product.
                   lv_lifnr = ls_mblb-Supplier.
                   lv_plant = ls_mblb-Plant.
                   lv_index = lv_index + 1.
                   lv_srnum = lv_srnum + 1.
                   ls_temp_mblb = CORRESPONDING #( ls_mblb ).
                   ls_temp_mblb-index = lv_index.
                   ls_temp_mblb-srnum = lv_srnum.

                   append : ls_temp_mblb to lt_temp_mblb.
                    clear : ls_temp_mblb, ls_mblb.
                else.
                    lv_srnum = lv_srnum + 1.
                    ls_temp_mblb = CORRESPONDING #( ls_mblb ).
                    ls_temp_mblb-index = lv_index.
                    ls_temp_mblb-srnum = lv_srnum.

                    append : ls_temp_mblb to lt_temp_mblb.
                     clear : ls_temp_mblb, ls_mblb.
                endif.
              endloop.

              delete lt_temp_mblb where srnum ne 1.

              DATA(lv_sylang) = cl_abap_context_info=>get_user_language_abap_format( ).

              SELECT *
                FROM I_ProductDescriptionTP_2
                 FOR ALL ENTRIES IN @lt_mblb
               WHERE Product EQ @lt_mblb-Product
                 AND Language EQ @lv_sylang
                INTO TABLE @DATA(lt_desc).

              SELECT Supplier,
                     SupplierName
                FROM I_Supplier
                 FOR ALL ENTRIES IN @lt_mblb
               WHERE Supplier EQ @lt_mblb-Supplier
                INTO TABLE @DATA(lt_vend).

              loop at lt_temp_mblb into ls_temp_mblb.
                    READ TABLE lt_desc INTO DATA(ls_desc) WITH KEY Product = ls_temp_mblb-Product
                                                                   Language = lv_sylang.

                    READ TABLE lt_vend INTO DATA(ls_vend) WITH KEY Supplier = ls_temp_mblb-Supplier.
                    ls_data-Product         = ls_temp_mblb-Product.
                    ls_data-ProductName     = ls_desc-ProductDescription.
                    ls_data-Plant           = ls_temp_mblb-plant.
                    ls_data-Supplier        = ls_temp_mblb-Supplier.
                    ls_data-SupplierName    = ls_vend-SupplierName.
                    ls_data-BaseUnit        = ls_temp_mblb-MaterialBaseUnit.

                    LOOP AT lt_mblb INTO ls_mblb where Product = ls_temp_mblb-Product
                                                   and Supplier = ls_temp_mblb-Supplier
                                                   and Plant    = ls_temp_mblb-Plant.
                      ls_data-Quantity        = ls_data-Quantity + ls_mblb-MatlWrhsStkQtyInMatlBaseUnit.

                    ENDLOOP.
                    APPEND : ls_data TO lt_data.
                    CLEAR : ls_data, ls_desc, ls_vend, ls_temp_mblb.
              endloop.
            ENDIF.

*                if lines( lt_data ) lt 50.
*                    io_response->set_total_number_of_records( iv_total_number_of_records = 50 ).
*                elseif lines( lt_data ) BETWEEN 50 AND 100.
*                    io_response->set_total_number_of_records( iv_total_number_of_records = 100 ).
*                else.
*                    io_response->set_total_number_of_records( iv_total_number_of_records = lines( lt_data ) ).
*                endif.
*
*                io_response->set_data( it_data = lt_data ).

*                free : lt_data, lt_desc, lt_vend, lt_mblb.

            FREE : lt_desc, lt_vend, lt_mblb, lt_temp_mblb.
          ELSEIF lv_top LT 0.

            FREE : lt_data, lt_desc, lt_vend, lt_mblb, lt_range_matnr, lt_range_lifnr.
            CLEAR : lv_matnr, lv_lifnr, lv_plant.

            DATA(lt_filter) = io_request->get_filter( ).
            DATA(lv_sql_str) = lt_filter->get_as_sql_string( ).

            IF lv_sql_str IS NOT INITIAL.
              SELECT *
                FROM I_StockQuantityCurrentValue_2( p_displaycurrency = 'INR' )
               WHERE (lv_sql_str)
                 and InventoryStockType = '01'
                 and ValuationAreaType = '1'
                INTO TABLE @lt_mblb.
            ENDIF.

            IF lt_mblb IS NOT INITIAL.

              SORT lt_mblb BY Product ASCENDING Supplier ASCENDING.

*              DELETE ADJACENT DUPLICATES FROM lt_mblb COMPARING Product Supplier.

              clear : lv_lifnr, lv_matnr.
              lv_index = 0.
              lv_srnum = 0.

              loop at lt_mblb into ls_mblb.
                if lv_matnr ne ls_mblb-Product or
                   lv_lifnr ne ls_mblb-Supplier or
                   lv_plant ne ls_mblb-Plant.
                   clear : lv_matnr, lv_lifnr, lv_srnum, lv_plant.
                   lv_matnr = ls_mblb-Product.
                   lv_lifnr = ls_mblb-Supplier.
                   lv_plant = ls_mblb-Plant.
                   lv_index = lv_index + 1.
                   lv_srnum = lv_srnum + 1.
                   ls_temp_mblb = CORRESPONDING #( ls_mblb ).
                   ls_temp_mblb-index = lv_index.
                   ls_temp_mblb-srnum = lv_srnum.

                   append : ls_temp_mblb to lt_temp_mblb.
                    clear : ls_temp_mblb, ls_mblb.
                else.
                    lv_srnum = lv_srnum + 1.
                    ls_temp_mblb = CORRESPONDING #( ls_mblb ).
                    ls_temp_mblb-index = lv_index.
                    ls_temp_mblb-srnum = lv_srnum.

                    append : ls_temp_mblb to lt_temp_mblb.
                     clear : ls_temp_mblb, ls_mblb.
                endif.
              endloop.

              delete lt_temp_mblb where srnum ne 1.

              lv_sylang = cl_abap_context_info=>get_user_language_abap_format( ).

              SELECT *
                FROM I_ProductDescriptionTP_2
                 FOR ALL ENTRIES IN @lt_mblb
               WHERE Product EQ @lt_mblb-Product
                 AND Language EQ @lv_sylang
                INTO TABLE @lt_desc.

              SELECT Supplier,
                     SupplierName
                FROM I_Supplier
                 FOR ALL ENTRIES IN @lt_mblb
               WHERE Supplier EQ @lt_mblb-Supplier
                INTO TABLE @lt_vend.


              loop at lt_temp_mblb into ls_temp_mblb.
                    READ TABLE lt_desc INTO ls_desc WITH KEY Product = ls_temp_mblb-Product
                                                             Language = lv_sylang.

                    READ TABLE lt_vend INTO ls_vend WITH KEY Supplier = ls_temp_mblb-Supplier.
                    ls_data-Product         = ls_temp_mblb-Product.
                    ls_data-ProductName     = ls_desc-ProductDescription.
                    ls_data-Plant           = ls_temp_mblb-Plant.
                    ls_data-Supplier        = ls_temp_mblb-Supplier.
                    ls_data-SupplierName    = ls_vend-SupplierName.
                    ls_data-BaseUnit        = ls_temp_mblb-MaterialBaseUnit.

                    LOOP AT lt_mblb INTO ls_mblb where Product = ls_temp_mblb-Product
                                                   and Supplier = ls_temp_mblb-Supplier
                                                   and Plant = ls_temp_mblb-Plant.
                        ls_data-Quantity        = ls_data-Quantity + ls_mblb-MatlWrhsStkQtyInMatlBaseUnit.
                    ENDLOOP.
                    APPEND : ls_data TO lt_data.
                    CLEAR : ls_data, ls_desc, ls_vend, ls_temp_mblb.
              endloop.

*                    if lt_data is not initial.
*                        TRY.
*                            io_response->set_total_number_of_records( iv_total_number_of_records = lines( lt_data ) ).
*                            io_response->set_data( it_data = lt_data ).
*                            CATCH cx_rap_query_response_set_twic into data(lx_query_error).
*                                data(exception_message) = cl_message_helper=>get_latest_t100_exception( lx_query_error )->if_message~get_longtext( ).
*                        ENDTRY.
*                    endif.
            ENDIF.

          ENDIF.

*            if lines( lt_data ) lt 50.
*                io_response->set_total_number_of_records( iv_total_number_of_records = 50 ).
*            elseif lines( lt_data ) BETWEEN 50 AND 100.
*                io_response->set_total_number_of_records( iv_total_number_of_records = 100 ).
*            else.
*                io_response->set_total_number_of_records( iv_total_number_of_records = lines( lt_data ) ).
*            endif.

          sort lt_data by Product ASCENDING Supplier ASCENDING.

          io_response->set_total_number_of_records( iv_total_number_of_records = lines( lt_data ) ).
          io_response->set_data( it_data = lt_data ).

          FREE : lt_data, lt_desc, lt_vend, lt_mblb, lt_range_matnr, lt_range_lifnr, lt_temp_mblb.

        ELSEIF io_request->is_total_numb_of_rec_requested( ).
          SELECT COUNT( * )
            FROM I_StockQuantityCurrentValue_2( p_displaycurrency = 'INR' )
           WHERE Supplier IS NOT INITIAL
             and InventoryStockType = '01'
             and ValuationAreaType = '1'
            INTO @DATA(lv_count).

          io_response->set_total_number_of_records( iv_total_number_of_records = lv_count ).

        ENDIF.
      CATCH cx_rap_query_filter_no_range INTO DATA(lx_range).
        DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( lx_range )->if_message~get_longtext( ).
      CATCH cx_abap_context_info_error INTO DATA(lx_context).
        exception_message = cl_message_helper=>get_latest_t100_exception( lx_context )->if_message~get_longtext( ).
      CATCH cx_rap_query_response_set_twic INTO DATA(lx_resp).
        exception_message = cl_message_helper=>get_latest_t100_exception( lx_resp )->if_message~get_longtext( ).
        "handle exception
    ENDTRY.

  ENDMETHOD.


  METHOD json_data.
    /ui2/cl_json=>deserialize(  EXPORTING   json        = ip_json
                                            pretty_name = /ui2/cl_json=>pretty_mode-user_low_case
                                CHANGING    data        = ep_data ).
  ENDMETHOD.


  METHOD post.
    TYPES : ty_data TYPE zi_mblb_subc,
            tt_data TYPE STANDARD TABLE OF zi_mblb_subc WITH DEFAULT KEY.

    DATA : lv_sylang TYPE cl_abap_context_info=>ty_language_key,
           ls_data   TYPE ty_data,
           lt_data   TYPE tt_data.

    IF keys IS NOT INITIAL.
      SELECT *
        FROM I_StockQuantityCurrentValue_2( p_displaycurrency = 'INR' )
         FOR ALL ENTRIES IN @keys
       WHERE Product EQ @keys-Product
         AND Supplier EQ @keys-Supplier
         and Plant eq @keys-Plant
         and InventoryStockType = '01'
         and ValuationAreaType = '1'
        INTO TABLE @DATA(lt_mblb).

      IF lt_mblb IS NOT INITIAL.
          SORT lt_mblb BY Product ASCENDING Supplier ASCENDING.

*         DELETE ADJACENT DUPLICATES FROM lt_mblb COMPARING Product Supplier.

          clear : lv_lifnr, lv_matnr, lv_plant.

          lv_index = 0.
          lv_srnum = 0.

          loop at lt_mblb into data(ls_mblb).
            if lv_matnr ne ls_mblb-Product or
               lv_lifnr ne ls_mblb-Supplier or
               lv_plant ne ls_mblb-Plant.
               clear : lv_matnr, lv_lifnr, lv_srnum, lv_plant.
               lv_matnr = ls_mblb-Product.
               lv_lifnr = ls_mblb-Supplier.
               lv_plant = ls_mblb-Plant.
               lv_index = lv_index + 1.
               lv_srnum = lv_srnum + 1.
               ls_temp_mblb = CORRESPONDING #( ls_mblb ).
               ls_temp_mblb-index = lv_index.
               ls_temp_mblb-srnum = lv_srnum.

               append : ls_temp_mblb to lt_temp_mblb.
                clear : ls_temp_mblb, ls_mblb.
            else.
                lv_srnum = lv_srnum + 1.
                ls_temp_mblb = CORRESPONDING #( ls_mblb ).
                ls_temp_mblb-index = lv_index.
                ls_temp_mblb-srnum = lv_srnum.

                append : ls_temp_mblb to lt_temp_mblb.
                 clear : ls_temp_mblb, ls_mblb.
            endif.
          endloop.

          delete lt_temp_mblb where srnum ne 1.

        TRY.
            lv_sylang = cl_abap_context_info=>get_user_language_abap_format( ).
          CATCH cx_abap_context_info_error INTO DATA(lx_context_error).
            data(exception_message) = cl_message_helper=>get_latest_t100_exception( lx_context_error )->if_message~get_longtext( ).
            "handle exception
        ENDTRY.

        SELECT *
          FROM I_ProductDescriptionTP_2
           FOR ALL ENTRIES IN @lt_mblb
         WHERE Product EQ @lt_mblb-Product
           AND Language EQ @lv_sylang
          INTO TABLE @DATA(lt_desc).

        SELECT Supplier,
               SupplierName
          FROM I_Supplier
           FOR ALL ENTRIES IN @lt_mblb
         WHERE Supplier EQ @lt_mblb-Supplier
          INTO TABLE @DATA(lt_vend).

        loop at lt_temp_mblb into ls_temp_mblb.
            READ TABLE lt_desc INTO DATA(ls_desc) WITH KEY Product = ls_temp_mblb-Product
                                                             Language = lv_sylang.

            READ TABLE lt_vend INTO DATA(ls_vend) WITH KEY Supplier = ls_temp_mblb-Supplier.

            ls_json_data-matnr  = ls_temp_mblb-Product.
            ls_json_data-maktx  = ls_desc-ProductDescription.
            ls_json_data-lifnr  = ls_temp_mblb-Supplier.
            ls_json_data-name1  = ls_vend-SupplierName.
            ls_json_data-meins  = ls_temp_mblb-MaterialBaseUnit.
            ls_json_data-werks  = ls_temp_mblb-Plant.

            ls_data-Product         = ls_temp_mblb-Product.
            ls_data-ProductName     = ls_desc-ProductDescription.
            ls_data-Supplier        = ls_temp_mblb-Supplier.
            ls_data-SupplierName    = ls_vend-SupplierName.
            ls_data-BaseUnit        = ls_temp_mblb-MaterialBaseUnit.
            ls_data-Plant           = ls_temp_mblb-Plant.

            LOOP AT lt_mblb INTO ls_mblb where Product = ls_temp_mblb-Product
                                           and Supplier = ls_temp_mblb-Supplier
                                           and Plant = ls_temp_mblb-Plant.

              ls_json_data-menge  = ls_json_data-menge + ls_mblb-MatlWrhsStkQtyInMatlBaseUnit.

              ls_data-Quantity    = ls_data-Quantity + ls_mblb-MatlWrhsStkQtyInMatlBaseUnit.
            ENDLOOP.
            APPEND : ls_json_data TO lt_json_data,
                     ls_data TO lt_data.
             CLEAR : ls_json_data,ls_desc, ls_vend, ls_mblb, ls_data, ls_temp_mblb.
        endloop.

        IF lt_json_data IS NOT INITIAL.
          ls_json_body-token = zif_cons_var=>portal_tkn.
          ls_json_body-data  = CORRESPONDING #( lt_json_data ).

          lv_json = zcl_mblb_subc=>data_json( ip_data = ls_json_body ).

*                REPLACE ALL OCCURRENCES OF 'null' IN lv_json WITH space.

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
                CALL METHOD zcl_mblb_subc=>json_data
                  EXPORTING
                    ip_json = lv_resp
                  CHANGING
                    ep_data = lt_resp.

                IF lt_resp IS NOT INITIAL.
                  IF lt_resp-status EQ '200'.
                    resp_tab = CORRESPONDING #( lt_resp ).
                  ELSE.
                    response = 'X'.
                  ENDIF.
                ENDIF.
              ENDIF.
            CATCH cx_abap_context_info_error INTO lx_context_error.
                   exception_message = cl_message_helper=>get_latest_t100_exception( lx_context_error )->if_message~get_longtext( ).
              "handle exception
            CATCH cx_web_http_client_error into data(lx_client_error).
                   exception_message = cl_message_helper=>get_latest_t100_exception( lx_client_error )->if_message~get_longtext( ).
              "handle exception
          ENDTRY.

          READ ENTITIES OF zi_mblb_subc
          ENTITY zi_mblb_subc
          ALL FIELDS WITH CORRESPONDING #( keys )
          RESULT DATA(lt_result)
          FAILED DATA(lt_failed)
          REPORTED DATA(lt_reported).

          result = VALUE #( FOR ls_result IN lt_result ( %key = ls_result-%key
                                                         %param = CORRESPONDING #( ls_result ) ) ).

          CLEAR : ls_data, ls_desc, ls_vend, ls_mblb, lv_sylang, ls_temp_mblb.
          FREE : lt_mblb, lt_desc, lt_vend, lt_result, lt_failed, lt_reported, lt_temp_mblb.
        ENDIF.
      ENDIF.
    ENDIF.
  ENDMETHOD.


  METHOD read.

    TYPES : ty_data TYPE zi_mblb_subc,
            tt_data TYPE STANDARD TABLE OF zi_mblb_subc WITH DEFAULT KEY.

    DATA : lv_sylang TYPE cl_abap_context_info=>ty_language_key,
           ls_data   TYPE ty_data,
           lt_data   TYPE tt_data.

    IF keys IS NOT INITIAL.
      SELECT *
        FROM I_StockQuantityCurrentValue_2( p_displaycurrency = 'INR' )
         FOR ALL ENTRIES IN @keys
       WHERE Product EQ @keys-Product
         AND Supplier EQ @keys-Supplier
        INTO TABLE @DATA(lt_mblb).

      IF lt_mblb IS NOT INITIAL.
        SORT lt_mblb BY Product ASCENDING Supplier ASCENDING.

*        DELETE ADJACENT DUPLICATES FROM lt_mblb COMPARING Product Supplier.

          clear : lv_lifnr, lv_matnr, lv_plant.

          lv_index = 0.
          lv_srnum = 0.

          loop at lt_mblb into data(ls_mblb).
            if lv_matnr ne ls_mblb-Product or
               lv_lifnr ne ls_mblb-Supplier or
               lv_plant ne ls_mblb-Plant.
               clear : lv_matnr, lv_lifnr, lv_srnum, lv_plant.
               lv_matnr = ls_mblb-Product.
               lv_lifnr = ls_mblb-Supplier.
               lv_plant = ls_mblb-Plant.
               lv_index = lv_index + 1.
               lv_srnum = lv_srnum + 1.
               ls_temp_mblb = CORRESPONDING #( ls_mblb ).
               ls_temp_mblb-index = lv_index.
               ls_temp_mblb-srnum = lv_srnum.

               append : ls_temp_mblb to lt_temp_mblb.
                clear : ls_temp_mblb, ls_mblb.
            else.
                lv_srnum = lv_srnum + 1.
                ls_temp_mblb = CORRESPONDING #( ls_mblb ).
                ls_temp_mblb-index = lv_index.
                ls_temp_mblb-srnum = lv_srnum.

                append : ls_temp_mblb to lt_temp_mblb.
                 clear : ls_temp_mblb, ls_mblb.
            endif.
          endloop.

          delete lt_temp_mblb where srnum ne 1.

        TRY.
            lv_sylang = cl_abap_context_info=>get_user_language_abap_format( ).
          CATCH cx_abap_context_info_error INTO DATA(lx_context_error).
            data(exception_message) = cl_message_helper=>get_latest_t100_exception( lx_context_error )->if_message~get_longtext( ).
            "handle exception
        ENDTRY.

        SELECT *
          FROM I_ProductDescriptionTP_2
           FOR ALL ENTRIES IN @lt_mblb
         WHERE Product EQ @lt_mblb-Product
           AND Language EQ @lv_sylang
          INTO TABLE @DATA(lt_desc).

        SELECT Supplier,
               SupplierName
          FROM I_Supplier
           FOR ALL ENTRIES IN @lt_mblb
         WHERE Supplier EQ @lt_mblb-Supplier
          INTO TABLE @DATA(lt_vend).

        LOOP AT lt_temp_mblb INTO ls_temp_mblb.
          READ TABLE lt_desc INTO DATA(ls_desc) WITH KEY Product = ls_temp_mblb-Product
                                                         Language = lv_sylang.

          READ TABLE lt_vend INTO DATA(ls_vend) WITH KEY Supplier = ls_temp_mblb-Supplier.

          ls_data-Product         = ls_temp_mblb-Product.
          ls_data-ProductName     = ls_desc-ProductDescription.
          ls_data-Supplier        = ls_temp_mblb-Supplier.
          ls_data-Plant           = ls_temp_mblb-Plant.
          ls_data-SupplierName    = ls_vend-SupplierName.
          ls_data-BaseUnit        = ls_temp_mblb-MaterialBaseUnit.
          ls_data-Quantity        = ls_temp_mblb-MatlWrhsStkQtyInMatlBaseUnit.

          LOOP AT lt_mblb INTO ls_mblb where Product = ls_temp_mblb-Product
                                         and Supplier = ls_temp_mblb-Supplier
                                         and Plant = ls_temp_mblb-Plant.
              ls_data-Quantity    = ls_data-Quantity + ls_mblb-MatlWrhsStkQtyInMatlBaseUnit.
          ENDLOOP.
          APPEND : ls_data TO lt_data.
          CLEAR : ls_data, ls_desc, ls_vend, ls_mblb.
        ENDLOOP.

        IF lt_data IS NOT INITIAL.
          result = CORRESPONDING #( lt_data ).

          CLEAR : ls_data, ls_desc, ls_vend, ls_mblb, lv_sylang.
          FREE : lt_mblb, lt_desc, lt_vend, lt_data, lt_temp_mblb.
        ENDIF.
      ENDIF.
    ENDIF.
  ENDMETHOD.
ENDCLASS.
