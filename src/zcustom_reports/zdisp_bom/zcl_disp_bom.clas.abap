CLASS zcl_disp_bom DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_rap_query_provider .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_DISP_BOM IMPLEMENTATION.


  METHOD if_rap_query_provider~select.

    DATA: so_matnr TYPE RANGE OF matnr,
          so_stlal TYPE RANGE OF zdisp_bom-stlal,
          so_werks TYPE RANGE OF zdisp_bom-werks.

    DATA lt_final TYPE TABLE OF zdisp_bom.
    DATA wa_final TYPE zdisp_bom.
    DATA wa_prev TYPE zdisp_bom.
    DATA(top)     = io_request->get_paging( )->get_page_size( ).
    DATA(skip)    = io_request->get_paging( )->get_offset( ).

    DATA(requested_fields)  = io_request->get_requested_elements( ).
    DATA(sort_order)    = io_request->get_sort_elements( ).

*    DATA : it_stpo2 TYPE SORTED TABLE OF i_bomcomponentwithkeydate WITH NON-UNIQUE KEY billofmaterial billofmaterialitemnumber.
*    DATA : lt_level TYPE i.

    TRY.
        DATA(lt_filter)  = io_request->get_filter(  )->get_as_ranges(  ).
      CATCH cx_rap_query_filter_no_range.
        CLEAR lt_filter.
        "handle exception
    ENDTRY.

    LOOP AT lt_filter INTO DATA(ls_filter).
      CASE ls_filter-name.
        WHEN 'MATNR'.
          so_matnr = CORRESPONDING #( ls_filter-range ).
        WHEN 'STLAL'.
          so_stlal = CORRESPONDING #( ls_filter-range ).
        WHEN 'WERKS'.
          so_werks = CORRESPONDING #( ls_filter-range ).
      ENDCASE.
    ENDLOOP.

    TRY.
************************************* Start Code Implement **********************************

        SELECT material,
               plant,
               billofmaterial,
               billofmaterialvariant,
               billofmaterialvariantusage,
               billofmaterialcategory
          FROM i_materialbomlink
          WHERE material IN @so_matnr
          AND billofmaterialvariant IN @so_stlal
          AND plant IN @so_werks
          INTO TABLE @DATA(it_mast).

        IF it_mast IS NOT INITIAL.

          SELECT billofmaterialcomponent,
                 billofmaterialitemnumber,
                 billofmaterialitemquantity,
                 billofmaterial,
                 billofmaterialvariant,
                 billofmaterialitemunit,
                 bomitemrecordcreationdate,
                 bomitemlastchangedate,
                 billofmaterialcategory
             FROM i_bomcomponentwithkeydate        "#EC CI_NO_TRANSFORM
             FOR ALL ENTRIES IN @it_mast
             WHERE billofmaterial = @it_mast-billofmaterial
             AND billofmaterialvariant = @it_mast-billofmaterialvariant
             AND billofmaterialcategory = @it_mast-billofmaterialcategory
             INTO TABLE @DATA(it_stpo).

          SELECT productdescription,
                 product
            FROM i_productdescription              "#EC CI_NO_TRANSFORM
            FOR ALL ENTRIES IN @it_mast
            WHERE product = @it_mast-material
            INTO TABLE @DATA(it_makt).

          SELECT material,
                 plant,
                 billofmaterialvariant,
                 billofmaterial,
                 bomheaderquantityinbaseunit,
                 bomheaderbaseunit,
                 billofmaterialstatus,
                 ismarkedfordeletion
             FROM i_billofmaterialtp_2             "#EC CI_NO_TRANSFORM
             FOR ALL ENTRIES IN @it_mast
             WHERE material = @it_mast-material
             AND plant = @it_mast-plant
             AND billofmaterialvariant = @it_mast-billofmaterialvariant
             AND billofmaterial = @it_mast-billofmaterial
             INTO TABLE @DATA(it_qty).

        ENDIF.

        IF it_stpo IS NOT INITIAL.

          SELECT productdescription,
                 product
              FROM i_productdescription            "#EC CI_NO_TRANSFORM
              FOR ALL ENTRIES IN @it_stpo
              WHERE product = @it_stpo-billofmaterialcomponent
              INTO TABLE @DATA(it_makt01).

        ENDIF.

        LOOP AT it_mast INTO DATA(wa_mast).
          READ TABLE it_makt INTO DATA(wa_makt) WITH KEY product = wa_mast-material.
          READ TABLE it_qty INTO DATA(wa_qty) WITH KEY material = wa_mast-material
                                                       billofmaterialvariant = wa_mast-billofmaterialvariant .
          LOOP AT it_stpo INTO DATA(wa_stpo) WHERE billofmaterial        = wa_mast-billofmaterial
                                               AND billofmaterialvariant = wa_mast-billofmaterialvariant
                                               AND billofmaterialcategory = wa_mast-billofmaterialcategory.
            READ TABLE it_makt01 INTO DATA(wa_makt01) WITH KEY product = wa_stpo-billofmaterialcomponent.

            wa_final-matnr = wa_mast-material.
            wa_final-werks = wa_mast-plant.
            wa_final-stlal = wa_mast-billofmaterialvariant.
            wa_final-stlan = wa_mast-billofmaterialvariantusage.
            wa_final-maktx = wa_makt-productdescription.

            wa_final-idnrk = wa_stpo-billofmaterialcomponent.
            wa_final-posnr = wa_stpo-billofmaterialitemnumber.
            wa_final-menge = wa_stpo-billofmaterialitemquantity.
            wa_final-meins = wa_stpo-billofmaterialitemunit.
            wa_final-ojtxp = wa_makt01-productdescription.

            wa_final-menge1 = wa_qty-bomheaderquantityinbaseunit.
            wa_final-meins11 = wa_qty-bomheaderbaseunit.
            wa_final-stlst = wa_qty-billofmaterialstatus.

            APPEND : wa_final TO lt_final.
            CLEAR : wa_final,
                    wa_stpo,
                    wa_makt01.
          ENDLOOP.

          CLEAR : wa_mast,
                  wa_makt,
                  wa_qty.

        ENDLOOP.

        DELETE ADJACENT DUPLICATES FROM lt_final COMPARING matnr idnrk posnr stlal.
        DATA(lv_order) = |SRNUM|."matnr, idnrk, posnr, stlnr|.
************************************** End Code Implement ************************************
        DATA : lv_cnt TYPE i.

        LOOP AT lt_final INTO wa_final.
          lv_cnt = lv_cnt + 1.
          wa_final-srnum = lv_cnt.
          MODIFY : lt_final FROM wa_final.
        ENDLOOP.

        SELECT *
        FROM @lt_final AS _final
        ORDER BY (lv_order)
        INTO TABLE @DATA(it_final_resp)
        UP TO @top ROWS
        OFFSET @skip.
*  ORDER BY (lv_order)

        io_response->set_total_number_of_records( lines( lt_final ) ).
        io_response->set_data( it_final_resp ).


*        sort it_final_Resp by matnr DESCENDING.

      CATCH cx_root INTO DATA(exception).
        DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( exception )->if_message~get_longtext( ).
    ENDTRY.

  ENDMETHOD.
ENDCLASS.
