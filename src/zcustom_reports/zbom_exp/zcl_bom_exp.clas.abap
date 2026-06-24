CLASS zcl_bom_exp DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_rap_query_provider .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_BOM_EXP IMPLEMENTATION.


  METHOD if_rap_query_provider~select.

    DATA: so_matnr    TYPE RANGE OF zbom_exp-parentmat,
          so_po       TYPE RANGE OF zbom_exp-prodord,
          so_werks    TYPE RANGE OF zbom_exp-plant,
          so_combatch TYPE RANGE OF zbom_exp-compbatch,
          so_parbatch TYPE RANGE OF zbom_exp-parentmatbatch.

    DATA lt_final TYPE TABLE OF zbom_exp.
    DATA wa_final TYPE zbom_exp.
    DATA wa_prev TYPE zbom_exp.
    DATA(top)     = io_request->get_paging( )->get_page_size( ).
    DATA(skip)    = io_request->get_paging( )->get_offset( ).

    DATA(requested_fields)  = io_request->get_requested_elements( ).
    DATA(sort_order)    = io_request->get_sort_elements( ).

    DATA : it_stpo2 TYPE SORTED TABLE OF i_bomcomponentwithkeydate WITH NON-UNIQUE KEY billofmaterial billofmaterialitemnumber.
    DATA : lt_level TYPE i.

    TRY.
        DATA(lt_filter)  = io_request->get_filter(  )->get_as_ranges(  ).

*      CATCH cx_rap_query_filter_no_range.
      CATCH cx_rap_query_filter_no_range INTO DATA(lx_no_range).

        DATA(lv_msg) = lx_no_range->get_text( ).

        "handle exception
    ENDTRY.

    LOOP AT lt_filter INTO DATA(ls_filter).
      CASE ls_filter-name.
        WHEN 'PARENTMAT'.
          so_matnr = CORRESPONDING #( ls_filter-range ).
        WHEN 'PRODORD'.
          so_po = CORRESPONDING #( ls_filter-range ).
        WHEN 'PLANT'.
          so_werks = CORRESPONDING #( ls_filter-range ).
        WHEN 'COMPBATCH'.
          so_combatch = CORRESPONDING #( ls_filter-range ).
        WHEN 'PARENTMATBATCH'.
          so_parbatch = CORRESPONDING #( ls_filter-range ).
      ENDCASE.
    ENDLOOP.

    TRY.
************************************* Start Code Implement ***********************************
*************************************Query for Child Component Level 1*************************************

        SELECT product
          FROM i_product
          WHERE product IN @so_matnr
          AND producttype = 'FERT'
          INTO TABLE @DATA(it_prod).

        IF it_prod IS NOT INITIAL.
          SELECT material,                         "#EC CI_NO_TRANSFORM
                 plant,
                 materialdocument,
                 orderid,
                 orderitem,
                 purchaseorder,
                 batch,
                 quantityinbaseunit
            FROM i_materialdocumentitem_2
            FOR ALL ENTRIES IN @it_prod
            WHERE orderid IN @so_po
            AND material = @it_prod-product
            AND goodsmovementtype = '101'
            AND plant IN @so_werks
            AND batch IN @so_parbatch
            INTO TABLE @DATA(it_matitem).
        ENDIF.

        IF it_matitem IS NOT INITIAL.
          SELECT product,                          "#EC CI_NO_TRANSFORM
                 productdescription
             FROM i_productdescription_2
             FOR ALL ENTRIES IN @it_matitem
             WHERE product = @it_matitem-material
             INTO TABLE @DATA(it_proddesc).

          SELECT product,                          "#EC CI_NO_TRANSFORM
                 producttype
            FROM i_product
            FOR ALL ENTRIES IN @it_matitem
            WHERE product = @it_matitem-material
            INTO TABLE @DATA(it_parprodtype).

          SELECT productionorder,                  "#EC CI_NO_TRANSFORM
                 billofmaterialvariant
            FROM i_productionorder
            FOR ALL ENTRIES IN @it_matitem
            WHERE productionorder = @it_matitem-orderid
            INTO TABLE @DATA(it_porder).

          SELECT material,                         "#EC CI_NO_TRANSFORM
                 plant,
                 orderid,
                 orderitem,
                 batch,
                 goodsmovementrefdoctype
            FROM i_materialdocumentitem_2
            FOR ALL ENTRIES IN @it_matitem
            WHERE material = @it_matitem-material
            AND batch = @it_matitem-batch
            AND plant = @it_matitem-plant
            AND goodsmovementrefdoctype = 'F'
            INTO TABLE @DATA(it_ord).

          SELECT material,                         "#EC CI_NO_TRANSFORM
                 plant,
                 purchaseorder,
                 purchaseorderitem,
                 batch,
                 goodsmovementrefdoctype
            FROM i_materialdocumentitem_2
            FOR ALL ENTRIES IN @it_matitem
            WHERE material = @it_matitem-material
            AND batch = @it_matitem-batch
            AND plant = @it_matitem-plant
            AND goodsmovementrefdoctype = 'B'
            INTO TABLE @DATA(it_purord).
        ENDIF.

        IF it_ord IS NOT INITIAL.
          SELECT material,                         "#EC CI_NO_TRANSFORM
                 plant,
                 materialdocument,
                 orderid,
                 orderitem,
                 batch,
                 totalgoodsmvtamtincccrcy,
                 quantityinbaseunit
            FROM i_materialdocumentitem_2
            FOR ALL ENTRIES IN @it_ord
            WHERE orderid = @it_ord-orderid
            AND plant = @it_ord-plant
            AND goodsmovementtype = '261'
            AND batch IN @so_combatch
*            and Batch = @it_ord-Batch
            INTO TABLE @DATA(it_mat261).

        ENDIF.

        IF it_purord IS NOT INITIAL.
          SELECT material,                         "#EC CI_NO_TRANSFORM
                 plant,
                 materialdocument,
                 purchaseorder,
                 purchaseorderitem,
                 batch,
                 totalgoodsmvtamtincccrcy,
                 quantityinbaseunit
            FROM i_materialdocumentitem_2
            FOR ALL ENTRIES IN @it_purord
            WHERE purchaseorder = @it_purord-purchaseorder
            AND plant = @it_purord-plant
            AND goodsmovementtype = '543'
            AND batch IN @so_combatch
            INTO TABLE @DATA(it_mat543).

        ENDIF.

        IF it_mat261 IS NOT INITIAL.

          SELECT product,                          "#EC CI_NO_TRANSFORM
                 productdescription
            FROM i_productdescription_2
            FOR ALL ENTRIES IN @it_mat261
            WHERE product = @it_mat261-material
            INTO TABLE @DATA(it_compdesc).

          SELECT product,                          "#EC CI_NO_TRANSFORM
                 producttype
            FROM i_product
            FOR ALL ENTRIES IN @it_mat261
            WHERE product = @it_mat261-material
            INTO TABLE @DATA(it_parprodtype_01).

        ENDIF.

        IF it_mat543 IS NOT INITIAL.

          SELECT product,                          "#EC CI_NO_TRANSFORM
                 productdescription
            FROM i_productdescription_2
            FOR ALL ENTRIES IN @it_mat543
            WHERE product = @it_mat543-material
            INTO TABLE @DATA(it_compdescpo).

          SELECT product,                          "#EC CI_NO_TRANSFORM
                 producttype
            FROM i_product
            FOR ALL ENTRIES IN @it_mat543
            WHERE product = @it_mat543-material
            INTO TABLE @DATA(it_parprodtypepo_01).

        ENDIF.

*************************************Query for Child Component Level 2*************************************
        IF it_mat261 IS NOT INITIAL.
          SELECT material,                         "#EC CI_NO_TRANSFORM
                   plant,
                   materialdocument,
                   orderid,
                   orderitem,
                   batch,
                   quantityinbaseunit
              FROM i_materialdocumentitem_2
              FOR ALL ENTRIES IN @it_mat261
              WHERE batch = @it_mat261-batch
              AND goodsmovementtype = '261'
              AND plant IN @so_werks
              INTO TABLE @DATA(it_matitem_01).
        ENDIF.
*/////////////////////////////////////////////////////////////////////////
        IF it_mat543 IS NOT INITIAL.
          SELECT material,                         "#EC CI_NO_TRANSFORM
                   plant,
                   materialdocument,
                   orderid,
                   orderitem,
                   batch,
                   quantityinbaseunit
              FROM i_materialdocumentitem_2
              FOR ALL ENTRIES IN @it_mat543
              WHERE batch = @it_mat543-batch
              AND goodsmovementtype = '543'
              AND plant IN @so_werks
              INTO TABLE @DATA(it_matitem_0001).
        ENDIF.
*////////////////////////////////////////////////////////////////////////////////
        IF it_matitem_01 IS NOT INITIAL.
          SELECT product                           "#EC CI_NO_TRANSFORM
            FROM i_product
            FOR ALL ENTRIES IN @it_matitem_01
            WHERE product = @it_matitem_01-material
            AND producttype IN ( 'HALB' , 'ZASS' )
            INTO TABLE @DATA(it_prod01).

          LOOP AT it_matitem_01 INTO DATA(wa_item).

            READ TABLE it_prod01 INTO DATA(wa_pprod)
                 WITH KEY product = wa_item-material.

            IF sy-subrc <> 0.
              DELETE it_matitem_01 WHERE material = wa_item-material.
            ENDIF.

          ENDLOOP.

          SELECT product                           "#EC CI_NO_TRANSFORM
            FROM i_product
            FOR ALL ENTRIES IN @it_matitem_01
            WHERE product = @it_matitem_01-material
            AND producttype NOT IN ( 'HALB', 'ZASS' )
            INTO TABLE @DATA(it_prod_01).
        ENDIF.
*////////////////////////////////////////////////////////////////////////////////
        IF it_matitem_0001 IS NOT INITIAL.
          SELECT product                           "#EC CI_NO_TRANSFORM
            FROM i_product
            FOR ALL ENTRIES IN @it_matitem_0001
            WHERE product = @it_matitem_0001-material
            AND producttype IN ( 'HALB' , 'ZASS' )
            INTO TABLE @DATA(it_prod54301).

          SELECT product                           "#EC CI_NO_TRANSFORM
            FROM i_product
            FOR ALL ENTRIES IN @it_matitem_0001
            WHERE product = @it_matitem_0001-material
            AND producttype NOT IN ( 'HALB', 'ZASS' )
            INTO TABLE @DATA(it_prod543_01).
        ENDIF.
*////////////////////////////////////////////////////////////////////////////////
        IF it_matitem_01 IS NOT INITIAL.
          SELECT material,                         "#EC CI_NO_TRANSFORM
                 plant,
                 materialdocument,
                 orderid,
                 orderitem,
                 purchaseorder,
                 batch,
                 quantityinbaseunit
            FROM i_materialdocumentitem_2
            FOR ALL ENTRIES IN @it_matitem_01
*            WHERE orderid = @it_matitem_01-orderid
           WHERE material = @it_matitem_01-material
*           and OrderID = @it_matitem_01-OrderID
            AND goodsmovementtype = '101'
            AND batch = @it_matitem_01-batch
            AND plant = @it_matitem_01-plant
            INTO TABLE @DATA(it_matitem01).
        ENDIF.

******************************************************************************************
        IF it_matitem01 IS NOT INITIAL.
          SELECT material,                         "#EC CI_NO_TRANSFORM
                 plant,
                 orderid,
                 orderitem,
                 batch,
                 goodsmovementrefdoctype
            FROM i_materialdocumentitem_2
            FOR ALL ENTRIES IN @it_matitem01
            WHERE material = @it_matitem01-material
            AND batch = @it_matitem01-batch
            AND plant = @it_matitem01-plant
            AND goodsmovementrefdoctype = 'F'
            INTO TABLE @DATA(it_ord01).

          SELECT material,                         "#EC CI_NO_TRANSFORM
                 plant,
                 purchaseorder,
                 purchaseorderitem,
                 batch,
                 goodsmovementrefdoctype
            FROM i_materialdocumentitem_2
            FOR ALL ENTRIES IN @it_matitem01
            WHERE material = @it_matitem01-material
            AND batch = @it_matitem01-batch
            AND plant = @it_matitem01-plant
            AND goodsmovementrefdoctype = 'B'
            INTO TABLE @DATA(it_purord01).
        ENDIF.
**********************************************************************
*////////////////////////////////////////////////////////////////////////////////
        IF it_prod54301 IS NOT INITIAL.
          SELECT material,                         "#EC CI_NO_TRANSFORM
                 plant,
                 materialdocument,
                 purchaseorder,
                 purchaseorderitem,
                 batch,
                 quantityinbaseunit
            FROM i_materialdocumentitem_2
            FOR ALL ENTRIES IN @it_prod54301
            WHERE purchaseorder IN @so_po
            AND material = @it_prod54301-product
            AND goodsmovementtype = '101'
            AND batch IN @so_parbatch
            AND plant IN @so_werks
            INTO TABLE @DATA(it_matitem54301).
        ENDIF.
*////////////////////////////////////////////////////////////////////////////////
        IF it_matitem01 IS NOT INITIAL.
          SELECT product,                          "#EC CI_NO_TRANSFORM
                 productdescription
             FROM i_productdescription_2
             FOR ALL ENTRIES IN @it_matitem01
             WHERE product = @it_matitem01-material
             INTO TABLE @DATA(it_proddesc01).

          SELECT product,                          "#EC CI_NO_TRANSFORM
                 producttype
            FROM i_product
            FOR ALL ENTRIES IN @it_matitem01
            WHERE product = @it_matitem01-material
            INTO TABLE @DATA(it_parprodtype01).
        ENDIF.

        IF it_ord01 IS NOT INITIAL.
          SELECT material,                         "#EC CI_NO_TRANSFORM
                 plant,
                 materialdocument,
                 orderid,
                 orderitem,
                 batch,
                 totalgoodsmvtamtincccrcy,
                 quantityinbaseunit
            FROM i_materialdocumentitem_2
            FOR ALL ENTRIES IN @it_ord01
            WHERE orderid = @it_ord01-orderid
            AND plant = @it_ord01-plant
            AND goodsmovementtype = '261'
            AND batch IN @so_combatch
            INTO TABLE @DATA(it_mat26101).

        ENDIF.

*////////////////////////////////////////////////////////////////////////////////
        IF it_matitem54301 IS NOT INITIAL.
          SELECT product,                          "#EC CI_NO_TRANSFORM
                 productdescription
             FROM i_productdescription_2
             FOR ALL ENTRIES IN @it_matitem54301
             WHERE product = @it_matitem54301-material
             INTO TABLE @DATA(it_proddesc54301).

          SELECT product,                          "#EC CI_NO_TRANSFORM
                 producttype
            FROM i_product
            FOR ALL ENTRIES IN @it_matitem54301
            WHERE product = @it_matitem54301-material
            INTO TABLE @DATA(it_parprodtype54301).
        ENDIF.

        IF it_purord01 IS NOT INITIAL.
          SELECT material,                         "#EC CI_NO_TRANSFORM
                 plant,
                 materialdocument,
                 purchaseorder,
                 purchaseorderitem,
                 batch,
                 totalgoodsmvtamtincccrcy,
                 quantityinbaseunit
            FROM i_materialdocumentitem_2
            FOR ALL ENTRIES IN @it_purord01
            WHERE purchaseorder = @it_purord01-purchaseorder
            AND plant = @it_purord01-plant
            AND goodsmovementtype = '543'
            AND batch IN @so_combatch
            INTO TABLE @DATA(it_mat54301).

        ENDIF.
*////////////////////////////////////////////////////////////////////////////////


        IF it_mat26101 IS NOT INITIAL.

          SELECT product,                          "#EC CI_NO_TRANSFORM
                 productdescription
            FROM i_productdescription_2
            FOR ALL ENTRIES IN @it_mat26101
            WHERE product = @it_mat26101-material
            INTO TABLE @DATA(it_compdesc01).

          SELECT product,                          "#EC CI_NO_TRANSFORM
                 producttype
            FROM i_product
            FOR ALL ENTRIES IN @it_mat26101
            WHERE product = @it_mat26101-material
            INTO TABLE @DATA(it_ptype1).

        ENDIF.
*////////////////////////////////////////////////////////////////////////////////
        IF it_mat54301 IS NOT INITIAL.

          SELECT product,                          "#EC CI_NO_TRANSFORM
                 productdescription
            FROM i_productdescription_2
            FOR ALL ENTRIES IN @it_mat54301
            WHERE product = @it_mat54301-material
            INTO TABLE @DATA(it_compdesc54301).

          SELECT product,                          "#EC CI_NO_TRANSFORM
                 producttype
            FROM i_product
            FOR ALL ENTRIES IN @it_mat54301
            WHERE product = @it_mat54301-material
            INTO TABLE @DATA(it_ptype54301).

        ENDIF.
*////////////////////////////////////////////////////////////////////////////////
*************************************Query for Child Component Level 3*************************************
        IF it_mat26101 IS NOT INITIAL.
          SELECT material,                         "#EC CI_NO_TRANSFORM
                 plant,
                 materialdocument,
                 orderid,
                 orderitem,
                 batch,
                 quantityinbaseunit
             FROM i_materialdocumentitem_2
             FOR ALL ENTRIES IN @it_mat26101
             WHERE batch = @it_mat26101-batch
             AND goodsmovementtype = '261'
             AND plant IN @so_werks
             INTO TABLE @DATA(it_matitem_02).
        ENDIF.
*////////////////////////////////////////////////////////////////////////////////
        IF it_mat54301 IS NOT INITIAL.
          SELECT material,                         "#EC CI_NO_TRANSFORM
                 plant,
                 materialdocument,
                 orderid,
                 orderitem,
                 batch,
                 quantityinbaseunit
             FROM i_materialdocumentitem_2
             FOR ALL ENTRIES IN @it_mat54301
             WHERE batch = @it_mat54301-batch
             AND goodsmovementtype = '543'
             AND plant IN @so_werks
             INTO TABLE @DATA(it_matitem543_02).
        ENDIF.
*////////////////////////////////////////////////////////////////////////////////
        IF it_matitem_02 IS NOT INITIAL.
          SELECT product                           "#EC CI_NO_TRANSFORM
            FROM i_product
            FOR ALL ENTRIES IN @it_matitem_02
            WHERE product = @it_matitem_02-material
            AND producttype IN ( 'HALB' , 'ZASS' )
            INTO TABLE @DATA(it_prod02).

          LOOP AT it_matitem_02 INTO DATA(wa_item1).

            READ TABLE it_prod02 INTO DATA(wa_pprod1)
                 WITH KEY product = wa_item1-material.

            IF sy-subrc <> 0.
              DELETE it_matitem_02 WHERE material = wa_item1-material.
            ENDIF.

          ENDLOOP.

          SELECT product                           "#EC CI_NO_TRANSFORM
            FROM i_product
            FOR ALL ENTRIES IN @it_matitem_02
            WHERE product = @it_matitem_02-material
            AND producttype NOT IN ( 'HALB', 'ZASS' )
            INTO TABLE @DATA(it_prod_02).
        ENDIF.
*////////////////////////////////////////////////////////////////////////////////
        IF it_matitem543_02 IS NOT INITIAL.
          SELECT product                           "#EC CI_NO_TRANSFORM
            FROM i_product
            FOR ALL ENTRIES IN @it_matitem543_02
            WHERE product = @it_matitem543_02-material
            AND producttype IN ( 'HALB' , 'ZASS' )
            INTO TABLE @DATA(it_prod54302).

          SELECT product                           "#EC CI_NO_TRANSFORM
            FROM i_product
            FOR ALL ENTRIES IN @it_matitem543_02
            WHERE product = @it_matitem543_02-material
            AND producttype NOT IN ( 'HALB', 'ZASS' )
            INTO TABLE @DATA(it_prod543_02).
        ENDIF.
*////////////////////////////////////////////////////////////////////////////////
        IF it_matitem_02 IS NOT INITIAL.
          SELECT material,                         "#EC CI_NO_TRANSFORM
                 plant,
                 materialdocument,
                 orderid,
                 orderitem,
                 batch,
                 quantityinbaseunit
            FROM i_materialdocumentitem_2
            FOR ALL ENTRIES IN @it_matitem_02
*            WHERE orderid = @it_matitem_02-orderid
            WHERE material = @it_matitem_02-material
            AND goodsmovementtype = '101'
            AND batch = @it_matitem_02-batch
            AND plant = @it_matitem_02-plant
            INTO TABLE @DATA(it_matitem02).
        ENDIF.

******************************************************************************************
        IF it_matitem02 IS NOT INITIAL.
          SELECT material,                         "#EC CI_NO_TRANSFORM
                 plant,
                 orderid,
                 orderitem,
                 batch,
                 goodsmovementrefdoctype
            FROM i_materialdocumentitem_2
            FOR ALL ENTRIES IN @it_matitem02
            WHERE material = @it_matitem02-material
            AND batch = @it_matitem02-batch
            AND plant = @it_matitem02-plant
            AND goodsmovementrefdoctype = 'F'
            INTO TABLE @DATA(it_ord02).

          SELECT material,                         "#EC CI_NO_TRANSFORM
                 plant,
                 purchaseorder,
                 purchaseorderitem,
                 batch,
                 goodsmovementrefdoctype
            FROM i_materialdocumentitem_2
            FOR ALL ENTRIES IN @it_matitem02
            WHERE material = @it_matitem02-material
            AND batch = @it_matitem02-batch
            AND plant = @it_matitem02-plant
            AND goodsmovementrefdoctype = 'B'
            INTO TABLE @DATA(it_purord02).
        ENDIF.
**********************************************************************
*////////////////////////////////////////////////////////////////////////////////
        IF it_prod54302 IS NOT INITIAL.
          SELECT material,                         "#EC CI_NO_TRANSFORM
                 plant,
                 materialdocument,
                 purchaseorder,
                 purchaseorderitem,
                 batch,
                 quantityinbaseunit
            FROM i_materialdocumentitem_2
            FOR ALL ENTRIES IN @it_prod54302
            WHERE purchaseorder IN @so_po
            AND material = @it_prod54302-product
            AND goodsmovementtype = '101'
            AND batch IN @so_parbatch
            AND plant IN @so_werks
            INTO TABLE @DATA(it_matitem54302).
        ENDIF.
*////////////////////////////////////////////////////////////////////////////////

        IF it_matitem02 IS NOT INITIAL.
          SELECT product,                          "#EC CI_NO_TRANSFORM
                 productdescription
             FROM i_productdescription_2
             FOR ALL ENTRIES IN @it_matitem02
             WHERE product = @it_matitem02-material
             INTO TABLE @DATA(it_proddesc02).

          SELECT product,                          "#EC CI_NO_TRANSFORM
                 producttype
            FROM i_product
            FOR ALL ENTRIES IN @it_matitem02
            WHERE product = @it_matitem02-material
            INTO TABLE @DATA(it_parprodtype02).
        ENDIF.

        IF it_ord02 IS NOT INITIAL.
          SELECT material,                         "#EC CI_NO_TRANSFORM
                 plant,
                 materialdocument,
                 orderid,
                 orderitem,
                 batch,
                 totalgoodsmvtamtincccrcy,
                 quantityinbaseunit
            FROM i_materialdocumentitem_2
            FOR ALL ENTRIES IN @it_ord02
            WHERE orderid = @it_ord02-orderid
            AND plant = @it_ord02-plant
            AND goodsmovementtype = '261'
            AND batch IN @so_combatch
            INTO TABLE @DATA(it_mat26102).

        ENDIF.
*////////////////////////////////////////////////////////////////////////////////
        IF it_matitem54302 IS NOT INITIAL.
          SELECT product,                          "#EC CI_NO_TRANSFORM
                 productdescription
             FROM i_productdescription_2
             FOR ALL ENTRIES IN @it_matitem54302
             WHERE product = @it_matitem54302-material
             INTO TABLE @DATA(it_proddesc54302).

          SELECT product,                          "#EC CI_NO_TRANSFORM
                 producttype
            FROM i_product
            FOR ALL ENTRIES IN @it_matitem54302
            WHERE product = @it_matitem54302-material
            INTO TABLE @DATA(it_parprodtype54302).
        ENDIF.

        IF it_purord02 IS NOT INITIAL.
          SELECT material, "#EC CI_NO_TRANSFORM "#EC CI_FAE_NO_LINES_OK
                 plant,
                 materialdocument,
                 purchaseorder,
                 purchaseorderitem,
                 batch,
                 totalgoodsmvtamtincccrcy,
                 quantityinbaseunit
            FROM i_materialdocumentitem_2
            FOR ALL ENTRIES IN @it_matitem54302
            WHERE purchaseorder = @it_matitem54302-purchaseorder
            AND plant = @it_matitem54302-plant
            AND goodsmovementtype = '543'
            AND batch IN @so_combatch
            INTO TABLE @DATA(it_mat54302).

        ENDIF.
*////////////////////////////////////////////////////////////////////////////////


        IF it_mat26102 IS NOT INITIAL.

          SELECT product,                          "#EC CI_NO_TRANSFORM
                 productdescription
            FROM i_productdescription_2
            FOR ALL ENTRIES IN @it_mat26102
            WHERE product = @it_mat26102-material
            INTO TABLE @DATA(it_compdesc02).

          SELECT product,                          "#EC CI_NO_TRANSFORM
                 producttype
            FROM i_product
            FOR ALL ENTRIES IN @it_mat26102
            WHERE product = @it_mat26102-material
            INTO TABLE @DATA(it_ptype2).

        ENDIF.
*////////////////////////////////////////////////////////////////////////////////
        IF it_mat54302 IS NOT INITIAL.

          SELECT product,                          "#EC CI_NO_TRANSFORM
                 productdescription
            FROM i_productdescription_2
            FOR ALL ENTRIES IN @it_mat54302
            WHERE product = @it_mat54302-material
            INTO TABLE @DATA(it_compdesc54302).

          SELECT product,                          "#EC CI_NO_TRANSFORM
                 producttype
            FROM i_product
            FOR ALL ENTRIES IN @it_mat54302
            WHERE product = @it_mat54302-material
            INTO TABLE @DATA(it_ptype54302).

        ENDIF.
*////////////////////////////////////////////////////////////////////////////////

*************************************Query for Child Component Level 4*************************************

        IF it_mat26102 IS NOT INITIAL.
          SELECT material,                         "#EC CI_NO_TRANSFORM
                   plant,
                   materialdocument,
                   orderid,
                   orderitem,
                   batch,
                   quantityinbaseunit
              FROM i_materialdocumentitem_2
              FOR ALL ENTRIES IN @it_mat26102
              WHERE batch = @it_mat26102-batch
              AND goodsmovementtype = '261'
              AND plant IN @so_werks
              INTO TABLE @DATA(it_matitem_03).
        ENDIF.
*////////////////////////////////////////////////////////////////////////////////
        IF it_mat54302 IS NOT INITIAL.
          SELECT material,                         "#EC CI_NO_TRANSFORM
                 plant,
                 materialdocument,
                 purchaseorder,
                 purchaseorderitem,
                 batch,
                 quantityinbaseunit
             FROM i_materialdocumentitem_2
             FOR ALL ENTRIES IN @it_mat54302
             WHERE batch = @it_mat54302-batch
             AND goodsmovementtype = '543'
             AND plant IN @so_werks
             INTO TABLE @DATA(it_matitem543_03).
        ENDIF.
*////////////////////////////////////////////////////////////////////////////////

        IF it_matitem_03 IS NOT INITIAL.
          SELECT product                           "#EC CI_NO_TRANSFORM
            FROM i_product
            FOR ALL ENTRIES IN @it_matitem_03
            WHERE product = @it_matitem_03-material
            AND producttype IN ( 'HALB' , 'ZASS' )
            INTO TABLE @DATA(it_prod03).

          LOOP AT it_matitem_03 INTO DATA(wa_item2).

            READ TABLE it_prod03 INTO DATA(wa_pprod2)
                 WITH KEY product = wa_item2-material.

            IF sy-subrc <> 0.
              DELETE it_matitem_03 WHERE material = wa_item2-material.
            ENDIF.

          ENDLOOP.

          SELECT product                           "#EC CI_NO_TRANSFORM
            FROM i_product
            FOR ALL ENTRIES IN @it_matitem_03
            WHERE product = @it_matitem_03-material
            AND producttype NOT IN ( 'HALB', 'ZASS' )
            INTO TABLE @DATA(it_prod_03).
        ENDIF.
*////////////////////////////////////////////////////////////////////////////////
        IF it_matitem543_03 IS NOT INITIAL.
          SELECT product                           "#EC CI_NO_TRANSFORM
            FROM i_product
            FOR ALL ENTRIES IN @it_matitem543_03
            WHERE product = @it_matitem543_03-material
            AND producttype IN ( 'HALB' , 'ZASS' )
            INTO TABLE @DATA(it_prod54303).

          SELECT product                           "#EC CI_NO_TRANSFORM
            FROM i_product
            FOR ALL ENTRIES IN @it_matitem543_03
            WHERE product = @it_matitem543_03-material
            AND producttype NOT IN ( 'HALB', 'ZASS' )
            INTO TABLE @DATA(it_prod543_03).
        ENDIF.
*////////////////////////////////////////////////////////////////////////////////
        IF it_matitem_03 IS NOT INITIAL.
          SELECT material,                         "#EC CI_NO_TRANSFORM
                 plant,
                 materialdocument,
                 orderid,
                 orderitem,
                 batch,
                 quantityinbaseunit
            FROM i_materialdocumentitem_2
            FOR ALL ENTRIES IN @it_matitem_03
*            WHERE orderid = @it_matitem_03-orderid
            WHERE material = @it_matitem_03-material
            AND goodsmovementtype = '101'
            AND batch = @it_matitem_03-batch
            AND plant = @it_matitem_03-plant
            INTO TABLE @DATA(it_matitem03).
        ENDIF.

******************************************************************************************
        IF it_matitem03 IS NOT INITIAL.
          SELECT material,                         "#EC CI_NO_TRANSFORM
                 plant,
                 orderid,
                 orderitem,
                 batch,
                 goodsmovementrefdoctype
            FROM i_materialdocumentitem_2
            FOR ALL ENTRIES IN @it_matitem03
            WHERE material = @it_matitem03-material
            AND batch = @it_matitem03-batch
            AND plant = @it_matitem03-plant
            AND goodsmovementrefdoctype = 'F'
            INTO TABLE @DATA(it_ord03).

          SELECT material,                         "#EC CI_NO_TRANSFORM
                 plant,
                 purchaseorder,
                 purchaseorderitem,
                 batch,
                 goodsmovementrefdoctype
            FROM i_materialdocumentitem_2
            FOR ALL ENTRIES IN @it_matitem03
            WHERE material = @it_matitem03-material
            AND batch = @it_matitem03-batch
            AND plant = @it_matitem03-plant
            AND goodsmovementrefdoctype = 'B'
            INTO TABLE @DATA(it_purord03).
        ENDIF.
**********************************************************************
*////////////////////////////////////////////////////////////////////////////////
        IF it_prod54303 IS NOT INITIAL.
          SELECT material,                         "#EC CI_NO_TRANSFORM
                 plant,
                 materialdocument,
                 purchaseorder,
                 purchaseorderitem,
                 batch,
                 quantityinbaseunit
            FROM i_materialdocumentitem_2
            FOR ALL ENTRIES IN @it_prod54303
            WHERE purchaseorder IN @so_po
            AND material = @it_prod54303-product
            AND goodsmovementtype = '101'
            AND batch IN @so_parbatch
            AND plant IN @so_werks
            INTO TABLE @DATA(it_matitem54303).
        ENDIF.
*////////////////////////////////////////////////////////////////////////////////

        IF it_matitem03 IS NOT INITIAL.
          SELECT product,                          "#EC CI_NO_TRANSFORM
                 productdescription
             FROM i_productdescription_2
             FOR ALL ENTRIES IN @it_matitem03
             WHERE product = @it_matitem03-material
             INTO TABLE @DATA(it_proddesc03).

          SELECT product,                          "#EC CI_NO_TRANSFORM
                 producttype
            FROM i_product
            FOR ALL ENTRIES IN @it_matitem03
            WHERE product = @it_matitem03-material
            INTO TABLE @DATA(it_parprodtype03).
        ENDIF.

        IF it_ord03 IS NOT INITIAL.
          SELECT material, "#EC CI_NO_TRANSFORM  "#EC CI_FAE_NO_LINES_OK
                 plant,
                 materialdocument,
                 orderid,
                 orderitem,
                 batch,
                 totalgoodsmvtamtincccrcy,
                 quantityinbaseunit
            FROM i_materialdocumentitem_2
            FOR ALL ENTRIES IN @it_matitem03
            WHERE orderid = @it_matitem03-orderid
            AND plant = @it_matitem03-plant
            AND goodsmovementtype = '261'
            AND batch IN @so_combatch
            INTO TABLE @DATA(it_mat26103).

        ENDIF.
*////////////////////////////////////////////////////////////////////////////////
        IF it_matitem54303 IS NOT INITIAL.
          SELECT product,                          "#EC CI_NO_TRANSFORM
                 productdescription
             FROM i_productdescription_2
             FOR ALL ENTRIES IN @it_matitem54303
             WHERE product = @it_matitem54303-material
             INTO TABLE @DATA(it_proddesc54303).

          SELECT product,                          "#EC CI_NO_TRANSFORM
                 producttype
            FROM i_product
            FOR ALL ENTRIES IN @it_matitem54303
            WHERE product = @it_matitem54303-material
            INTO TABLE @DATA(it_parprodtype54303).
        ENDIF.

        IF it_purord03 IS NOT INITIAL.
          SELECT material, "#EC CI_NO_TRANSFORM "#EC CI_FAE_NO_LINES_OK
                 plant,
                 materialdocument,
                 purchaseorder,
                 purchaseorderitem,
                 batch,
                 totalgoodsmvtamtincccrcy,
                 quantityinbaseunit
            FROM i_materialdocumentitem_2
            FOR ALL ENTRIES IN @it_matitem54303
            WHERE purchaseorder = @it_matitem54303-purchaseorder
            AND plant = @it_matitem54303-plant
            AND goodsmovementtype = '543'
            AND batch IN @so_combatch
            INTO TABLE @DATA(it_mat54303).

        ENDIF.
*////////////////////////////////////////////////////////////////////////////////

        IF it_mat26103 IS NOT INITIAL.

          SELECT product,                          "#EC CI_NO_TRANSFORM
                 productdescription
            FROM i_productdescription_2
            FOR ALL ENTRIES IN @it_mat26103
            WHERE product = @it_mat26103-material
            INTO TABLE @DATA(it_compdesc03).

          SELECT product,                          "#EC CI_NO_TRANSFORM
                 producttype
            FROM i_product
            FOR ALL ENTRIES IN @it_mat26103
            WHERE product = @it_mat26103-material
            INTO TABLE @DATA(it_ptype3).

        ENDIF.
*////////////////////////////////////////////////////////////////////////////////
        IF it_mat54303 IS NOT INITIAL.

          SELECT product,                          "#EC CI_NO_TRANSFORM
                 productdescription
            FROM i_productdescription_2
            FOR ALL ENTRIES IN @it_mat54303
            WHERE product = @it_mat54303-material
            INTO TABLE @DATA(it_compdesc54303).

          SELECT product,                          "#EC CI_NO_TRANSFORM
                 producttype
            FROM i_product
            FOR ALL ENTRIES IN @it_mat54303
            WHERE product = @it_mat54303-material
            INTO TABLE @DATA(it_ptype54303).

        ENDIF.
*////////////////////////////////////////////////////////////////////////////////

*************************************Query for Child Component Level 5*************************************

        IF it_mat26103 IS NOT INITIAL.
          SELECT material,                         "#EC CI_NO_TRANSFORM
                   plant,
                   materialdocument,
                   orderid,
                   orderitem,
                   batch,
                   quantityinbaseunit
              FROM i_materialdocumentitem_2
              FOR ALL ENTRIES IN @it_mat26103
              WHERE batch = @it_mat26103-batch
              AND goodsmovementtype = '261'
              AND plant IN @so_werks
              INTO TABLE @DATA(it_matitem_04).
        ENDIF.

*////////////////////////////////////////////////////////////////////////////////
        IF it_mat54303 IS NOT INITIAL.
          SELECT material,                         "#EC CI_NO_TRANSFORM
                 plant,
                 materialdocument,
                 purchaseorder,
                 purchaseorderitem,
                 batch,
                 quantityinbaseunit
             FROM i_materialdocumentitem_2
             FOR ALL ENTRIES IN @it_mat54303
             WHERE batch = @it_mat54303-batch
             AND goodsmovementtype = '543'
             AND plant IN @so_werks
             INTO TABLE @DATA(it_matitem543_04).
        ENDIF.
*////////////////////////////////////////////////////////////////////////////////

        IF it_matitem_04 IS NOT INITIAL.
          SELECT product                           "#EC CI_NO_TRANSFORM
            FROM i_product
            FOR ALL ENTRIES IN @it_matitem_04
            WHERE product = @it_matitem_04-material
            AND producttype IN ( 'HALB' , 'ZASS' )
            INTO TABLE @DATA(it_prod04).

          LOOP AT it_matitem_04 INTO DATA(wa_item3).

            READ TABLE it_prod04 INTO DATA(wa_pprod3)
                 WITH KEY product = wa_item3-material.

            IF sy-subrc <> 0.
              DELETE it_matitem_04 WHERE material = wa_item3-material.
            ENDIF.

          ENDLOOP.

          SELECT product                           "#EC CI_NO_TRANSFORM
            FROM i_product
            FOR ALL ENTRIES IN @it_matitem_04
            WHERE product = @it_matitem_04-material
            AND producttype NOT IN ( 'HALB', 'ZASS' )
            INTO TABLE @DATA(it_prod_04).
        ENDIF.
*////////////////////////////////////////////////////////////////////////////////
        IF it_matitem543_04 IS NOT INITIAL.
          SELECT product                           "#EC CI_NO_TRANSFORM
            FROM i_product
            FOR ALL ENTRIES IN @it_matitem543_04
            WHERE product = @it_matitem543_04-material
            AND producttype IN ( 'HALB' , 'ZASS' )
            INTO TABLE @DATA(it_prod54304).

          SELECT product                           "#EC CI_NO_TRANSFORM
            FROM i_product
            FOR ALL ENTRIES IN @it_matitem543_04
            WHERE product = @it_matitem543_04-material
            AND producttype NOT IN ( 'HALB', 'ZASS' )
            INTO TABLE @DATA(it_prod543_04).
        ENDIF.
*////////////////////////////////////////////////////////////////////////////////

        IF it_matitem_04 IS NOT INITIAL.
          SELECT material,                         "#EC CI_NO_TRANSFORM
                 plant,
                 materialdocument,
                 orderid,
                 orderitem,
                 batch,
                 quantityinbaseunit
            FROM i_materialdocumentitem_2
            FOR ALL ENTRIES IN @it_matitem_04
*            WHERE orderid = @it_matitem_04-orderid
            WHERE material = @it_matitem_04-material
            AND goodsmovementtype = '101'
            AND batch = @it_matitem_04-batch
            AND plant = @it_matitem_04-plant
            INTO TABLE @DATA(it_matitem04).
        ENDIF.

******************************************************************************************
        IF it_matitem04 IS NOT INITIAL.
          SELECT material,                         "#EC CI_NO_TRANSFORM
                 plant,
                 orderid,
                 orderitem,
                 batch,
                 goodsmovementrefdoctype
            FROM i_materialdocumentitem_2
            FOR ALL ENTRIES IN @it_matitem04
            WHERE material = @it_matitem04-material
            AND batch = @it_matitem04-batch
            AND plant = @it_matitem04-plant
            AND goodsmovementrefdoctype = 'F'
            INTO TABLE @DATA(it_ord04).

          SELECT material,                         "#EC CI_NO_TRANSFORM
                 plant,
                 purchaseorder,
                 purchaseorderitem,
                 batch,
                 goodsmovementrefdoctype
            FROM i_materialdocumentitem_2
            FOR ALL ENTRIES IN @it_matitem04
            WHERE material = @it_matitem04-material
            AND batch = @it_matitem04-batch
            AND plant = @it_matitem04-plant
            AND goodsmovementrefdoctype = 'B'
            INTO TABLE @DATA(it_purord04).
        ENDIF.
**********************************************************************

*////////////////////////////////////////////////////////////////////////////////
        IF it_prod54304 IS NOT INITIAL.
          SELECT material,                         "#EC CI_NO_TRANSFORM
                 plant,
                 materialdocument,
                 purchaseorder,
                 purchaseorderitem,
                 batch,
                 quantityinbaseunit
            FROM i_materialdocumentitem_2
            FOR ALL ENTRIES IN @it_prod54304
            WHERE purchaseorder IN @so_po
            AND material = @it_prod54304-product
            AND goodsmovementtype = '101'
            AND batch IN @so_parbatch
            AND plant IN @so_werks
            INTO TABLE @DATA(it_matitem54304).
        ENDIF.
*////////////////////////////////////////////////////////////////////////////////

        IF it_matitem04 IS NOT INITIAL.
          SELECT product,                          "#EC CI_NO_TRANSFORM
                 productdescription
             FROM i_productdescription_2
             FOR ALL ENTRIES IN @it_matitem04
             WHERE product = @it_matitem04-material
             INTO TABLE @DATA(it_proddesc04).

          SELECT product,                          "#EC CI_NO_TRANSFORM
                 producttype
            FROM i_product
            FOR ALL ENTRIES IN @it_matitem04
            WHERE product = @it_matitem04-material
            INTO TABLE @DATA(it_parprodtype04).
        ENDIF.

        IF it_ord04 IS NOT INITIAL.
          SELECT material, "#EC CI_NO_TRANSFORM "#EC CI_FAE_NO_LINES_OK
                 plant,
                 materialdocument,
                 orderid,
                 orderitem,
                 batch,
                 totalgoodsmvtamtincccrcy,
                 quantityinbaseunit
            FROM i_materialdocumentitem_2
            FOR ALL ENTRIES IN @it_matitem04
            WHERE orderid = @it_matitem04-orderid
            AND plant = @it_matitem04-plant
            AND goodsmovementtype = '261'
            AND batch IN @so_combatch
            INTO TABLE @DATA(it_mat26104).

        ENDIF.
*////////////////////////////////////////////////////////////////////////////////
        IF it_matitem54304 IS NOT INITIAL.
          SELECT product,                          "#EC CI_NO_TRANSFORM
                 productdescription
             FROM i_productdescription_2
             FOR ALL ENTRIES IN @it_matitem54304
             WHERE product = @it_matitem54304-material
             INTO TABLE @DATA(it_proddesc54304).

          SELECT product,                          "#EC CI_NO_TRANSFORM
                 producttype
            FROM i_product
            FOR ALL ENTRIES IN @it_matitem54304
            WHERE product = @it_matitem54304-material
            INTO TABLE @DATA(it_parprodtype54304).
        ENDIF.

        IF it_purord04 IS NOT INITIAL.
          SELECT material, "#EC CI_NO_TRANSFORM "#EC CI_FAE_NO_LINES_OK
                 plant,
                 materialdocument,
                 purchaseorder,
                 purchaseorderitem,
                 batch,
                 totalgoodsmvtamtincccrcy,
                 quantityinbaseunit
            FROM i_materialdocumentitem_2
            FOR ALL ENTRIES IN @it_matitem54304
            WHERE purchaseorder = @it_matitem54304-purchaseorder
            AND plant = @it_matitem54304-plant
            AND goodsmovementtype = '543'
            AND batch IN @so_combatch
            INTO TABLE @DATA(it_mat54304).

        ENDIF.
*////////////////////////////////////////////////////////////////////////////////

        IF it_mat26104 IS NOT INITIAL.

          SELECT product,                          "#EC CI_NO_TRANSFORM
                 productdescription
            FROM i_productdescription_2
            FOR ALL ENTRIES IN @it_mat26104
            WHERE product = @it_mat26104-material
            INTO TABLE @DATA(it_compdesc04).

          SELECT product,                          "#EC CI_NO_TRANSFORM
                 producttype
            FROM i_product
            FOR ALL ENTRIES IN @it_mat26104
            WHERE product = @it_mat26104-material
            INTO TABLE @DATA(it_ptype4).

        ENDIF.
*////////////////////////////////////////////////////////////////////////////////
        IF it_mat54304 IS NOT INITIAL.

          SELECT product,                          "#EC CI_NO_TRANSFORM
                 productdescription
            FROM i_productdescription_2
            FOR ALL ENTRIES IN @it_mat54304
            WHERE product = @it_mat54304-material
            INTO TABLE @DATA(it_compdesc54304).

          SELECT product,                          "#EC CI_NO_TRANSFORM
                 producttype
            FROM i_product
            FOR ALL ENTRIES IN @it_mat54304
            WHERE product = @it_mat54304-material
            INTO TABLE @DATA(it_ptype54304).

        ENDIF.
*////////////////////////////////////////////////////////////////////////////////

*************************************Query for Child Component Level 6*************************************

        IF it_mat26104 IS NOT INITIAL.
          SELECT material,                         "#EC CI_NO_TRANSFORM
                   plant,
                   materialdocument,
                   orderid,
                   orderitem,
                   batch,
                   quantityinbaseunit
              FROM i_materialdocumentitem_2
              FOR ALL ENTRIES IN @it_mat26104
              WHERE batch = @it_mat26104-batch
              AND goodsmovementtype = '261'
              AND plant IN @so_werks
              INTO TABLE @DATA(it_matitem_05).
        ENDIF.

*////////////////////////////////////////////////////////////////////////////////
        IF it_mat54304 IS NOT INITIAL.
          SELECT material,                         "#EC CI_NO_TRANSFORM
                 plant,
                 materialdocument,
                 purchaseorder,
                 purchaseorderitem,
                 batch,
                 quantityinbaseunit
             FROM i_materialdocumentitem_2
             FOR ALL ENTRIES IN @it_mat54304
             WHERE batch = @it_mat54304-batch
             AND goodsmovementtype = '543'
             AND plant IN @so_werks
             INTO TABLE @DATA(it_matitem543_05).
        ENDIF.
*////////////////////////////////////////////////////////////////////////////////

        IF it_matitem_05 IS NOT INITIAL.
          SELECT product                           "#EC CI_NO_TRANSFORM
            FROM i_product
            FOR ALL ENTRIES IN @it_matitem_05
            WHERE product = @it_matitem_05-material
            AND producttype IN ( 'HALB' , 'ZASS' )
            INTO TABLE @DATA(it_prod05).

          LOOP AT it_matitem_05 INTO DATA(wa_item4).

            READ TABLE it_prod05 INTO DATA(wa_pprod4)
                 WITH KEY product = wa_item4-material.

            IF sy-subrc <> 0.
              DELETE it_matitem_05 WHERE material = wa_item4-material.
            ENDIF.

          ENDLOOP.

          SELECT product                           "#EC CI_NO_TRANSFORM
            FROM i_product
            FOR ALL ENTRIES IN @it_matitem_05
            WHERE product = @it_matitem_05-material
            AND producttype NOT IN ( 'HALB', 'ZASS' )
            INTO TABLE @DATA(it_prod_05).
        ENDIF.
*////////////////////////////////////////////////////////////////////////////////
        IF it_matitem543_05 IS NOT INITIAL.
          SELECT product                           "#EC CI_NO_TRANSFORM
            FROM i_product
            FOR ALL ENTRIES IN @it_matitem543_05
            WHERE product = @it_matitem543_05-material
            AND producttype IN ( 'HALB' , 'ZASS' )
            INTO TABLE @DATA(it_prod54305).

          SELECT product                           "#EC CI_NO_TRANSFORM
            FROM i_product
            FOR ALL ENTRIES IN @it_matitem543_05
            WHERE product = @it_matitem543_05-material
            AND producttype NOT IN ( 'HALB', 'ZASS' )
            INTO TABLE @DATA(it_prod543_05).
        ENDIF.
*////////////////////////////////////////////////////////////////////////////////

        IF it_matitem_05 IS NOT INITIAL.
          SELECT material,                         "#EC CI_NO_TRANSFORM
                 plant,
                 materialdocument,
                 orderid,
                 orderitem,
                 batch,
                 quantityinbaseunit
            FROM i_materialdocumentitem_2
            FOR ALL ENTRIES IN @it_matitem_05
*            WHERE orderid = @it_matitem_05-orderid
            WHERE material = @it_matitem_05-material
            AND goodsmovementtype = '101'
            AND batch = @it_matitem_05-batch
            AND plant = @it_matitem_05-plant
            INTO TABLE @DATA(it_matitem05).
        ENDIF.

******************************************************************************************
        IF it_matitem05 IS NOT INITIAL.
          SELECT material,                         "#EC CI_NO_TRANSFORM
                 plant,
                 orderid,
                 orderitem,
                 batch,
                 goodsmovementrefdoctype
            FROM i_materialdocumentitem_2
            FOR ALL ENTRIES IN @it_matitem05
            WHERE material = @it_matitem05-material
            AND batch = @it_matitem05-batch
            AND plant = @it_matitem05-plant
            AND goodsmovementrefdoctype = 'F'
            INTO TABLE @DATA(it_ord05).

          SELECT material,                         "#EC CI_NO_TRANSFORM
                 plant,
                 purchaseorder,
                 purchaseorderitem,
                 batch,
                 goodsmovementrefdoctype
            FROM i_materialdocumentitem_2
            FOR ALL ENTRIES IN @it_matitem05
            WHERE material = @it_matitem05-material
            AND batch = @it_matitem05-batch
            AND plant = @it_matitem05-plant
            AND goodsmovementrefdoctype = 'B'
            INTO TABLE @DATA(it_purord05).
        ENDIF.
**********************************************************************

*////////////////////////////////////////////////////////////////////////////////
        IF it_prod54304 IS NOT INITIAL.
          SELECT material, "#EC CI_NO_TRANSFORM "#EC CI_FAE_NO_LINES_OK
                 plant,
                 materialdocument,
                 purchaseorder,
                 purchaseorderitem,
                 batch,
                 quantityinbaseunit
            FROM i_materialdocumentitem_2
            FOR ALL ENTRIES IN @it_prod54305
            WHERE purchaseorder IN @so_po
            AND material = @it_prod54305-product
            AND goodsmovementtype = '101'
            AND batch IN @so_parbatch
            AND plant IN @so_werks
            INTO TABLE @DATA(it_matitem54305).
        ENDIF.
*////////////////////////////////////////////////////////////////////////////////

        IF it_matitem04 IS NOT INITIAL.
          SELECT product,  "#EC CI_NO_TRANSFORM "#EC CI_FAE_NO_LINES_OK
                 productdescription
             FROM i_productdescription_2
             FOR ALL ENTRIES IN @it_matitem05
             WHERE product = @it_matitem05-material
             INTO TABLE @DATA(it_proddesc05).

          SELECT product,  "#EC CI_NO_TRANSFORM "#EC CI_FAE_NO_LINES_OK
                 producttype
            FROM i_product
            FOR ALL ENTRIES IN @it_matitem05
            WHERE product = @it_matitem05-material
            INTO TABLE @DATA(it_parprodtype05).
        ENDIF.

        IF it_ord05 IS NOT INITIAL.
          SELECT material, "#EC CI_NO_TRANSFORM "#EC CI_FAE_NO_LINES_OK
                 plant,
                 materialdocument,
                 orderid,
                 orderitem,
                 batch,
                 totalgoodsmvtamtincccrcy,
                 quantityinbaseunit
            FROM i_materialdocumentitem_2
            FOR ALL ENTRIES IN @it_matitem05
            WHERE orderid = @it_matitem05-orderid
            AND plant = @it_matitem05-plant
            AND goodsmovementtype = '261'
            AND batch IN @so_combatch
            INTO TABLE @DATA(it_mat26105).

        ENDIF.
*////////////////////////////////////////////////////////////////////////////////
        IF it_matitem54305 IS NOT INITIAL.
          SELECT product,                          "#EC CI_NO_TRANSFORM
                 productdescription
             FROM i_productdescription_2
             FOR ALL ENTRIES IN @it_matitem54305
             WHERE product = @it_matitem54305-material
             INTO TABLE @DATA(it_proddesc54305).

          SELECT product,                          "#EC CI_NO_TRANSFORM
                 producttype
            FROM i_product
            FOR ALL ENTRIES IN @it_matitem54305
            WHERE product = @it_matitem54305-material
            INTO TABLE @DATA(it_parprodtype54305).
        ENDIF.

        IF it_purord05 IS NOT INITIAL.
          SELECT material, "#EC CI_NO_TRANSFORM "#EC CI_FAE_NO_LINES_OK
                 plant,
                 materialdocument,
                 purchaseorder,
                 purchaseorderitem,
                 batch,
                 totalgoodsmvtamtincccrcy,
                 quantityinbaseunit
            FROM i_materialdocumentitem_2
            FOR ALL ENTRIES IN @it_matitem54305
            WHERE purchaseorder = @it_matitem54305-purchaseorder
            AND plant = @it_matitem54305-plant
            AND goodsmovementtype = '543'
            AND batch IN @so_combatch
            INTO TABLE @DATA(it_mat54305).

        ENDIF.
*////////////////////////////////////////////////////////////////////////////////

        IF it_mat26105 IS NOT INITIAL.

          SELECT product,                          "#EC CI_NO_TRANSFORM
                 productdescription
            FROM i_productdescription_2
            FOR ALL ENTRIES IN @it_mat26105
            WHERE product = @it_mat26105-material
            INTO TABLE @DATA(it_compdesc05).

          SELECT product,                          "#EC CI_NO_TRANSFORM
                 producttype
            FROM i_product
            FOR ALL ENTRIES IN @it_mat26105
            WHERE product = @it_mat26105-material
            INTO TABLE @DATA(it_ptype5).

        ENDIF.
*////////////////////////////////////////////////////////////////////////////////
        IF it_mat54305 IS NOT INITIAL.

          SELECT product,                          "#EC CI_NO_TRANSFORM
                 productdescription
            FROM i_productdescription_2
            FOR ALL ENTRIES IN @it_mat54305
            WHERE product = @it_mat54305-material
            INTO TABLE @DATA(it_compdesc54305).

          SELECT product,                          "#EC CI_NO_TRANSFORM
                 producttype
            FROM i_product
            FOR ALL ENTRIES IN @it_mat54305
            WHERE product = @it_mat54305-material
            INTO TABLE @DATA(it_ptype54305).


        ENDIF.
*////////////////////////////////////////////////////////////////////////////////
*************************************Level 1*************************************
        DATA lv_comp TYPE matnr.
        DATA lv_comp01 TYPE matnr.
        DATA lv_prodtype TYPE mtart.

        DATA: gv_fg_mat    TYPE zbom_exp-parentmat,
              gv_mat_desc  TYPE zbom_exp-parentmatdesc,
              gv_prod_ord  TYPE zbom_exp-prodord,
              gv_pur_ord   TYPE zbom_exp-purord,
              gv_mat_qty   TYPE zbom_exp-parentmatqty,
              gv_mat_batch TYPE zbom_exp-parentmatbatch,
              gv_plant     TYPE zbom_exp-plant,
              gv_alt_bom   TYPE zbom_exp-alterbom.


        LOOP AT it_matitem INTO DATA(wa_matitem).
          READ TABLE it_proddesc INTO DATA(wa_proddesc) WITH KEY product = wa_matitem-material.
          READ TABLE it_parprodtype INTO DATA(wa_parprodtype) WITH KEY product = wa_matitem-material.
          LOOP AT it_porder INTO DATA(wa_porder) WHERE productionorder = wa_matitem-orderid.
            IF it_ord IS NOT INITIAL.
              READ TABLE it_ord INTO DATA(wa_ord) WITH KEY material = wa_matitem-material
                                                             plant    = wa_matitem-plant
                                                             batch = wa_matitem-batch
                                                           goodsmovementrefdoctype = 'F'.
              LOOP AT it_mat261 INTO DATA(wa_mat261) WHERE orderid = wa_ord-orderid.
                READ TABLE it_compdesc INTO DATA(wa_compdesc) WITH KEY product = wa_mat261-material.
                READ TABLE it_parprodtype_01 INTO DATA(wa_parprodtype_01) WITH KEY product = wa_mat261-material.

                lv_comp = wa_mat261-material.
                lv_comp01 = wa_matitem-material.
                lv_prodtype = wa_parprodtype_01-producttype.

                gv_fg_mat = wa_matitem-material.
                gv_mat_desc = wa_proddesc-productdescription.
                gv_prod_ord = wa_matitem-orderid.
                gv_mat_qty = wa_matitem-quantityinbaseunit.
                gv_mat_batch = wa_matitem-batch.
                gv_plant = wa_matitem-plant.
                gv_alt_bom = wa_porder-billofmaterialvariant.

                IF lv_comp01 CP 'F*'.
                  wa_final-parentmat = wa_matitem-material.
                  wa_final-parentmatdocno = wa_matitem-materialdocument.
                  wa_final-plant = wa_matitem-plant.
                  wa_final-parentmatbatch = wa_matitem-batch.
                  wa_final-prodord = wa_matitem-orderid.
                  wa_final-parentmatqty = wa_matitem-quantityinbaseunit.
                  wa_final-parentmatdesc = wa_proddesc-productdescription.
                  wa_final-parentmattype = wa_parprodtype-producttype.
                  wa_final-alterbom = wa_porder-billofmaterialvariant.
                ENDIF.
*              IF lv_comp CP 'R*' OR lv_comp CP 'B*'.
                IF lv_prodtype = 'ROH' OR lv_prodtype = 'ZIMP' OR lv_prodtype = 'ZBOP'.
                  wa_final-componant = wa_mat261-material.
                  wa_final-compmatdocno = wa_mat261-materialdocument.
                  wa_final-compbatch = wa_mat261-batch.
                  wa_final-compqty = wa_mat261-quantityinbaseunit.
                  wa_final-componantdesc = wa_compdesc-productdescription.
                  wa_final-price = wa_mat261-totalgoodsmvtamtincccrcy / wa_mat261-quantityinbaseunit.
                ENDIF.

                wa_final-level1 = '1'.

                APPEND: wa_final TO lt_final.
                CLEAR: wa_final, wa_mat261, wa_compdesc, lv_comp.

              ENDLOOP.
            ENDIF.

            IF it_purord IS NOT INITIAL.
              READ TABLE it_purord INTO DATA(wa_purord) WITH KEY material = wa_matitem-material
                                                             plant    = wa_matitem-plant
                                                             goodsmovementrefdoctype = 'B'.
              LOOP AT it_mat543 INTO DATA(wa_mat543) WHERE purchaseorder = wa_purord-purchaseorder.
                READ TABLE it_compdescpo INTO DATA(wa_compdescpo) WITH KEY product = wa_mat543-material.
                READ TABLE it_parprodtypepo_01 INTO DATA(wa_parprodtypepo_01) WITH KEY product = wa_mat543-material.

                lv_comp = wa_mat543-material.
                lv_comp01 = wa_matitem-material.
                lv_prodtype = wa_parprodtypepo_01-producttype.

                gv_fg_mat = wa_matitem-material.
                gv_mat_desc = wa_proddesc-productdescription.
                gv_prod_ord = wa_matitem-orderid.
                gv_mat_qty = wa_matitem-quantityinbaseunit.
                gv_mat_batch = wa_matitem-batch.
                gv_plant = wa_matitem-plant.
                gv_alt_bom = wa_porder-billofmaterialvariant.


                IF lv_comp01 CP 'F*'.
                  wa_final-parentmat = wa_matitem-material.
                  wa_final-parentmatdocno = wa_matitem-materialdocument.
                  wa_final-plant = wa_matitem-plant.
                  wa_final-parentmatbatch = wa_matitem-batch.
                  wa_final-prodord = wa_matitem-orderid.
                  wa_final-parentmatqty = wa_matitem-quantityinbaseunit.
                  wa_final-parentmatdesc = wa_proddesc-productdescription.
                  wa_final-parentmattype = wa_parprodtype-producttype.
                  wa_final-alterbom = wa_porder-billofmaterialvariant.
                ENDIF.
*              IF lv_comp CP 'R*' OR lv_comp CP 'B*'.
                IF lv_prodtype = 'ROH' OR lv_prodtype = 'ZIMP' OR lv_prodtype = 'ZBOP'.
                  wa_final-componant = wa_mat261-material.
                  wa_final-compmatdocno = wa_mat261-materialdocument.
                  wa_final-compbatch = wa_mat261-batch.
                  wa_final-compqty = wa_mat261-quantityinbaseunit.
                  wa_final-componantdesc = wa_compdesc-productdescription.
                  wa_final-price = wa_mat261-totalgoodsmvtamtincccrcy / wa_mat261-quantityinbaseunit.
                ENDIF.

                wa_final-level1 = '1'.

                APPEND: wa_final TO lt_final.
                CLEAR: wa_final, wa_mat261, wa_compdesc, lv_comp.

              ENDLOOP.
            ENDIF.

            CLEAR: wa_porder.
          ENDLOOP.
          CLEAR: wa_matitem, it_proddesc, it_parprodtype.

        ENDLOOP.

*************************************Level 2*************************************
        IF it_matitem01 IS NOT INITIAL.
          LOOP AT it_matitem01 INTO DATA(wa_matitem01).
            READ TABLE it_proddesc01 INTO DATA(wa_proddesc01) WITH KEY product = wa_matitem01-material.
            READ TABLE it_parprodtype01 INTO DATA(wa_parprodtype01) WITH KEY product = wa_matitem01-material.
            IF it_ord01 IS NOT INITIAL.
              READ TABLE it_ord01 INTO DATA(wa_ord01) WITH KEY material = wa_matitem01-material
                                                               plant    = wa_matitem01-plant
                                                               batch = wa_matitem01-batch
                                                             goodsmovementrefdoctype = 'F'.
              LOOP AT it_mat26101 INTO DATA(wa_mat26101) WHERE orderid = wa_ord01-orderid.
                READ TABLE it_compdesc01 INTO DATA(wa_compdesc01) WITH KEY product = wa_mat26101-material.
                READ TABLE it_ptype1 INTO DATA(wa_ptype1) WITH KEY product = wa_mat26101-material.

                lv_comp = wa_mat26101-material.
                lv_prodtype = wa_ptype1-producttype.

                wa_final-parentmat = gv_fg_mat.
                wa_final-parentmatdesc = gv_mat_desc.
                wa_final-prodord = gv_prod_ord.
                wa_final-parentmatqty = gv_mat_qty.
                wa_final-parentmatbatch = gv_mat_batch.
                wa_final-plant = gv_plant.
                wa_final-alterbom = gv_alt_bom.

*              IF lv_comp CP 'R*' OR lv_comp CP 'B*'.
                IF lv_prodtype = 'ROH' OR lv_prodtype = 'ZIMP' OR lv_prodtype = 'ZBOP'.
                  wa_final-componant = wa_mat26101-material.
                  wa_final-compmatdocno = wa_mat26101-materialdocument.
                  wa_final-compbatch = wa_mat26101-batch.
                  wa_final-compqty = wa_mat26101-quantityinbaseunit.
                  wa_final-componantdesc = wa_compdesc01-productdescription.
                  wa_final-price = wa_mat26101-totalgoodsmvtamtincccrcy / wa_mat26101-quantityinbaseunit.
                ENDIF.
                wa_final-level1 = '2'.

                APPEND: wa_final TO lt_final.
                CLEAR: wa_final, wa_mat26101, wa_compdesc01, wa_ptype1.

              ENDLOOP.
              CLEAR :wa_ord01.
*              CLEAR: wa_matitem01, it_proddesc01, it_parprodtype01, wa_ord01.
            ENDIF.

            IF it_purord01 IS NOT INITIAL.
              READ TABLE it_purord01 INTO DATA(wa_purord01) WITH KEY material = wa_matitem01-material
                                                               plant    = wa_matitem01-plant
                                                             goodsmovementrefdoctype = 'B'.
              LOOP AT it_mat54301 INTO DATA(wa_mat54301) WHERE purchaseorder = wa_purord01-purchaseorder.
                READ TABLE it_compdesc54301 INTO DATA(wa_compdesc54301) WITH KEY product = wa_mat54301-material.
                READ TABLE it_ptype54301 INTO DATA(wa_ptype54301) WITH KEY product = wa_mat54301-material.

                lv_comp = wa_mat54301-material.
                lv_prodtype = wa_ptype54301-producttype.

                wa_final-parentmat = gv_fg_mat.
                wa_final-parentmatdesc = gv_mat_desc.
                wa_final-prodord = gv_prod_ord.
                wa_final-parentmatqty = gv_mat_qty.
                wa_final-parentmatbatch = gv_mat_batch.
                wa_final-plant = gv_plant.
                wa_final-alterbom = gv_alt_bom.

*              IF lv_comp CP 'R*' OR lv_comp CP 'B*'.
                IF lv_prodtype = 'ROH' OR lv_prodtype = 'ZIMP' OR lv_prodtype = 'ZBOP'.
                  wa_final-componant = wa_mat54301-material.
                  wa_final-compmatdocno = wa_mat54301-materialdocument.
                  wa_final-compbatch = wa_mat54301-batch.
                  wa_final-compqty = wa_mat54301-quantityinbaseunit.
                  wa_final-componantdesc = wa_compdesc54301-productdescription.
                  wa_final-price = wa_mat54301-totalgoodsmvtamtincccrcy / wa_mat54301-quantityinbaseunit.
                ENDIF.
                wa_final-level1 = '2'.

                APPEND: wa_final TO lt_final.
                CLEAR: wa_final, wa_mat54301, wa_compdesc54301, wa_ptype54301.
              ENDLOOP.
            ENDIF.
            CLEAR: wa_matitem01, it_proddesc01, it_parprodtype01.
          ENDLOOP.
        ENDIF.

*************************************Level 3*************************************
        IF it_matitem02 IS NOT INITIAL.
          LOOP AT it_matitem02 INTO DATA(wa_matitem02).
            READ TABLE it_proddesc02 INTO DATA(wa_proddesc02) WITH KEY product = wa_matitem02-material.
            READ TABLE it_parprodtype02 INTO DATA(wa_parprodtype02) WITH KEY product = wa_matitem02-material.
            READ TABLE it_ord02 INTO DATA(wa_ord02) WITH KEY material = wa_matitem02-material
                                                             plant    = wa_matitem02-plant
                                                             batch = wa_matitem02-batch
                                                           goodsmovementrefdoctype = 'F'.
            LOOP AT it_mat26102 INTO DATA(wa_mat26102) WHERE orderid = wa_ord02-orderid.
              READ TABLE it_compdesc02 INTO DATA(wa_compdesc02) WITH KEY product = wa_mat26102-material.
              READ TABLE it_ptype2 INTO DATA(wa_ptype2) WITH KEY product = wa_mat26102-material.

              lv_comp = wa_mat26102-material.
              lv_prodtype = wa_ptype2-producttype.

              wa_final-parentmat = gv_fg_mat.
              wa_final-parentmatdesc = gv_mat_desc.
              wa_final-prodord = gv_prod_ord.
              wa_final-parentmatqty = gv_mat_qty.
              wa_final-parentmatbatch = gv_mat_batch.
              wa_final-plant = gv_plant.
              wa_final-alterbom = gv_alt_bom.

*              IF lv_comp CP 'R*' OR lv_comp CP 'B*'.
              IF lv_prodtype = 'ROH' OR lv_prodtype = 'ZIMP' OR lv_prodtype = 'ZBOP'.
                wa_final-componant = wa_mat26102-material.
                wa_final-compmatdocno = wa_mat26102-materialdocument.
                wa_final-compbatch = wa_mat26102-batch.
                wa_final-compqty = wa_mat26102-quantityinbaseunit.
                wa_final-componantdesc = wa_compdesc02-productdescription.
                wa_final-price = wa_mat26102-totalgoodsmvtamtincccrcy / wa_mat26102-quantityinbaseunit.
              ENDIF.

              wa_final-level1 = '3'.

              APPEND: wa_final TO lt_final.
              CLEAR: wa_final, wa_mat26102, wa_compdesc02, wa_ptype2.

            ENDLOOP.
            CLEAR: wa_matitem02, it_proddesc02, it_parprodtype02.

          ENDLOOP.
        ENDIF.

*************************************Level 4*************************************
        IF it_matitem03 IS NOT INITIAL.
          LOOP AT it_matitem03 INTO DATA(wa_matitem03).
            READ TABLE it_proddesc03 INTO DATA(wa_proddesc03) WITH KEY product = wa_matitem03-material.
            READ TABLE it_parprodtype03 INTO DATA(wa_parprodtype03) WITH KEY product = wa_matitem03-material.
            READ TABLE it_ord03 INTO DATA(wa_ord03) WITH KEY material = wa_matitem03-material
                                                             plant    = wa_matitem03-plant
                                                             batch = wa_matitem03-batch
                                                           goodsmovementrefdoctype = 'F'.
            LOOP AT it_mat26103 INTO DATA(wa_mat26103) WHERE orderid = wa_ord03-orderid.
              READ TABLE it_compdesc03 INTO DATA(wa_compdesc03) WITH KEY product = wa_mat26103-material.
              READ TABLE it_ptype3 INTO DATA(wa_ptype3) WITH KEY product = wa_mat26103-material.

              lv_comp = wa_mat26103-material.
              lv_prodtype = wa_ptype3-producttype.

              wa_final-parentmat = gv_fg_mat.
              wa_final-parentmatdesc = gv_mat_desc.
              wa_final-prodord = gv_prod_ord.
              wa_final-parentmatqty = gv_mat_qty.
              wa_final-parentmatbatch = gv_mat_batch.
              wa_final-plant = gv_plant.
              wa_final-alterbom = gv_alt_bom.

*              IF lv_comp CP 'R*' OR lv_comp CP 'B*'.
              IF lv_prodtype = 'ROH' OR lv_prodtype = 'ZIMP' OR lv_prodtype = 'ZBOP'.
                wa_final-componant = wa_mat26103-material.
                wa_final-compmatdocno = wa_mat26103-materialdocument.
                wa_final-compbatch = wa_mat26103-batch.
                wa_final-compqty = wa_mat26103-quantityinbaseunit.
                wa_final-componantdesc = wa_compdesc03-productdescription.
                wa_final-price = wa_mat26103-totalgoodsmvtamtincccrcy / wa_mat26103-quantityinbaseunit.
              ENDIF.

              wa_final-level1 = '4'.

              APPEND: wa_final TO lt_final.
              CLEAR: wa_final, wa_mat26103, wa_compdesc03, wa_ptype3.

            ENDLOOP.
            CLEAR: wa_matitem03, it_proddesc03, it_parprodtype03.

          ENDLOOP.
        ENDIF.

*************************************Level 5*************************************
        IF it_matitem04 IS NOT INITIAL.
          LOOP AT it_matitem04 INTO DATA(wa_matitem04).
            READ TABLE it_proddesc04 INTO DATA(wa_proddesc04) WITH KEY product = wa_matitem04-material.
            READ TABLE it_parprodtype04 INTO DATA(wa_parprodtype04) WITH KEY product = wa_matitem04-material.
            READ TABLE it_ord04 INTO DATA(wa_ord04) WITH KEY material = wa_matitem04-material
                                                             plant    = wa_matitem04-plant
                                                             batch = wa_matitem04-batch
                                                           goodsmovementrefdoctype = 'F'.
            LOOP AT it_mat26104 INTO DATA(wa_mat26104) WHERE orderid = wa_ord04-orderid.
              READ TABLE it_compdesc04 INTO DATA(wa_compdesc04) WITH KEY product = wa_mat26104-material.
              READ TABLE it_ptype4 INTO DATA(wa_ptype4) WITH KEY product = wa_mat26104-material.

              lv_comp = wa_mat26104-material.
              lv_prodtype = wa_ptype4-producttype.

              wa_final-parentmat = gv_fg_mat.
              wa_final-parentmatdesc = gv_mat_desc.
              wa_final-prodord = gv_prod_ord.
              wa_final-parentmatqty = gv_mat_qty.
              wa_final-parentmatbatch = gv_mat_batch.
              wa_final-plant = gv_plant.
              wa_final-alterbom = gv_alt_bom.

*              IF lv_comp CP 'R*' OR lv_comp CP 'B*'.
              IF lv_prodtype = 'ROH' OR lv_prodtype = 'ZIMP' OR lv_prodtype = 'ZBOP'.
                wa_final-componant = wa_mat26104-material.
                wa_final-compmatdocno = wa_mat26104-materialdocument.
                wa_final-compbatch = wa_mat26104-batch.
                wa_final-compqty = wa_mat26104-quantityinbaseunit.
                wa_final-componantdesc = wa_compdesc04-productdescription.
                wa_final-price = wa_mat26104-totalgoodsmvtamtincccrcy / wa_mat26104-quantityinbaseunit.
              ENDIF.
              wa_final-level1 = '5'.

              APPEND: wa_final TO lt_final.
              CLEAR: wa_final, wa_mat26104, wa_compdesc04, wa_ptype4.

            ENDLOOP.
            CLEAR: wa_matitem04, it_proddesc04, it_parprodtype04.

          ENDLOOP.
        ENDIF.

*************************************level 6*************************************
        IF it_matitem05 IS NOT INITIAL.
          LOOP AT it_matitem05 INTO DATA(wa_matitem05).
            READ TABLE it_proddesc05 INTO DATA(wa_proddesc05) WITH KEY product = wa_matitem05-material.
            READ TABLE it_parprodtype05 INTO DATA(wa_parprodtype05) WITH KEY product = wa_matitem05-material.
            READ TABLE it_ord05 INTO DATA(wa_ord05) WITH KEY material = wa_matitem05-material
                                                             plant    = wa_matitem05-plant
                                                             batch    = wa_matitem05-batch
                                                           goodsmovementrefdoctype = 'F'.
            LOOP AT it_mat26105 INTO DATA(wa_mat26105) WHERE orderid = wa_ord05-orderid.
              READ TABLE it_compdesc05 INTO DATA(wa_compdesc05) WITH KEY product = wa_mat26105-material.
              READ TABLE it_ptype5 INTO DATA(wa_ptype5) WITH KEY product = wa_mat26105-material.

              lv_comp = wa_mat26105-material.
              lv_prodtype = wa_ptype5-producttype.

              wa_final-parentmat = gv_fg_mat.
              wa_final-parentmatdesc = gv_mat_desc.
              wa_final-prodord = gv_prod_ord.
              wa_final-parentmatqty = gv_mat_qty.
              wa_final-parentmatbatch = gv_mat_batch.
              wa_final-plant = gv_plant.
              wa_final-alterbom = gv_alt_bom.
*              IF lv_comp CP 'R*' OR lv_comp CP 'B*'.
              IF lv_prodtype = 'ROH' OR lv_prodtype = 'ZIMP' OR lv_prodtype = 'ZBOP'.
                wa_final-componant = wa_mat26105-material.
                wa_final-compmatdocno = wa_mat26105-materialdocument.
                wa_final-compbatch = wa_mat26105-batch.
                wa_final-compqty = wa_mat26105-quantityinbaseunit.
                wa_final-componantdesc = wa_compdesc05-productdescription.
                wa_final-price = wa_mat26105-totalgoodsmvtamtincccrcy / wa_mat26105-quantityinbaseunit.
              ENDIF.
              wa_final-level1 = '6'.

              APPEND: wa_final TO lt_final.
              CLEAR: wa_final, wa_mat26105, wa_compdesc05,wa_ptype5.

            ENDLOOP.
            CLEAR: wa_matitem05, it_proddesc05, it_parprodtype05.

          ENDLOOP.
        ENDIF.

        DELETE lt_final WHERE componant = ''.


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
