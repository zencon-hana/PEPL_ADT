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
          so_parbatch TYPE RANGE OF zbom_exp-parentmatbatch,
          so_budat    type range of zbom_exp-budat.
""""""""""""""""""""""Added by Trupti to get the 261 associated with 101 document
TYPES: BEGIN OF ty_101,
         materialdocument     TYPE i_materialdocumentheader_2-materialdocument,
         materialdocumentyear TYPE i_materialdocumentheader_2-materialdocumentyear,
         createdbyuser        TYPE i_materialdocumentheader_2-createdbyuser,
         creationdate         TYPE i_materialdocumentheader_2-creationdate,
         creationtime         TYPE i_materialdocumentheader_2-creationtime,
         from_time            TYPE i_materialdocumentheader_2-creationtime,
         to_time              TYPE i_materialdocumentheader_2-creationtime,
       END OF ty_101.

  DATA: it_101 TYPE STANDARD TABLE OF ty_101.
  TYPES : BEGIN OF ty_ord,
             material                TYPE i_materialdocumentItem_2-material,
             plant                   TYPE i_materialdocumentItem_2-plant,
             orderid                 TYPE i_materialdocumentItem_2-orderid,
             orderitem               TYPE i_materialdocumentItem_2-orderitem,
             batch                   TYPE i_materialdocumentItem_2-batch,
             goodsmovementrefdoctype TYPE i_materialdocumentItem_2-goodsmovementrefdoctype,
             materialdocument        TYPE i_materialdocumentItem_2-MaterialDocument,
             materialdocumentyear    TYPE i_materialdocumentItem_2-materialdocumentyear,
             from_time               TYPE i_materialdocumentheader_2-creationtime,
             to_time                 TYPE i_materialdocumentheader_2-creationtime,
          end of ty_ord.
  DATA: it_ord TYPE STANDARD TABLE OF ty_ord,
        it_ord01 type STANDARD TABLE OF ty_ord,
        it_ord02 type STANDARD TABLE OF ty_ord,
        it_ord03 type STANDARD TABLE OF ty_ord,
        it_ord04 type STANDARD TABLE OF ty_ord,
        it_ord05 type STANDARD TABLE OF ty_ord,
        it_ord06 type STANDARD TABLE OF ty_ord,
        it_ord07 type STANDARD TABLE OF ty_ord,
        it_ord08 type STANDARD TABLE OF ty_ord.

  DATA : lv_new_date TYPE d,
         lv_new_time TYPE t,
         lv_timestamp TYPE timestampl,
         lv_new_timestamp TYPE timestampl,
         lv_price type dmbtr,
         lv_map   type dmbtr,
         lv_totalnetamount TYPE i_billingdocument-totalnetamount,
         lv_totalqty TYPE i_billingdocumentitem-BillingQuantity,
         lv_pqty type i_billingdocumentitem-BillingQuantity..
""""""""""""""""""""""""""""""""""""""""""""""""""""""End
    DATA : lt_final TYPE TABLE OF zbom_exp,
           lt_final_temp type table of zbom_Exp.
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
        WHEN 'BUDAT'.
          so_budat = CORRESPONDING #( ls_filter-range ).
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
                 quantityinbaseunit,
                 postingdate
            FROM i_materialdocumentitem_2
            FOR ALL ENTRIES IN @it_prod
            WHERE orderid IN @so_po
            AND material = @it_prod-product
            AND goodsmovementtype = '101'
            AND plant IN @so_werks
            AND batch IN @so_parbatch
            and PostingDate in @so_budat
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
                 goodsmovementrefdoctype,
                 materialdocument,
                 materialdocumentyear
            FROM i_materialdocumentitem_2
            FOR ALL ENTRIES IN @it_matitem
            WHERE material = @it_matitem-material
            AND batch = @it_matitem-batch
            AND plant = @it_matitem-plant
            AND goodsmovementrefdoctype = 'F'
            INTO TABLE @it_ord.
           endif.
""""""""""""""""""""""Added by Trupti to get the 261 associated with 101 document
*         if it_ord is not initial.
*             select materialdocument,
*                    materialdocumentyear,
*                    createdbyuser,
*                    creationdate,
*                    creationtime
*               from I_MaterialDocumentHeader_2
*               for ALL entries in @it_ord
*               where MaterialDocument =  @it_ord-MaterialDocument
*                 and MaterialDocumentYear = @it_ord-MaterialDocumentYear
*               into table @it_101.
*
*           loop at it_101 ASSIGNING FIELD-SYMBOL(<ls_101>).
*                CONVERT DATE <ls_101>-creationdate
*                TIME <ls_101>-creationtime
*                INTO TIME STAMP lv_timestamp
*                TIME ZONE 'UTC'.
*
*                lv_new_timestamp = cl_abap_tstmp=>add(
*                                     tstmp = lv_timestamp
*                                     secs  = 10 ).
*
*               CONVERT TIME STAMP lv_new_timestamp
*                TIME ZONE 'UTC'
*                INTO DATE lv_new_date
*                     TIME lv_new_time.
*
*             <ls_101>-from_time = <ls_101>-creationtime.
*             <ls_101>-to_time   =  lv_new_time.
*
*           endloop.
*          endif.
*
*          loop AT it_ord  assigning field-symbol(<wa_ord>).
*            read table it_101 into data(wa_101) with key materialdocument     = <wa_ord>-materialdocument
*                                                         materialdocumentyear = <wa_ord>-materialdocumentyear.
*             if wa_101 is not initial.
*              <wa_ord>-from_time = wa_101-from_time.
*              <wa_ord>-to_time   = wa_101-to_time.
*             endif.
*            clear : wa_101.
*          endloop.
"""""""""""""""""""""""""""""""end
*          SELECT material,                         "#EC CI_NO_TRANSFORM
*                 plant,
*                 purchaseorder,
*                 purchaseorderitem,
*                 batch,
*                 goodsmovementrefdoctype,
*                 materialdocument,
*                 materialdocumentyear
*            FROM i_materialdocumentitem_2
*            FOR ALL ENTRIES IN @it_matitem
*            WHERE material = @it_matitem-material
*            AND batch = @it_matitem-batch
*            AND plant = @it_matitem-plant
*            AND goodsmovementrefdoctype = 'B'
*            INTO TABLE @DATA(it_purord).
*        ENDIF.
*
*        if it_ord is not INITIAL.
*        endif.
*
*        IF it_ord IS NOT INITIAL.
*          SELECT a~material,                         "#EC CI_NO_TRANSFORM
*                 a~plant,
*                 a~materialdocument,
*                 a~orderid,
*                 a~orderitem,
*                 a~batch,
*                 a~totalgoodsmvtamtincccrcy,
*                 a~quantityinbaseunit,
*                 b~creationTime
*            FROM i_materialdocumentitem_2 as a
*            inner join i_materialdocumentheader_2 as b
*            on a~Materialdocument = b~materialdocument
*            FOR ALL ENTRIES IN @it_ord
*            WHERE a~orderid = @it_ord-orderid
*            AND a~plant = @it_ord-plant
*            AND a~goodsmovementtype = '261'
*            AND a~batch IN @so_combatch
*            and b~CreationTime ge @it_ord-from_time
*            and b~creationTime le @it_ord-to_time
**            and Batch = @it_ord-Batch
*            INTO TABLE @DATA(it_mat261).
*
*        ENDIF.
*
*        IF it_purord IS NOT INITIAL.
*          SELECT material,                         "#EC CI_NO_TRANSFORM
*                 plant,
*                 materialdocument,
*                 purchaseorder,
*                 purchaseorderitem,
*                 batch,
*                 totalgoodsmvtamtincccrcy,
*                 quantityinbaseunit
*            FROM i_materialdocumentitem_2
*            FOR ALL ENTRIES IN @it_purord
*            WHERE  MaterialDocument = @it_purord-MaterialDocument
*            and MaterialDocumentYear = @it_purord-MaterialDocumentYear
*            and purchaseorder = @it_purord-purchaseorder
*            AND plant = @it_purord-plant
*            AND goodsmovementtype = '543'
**            AND batch IN @so_combatch
*            INTO TABLE @DATA(it_mat543).
*
*          SELECT material,                         "#EC CI_NO_TRANSFORM
*                 plant,
*                 materialdocument,
*                 purchaseorder,
*                 purchaseorderitem,
*                 batch,
*                 totalgoodsmvtamtincccrcy,
*                 quantityinbaseunit
*            FROM i_materialdocumentitem_2
*            FOR ALL ENTRIES IN @it_purord
*            WHERE materialDocument = @it_purord-MaterialDocument
*            and MaterialDocumentYear = @it_purord-MaterialDocumentYear
*            and purchaseorder = @it_purord-purchaseorder
*            AND plant = @it_purord-plant
*            AND goodsmovementtype = '101'
*            AND batch IN @so_combatch
*            INTO TABLE @DATA(it_mat543_00).
*
*        ENDIF.
*
*        IF it_mat261 IS NOT INITIAL.
*
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 productdescription
*            FROM i_productdescription_2
*            FOR ALL ENTRIES IN @it_mat261
*            WHERE product = @it_mat261-material
*            INTO TABLE @DATA(it_compdesc).
*
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 producttype
*            FROM i_product
*            FOR ALL ENTRIES IN @it_mat261
*            WHERE product = @it_mat261-material
*            INTO TABLE @DATA(it_parprodtype_01).
*
*        ENDIF.
*
*        IF it_mat543 IS NOT INITIAL.
*
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 productdescription
*            FROM i_productdescription_2
*            FOR ALL ENTRIES IN @it_mat543
*            WHERE product = @it_mat543-material
*            INTO TABLE @DATA(it_compdescpo).
*
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 producttype
*            FROM i_product
*            FOR ALL ENTRIES IN @it_mat543
*            WHERE product = @it_mat543-material
*            INTO TABLE @DATA(it_parprodtypepo_01).
*
*        ENDIF.
*
*        IF it_mat543_00 IS NOT INITIAL.
*
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 productdescription
*            FROM i_productdescription_2
*            FOR ALL ENTRIES IN @it_mat543_00
*            WHERE product = @it_mat543_00-material
*            INTO TABLE @DATA(it_compdesc543_00).
*
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 producttype
*            FROM i_product
*            FOR ALL ENTRIES IN @it_mat543_00
*            WHERE product = @it_mat543_00-material
*            INTO TABLE @DATA(it_parprodtype543_00).
*
*        ENDIF.

*************************************Query for Child Component Level 2*************************************
*        IF it_mat261 IS NOT INITIAL.
**          SELECT material,                         "#EC CI_NO_TRANSFORM
**                   plant,
**                   materialdocument,
**                   orderid,
**                   orderitem,
**                   batch,
**                   quantityinbaseunit
**              FROM i_materialdocumentitem_2
**              FOR ALL ENTRIES IN @it_mat261
**              WHERE batch = @it_mat261-batch
**              AND goodsmovementtype = '261'
**              AND plant IN @so_werks
**              INTO TABLE @DATA(it_matitem_01).
*
*            SELECT material,                         "#EC CI_NO_TRANSFORM
*                   plant,
*                   materialdocument,
*                   orderid,
*                   orderitem,
*                   batch,
*                   quantityinbaseunit
*              FROM i_materialdocumentitem_2
*              FOR ALL ENTRIES IN @it_mat261
*              WHERE batch = @it_mat261-batch
*              and material = @it_mat261-Material
*              AND goodsmovementtype = '101'
*              AND plant = @it_mat261-Plant
*              INTO TABLE @DATA(it_matitem_01).
*
*        ENDIF.
**/////////////////////////////////////////////////////////////////////////
*        IF it_mat543 IS NOT INITIAL.
*          SELECT material,                         "#EC CI_NO_TRANSFORM
*                   plant,
*                   materialdocument,
*                   orderid,
*                   orderitem,
*                   batch,
*                   quantityinbaseunit
*              FROM i_materialdocumentitem_2
*              FOR ALL ENTRIES IN @it_mat543
*              WHERE batch = @it_mat543-batch
*              AND goodsmovementtype = '543'
*              AND plant IN @so_werks
*              INTO TABLE @DATA(it_matitem_0001).
*        ENDIF.
**////////////////////////////////////////////////////////////////////////////////
*        IF it_matitem_01 IS NOT INITIAL.
*          SELECT product                           "#EC CI_NO_TRANSFORM
*            FROM i_product
*            FOR ALL ENTRIES IN @it_matitem_01
*            WHERE product = @it_matitem_01-material
*            AND producttype IN ( 'HALB' , 'ZASS' )
*            INTO TABLE @DATA(it_prod01).
*
*          LOOP AT it_matitem_01 INTO DATA(wa_item).
*
*            READ TABLE it_prod01 INTO DATA(wa_pprod)
*                 WITH KEY product = wa_item-material.
*
*            IF sy-subrc <> 0.
*              DELETE it_matitem_01 WHERE material = wa_item-material.
*            ENDIF.
*
*          ENDLOOP.
*
*          SELECT product                           "#EC CI_NO_TRANSFORM
*            FROM i_product
*            FOR ALL ENTRIES IN @it_matitem_01
*            WHERE product = @it_matitem_01-material
*            AND producttype NOT IN ( 'HALB', 'ZASS' )
*            INTO TABLE @DATA(it_prod_01).
*        ENDIF.
**////////////////////////////////////////////////////////////////////////////////
*        IF it_matitem_0001 IS NOT INITIAL.
*          SELECT product                           "#EC CI_NO_TRANSFORM
*            FROM i_product
*            FOR ALL ENTRIES IN @it_matitem_0001
*            WHERE product = @it_matitem_0001-material
*            AND producttype IN ( 'HALB' , 'ZASS' )
*            INTO TABLE @DATA(it_prod54301).
*
*          SELECT product                           "#EC CI_NO_TRANSFORM
*            FROM i_product
*            FOR ALL ENTRIES IN @it_matitem_0001
*            WHERE product = @it_matitem_0001-material
*            AND producttype NOT IN ( 'HALB', 'ZASS' )
*            INTO TABLE @DATA(it_prod543_01).
*        ENDIF.
**////////////////////////////////////////////////////////////////////////////////
*        IF it_matitem_01 IS NOT INITIAL.
*          SELECT material,                         "#EC CI_NO_TRANSFORM
*                 plant,
*                 materialdocument,
*                 orderid,
*                 orderitem,
*                 purchaseorder,
*                 batch,
*                 quantityinbaseunit
*            FROM i_materialdocumentitem_2
*            FOR ALL ENTRIES IN @it_matitem_01
**            WHERE orderid = @it_matitem_01-orderid
*           WHERE material = @it_matitem_01-material
**           and OrderID = @it_matitem_01-OrderID
*            AND goodsmovementtype = '101'
*            AND batch = @it_matitem_01-batch
*            AND plant = @it_matitem_01-plant
*            INTO TABLE @DATA(it_matitem01).
*        ENDIF.
*
*******************************************************************************************
*        IF it_matitem01 IS NOT INITIAL.
*          SELECT material,                         "#EC CI_NO_TRANSFORM
*                 plant,
*                 orderid,
*                 orderitem,
*                 batch,
*                 goodsmovementrefdoctype,
*                 materialdocument,
*                 materialdocumentyear
*            FROM i_materialdocumentitem_2
*            FOR ALL ENTRIES IN @it_matitem01
*            WHERE material = @it_matitem01-material
*            AND batch = @it_matitem01-batch
*            AND plant = @it_matitem01-plant
*            AND goodsmovementrefdoctype = 'F'
*            INTO TABLE @it_ord01.
*
*""""""""""""""""""""""Added by Trupti to get the 261 associated with 101 document
*         if it_ord01 is not initial.
*         free : it_101.
*             select materialdocument,
*                    materialdocumentyear,
*                    createdbyuser,
*                    creationdate,
*                    creationtime
*               from I_MaterialDocumentHeader_2
*               for ALL entries in @it_ord01
*               where MaterialDocument =  @it_ord01-MaterialDocument
*                 and MaterialDocumentYear = @it_ord01-MaterialDocumentYear
*               into table @it_101.
*
*           loop at it_101 ASSIGNING FIELD-SYMBOL(<ls_101_1>).
*           clear : lv_new_date,lv_new_time.
*
*                CONVERT DATE <ls_101_1>-creationdate
*                TIME <ls_101_1>-creationtime
*                INTO TIME STAMP lv_timestamp
*                TIME ZONE 'UTC'.
*
*                lv_new_timestamp = cl_abap_tstmp=>add(
*                                     tstmp = lv_timestamp
*                                     secs  = 10 ).
*
*               CONVERT TIME STAMP lv_new_timestamp
*                TIME ZONE 'UTC'
*                INTO DATE lv_new_date
*                     TIME lv_new_time.
*
*             <ls_101_1>-from_time = <ls_101_1>-creationtime.
*             <ls_101_1>-to_time   =  lv_new_time.
*
*           endloop.
*          endif.
*
*          loop AT it_ord01  assigning field-symbol(<wa_ord1>).
*            read table it_101 into data(wa_101_1) with key materialdocument     = <wa_ord1>-materialdocument
*                                                           materialdocumentyear = <wa_ord1>-materialdocumentyear.
*             if wa_101_1 is not initial.
*              <wa_ord1>-from_time = wa_101_1-from_time.
*              <wa_ord1>-to_time   = wa_101_1-to_time.
*             endif.
*            clear : wa_101_1.
*          endloop.
*"""""""""""""""""""""""""""""""end
*
*
*          SELECT material,                         "#EC CI_NO_TRANSFORM
*                 plant,
*                 purchaseorder,
*                 purchaseorderitem,
*                 batch,
*                 goodsmovementrefdoctype,
*                 materialdocument,
*                 materialdocumentyear
*            FROM i_materialdocumentitem_2
*            FOR ALL ENTRIES IN @it_matitem01
*            WHERE material = @it_matitem01-material
*            AND batch = @it_matitem01-batch
*            AND plant = @it_matitem01-plant
*            AND goodsmovementrefdoctype = 'B'
*            INTO TABLE @DATA(it_purord01).
*        ENDIF.
***********************************************************************
**////////////////////////////////////////////////////////////////////////////////
*        IF it_prod54301 IS NOT INITIAL.
*          SELECT material,                         "#EC CI_NO_TRANSFORM
*                 plant,
*                 materialdocument,
*                 purchaseorder,
*                 purchaseorderitem,
*                 batch,
*                 quantityinbaseunit
*            FROM i_materialdocumentitem_2
*            FOR ALL ENTRIES IN @it_prod54301
*            WHERE purchaseorder IN @so_po
*            AND material = @it_prod54301-product
*            AND goodsmovementtype = '101'
*            AND batch IN @so_parbatch
*            AND plant IN @so_werks
*            INTO TABLE @DATA(it_matitem54301).
*        ENDIF.
**////////////////////////////////////////////////////////////////////////////////
*        IF it_matitem01 IS NOT INITIAL.
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 productdescription
*             FROM i_productdescription_2
*             FOR ALL ENTRIES IN @it_matitem01
*             WHERE product = @it_matitem01-material
*             INTO TABLE @DATA(it_proddesc01).
*
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 producttype
*            FROM i_product
*            FOR ALL ENTRIES IN @it_matitem01
*            WHERE product = @it_matitem01-material
*            INTO TABLE @DATA(it_parprodtype01).
*        ENDIF.
*
*        IF it_ord01 IS NOT INITIAL.
*         SELECT a~material,                         "#EC CI_NO_TRANSFORM
*                 a~plant,
*                 a~materialdocument,
*                 a~orderid,
*                 a~orderitem,
*                 a~batch,
*                 a~totalgoodsmvtamtincccrcy,
*                 a~quantityinbaseunit,
*                 b~creationTime
*            FROM i_materialdocumentitem_2 as a
*            inner join i_materialdocumentheader_2 as b
*            on a~Materialdocument = b~materialdocument
*            FOR ALL ENTRIES IN @it_ord01
*            WHERE a~orderid = @it_ord01-orderid
*            AND a~plant = @it_ord01-plant
*            AND a~goodsmovementtype = '261'
*            AND a~batch IN @so_combatch
*            and b~CreationTime ge @it_ord01-from_time
*            and b~creationTime le @it_ord01-to_time
*            INTO TABLE @DATA(it_mat26101).
*
*        ENDIF.
*
**////////////////////////////////////////////////////////////////////////////////
*        IF it_matitem54301 IS NOT INITIAL.
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 productdescription
*             FROM i_productdescription_2
*             FOR ALL ENTRIES IN @it_matitem54301
*             WHERE product = @it_matitem54301-material
*             INTO TABLE @DATA(it_proddesc54301).
*
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 producttype
*            FROM i_product
*            FOR ALL ENTRIES IN @it_matitem54301
*            WHERE product = @it_matitem54301-material
*            INTO TABLE @DATA(it_parprodtype54301).
*        ENDIF.
*
*        IF it_purord01 IS NOT INITIAL.
*          SELECT material,                         "#EC CI_NO_TRANSFORM
*                 plant,
*                 materialdocument,
*                 purchaseorder,
*                 purchaseorderitem,
*                 batch,
*                 totalgoodsmvtamtincccrcy,
*                 quantityinbaseunit
*            FROM i_materialdocumentitem_2
*            FOR ALL ENTRIES IN @it_purord01
*            WHERE MaterialDocument = @it_purord01-MaterialDocument
*            and MaterialDocumentYear = @it_purord01-MaterialDocumentYear
*            and purchaseorder = @it_purord01-purchaseorder
*            AND plant = @it_purord01-plant
*            AND goodsmovementtype = '543'
*            AND batch IN @so_combatch
*            INTO TABLE @DATA(it_mat54301).
*
*          SELECT material,                         "#EC CI_NO_TRANSFORM
*                 plant,
*                 materialdocument,
*                 purchaseorder,
*                 purchaseorderitem,
*                 batch,
*                 totalgoodsmvtamtincccrcy,
*                 quantityinbaseunit
*            FROM i_materialdocumentitem_2
*            FOR ALL ENTRIES IN @it_purord01
*            WHERE MaterialDocument = @it_purord01-MaterialDocument
*            and MaterialDocumentYear = @it_purord01-MaterialDocumentYear
*            and purchaseorder = @it_purord01-purchaseorder
*            AND plant = @it_purord01-plant
*            AND goodsmovementtype = '101'
*            AND batch IN @so_combatch
*            INTO TABLE @DATA(it_mat543_01).
*
*        ENDIF.
**////////////////////////////////////////////////////////////////////////////////
*
*
*        IF it_mat26101 IS NOT INITIAL.
*
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 productdescription
*            FROM i_productdescription_2
*            FOR ALL ENTRIES IN @it_mat26101
*            WHERE product = @it_mat26101-material
*            INTO TABLE @DATA(it_compdesc01).
*
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 producttype
*            FROM i_product
*            FOR ALL ENTRIES IN @it_mat26101
*            WHERE product = @it_mat26101-material
*            INTO TABLE @DATA(it_ptype1).
*
*        ENDIF.
**////////////////////////////////////////////////////////////////////////////////
*        IF it_mat54301 IS NOT INITIAL.
*
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 productdescription
*            FROM i_productdescription_2
*            FOR ALL ENTRIES IN @it_mat54301
*            WHERE product = @it_mat54301-material
*            INTO TABLE @DATA(it_compdesc54301).
*
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 producttype
*            FROM i_product
*            FOR ALL ENTRIES IN @it_mat54301
*            WHERE product = @it_mat54301-material
*            INTO TABLE @DATA(it_ptype54301).
*
*        ENDIF.
*
*        IF it_mat543_01 IS NOT INITIAL.
*
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 productdescription
*            FROM i_productdescription_2
*            FOR ALL ENTRIES IN @it_mat543_01
*            WHERE product = @it_mat543_01-material
*            INTO TABLE @DATA(it_compdesc543_01).
*
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 producttype
*            FROM i_product
*            FOR ALL ENTRIES IN @it_mat543_01
*            WHERE product = @it_mat543_01-material
*            INTO TABLE @DATA(it_parprodtype543_01).
*
*        ENDIF.
**////////////////////////////////////////////////////////////////////////////////
**************************************Query for Child Component Level 3*************************************
*        IF it_mat26101 IS NOT INITIAL.
**          SELECT material,                         "#EC CI_NO_TRANSFORM
**                 plant,
**                 materialdocument,
**                 orderid,
**                 orderitem,
**                 batch,
**                 quantityinbaseunit
**             FROM i_materialdocumentitem_2
**             FOR ALL ENTRIES IN @it_mat26101
**             WHERE batch = @it_mat26101-batch
**             AND goodsmovementtype = '261'
**             AND plant IN @so_werks
**             INTO TABLE @DATA(it_matitem_02).
*
*                SELECT material,                         "#EC CI_NO_TRANSFORM
*                   plant,
*                   materialdocument,
*                   orderid,
*                   orderitem,
*                   batch,
*                   quantityinbaseunit
*              FROM i_materialdocumentitem_2
*              FOR ALL ENTRIES IN @it_mat26101
*              WHERE batch = @it_mat26101-batch
*              and material = @it_mat26101-Material
*              AND goodsmovementtype = '101'
*              AND plant = @it_mat26101-Plant
*              INTO TABLE @DATA(it_matitem_02).
*
*        ENDIF.
**////////////////////////////////////////////////////////////////////////////////
*        IF it_mat54301 IS NOT INITIAL.
*          SELECT material,                         "#EC CI_NO_TRANSFORM
*                 plant,
*                 materialdocument,
*                 orderid,
*                 orderitem,
*                 batch,
*                 quantityinbaseunit
*             FROM i_materialdocumentitem_2
*             FOR ALL ENTRIES IN @it_mat54301
*             WHERE batch = @it_mat54301-batch
*             AND goodsmovementtype = '543'
*             AND plant IN @so_werks
*             INTO TABLE @DATA(it_matitem543_02).
*        ENDIF.
**////////////////////////////////////////////////////////////////////////////////
*        IF it_matitem_02 IS NOT INITIAL.
*          SELECT product                           "#EC CI_NO_TRANSFORM
*            FROM i_product
*            FOR ALL ENTRIES IN @it_matitem_02
*            WHERE product = @it_matitem_02-material
*            AND producttype IN ( 'HALB' , 'ZASS' )
*            INTO TABLE @DATA(it_prod02).
*
*          LOOP AT it_matitem_02 INTO DATA(wa_item1).
*
*            READ TABLE it_prod02 INTO DATA(wa_pprod1)
*                 WITH KEY product = wa_item1-material.
*
*            IF sy-subrc <> 0.
*              DELETE it_matitem_02 WHERE material = wa_item1-material.
*            ENDIF.
*
*          ENDLOOP.
*
*          SELECT product                           "#EC CI_NO_TRANSFORM
*            FROM i_product
*            FOR ALL ENTRIES IN @it_matitem_02
*            WHERE product = @it_matitem_02-material
*            AND producttype NOT IN ( 'HALB', 'ZASS' )
*            INTO TABLE @DATA(it_prod_02).
*        ENDIF.
**////////////////////////////////////////////////////////////////////////////////
*        IF it_matitem543_02 IS NOT INITIAL.
*          SELECT product                           "#EC CI_NO_TRANSFORM
*            FROM i_product
*            FOR ALL ENTRIES IN @it_matitem543_02
*            WHERE product = @it_matitem543_02-material
*            AND producttype IN ( 'HALB' , 'ZASS' )
*            INTO TABLE @DATA(it_prod54302).
*
*          SELECT product                           "#EC CI_NO_TRANSFORM
*            FROM i_product
*            FOR ALL ENTRIES IN @it_matitem543_02
*            WHERE product = @it_matitem543_02-material
*            AND producttype NOT IN ( 'HALB', 'ZASS' )
*            INTO TABLE @DATA(it_prod543_02).
*        ENDIF.
**////////////////////////////////////////////////////////////////////////////////
*        IF it_matitem_02 IS NOT INITIAL.
*          SELECT material,                         "#EC CI_NO_TRANSFORM
*                 plant,
*                 materialdocument,
*                 orderid,
*                 orderitem,
*                 batch,
*                 quantityinbaseunit
*            FROM i_materialdocumentitem_2
*            FOR ALL ENTRIES IN @it_matitem_02
**            WHERE orderid = @it_matitem_02-orderid
*            WHERE material = @it_matitem_02-material
*            AND goodsmovementtype = '101'
*            AND batch = @it_matitem_02-batch
*            AND plant = @it_matitem_02-plant
*            INTO TABLE @DATA(it_matitem02).
*        ENDIF.
*
*******************************************************************************************
*        IF it_matitem02 IS NOT INITIAL.
*          SELECT material,                         "#EC CI_NO_TRANSFORM
*                 plant,
*                 orderid,
*                 orderitem,
*                 batch,
*                 goodsmovementrefdoctype,
*                 materialdocument,
*                 materialdocumentyear
*            FROM i_materialdocumentitem_2
*            FOR ALL ENTRIES IN @it_matitem02
*            WHERE material = @it_matitem02-material
*            AND batch = @it_matitem02-batch
*            AND plant = @it_matitem02-plant
*            AND goodsmovementrefdoctype = 'F'
*            INTO TABLE @it_ord02.
*
*""""""""""""""""""""""Added by Trupti to get the 261 associated with 101 document
*         if it_ord02 is not initial.
*         free : it_101.
*             select materialdocument,
*                    materialdocumentyear,
*                    createdbyuser,
*                    creationdate,
*                    creationtime
*               from I_MaterialDocumentHeader_2
*               for ALL entries in @it_ord02
*               where MaterialDocument =  @it_ord02-MaterialDocument
*                 and MaterialDocumentYear = @it_ord02-MaterialDocumentYear
*               into table @it_101.
*
*           loop at it_101 ASSIGNING FIELD-SYMBOL(<ls_101_2>).
*           clear : lv_new_date,lv_new_time.
*
*                CONVERT DATE <ls_101_2>-creationdate
*                TIME <ls_101_2>-creationtime
*                INTO TIME STAMP lv_timestamp
*                TIME ZONE 'UTC'.
*
*                lv_new_timestamp = cl_abap_tstmp=>add(
*                                     tstmp = lv_timestamp
*                                     secs  = 10 ).
*
*               CONVERT TIME STAMP lv_new_timestamp
*                TIME ZONE 'UTC'
*                INTO DATE lv_new_date
*                     TIME lv_new_time.
*
*             <ls_101_2>-from_time = <ls_101_2>-creationtime.
*             <ls_101_2>-to_time   =  lv_new_time.
*
*           endloop.
*          endif.
*
*          loop AT it_ord02  assigning field-symbol(<wa_ord2>).
*            read table it_101 into data(wa_101_2) with key materialdocument     = <wa_ord2>-materialdocument
*                                                           materialdocumentyear = <wa_ord2>-materialdocumentyear.
*             if wa_101_2 is not initial.
*              <wa_ord2>-from_time = wa_101_2-from_time.
*              <wa_ord2>-to_time   = wa_101_2-to_time.
*             endif.
*            clear : wa_101_2.
*          endloop.
*"""""""""""""""""""""""""""""""end
*
*          SELECT material,                         "#EC CI_NO_TRANSFORM
*                 plant,
*                 purchaseorder,
*                 purchaseorderitem,
*                 batch,
*                 goodsmovementrefdoctype,
*                 materialdocument,
*                 materialdocumentyear
*            FROM i_materialdocumentitem_2
*            FOR ALL ENTRIES IN @it_matitem02
*            WHERE material = @it_matitem02-material
*            AND batch = @it_matitem02-batch
*            AND plant = @it_matitem02-plant
*            AND goodsmovementrefdoctype = 'B'
*            INTO TABLE @DATA(it_purord02).
*        ENDIF.
***********************************************************************
**////////////////////////////////////////////////////////////////////////////////
*        IF it_prod54302 IS NOT INITIAL.
*          SELECT material,                         "#EC CI_NO_TRANSFORM
*                 plant,
*                 materialdocument,
*                 purchaseorder,
*                 purchaseorderitem,
*                 batch,
*                 quantityinbaseunit
*            FROM i_materialdocumentitem_2
*            FOR ALL ENTRIES IN @it_prod54302
*            WHERE purchaseorder IN @so_po
*            AND material = @it_prod54302-product
*            AND goodsmovementtype = '101'
*            AND batch IN @so_parbatch
*            AND plant IN @so_werks
*            INTO TABLE @DATA(it_matitem54302).
*        ENDIF.
**////////////////////////////////////////////////////////////////////////////////
*
*        IF it_matitem02 IS NOT INITIAL.
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 productdescription
*             FROM i_productdescription_2
*             FOR ALL ENTRIES IN @it_matitem02
*             WHERE product = @it_matitem02-material
*             INTO TABLE @DATA(it_proddesc02).
*
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 producttype
*            FROM i_product
*            FOR ALL ENTRIES IN @it_matitem02
*            WHERE product = @it_matitem02-material
*            INTO TABLE @DATA(it_parprodtype02).
*        ENDIF.
*
*        IF it_ord02 IS NOT INITIAL.
*         SELECT a~material,                         "#EC CI_NO_TRANSFORM
*                 a~plant,
*                 a~materialdocument,
*                 a~orderid,
*                 a~orderitem,
*                 a~batch,
*                 a~totalgoodsmvtamtincccrcy,
*                 a~quantityinbaseunit,
*                 b~creationTime
*            FROM i_materialdocumentitem_2 as a
*            inner join i_materialdocumentheader_2 as b
*            on a~Materialdocument = b~materialdocument
*            FOR ALL ENTRIES IN @it_ord02
*            WHERE a~orderid = @it_ord02-orderid
*            AND a~plant = @it_ord02-plant
*            AND a~goodsmovementtype = '261'
*            AND a~batch IN @so_combatch
*            and b~CreationTime ge @it_ord02-from_time
*            and b~creationTime le @it_ord02-to_time
*            INTO TABLE @DATA(it_mat26102).
*
*        ENDIF.
**////////////////////////////////////////////////////////////////////////////////
*        IF it_matitem54302 IS NOT INITIAL.
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 productdescription
*             FROM i_productdescription_2
*             FOR ALL ENTRIES IN @it_matitem54302
*             WHERE product = @it_matitem54302-material
*             INTO TABLE @DATA(it_proddesc54302).
*
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 producttype
*            FROM i_product
*            FOR ALL ENTRIES IN @it_matitem54302
*            WHERE product = @it_matitem54302-material
*            INTO TABLE @DATA(it_parprodtype54302).
*        ENDIF.
*
*        IF it_purord02 IS NOT INITIAL.
*          SELECT material, "#EC CI_NO_TRANSFORM "#EC CI_FAE_NO_LINES_OK
*                 plant,
*                 materialdocument,
*                 purchaseorder,
*                 purchaseorderitem,
*                 batch,
*                 totalgoodsmvtamtincccrcy,
*                 quantityinbaseunit
*            FROM i_materialdocumentitem_2
*            FOR ALL ENTRIES IN @it_purord02
*            WHERE  MaterialDocument = @it_purord02-MaterialDocument
*            and MaterialDocumentYear = @it_purord02-MaterialDocumentYear
*            and purchaseorder = @it_purord02-purchaseorder
*            AND plant = @it_purord02-plant
*            AND goodsmovementtype = '543'
*            AND batch IN @so_combatch
*            INTO TABLE @DATA(it_mat54302).
*
*          SELECT material,                         "#EC CI_NO_TRANSFORM
*                 plant,
*                 materialdocument,
*                 purchaseorder,
*                 purchaseorderitem,
*                 batch,
*                 totalgoodsmvtamtincccrcy,
*                 quantityinbaseunit
*            FROM i_materialdocumentitem_2
*            FOR ALL ENTRIES IN @it_purord02
*            WHERE   MaterialDocument = @it_purord02-MaterialDocument
*            and MaterialDocumentYear = @it_purord02-MaterialDocumentYear
*            and purchaseorder = @it_purord02-purchaseorder
*            AND plant = @it_purord02-plant
*            AND goodsmovementtype = '101'
**            AND batch IN @so_combatch
*            INTO TABLE @DATA(it_mat543_02).
*
*        ENDIF.
**////////////////////////////////////////////////////////////////////////////////
*
*
*        IF it_mat26102 IS NOT INITIAL.
*
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 productdescription
*            FROM i_productdescription_2
*            FOR ALL ENTRIES IN @it_mat26102
*            WHERE product = @it_mat26102-material
*            INTO TABLE @DATA(it_compdesc02).
*
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 producttype
*            FROM i_product
*            FOR ALL ENTRIES IN @it_mat26102
*            WHERE product = @it_mat26102-material
*            INTO TABLE @DATA(it_ptype2).
*
*        ENDIF.
**////////////////////////////////////////////////////////////////////////////////
*        IF it_mat54302 IS NOT INITIAL.
*
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 productdescription
*            FROM i_productdescription_2
*            FOR ALL ENTRIES IN @it_mat54302
*            WHERE product = @it_mat54302-material
*            INTO TABLE @DATA(it_compdesc54302).
*
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 producttype
*            FROM i_product
*            FOR ALL ENTRIES IN @it_mat54302
*            WHERE product = @it_mat54302-material
*            INTO TABLE @DATA(it_ptype54302).
*
*        ENDIF.
*
*        IF it_mat543_02 IS NOT INITIAL.
*
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 productdescription
*            FROM i_productdescription_2
*            FOR ALL ENTRIES IN @it_mat543_02
*            WHERE product = @it_mat543_02-material
*            INTO TABLE @DATA(it_compdesc543_02).
*
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 producttype
*            FROM i_product
*            FOR ALL ENTRIES IN @it_mat543_02
*            WHERE product = @it_mat543_02-material
*            INTO TABLE @DATA(it_parprodtype543_02).
*
*        ENDIF.

*////////////////////////////////////////////////////////////////////////////////

*************************************Query for Child Component Level 4*************************************

*        IF it_mat26102 IS NOT INITIAL.
**          SELECT material,                         "#EC CI_NO_TRANSFORM
**                   plant,
**                   materialdocument,
**                   orderid,
**                   orderitem,
**                   batch,
**                   quantityinbaseunit
**              FROM i_materialdocumentitem_2
**              FOR ALL ENTRIES IN @it_mat26102
**              WHERE batch = @it_mat26102-batch
**              AND goodsmovementtype = '261'
**              AND plant IN @so_werks
**              INTO TABLE @DATA(it_matitem_03).
*
*             SELECT material,                         "#EC CI_NO_TRANSFORM
*                   plant,
*                   materialdocument,
*                   orderid,
*                   orderitem,
*                   batch,
*                   quantityinbaseunit
*              FROM i_materialdocumentitem_2
*              FOR ALL ENTRIES IN @it_mat26102
*              WHERE batch = @it_mat26102-batch
*              and material = @it_mat26102-material
*              AND goodsmovementtype = '101'
*              AND plant = @it_mat26102-plant
*              INTO TABLE @DATA(it_matitem_03).
*
*        ENDIF.
**////////////////////////////////////////////////////////////////////////////////
*        IF it_mat54302 IS NOT INITIAL.
*          SELECT material,                         "#EC CI_NO_TRANSFORM
*                 plant,
*                 materialdocument,
*                 purchaseorder,
*                 purchaseorderitem,
*                 batch,
*                 quantityinbaseunit
*             FROM i_materialdocumentitem_2
*             FOR ALL ENTRIES IN @it_mat54302
*             WHERE batch = @it_mat54302-batch
*             AND goodsmovementtype = '543'
*             AND plant IN @so_werks
*             INTO TABLE @DATA(it_matitem543_03).
*        ENDIF.
**////////////////////////////////////////////////////////////////////////////////
*
*        IF it_matitem_03 IS NOT INITIAL.
*          SELECT product                           "#EC CI_NO_TRANSFORM
*            FROM i_product
*            FOR ALL ENTRIES IN @it_matitem_03
*            WHERE product = @it_matitem_03-material
*            AND producttype IN ( 'HALB' , 'ZASS' )
*            INTO TABLE @DATA(it_prod03).
*
*          LOOP AT it_matitem_03 INTO DATA(wa_item2).
*
*            READ TABLE it_prod03 INTO DATA(wa_pprod2)
*                 WITH KEY product = wa_item2-material.
*
*            IF sy-subrc <> 0.
*              DELETE it_matitem_03 WHERE material = wa_item2-material.
*            ENDIF.
*
*          ENDLOOP.
*
*          SELECT product                           "#EC CI_NO_TRANSFORM
*            FROM i_product
*            FOR ALL ENTRIES IN @it_matitem_03
*            WHERE product = @it_matitem_03-material
*            AND producttype NOT IN ( 'HALB', 'ZASS' )
*            INTO TABLE @DATA(it_prod_03).
*        ENDIF.
**////////////////////////////////////////////////////////////////////////////////
*        IF it_matitem543_03 IS NOT INITIAL.
*          SELECT product                           "#EC CI_NO_TRANSFORM
*            FROM i_product
*            FOR ALL ENTRIES IN @it_matitem543_03
*            WHERE product = @it_matitem543_03-material
*            AND producttype IN ( 'HALB' , 'ZASS' )
*            INTO TABLE @DATA(it_prod54303).
*
*          SELECT product                           "#EC CI_NO_TRANSFORM
*            FROM i_product
*            FOR ALL ENTRIES IN @it_matitem543_03
*            WHERE product = @it_matitem543_03-material
*            AND producttype NOT IN ( 'HALB', 'ZASS' )
*            INTO TABLE @DATA(it_prod543_03).
*        ENDIF.
**////////////////////////////////////////////////////////////////////////////////
*        IF it_matitem_03 IS NOT INITIAL.
*          SELECT material,                         "#EC CI_NO_TRANSFORM
*                 plant,
*                 materialdocument,
*                 orderid,
*                 orderitem,
*                 batch,
*                 quantityinbaseunit
*            FROM i_materialdocumentitem_2
*            FOR ALL ENTRIES IN @it_matitem_03
**            WHERE orderid = @it_matitem_03-orderid
*            WHERE material = @it_matitem_03-material
*            AND goodsmovementtype = '101'
*            AND batch = @it_matitem_03-batch
*            AND plant = @it_matitem_03-plant
*            INTO TABLE @DATA(it_matitem03).
*        ENDIF.
*
*******************************************************************************************
*        IF it_matitem03 IS NOT INITIAL.
*          SELECT material,                         "#EC CI_NO_TRANSFORM
*                 plant,
*                 orderid,
*                 orderitem,
*                 batch,
*                 goodsmovementrefdoctype,
*                 materialdocument,
*                 materialdocumentyear
*            FROM i_materialdocumentitem_2
*            FOR ALL ENTRIES IN @it_matitem03
*            WHERE material = @it_matitem03-material
*            AND batch = @it_matitem03-batch
*            AND plant = @it_matitem03-plant
*            AND goodsmovementrefdoctype = 'F'
*            INTO TABLE @it_ord03.
*""""""""""""""""""""""Added by Trupti to get the 261 associated with 101 document
*         if it_ord03 is not initial.
*         free : it_101.
*             select materialdocument,
*                    materialdocumentyear,
*                    createdbyuser,
*                    creationdate,
*                    creationtime
*               from I_MaterialDocumentHeader_2
*               for ALL entries in @it_ord03
*               where MaterialDocument =  @it_ord03-MaterialDocument
*                 and MaterialDocumentYear = @it_ord03-MaterialDocumentYear
*               into table @it_101.
*
*           loop at it_101 ASSIGNING FIELD-SYMBOL(<ls_101_3>).
*           clear : lv_new_date,lv_new_time.
*
*                CONVERT DATE <ls_101_3>-creationdate
*                TIME <ls_101_3>-creationtime
*                INTO TIME STAMP lv_timestamp
*                TIME ZONE 'UTC'.
*
*                lv_new_timestamp = cl_abap_tstmp=>add(
*                                     tstmp = lv_timestamp
*                                     secs  = 10 ).
*
*               CONVERT TIME STAMP lv_new_timestamp
*                TIME ZONE 'UTC'
*                INTO DATE lv_new_date
*                     TIME lv_new_time.
*
*             <ls_101_3>-from_time = <ls_101_3>-creationtime.
*             <ls_101_3>-to_time   =  lv_new_time.
*
*           endloop.
*          endif.
*
*          loop AT it_ord03  assigning field-symbol(<wa_ord3>).
*            read table it_101 into data(wa_101_3) with key materialdocument     = <wa_ord3>-materialdocument
*                                                           materialdocumentyear = <wa_ord3>-materialdocumentyear.
*             if wa_101_3 is not initial.
*              <wa_ord3>-from_time = wa_101_3-from_time.
*              <wa_ord3>-to_time   = wa_101_3-to_time.
*             endif.
*            clear : wa_101_3.
*          endloop.
*"""""""""""""""""""""""""""""""end
*
*          SELECT material,                         "#EC CI_NO_TRANSFORM
*                 plant,
*                 purchaseorder,
*                 purchaseorderitem,
*                 batch,
*                 goodsmovementrefdoctype,
*                 materialdocument,
*                 materialdocumentyear
*            FROM i_materialdocumentitem_2
*            FOR ALL ENTRIES IN @it_matitem03
*            WHERE material = @it_matitem03-material
*            AND batch = @it_matitem03-batch
*            AND plant = @it_matitem03-plant
*            AND goodsmovementrefdoctype = 'B'
*            INTO TABLE @DATA(it_purord03).
*        ENDIF.
***********************************************************************
**////////////////////////////////////////////////////////////////////////////////
*        IF it_prod54303 IS NOT INITIAL.
*          SELECT material,                         "#EC CI_NO_TRANSFORM
*                 plant,
*                 materialdocument,
*                 purchaseorder,
*                 purchaseorderitem,
*                 batch,
*                 quantityinbaseunit
*            FROM i_materialdocumentitem_2
*            FOR ALL ENTRIES IN @it_prod54303
*            WHERE purchaseorder IN @so_po
*            AND material = @it_prod54303-product
*            AND goodsmovementtype = '101'
*            AND batch IN @so_parbatch
*            AND plant IN @so_werks
*            INTO TABLE @DATA(it_matitem54303).
*        ENDIF.
**////////////////////////////////////////////////////////////////////////////////
*
*        IF it_matitem03 IS NOT INITIAL.
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 productdescription
*             FROM i_productdescription_2
*             FOR ALL ENTRIES IN @it_matitem03
*             WHERE product = @it_matitem03-material
*             INTO TABLE @DATA(it_proddesc03).
*
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 producttype
*            FROM i_product
*            FOR ALL ENTRIES IN @it_matitem03
*            WHERE product = @it_matitem03-material
*            INTO TABLE @DATA(it_parprodtype03).
*        ENDIF.
*
*        IF it_ord03 IS NOT INITIAL.
**          SELECT material, "#EC CI_NO_TRANSFORM  "#EC CI_FAE_NO_LINES_OK
**                 plant,
**                 materialdocument,
**                 orderid,
**                 orderitem,
**                 batch,
**                 totalgoodsmvtamtincccrcy,
**                 quantityinbaseunit
**            FROM i_materialdocumentitem_2
**            FOR ALL ENTRIES IN @it_matitem03
**            WHERE orderid = @it_matitem03-orderid
**            AND plant = @it_matitem03-plant
**            AND goodsmovementtype = '261'
**            AND batch IN @so_combatch
**            INTO TABLE @DATA(it_mat26103).
*
*          SELECT a~material,                         "#EC CI_NO_TRANSFORM
*                 a~plant,
*                 a~materialdocument,
*                 a~orderid,
*                 a~orderitem,
*                 a~batch,
*                 a~totalgoodsmvtamtincccrcy,
*                 a~quantityinbaseunit,
*                 b~creationTime
*            FROM i_materialdocumentitem_2 as a
*            inner join i_materialdocumentheader_2 as b
*            on a~Materialdocument = b~materialdocument
*            FOR ALL ENTRIES IN @it_ord03
*            WHERE a~orderid = @it_ord03-orderid
*            AND a~plant = @it_ord03-plant
*            AND a~goodsmovementtype = '261'
*            AND a~batch IN @so_combatch
*            and b~CreationTime ge @it_ord03-from_time
*            and b~creationTime le @it_ord03-to_time
*            INTO TABLE @DATA(it_mat26103).
*        ENDIF.
**////////////////////////////////////////////////////////////////////////////////
*        IF it_matitem54303 IS NOT INITIAL.
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 productdescription
*             FROM i_productdescription_2
*             FOR ALL ENTRIES IN @it_matitem54303
*             WHERE product = @it_matitem54303-material
*             INTO TABLE @DATA(it_proddesc54303).
*
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 producttype
*            FROM i_product
*            FOR ALL ENTRIES IN @it_matitem54303
*            WHERE product = @it_matitem54303-material
*            INTO TABLE @DATA(it_parprodtype54303).
*        ENDIF.
*
*        IF it_purord03 IS NOT INITIAL.
*          SELECT material, "#EC CI_NO_TRANSFORM "#EC CI_FAE_NO_LINES_OK
*                 plant,
*                 materialdocument,
*                 purchaseorder,
*                 purchaseorderitem,
*                 batch,
*                 totalgoodsmvtamtincccrcy,
*                 quantityinbaseunit
*            FROM i_materialdocumentitem_2
*            FOR ALL ENTRIES IN @it_purord03
*            WHERE  MaterialDocument = @it_purord03-MaterialDocument
*            and MaterialDocumentYear = @it_purord03-MaterialDocumentYear
*            and purchaseorder = @it_purord03-purchaseorder
*            AND plant = @it_purord03-plant
*            AND goodsmovementtype = '543'
*           " AND batch = @it_purord03-Batch "IN @so_combatch
*            INTO TABLE @DATA(it_mat54303).
*
*          SELECT material,                         "#EC CI_NO_TRANSFORM
*                 plant,
*                 materialdocument,
*                 purchaseorder,
*                 purchaseorderitem,
*                 batch,
*                 totalgoodsmvtamtincccrcy,
*                 quantityinbaseunit
*            FROM i_materialdocumentitem_2
*            FOR ALL ENTRIES IN @it_purord03
*            WHERE  MaterialDocument = @it_purord03-MaterialDocument
*            and MaterialDocumentYear = @it_purord03-MaterialDocumentYear
*            and purchaseorder = @it_purord03-purchaseorder
*            AND plant = @it_purord03-plant
*            AND goodsmovementtype = '101'
*            AND batch IN @so_combatch
*            INTO TABLE @DATA(it_mat543_03).
*
*        ENDIF.
**////////////////////////////////////////////////////////////////////////////////
*
*        IF it_mat26103 IS NOT INITIAL.
*
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 productdescription
*            FROM i_productdescription_2
*            FOR ALL ENTRIES IN @it_mat26103
*            WHERE product = @it_mat26103-material
*            INTO TABLE @DATA(it_compdesc03).
*
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 producttype
*            FROM i_product
*            FOR ALL ENTRIES IN @it_mat26103
*            WHERE product = @it_mat26103-material
*            INTO TABLE @DATA(it_ptype3).
*
*        ENDIF.
**////////////////////////////////////////////////////////////////////////////////
*        IF it_mat54303 IS NOT INITIAL.
*
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 productdescription
*            FROM i_productdescription_2
*            FOR ALL ENTRIES IN @it_mat54303
*            WHERE product = @it_mat54303-material
*            INTO TABLE @DATA(it_compdesc54303).
*
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 producttype
*            FROM i_product
*            FOR ALL ENTRIES IN @it_mat54303
*            WHERE product = @it_mat54303-material
*            INTO TABLE @DATA(it_ptype54303).
*
*        ENDIF.
*
*        IF it_mat543_03 IS NOT INITIAL.
*
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 productdescription
*            FROM i_productdescription_2
*            FOR ALL ENTRIES IN @it_mat543_03
*            WHERE product = @it_mat543_03-material
*            INTO TABLE @DATA(it_compdesc543_03).
*
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 producttype
*            FROM i_product
*            FOR ALL ENTRIES IN @it_mat543_03
*            WHERE product = @it_mat543_03-material
*            INTO TABLE @DATA(it_parprodtype543_03).
*
*        ENDIF.
*
**////////////////////////////////////////////////////////////////////////////////

*************************************Query for Child Component Level 5*************************************

*        IF it_mat26103 IS NOT INITIAL.
**          SELECT material,                         "#EC CI_NO_TRANSFORM
**                   plant,
**                   materialdocument,
**                   orderid,
**                   orderitem,
**                   batch,
**                   quantityinbaseunit
**              FROM i_materialdocumentitem_2
**              FOR ALL ENTRIES IN @it_mat26103
**              WHERE batch = @it_mat26103-batch
**              AND goodsmovementtype = '261'
**              AND plant IN @so_werks
**              INTO TABLE @DATA(it_matitem_04).
*
*          SELECT material,                         "#EC CI_NO_TRANSFORM
*                   plant,
*                   materialdocument,
*                   orderid,
*                   orderitem,
*                   batch,
*                   quantityinbaseunit
*              FROM i_materialdocumentitem_2
*              FOR ALL ENTRIES IN @it_mat26103
*              WHERE batch = @it_mat26103-batch
*              and material = @it_mat26103-material
*              AND goodsmovementtype = '101'
*              AND plant = @it_mat26103-plant
*              INTO TABLE @DATA(it_matitem_04).
*
*        ENDIF.
*
**////////////////////////////////////////////////////////////////////////////////
*        IF it_mat54303 IS NOT INITIAL.
*          SELECT material,                         "#EC CI_NO_TRANSFORM
*                 plant,
*                 materialdocument,
*                 purchaseorder,
*                 purchaseorderitem,
*                 batch,
*                 quantityinbaseunit
*             FROM i_materialdocumentitem_2
*             FOR ALL ENTRIES IN @it_mat54303
*             WHERE batch = @it_mat54303-batch
*             AND goodsmovementtype = '543'
*             AND plant IN @so_werks
*             INTO TABLE @DATA(it_matitem543_04).
*        ENDIF.
**////////////////////////////////////////////////////////////////////////////////
*
*        IF it_matitem_04 IS NOT INITIAL.
*          SELECT product                           "#EC CI_NO_TRANSFORM
*            FROM i_product
*            FOR ALL ENTRIES IN @it_matitem_04
*            WHERE product = @it_matitem_04-material
*            AND producttype IN ( 'HALB' , 'ZASS' )
*            INTO TABLE @DATA(it_prod04).
*
*          LOOP AT it_matitem_04 INTO DATA(wa_item3).
*
*            READ TABLE it_prod04 INTO DATA(wa_pprod3)
*                 WITH KEY product = wa_item3-material.
*
*            IF sy-subrc <> 0.
*              DELETE it_matitem_04 WHERE material = wa_item3-material.
*            ENDIF.
*
*          ENDLOOP.
*
*          SELECT product                           "#EC CI_NO_TRANSFORM
*            FROM i_product
*            FOR ALL ENTRIES IN @it_matitem_04
*            WHERE product = @it_matitem_04-material
*            AND producttype NOT IN ( 'HALB', 'ZASS' )
*            INTO TABLE @DATA(it_prod_04).
*        ENDIF.
**////////////////////////////////////////////////////////////////////////////////
*        IF it_matitem543_04 IS NOT INITIAL.
*          SELECT product                           "#EC CI_NO_TRANSFORM
*            FROM i_product
*            FOR ALL ENTRIES IN @it_matitem543_04
*            WHERE product = @it_matitem543_04-material
*            AND producttype IN ( 'HALB' , 'ZASS' )
*            INTO TABLE @DATA(it_prod54304).
*
*          SELECT product                           "#EC CI_NO_TRANSFORM
*            FROM i_product
*            FOR ALL ENTRIES IN @it_matitem543_04
*            WHERE product = @it_matitem543_04-material
*            AND producttype NOT IN ( 'HALB', 'ZASS' )
*            INTO TABLE @DATA(it_prod543_04).
*        ENDIF.
**////////////////////////////////////////////////////////////////////////////////
*
*        IF it_matitem_04 IS NOT INITIAL.
*          SELECT material,                         "#EC CI_NO_TRANSFORM
*                 plant,
*                 materialdocument,
*                 orderid,
*                 orderitem,
*                 batch,
*                 quantityinbaseunit
*            FROM i_materialdocumentitem_2
*            FOR ALL ENTRIES IN @it_matitem_04
**            WHERE orderid = @it_matitem_04-orderid
*            WHERE material = @it_matitem_04-material
*            AND goodsmovementtype = '101'
*            AND batch = @it_matitem_04-batch
*            AND plant = @it_matitem_04-plant
*            INTO TABLE @DATA(it_matitem04).
*        ENDIF.
*
*******************************************************************************************
*        IF it_matitem04 IS NOT INITIAL.
*          SELECT material,                         "#EC CI_NO_TRANSFORM
*                 plant,
*                 orderid,
*                 orderitem,
*                 batch,
*                 goodsmovementrefdoctype,
*                 materialdocument,
*                 materialdocumentyear
*            FROM i_materialdocumentitem_2
*            FOR ALL ENTRIES IN @it_matitem04
*            WHERE material = @it_matitem04-material
*            AND batch = @it_matitem04-batch
*            AND plant = @it_matitem04-plant
*            AND goodsmovementrefdoctype = 'F'
*            INTO TABLE @it_ord04.
*
*""""""""""""""""""""""Added by Trupti to get the 261 associated with 101 document
*         if it_ord04 is not initial.
*             select materialdocument,
*                    materialdocumentyear,
*                    createdbyuser,
*                    creationdate,
*                    creationtime
*               from I_MaterialDocumentHeader_2
*               for ALL entries in @it_ord04
*               where MaterialDocument =  @it_ord04-MaterialDocument
*                 and MaterialDocumentYear = @it_ord04-MaterialDocumentYear
*               into table @it_101.
*
*           loop at it_101 ASSIGNING FIELD-SYMBOL(<ls_101_4>).
*                CONVERT DATE <ls_101_4>-creationdate
*                TIME <ls_101_4>-creationtime
*                INTO TIME STAMP lv_timestamp
*                TIME ZONE 'UTC'.
*
*                lv_new_timestamp = cl_abap_tstmp=>add(
*                                     tstmp = lv_timestamp
*                                     secs  = 10 ).
*
*               CONVERT TIME STAMP lv_new_timestamp
*                TIME ZONE 'UTC'
*                INTO DATE lv_new_date
*                     TIME lv_new_time.
*
*             <ls_101_4>-from_time = <ls_101_4>-creationtime.
*             <ls_101_4>-to_time   =  lv_new_time.
*
*           endloop.
*          endif.
*
*          loop AT it_ord04  assigning field-symbol(<wa_ord4>).
*            read table it_101 into data(wa_101_4) with key materialdocument     = <wa_ord4>-materialdocument
*                                                         materialdocumentyear = <wa_ord4>-materialdocumentyear.
*             if wa_101_4 is not initial.
*              <wa_ord4>-from_time = wa_101_4-from_time.
*              <wa_ord4>-to_time   = wa_101_4-to_time.
*             endif.
*            clear : wa_101_4.
*          endloop.
*"""""""""""""""""""""""""""""""end
*
*          SELECT material,                         "#EC CI_NO_TRANSFORM
*                 plant,
*                 purchaseorder,
*                 purchaseorderitem,
*                 batch,
*                 goodsmovementrefdoctype,
*                 materialdocument,
*                 materialdocumentyear
*            FROM i_materialdocumentitem_2
*            FOR ALL ENTRIES IN @it_matitem04
*            WHERE material = @it_matitem04-material
*            AND batch = @it_matitem04-batch
*            AND plant = @it_matitem04-plant
*            AND goodsmovementrefdoctype = 'B'
*            INTO TABLE @DATA(it_purord04).
*        ENDIF.
***********************************************************************
*
**////////////////////////////////////////////////////////////////////////////////
*        IF it_prod54304 IS NOT INITIAL.
*          SELECT material,                         "#EC CI_NO_TRANSFORM
*                 plant,
*                 materialdocument,
*                 purchaseorder,
*                 purchaseorderitem,
*                 batch,
*                 quantityinbaseunit
*            FROM i_materialdocumentitem_2
*            FOR ALL ENTRIES IN @it_prod54304
*            WHERE purchaseorder IN @so_po
*            AND material = @it_prod54304-product
*            AND goodsmovementtype = '101'
*            AND batch IN @so_parbatch
*            AND plant IN @so_werks
*            INTO TABLE @DATA(it_matitem54304).
*        ENDIF.
**////////////////////////////////////////////////////////////////////////////////
*
*        IF it_matitem04 IS NOT INITIAL.
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 productdescription
*             FROM i_productdescription_2
*             FOR ALL ENTRIES IN @it_matitem04
*             WHERE product = @it_matitem04-material
*             INTO TABLE @DATA(it_proddesc04).
*
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 producttype
*            FROM i_product
*            FOR ALL ENTRIES IN @it_matitem04
*            WHERE product = @it_matitem04-material
*            INTO TABLE @DATA(it_parprodtype04).
*        ENDIF.
*
*        IF it_ord04 IS NOT INITIAL.
**          SELECT material, "#EC CI_NO_TRANSFORM "#EC CI_FAE_NO_LINES_OK
**                 plant,
**                 materialdocument,
**                 orderid,
**                 orderitem,
**                 batch,
**                 totalgoodsmvtamtincccrcy,
**                 quantityinbaseunit
**            FROM i_materialdocumentitem_2
**            FOR ALL ENTRIES IN @it_matitem04
**            WHERE orderid = @it_matitem04-orderid
**            AND plant = @it_matitem04-plant
**            AND goodsmovementtype = '261'
**            AND batch IN @so_combatch
**            INTO TABLE @DATA(it_mat26104).
*          SELECT a~material,                         "#EC CI_NO_TRANSFORM
*                 a~plant,
*                 a~materialdocument,
*                 a~orderid,
*                 a~orderitem,
*                 a~batch,
*                 a~totalgoodsmvtamtincccrcy,
*                 a~quantityinbaseunit,
*                 b~creationTime
*            FROM i_materialdocumentitem_2 as a
*            inner join i_materialdocumentheader_2 as b
*            on a~Materialdocument = b~materialdocument
*            FOR ALL ENTRIES IN @it_ord04
*            WHERE a~orderid = @it_ord04-orderid
*            AND a~plant = @it_ord04-plant
*            AND a~goodsmovementtype = '261'
*            AND a~batch IN @so_combatch
*            and b~CreationTime ge @it_ord04-from_time
*            and b~creationTime le @it_ord04-to_time
*            INTO TABLE @DATA(it_mat26104).
*        ENDIF.
**////////////////////////////////////////////////////////////////////////////////
*        IF it_matitem54304 IS NOT INITIAL.
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 productdescription
*             FROM i_productdescription_2
*             FOR ALL ENTRIES IN @it_matitem54304
*             WHERE product = @it_matitem54304-material
*             INTO TABLE @DATA(it_proddesc54304).
*
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 producttype
*            FROM i_product
*            FOR ALL ENTRIES IN @it_matitem54304
*            WHERE product = @it_matitem54304-material
*            INTO TABLE @DATA(it_parprodtype54304).
*        ENDIF.
*
*        IF it_purord04 IS NOT INITIAL.
*          SELECT material, "#EC CI_NO_TRANSFORM "#EC CI_FAE_NO_LINES_OK
*                 plant,
*                 materialdocument,
*                 purchaseorder,
*                 purchaseorderitem,
*                 batch,
*                 totalgoodsmvtamtincccrcy,
*                 quantityinbaseunit
*            FROM i_materialdocumentitem_2
*            FOR ALL ENTRIES IN @it_purord04
*            WHERE  MaterialDocument = @it_purord04-MaterialDocument
*            and MaterialDocumentYear = @it_purord04-MaterialDocumentYear
*            and purchaseorder = @it_purord04-purchaseorder
*            AND plant = @it_purord04-plant
*            AND goodsmovementtype = '543'
**            AND batch IN @so_combatch
*            INTO TABLE @DATA(it_mat54304).
*
*          SELECT material,                         "#EC CI_NO_TRANSFORM
*                 plant,
*                 materialdocument,
*                 purchaseorder,
*                 purchaseorderitem,
*                 batch,
*                 totalgoodsmvtamtincccrcy,
*                 quantityinbaseunit
*            FROM i_materialdocumentitem_2
*            FOR ALL ENTRIES IN @it_purord04
*            WHERE MaterialDocument = @it_purord04-MaterialDocument
*            and MaterialDocumentYear = @it_purord04-MaterialDocumentYear
*            and purchaseorder = @it_purord04-purchaseorder
*            AND plant = @it_purord04-plant
*            AND goodsmovementtype = '101'
*            AND batch IN @so_combatch
*            INTO TABLE @DATA(it_mat543_04).
*
*        ENDIF.
**////////////////////////////////////////////////////////////////////////////////
*
*        IF it_mat26104 IS NOT INITIAL.
*
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 productdescription
*            FROM i_productdescription_2
*            FOR ALL ENTRIES IN @it_mat26104
*            WHERE product = @it_mat26104-material
*            INTO TABLE @DATA(it_compdesc04).
*
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 producttype
*            FROM i_product
*            FOR ALL ENTRIES IN @it_mat26104
*            WHERE product = @it_mat26104-material
*            INTO TABLE @DATA(it_ptype4).
*
*        ENDIF.
**////////////////////////////////////////////////////////////////////////////////
*        IF it_mat54304 IS NOT INITIAL.
*
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 productdescription
*            FROM i_productdescription_2
*            FOR ALL ENTRIES IN @it_mat54304
*            WHERE product = @it_mat54304-material
*            INTO TABLE @DATA(it_compdesc54304).
*
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 producttype
*            FROM i_product
*            FOR ALL ENTRIES IN @it_mat54304
*            WHERE product = @it_mat54304-material
*            INTO TABLE @DATA(it_ptype54304).
*
*        ENDIF.
*
*        IF it_mat543_04 IS NOT INITIAL.
*
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 productdescription
*            FROM i_productdescription_2
*            FOR ALL ENTRIES IN @it_mat543_04
*            WHERE product = @it_mat543_04-material
*            INTO TABLE @DATA(it_compdesc543_04).
*
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 producttype
*            FROM i_product
*            FOR ALL ENTRIES IN @it_mat543_04
*            WHERE product = @it_mat543_04-material
*            INTO TABLE @DATA(it_parprodtype543_04).
*
*        ENDIF.
*
**////////////////////////////////////////////////////////////////////////////////

*************************************Query for Child Component Level 6*************************************

*        IF it_mat26104 IS NOT INITIAL.
**          SELECT material,                         "#EC CI_NO_TRANSFORM
**                   plant,
**                   materialdocument,
**                   orderid,
**                   orderitem,
**                   batch,
**                   quantityinbaseunit
**              FROM i_materialdocumentitem_2
**              FOR ALL ENTRIES IN @it_mat26104
**              WHERE batch = @it_mat26104-batch
**              AND goodsmovementtype = '261'
**              AND plant IN @so_werks
**              INTO TABLE @DATA(it_matitem_05).
*
*          SELECT material,                         "#EC CI_NO_TRANSFORM
*                   plant,
*                   materialdocument,
*                   orderid,
*                   orderitem,
*                   batch,
*                   quantityinbaseunit
*              FROM i_materialdocumentitem_2
*              FOR ALL ENTRIES IN @it_mat26104
*              WHERE batch = @it_mat26104-batch
*               and material = @it_mat26104-material
*              AND goodsmovementtype = '101'
*              AND plant = @it_mat26104-plant
*              INTO TABLE @DATA(it_matitem_05).
*        ENDIF.
*
**////////////////////////////////////////////////////////////////////////////////
*        IF it_mat54304 IS NOT INITIAL.
*          SELECT material,                         "#EC CI_NO_TRANSFORM
*                 plant,
*                 materialdocument,
*                 purchaseorder,
*                 purchaseorderitem,
*                 batch,
*                 quantityinbaseunit
*             FROM i_materialdocumentitem_2
*             FOR ALL ENTRIES IN @it_mat54304
*             WHERE batch = @it_mat54304-batch
*             AND goodsmovementtype = '543'
*             AND plant IN @so_werks
*             INTO TABLE @DATA(it_matitem543_05).
*        ENDIF.
**////////////////////////////////////////////////////////////////////////////////
*
*        IF it_matitem_05 IS NOT INITIAL.
*          SELECT product                           "#EC CI_NO_TRANSFORM
*            FROM i_product
*            FOR ALL ENTRIES IN @it_matitem_05
*            WHERE product = @it_matitem_05-material
*            AND producttype IN ( 'HALB' , 'ZASS' )
*            INTO TABLE @DATA(it_prod05).
*
*          LOOP AT it_matitem_05 INTO DATA(wa_item4).
*
*            READ TABLE it_prod05 INTO DATA(wa_pprod4)
*                 WITH KEY product = wa_item4-material.
*
*            IF sy-subrc <> 0.
*              DELETE it_matitem_05 WHERE material = wa_item4-material.
*            ENDIF.
*
*          ENDLOOP.
*
*          SELECT product                           "#EC CI_NO_TRANSFORM
*            FROM i_product
*            FOR ALL ENTRIES IN @it_matitem_05
*            WHERE product = @it_matitem_05-material
*            AND producttype NOT IN ( 'HALB', 'ZASS' )
*            INTO TABLE @DATA(it_prod_05).
*        ENDIF.
**////////////////////////////////////////////////////////////////////////////////
*        IF it_matitem543_05 IS NOT INITIAL.
*          SELECT product                           "#EC CI_NO_TRANSFORM
*            FROM i_product
*            FOR ALL ENTRIES IN @it_matitem543_05
*            WHERE product = @it_matitem543_05-material
*            AND producttype IN ( 'HALB' , 'ZASS' )
*            INTO TABLE @DATA(it_prod54305).
*
*          SELECT product                           "#EC CI_NO_TRANSFORM
*            FROM i_product
*            FOR ALL ENTRIES IN @it_matitem543_05
*            WHERE product = @it_matitem543_05-material
*            AND producttype NOT IN ( 'HALB', 'ZASS' )
*            INTO TABLE @DATA(it_prod543_05).
*        ENDIF.
**////////////////////////////////////////////////////////////////////////////////
*
*        IF it_matitem_05 IS NOT INITIAL.
*          SELECT material,                         "#EC CI_NO_TRANSFORM
*                 plant,
*                 materialdocument,
*                 orderid,
*                 orderitem,
*                 batch,
*                 quantityinbaseunit
*            FROM i_materialdocumentitem_2
*            FOR ALL ENTRIES IN @it_matitem_05
**            WHERE orderid = @it_matitem_05-orderid
*            WHERE material = @it_matitem_05-material
*            AND goodsmovementtype = '101'
*            AND batch = @it_matitem_05-batch
*            AND plant = @it_matitem_05-plant
*            INTO TABLE @DATA(it_matitem05).
*        ENDIF.
*
*******************************************************************************************
*        IF it_matitem05 IS NOT INITIAL.
*          SELECT material,                         "#EC CI_NO_TRANSFORM
*                 plant,
*                 orderid,
*                 orderitem,
*                 batch,
*                 goodsmovementrefdoctype,
*                 materialdocument,
*                 materialdocumentyear
*            FROM i_materialdocumentitem_2
*            FOR ALL ENTRIES IN @it_matitem05
*            WHERE material = @it_matitem05-material
*            AND batch = @it_matitem05-batch
*            AND plant = @it_matitem05-plant
*            AND goodsmovementrefdoctype = 'F'
*            INTO TABLE @it_ord05.
*
*""""""""""""""""""""""Added by Trupti to get the 261 associated with 101 document
*         if it_ord05 is not initial.
*             select materialdocument,
*                    materialdocumentyear,
*                    createdbyuser,
*                    creationdate,
*                    creationtime
*               from I_MaterialDocumentHeader_2
*               for ALL entries in @it_ord05
*               where MaterialDocument =  @it_ord05-MaterialDocument
*                 and MaterialDocumentYear = @it_ord05-MaterialDocumentYear
*               into table @it_101.
*
*           loop at it_101 ASSIGNING FIELD-SYMBOL(<ls_101_5>).
*                CONVERT DATE <ls_101_5>-creationdate
*                TIME <ls_101_5>-creationtime
*                INTO TIME STAMP lv_timestamp
*                TIME ZONE 'UTC'.
*
*                lv_new_timestamp = cl_abap_tstmp=>add(
*                                     tstmp = lv_timestamp
*                                     secs  = 10 ).
*
*               CONVERT TIME STAMP lv_new_timestamp
*                TIME ZONE 'UTC'
*                INTO DATE lv_new_date
*                     TIME lv_new_time.
*
*             <ls_101_5>-from_time = <ls_101_5>-creationtime.
*             <ls_101_5>-to_time   =  lv_new_time.
*
*           endloop.
*          endif.
*
*          loop AT it_ord05  assigning field-symbol(<wa_ord5>).
*            read table it_101 into data(wa_101_5) with key materialdocument     = <wa_ord5>-materialdocument
*                                                         materialdocumentyear = <wa_ord5>-materialdocumentyear.
*             if wa_101_5 is not initial.
*              <wa_ord5>-from_time = wa_101_5-from_time.
*              <wa_ord5>-to_time   = wa_101_5-to_time.
*             endif.
*            clear : wa_101_5.
*          endloop.
*"""""""""""""""""""""""""""""""end
*
*          SELECT material,                         "#EC CI_NO_TRANSFORM
*                 plant,
*                 purchaseorder,
*                 purchaseorderitem,
*                 batch,
*                 goodsmovementrefdoctype,
*                 materialdocument,
*                 materialdocumentyear
*            FROM i_materialdocumentitem_2
*            FOR ALL ENTRIES IN @it_matitem05
*            WHERE material = @it_matitem05-material
*            AND batch = @it_matitem05-batch
*            AND plant = @it_matitem05-plant
*            AND goodsmovementrefdoctype = 'B'
*            INTO TABLE @DATA(it_purord05).
*        ENDIF.
***********************************************************************
*
**////////////////////////////////////////////////////////////////////////////////
*        IF it_prod54304 IS NOT INITIAL.
*          SELECT material, "#EC CI_NO_TRANSFORM "#EC CI_FAE_NO_LINES_OK
*                 plant,
*                 materialdocument,
*                 purchaseorder,
*                 purchaseorderitem,
*                 batch,
*                 quantityinbaseunit
*            FROM i_materialdocumentitem_2
*            FOR ALL ENTRIES IN @it_prod54305
*            WHERE purchaseorder IN @so_po
*            AND material = @it_prod54305-product
*            AND goodsmovementtype = '101'
*            AND batch IN @so_parbatch
*            AND plant IN @so_werks
*            INTO TABLE @DATA(it_matitem54305).
*        ENDIF.
**////////////////////////////////////////////////////////////////////////////////
*
*        IF it_matitem04 IS NOT INITIAL.
*          SELECT product,  "#EC CI_NO_TRANSFORM "#EC CI_FAE_NO_LINES_OK
*                 productdescription
*             FROM i_productdescription_2
*             FOR ALL ENTRIES IN @it_matitem05
*             WHERE product = @it_matitem05-material
*             INTO TABLE @DATA(it_proddesc05).
*
*          SELECT product,  "#EC CI_NO_TRANSFORM "#EC CI_FAE_NO_LINES_OK
*                 producttype
*            FROM i_product
*            FOR ALL ENTRIES IN @it_matitem05
*            WHERE product = @it_matitem05-material
*            INTO TABLE @DATA(it_parprodtype05).
*        ENDIF.
*
*        IF it_ord05 IS NOT INITIAL.
**          SELECT material, "#EC CI_NO_TRANSFORM "#EC CI_FAE_NO_LINES_OK
**                 plant,
**                 materialdocument,
**                 orderid,
**                 orderitem,
**                 batch,
**                 totalgoodsmvtamtincccrcy,
**                 quantityinbaseunit
**            FROM i_materialdocumentitem_2
**            FOR ALL ENTRIES IN @it_matitem05
**            WHERE orderid = @it_matitem05-orderid
**            AND plant = @it_matitem05-plant
**            AND goodsmovementtype = '261'
**            AND batch IN @so_combatch
**            INTO TABLE @DATA(it_mat26105).
*
*          SELECT a~material,                         "#EC CI_NO_TRANSFORM
*                 a~plant,
*                 a~materialdocument,
*                 a~orderid,
*                 a~orderitem,
*                 a~batch,
*                 a~totalgoodsmvtamtincccrcy,
*                 a~quantityinbaseunit,
*                 b~creationTime
*            FROM i_materialdocumentitem_2 as a
*            inner join i_materialdocumentheader_2 as b
*            on a~Materialdocument = b~materialdocument
*            FOR ALL ENTRIES IN @it_ord05
*            WHERE a~orderid = @it_ord05-orderid
*            AND a~plant = @it_ord05-plant
*            AND a~goodsmovementtype = '261'
*            AND a~batch IN @so_combatch
*            and b~CreationTime ge @it_ord05-from_time
*            and b~creationTime le @it_ord05-to_time
*            INTO TABLE @DATA(it_mat26105).
*
*        ENDIF.
**////////////////////////////////////////////////////////////////////////////////
*        IF it_matitem54305 IS NOT INITIAL.
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 productdescription
*             FROM i_productdescription_2
*             FOR ALL ENTRIES IN @it_matitem54305
*             WHERE product = @it_matitem54305-material
*             INTO TABLE @DATA(it_proddesc54305).
*
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 producttype
*            FROM i_product
*            FOR ALL ENTRIES IN @it_matitem54305
*            WHERE product = @it_matitem54305-material
*            INTO TABLE @DATA(it_parprodtype54305).
*        ENDIF.
*
*        IF it_purord05 IS NOT INITIAL.
*          SELECT material, "#EC CI_NO_TRANSFORM "#EC CI_FAE_NO_LINES_OK
*                 plant,
*                 materialdocument,
*                 purchaseorder,
*                 purchaseorderitem,
*                 batch,
*                 totalgoodsmvtamtincccrcy,
*                 quantityinbaseunit
*            FROM i_materialdocumentitem_2
*            FOR ALL ENTRIES IN @it_purord05
*            WHERE MaterialDocument = @it_purord05-MaterialDocument
*            and MaterialDocumentYear = @it_purord05-MaterialDocumentYear
*            and purchaseorder = @it_purord05-purchaseorder
*            AND plant = @it_purord05-plant
*            AND goodsmovementtype = '543'
**            AND batch IN @so_combatch
*            INTO TABLE @DATA(it_mat54305).
*
*          SELECT material,                         "#EC CI_NO_TRANSFORM
*                 plant,
*                 materialdocument,
*                 purchaseorder,
*                 purchaseorderitem,
*                 batch,
*                 totalgoodsmvtamtincccrcy,
*                 quantityinbaseunit
*            FROM i_materialdocumentitem_2
*            FOR ALL ENTRIES IN @it_purord05
*            WHERE  MaterialDocument = @it_purord05-MaterialDocument
*            and MaterialDocumentYear = @it_purord05-MaterialDocumentYear
*            and purchaseorder = @it_purord05-purchaseorder
*            AND plant = @it_purord05-plant
*            AND goodsmovementtype = '101'
*            AND batch IN @so_combatch
*            INTO TABLE @DATA(it_mat543_05).
*
*        ENDIF.
**////////////////////////////////////////////////////////////////////////////////
*
*        IF it_mat26105 IS NOT INITIAL.
*
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 productdescription
*            FROM i_productdescription_2
*            FOR ALL ENTRIES IN @it_mat26105
*            WHERE product = @it_mat26105-material
*            INTO TABLE @DATA(it_compdesc05).
*
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 producttype
*            FROM i_product
*            FOR ALL ENTRIES IN @it_mat26105
*            WHERE product = @it_mat26105-material
*            INTO TABLE @DATA(it_ptype5).
*
*        ENDIF.
**////////////////////////////////////////////////////////////////////////////////
*        IF it_mat54305 IS NOT INITIAL.
*
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 productdescription
*            FROM i_productdescription_2
*            FOR ALL ENTRIES IN @it_mat54305
*            WHERE product = @it_mat54305-material
*            INTO TABLE @DATA(it_compdesc54305).
*
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 producttype
*            FROM i_product
*            FOR ALL ENTRIES IN @it_mat54305
*            WHERE product = @it_mat54305-material
*            INTO TABLE @DATA(it_ptype54305).
*
*        ENDIF.
*
*        IF it_mat543_05 IS NOT INITIAL.
*
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 productdescription
*            FROM i_productdescription_2
*            FOR ALL ENTRIES IN @it_mat543_05
*            WHERE product = @it_mat543_05-material
*            INTO TABLE @DATA(it_compdesc543_05).
*
*          SELECT product,                          "#EC CI_NO_TRANSFORM
*                 producttype
*            FROM i_product
*            FOR ALL ENTRIES IN @it_mat543_05
*            WHERE product = @it_mat543_05-material
*            INTO TABLE @DATA(it_parprodtype543_05).
*
*        ENDIF.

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

*        READ ENTITIES OF i_billofmaterialtp_2
*   ENTITY billofmaterial
*   EXECUTE explodebom
*   FROM VALUE #(
*     (
*       billofmaterial         = '00000001'
*       plant                  = '1002'  "wa_final-plant
*       material               = 'F0300910000'"wa_final-parentmat
**       billofmaterialcategory = 'M'
*       %param = VALUE #(
*         bomexplosionapplication = 'CS03'
*         requiredquantity        = 1
*         explodebomlevelvalue    = 0
*         bomexplosionismultilevel = '99'
*       )
*     )
*   )
*   RESULT   DATA(lt_bom_final)
*   FAILED   DATA(ls_failed)
*   REPORTED DATA(ls_reported).


        LOOP AT it_matitem INTO DATA(wa_matitem).
          READ TABLE it_proddesc INTO DATA(wa_proddesc) WITH KEY product = wa_matitem-material.
          READ TABLE it_parprodtype INTO DATA(wa_parprodtype) WITH KEY product = wa_matitem-material.
          LOOP AT it_porder INTO DATA(wa_porder) WHERE productionorder = wa_matitem-orderid.
            IF it_ord IS NOT INITIAL.
*              READ TABLE it_ord INTO DATA(wa_ord) WITH KEY material = wa_matitem-material
*                                                             plant    = wa_matitem-plant
*                                                             batch = wa_matitem-batch
*                                                           goodsmovementrefdoctype = 'F'.

              LOOP AT it_ord INTO DATA(wa_ord) WHERE material = wa_matitem-material
                                               AND plant    = wa_matitem-plant
                                               AND batch = wa_matitem-batch.
""""""""""""""""""""""Added by Trupti to get the 261 associated with 101 document

                 if wa_ord is not initial.
                     select materialdocument,
                            materialdocumentyear,
                            createdbyuser,
                            creationdate,
                            creationtime
                       from I_MaterialDocumentHeader_2
*                       for ALL entries in @it_ord
                       where MaterialDocument =  @wa_ord-MaterialDocument
                         and MaterialDocumentYear = @wa_ord-MaterialDocumentYear
                       into table @it_101.

                   loop at it_101 ASSIGNING FIELD-SYMBOL(<ls_101>).
                        CONVERT DATE <ls_101>-creationdate
                        TIME <ls_101>-creationtime
                        INTO TIME STAMP lv_timestamp
                        TIME ZONE 'UTC'.

                        lv_new_timestamp = cl_abap_tstmp=>add(
                                             tstmp = lv_timestamp
                                             secs  = 10 ).

                       CONVERT TIME STAMP lv_new_timestamp
                        TIME ZONE 'UTC'
                        INTO DATE lv_new_date
                             TIME lv_new_time.

                     <ls_101>-from_time = <ls_101>-creationtime.
                     <ls_101>-to_time   =  lv_new_time.

                   endloop.
                  endif.

*                  loop AT it_ord  assigning field-symbol(<wa_ord>).
                    read table it_101 into data(wa_101) with key materialdocument     = wa_ord-materialdocument
                                                                 materialdocumentyear = wa_ord-materialdocumentyear.
                     if wa_101 is not initial.
                      wa_ord-from_time = wa_101-from_time.
                      wa_ord-to_time   = wa_101-to_time.
                     endif.
                    clear : wa_101.
                     free : it_101.

                  SELECT a~material,                         "#EC CI_NO_TRANSFORM
                         a~plant,
                         a~materialdocument,
                         a~orderid,
                         a~orderitem,
                         a~batch,
                         a~totalgoodsmvtamtincccrcy,
                         a~quantityinbaseunit,
                         a~entryunit,
                         b~creationTime
                    FROM i_materialdocumentitem_2 as a
                    inner join i_materialdocumentheader_2 as b
                    on a~Materialdocument = b~materialdocument
*                    FOR ALL ENTRIES IN @it_ord
                    WHERE a~orderid = @wa_ord-orderid
                    AND a~plant = @wa_ord-plant
                    AND a~goodsmovementtype = '261'
                    AND a~batch IN @so_combatch
                    and b~CreationTime ge @wa_ord-from_time
                    and b~creationTime le @wa_ord-to_time
*                    and Batch = @it_ord-Batch
                    INTO TABLE @DATA(it_mat261).

               IF IT_MAT261 IS NOT INITIAL.
                SELECT material,                         "#EC CI_NO_TRANSFORM
                       plant,
                       materialdocument,
                       orderid,
                       orderitem,
                       batch,
                       quantityinbaseunit,
                       postingdate,
                       totalgoodsmvtamtincccrcy,
                       entryunit
                  FROM i_materialdocumentitem_2
                  FOR ALL ENTRIES IN @it_mat261
                  WHERE batch = @it_mat261-batch
                  and material = @it_mat261-Material
                  AND goodsmovementtype in ( '561','511' )
                  AND plant = @it_mat261-Plant
                  INTO TABLE @DATA(it_mat561).
                  """""""""""""""""""""""""""""""""""Added for 561/511


                IF it_mat561 IS NOT INITIAL.

                  SELECT product,                          "#EC CI_NO_TRANSFORM
                         productdescription
                    FROM i_productdescription_2
                    FOR ALL ENTRIES IN @it_mat561
                    WHERE product = @it_mat561-material
                    INTO TABLE @DATA(it_compdesc561).

                  SELECT product,                          "#EC CI_NO_TRANSFORM
                         producttype
                    FROM i_product
                    FOR ALL ENTRIES IN @it_mat561
                    WHERE product = @it_mat561-material
                    INTO TABLE @DATA(it_parprodtype561).

                ENDIF.
              ENDIF.

                  SELECT material,                         "#EC CI_NO_TRANSFORM
                         plant,
                         purchaseorder,
                         purchaseorderitem,
                         batch,
                         goodsmovementrefdoctype,
                         materialdocument,
                         materialdocumentyear,
                         quantityinbaseunit,
                         totalgoodsmvtamtincccrcy,
                         entryunit
                    FROM i_materialdocumentitem_2
*                    FOR ALL ENTRIES IN @it_matitem
                    WHERE material = @wa_matitem-material
                    AND batch = @wa_matitem-batch
                    AND plant = @wa_matitem-plant
                    AND goodsmovementrefdoctype = 'B'
                    INTO TABLE @DATA(it_purord).
*                ENDIF.

                if it_ord is not INITIAL.
                endif.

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
                    WHERE  MaterialDocument = @it_purord-MaterialDocument
                    and MaterialDocumentYear = @it_purord-MaterialDocumentYear
                    and purchaseorder = @it_purord-purchaseorder
                    AND plant = @it_purord-plant
                    AND goodsmovementtype = '543'
*                    AND batch IN @so_combatch
                    INTO TABLE @DATA(it_mat543).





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
                    WHERE materialDocument = @it_purord-MaterialDocument
                    and MaterialDocumentYear = @it_purord-MaterialDocumentYear
                    and purchaseorder = @it_purord-purchaseorder
                    AND plant = @it_purord-plant
                    AND goodsmovementtype = '101'
                    AND batch IN @so_combatch
                    INTO TABLE @DATA(it_mat543_00).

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

                IF it_mat543_00 IS NOT INITIAL.

                  SELECT product,                          "#EC CI_NO_TRANSFORM
                         productdescription
                    FROM i_productdescription_2
                    FOR ALL ENTRIES IN @it_mat543_00
                    WHERE product = @it_mat543_00-material
                    INTO TABLE @DATA(it_compdesc543_00).

                  SELECT product,                          "#EC CI_NO_TRANSFORM
                         producttype
                    FROM i_product
                    FOR ALL ENTRIES IN @it_mat543_00
                    WHERE product = @it_mat543_00-material
                    INTO TABLE @DATA(it_parprodtype543_00).

                ENDIF.

*                  endloop.

"""""""""""""""""""""""""""""""end
                LOOP AT it_mat261 INTO DATA(wa_mat261) WHERE orderid = wa_ord-orderid and creationtime between wa_ord-from_time and wa_ord-to_time.
                  READ TABLE it_compdesc INTO DATA(wa_compdesc) WITH KEY product = wa_mat261-material.
                  READ TABLE it_parprodtype_01 INTO DATA(wa_parprodtype_01) WITH KEY product = wa_mat261-material.


                  lv_comp = wa_mat261-material.
                  lv_comp01 = wa_matitem-material.
                  lv_prodtype = wa_parprodtype_01-producttype.
*                  if lv_prodtype = 'HALB'.
                      select single * from I_ProductionOrderComponent  where material = @wa_mat261-Material and ProductionOrder = @wa_mat261-OrderID into @data(wa_pcomp).
                      select single * from I_ProductionOrderItem where ProductionOrder = @wa_ord-orderid and ProductionOrderItem = @wa_ord-orderitem into @data(wa_pord).
*                      wa_mat261-QuantityInBaseUnit  = ( wa_pcomp-RequiredQuantity / wa_pord-PlannedTotalQty ) * wa_matitem-quantityinbaseunit .."wa_mat261-quantityinbaseunit.
*                      modify : it_mat261 from wa_mat261.
                      clear : wa_pcomp,wa_pord.
*                  endif.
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
                     wa_final-price = wa_mat261-totalgoodsmvtamtincccrcy / wa_mat261-quantityinbaseunit.
*                    select single * from I_ProductionOrderComponent  where material = @wa_mat261-Material and ProductionOrder = @wa_mat261-OrderID into @wa_pcomp.
*                    select single * from I_ProductionOrderItem where ProductionOrder = @wa_ord-orderid and ProductionOrderItem = @wa_ord-orderitem into @wa_pord.
*                    wa_final-compqty = ( wa_pcomp-RequiredQuantity / wa_pord-PlannedTotalQty ) * wa_matitem-quantityinbaseunit .."wa_mat261-quantityinbaseunit.
*                    clear : wa_pord,wa_pcomp.
                    wa_final-compqty = wa_mat261-quantityinbaseunit.
                    wa_final-componantdesc = wa_compdesc-productdescription.
*                    wa_final-qty261 = wa_mat261-quantityinbaseunit.
*                    wa_final-price = wa_mat261-totalgoodsmvtamtincccrcy / wa_mat261-quantityinbaseunit.
                     wa_final-amount = wa_final-CompQty * wa_final-price.
                  ENDIF.

                  wa_final-level1 = '1'.
                  wa_final-budat = wa_matitem-postingdate.

                  APPEND: wa_final TO lt_final.
                  CLEAR: wa_final, wa_mat261, wa_compdesc, lv_comp.

                ENDLOOP.
                CLEAR: wa_ord.
              ENDLOOP.
            ENDIF.

            IF it_purord IS NOT INITIAL.
              LOOP AT it_purord INTO DATA(wa_purord) WHERE material = wa_matitem-material
                                                       AND plant    = wa_matitem-plant.
*                READ TABLE it_purord INTO DATA(wa_purord) WITH KEY material = wa_matitem-material
*                                                               plant    = wa_matitem-plant
*                                                               goodsmovementrefdoctype = 'B'.
               if it_mat543 is not initial.
                LOOP AT it_mat543 INTO DATA(wa_mat543) WHERE purchaseorder = wa_purord-purchaseorder.
                  READ TABLE it_compdescpo INTO DATA(wa_compdescpo) WITH KEY product = wa_mat543-material.
                  READ TABLE it_parprodtypepo_01 INTO DATA(wa_parprodtypepo_01) WITH KEY product = wa_mat543-material.

                  lv_comp = wa_mat543-material.
                  lv_comp01 = wa_matitem-material.
                  lv_prodtype = wa_parprodtypepo_01-producttype.

*                  if lv_prodtype = 'HALB'.
*                      wa_mat543-QuantityInBaseUnit  = ( wa_mat543-quantityinbaseunit / wa_matitem-quantityinbaseunit  ) * wa_matitem-quantityinbaseunit .."wa_mat261-quantityinbaseunit.
*                      modify : it_mat543 from wa_mat543.
*                      clear : wa_pcomp,wa_pord.
*                  endif.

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
                    wa_final-componant = wa_mat543-material.
                    wa_final-compmatdocno = wa_mat543-materialdocument.
                    wa_final-compbatch = wa_mat543-batch.
                    wa_final-compqty = ( wa_mat543-quantityinbaseunit / wa_matitem-quantityinbaseunit ) *  wa_matitem-quantityinbaseunit.
*                    clear : wa_261.
*                    wa_final-compqty = wa_mat543-quantityinbaseunit.
                    wa_final-componantdesc = wa_compdescpo-productdescription.
                    wa_final-price = wa_mat543-totalgoodsmvtamtincccrcy / wa_mat543-quantityinbaseunit.
                    wa_final-amount = wa_final-CompQty * wa_final-price.

                  ENDIF.

                  wa_final-level1 = '1'.
                  wa_final-budat = wa_matitem-postingdate.

                  APPEND: wa_final TO lt_final.
                  CLEAR: wa_final, wa_mat543, wa_compdescpo, lv_comp.

                ENDLOOP.
               else.   """"""""""""""""""""""""""""For 101 with direct purchase

                  lv_comp = wa_purord-material.
                  lv_comp01 = wa_matitem-material.
                  lv_prodtype = wa_parprodtypepo_01-producttype.

*                  if lv_prodtype = 'HALB'.
*                      wa_mat543-QuantityInBaseUnit  = ( wa_mat543-quantityinbaseunit / wa_matitem-quantityinbaseunit  ) * wa_matitem-quantityinbaseunit .."wa_mat261-quantityinbaseunit.
*                      modify : it_mat543 from wa_mat543.
*                      clear : wa_pcomp,wa_pord.
*                  endif.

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
                    wa_final-componant = wa_purord-material.
                    wa_final-compmatdocno = wa_purord-materialdocument.
                    wa_final-compbatch = wa_purord-batch.
                    wa_final-compqty = ( wa_purord-quantityinbaseunit / wa_matitem-quantityinbaseunit ) *  wa_matitem-quantityinbaseunit.
*                    clear : wa_261.
*                    wa_final-compqty = wa_mat543-quantityinbaseunit.
                    wa_final-componantdesc = wa_compdescpo-productdescription.
                    wa_final-price = wa_purord-totalgoodsmvtamtincccrcy / wa_purord-quantityinbaseunit.
                    wa_final-amount = wa_final-CompQty * wa_final-price.

                  ENDIF.

                  wa_final-level1 = '1'.
                  wa_final-budat = wa_matitem-postingdate.

                  APPEND: wa_final TO lt_final.
                  CLEAR: wa_final, wa_mat543, wa_compdescpo, lv_comp.


               endif.
              ENDLOOP.
            ENDIF.
*"""""""""""""""""""""""""""""""""""""""""""For 561/511 records
                 LOOP AT it_mat561 INTO DATA(wa_mat561) .
                  READ TABLE it_compdesc561 INTO DATA(wa_compdesc561) WITH KEY product = wa_mat561-material.
                  READ TABLE it_parprodtype561 INTO DATA(wa_parprodtype561) WITH KEY product = wa_mat561-material.

                  lv_comp = wa_mat561-material.
                  lv_comp01 = wa_matitem-material.
                  lv_prodtype = wa_parprodtype561-producttype.

*                  if lv_prodtype = 'HALB'.
*                      wa_mat543-QuantityInBaseUnit  = ( wa_mat543-quantityinbaseunit / wa_matitem-quantityinbaseunit  ) * wa_matitem-quantityinbaseunit .."wa_mat261-quantityinbaseunit.
*                      modify : it_mat543 from wa_mat543.
*                      clear : wa_pcomp,wa_pord.
*                  endif.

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
                  IF lv_prodtype = 'ZASS' OR lv_prodtype = 'HALB'." OR lv_prodtype = 'ZBOP'.
                    wa_final-componant = wa_mat561-material.
                    wa_final-compmatdocno = wa_mat561-materialdocument.
                    wa_final-compbatch = wa_mat561-batch.

                    read table it_mat261 into wa_mat261 with key Material = wa_mat561-material
                                                                    plant = wa_mat561-plant.

                    wa_final-compqty = wa_mat261-QuantityInBaseUnit."( wa_mat561-quantityinbaseunit / wa_matitem-quantityinbaseunit ) *  wa_matitem-quantityinbaseunit.
*                    clear : wa_261.
*                    wa_final-compqty = wa_mat543-quantityinbaseunit.
                    wa_final-componantdesc = wa_compdesc561-productdescription.
                    wa_final-price = wa_mat561-totalgoodsmvtamtincccrcy / wa_mat561-quantityinbaseunit.
                    wa_final-amount = wa_final-CompQty * wa_final-price.

                  ENDIF.

                  wa_final-level1 = '1'.
                  wa_final-budat = wa_matitem-postingdate.

                  APPEND: wa_final TO lt_final.
                  CLEAR: wa_final, wa_mat561, wa_compdesc561, lv_comp,wa_mat261.

                ENDLOOP.





                CLEAR: wa_porder.

          ENDLOOP.
          CLEAR:  it_proddesc, it_parprodtype.


*        ENDLOOP.""""""""""""""""commented by trupti and added at the end of the final loop

        SORT lt_final ASCENDING BY componant.
        DELETE lt_final WHERE componant = ''.

*        SORT lt_final ASCENDING BY level1 parentmat ParentMatbatch componant parentmatqty compqty compbatch.
*        DELETE ADJACENT DUPLICATES FROM lt_final COMPARING level1 parentmat ParentMatbatch componant parentmatqty compqty compbatch.

*************************************Level 2*************************************
        IF it_mat261 IS NOT INITIAL.
*          SELECT material,                         "#EC CI_NO_TRANSFORM
*                   plant,
*                   materialdocument,
*                   orderid,
*                   orderitem,
*                   batch,
*                   quantityinbaseunit
*              FROM i_materialdocumentitem_2
*              FOR ALL ENTRIES IN @it_mat261
*              WHERE batch = @it_mat261-batch
*              AND goodsmovementtype = '261'
*              AND plant IN @so_werks
*              INTO TABLE @DATA(it_matitem_01).

            SELECT material,                         "#EC CI_NO_TRANSFORM
                   plant,
                   materialdocument,
                   orderid,
                   orderitem,
                   batch,
                   quantityinbaseunit,
                   postingdate
              FROM i_materialdocumentitem_2
              FOR ALL ENTRIES IN @it_mat261
              WHERE batch = @it_mat261-batch
              and material = @it_mat261-Material
              AND goodsmovementtype = '101'
              AND plant = @it_mat261-Plant
              INTO TABLE @DATA(it_matitem_01).

*            if it_matitem_01 is initial.

*            endif.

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
                 quantityinbaseunit,
                 postingdate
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
                 goodsmovementrefdoctype,
                 materialdocument,
                 materialdocumentyear
            FROM i_materialdocumentitem_2
            FOR ALL ENTRIES IN @it_matitem01
            WHERE material = @it_matitem01-material
            AND batch = @it_matitem01-batch
            AND plant = @it_matitem01-plant
            AND goodsmovementrefdoctype = 'F'
            INTO TABLE @it_ord01.

""""""""""""""""""""""Added by Trupti to get the 261 associated with 101 document
         if it_ord01 is not initial.
         free : it_101.
             select materialdocument,
                    materialdocumentyear,
                    createdbyuser,
                    creationdate,
                    creationtime
               from I_MaterialDocumentHeader_2
               for ALL entries in @it_ord01
               where MaterialDocument =  @it_ord01-MaterialDocument
                 and MaterialDocumentYear = @it_ord01-MaterialDocumentYear
               into table @it_101.

           loop at it_101 ASSIGNING FIELD-SYMBOL(<ls_101_1>).
           clear : lv_new_date,lv_new_time.

                CONVERT DATE <ls_101_1>-creationdate
                TIME <ls_101_1>-creationtime
                INTO TIME STAMP lv_timestamp
                TIME ZONE 'UTC'.

                lv_new_timestamp = cl_abap_tstmp=>add(
                                     tstmp = lv_timestamp
                                     secs  = 10 ).

               CONVERT TIME STAMP lv_new_timestamp
                TIME ZONE 'UTC'
                INTO DATE lv_new_date
                     TIME lv_new_time.

             <ls_101_1>-from_time = <ls_101_1>-creationtime.
             <ls_101_1>-to_time   =  lv_new_time.

           endloop.
          endif.

          loop AT it_ord01  assigning field-symbol(<wa_ord1>).
            read table it_101 into data(wa_101_1) with key materialdocument     = <wa_ord1>-materialdocument
                                                           materialdocumentyear = <wa_ord1>-materialdocumentyear.
             if wa_101_1 is not initial.
              <wa_ord1>-from_time = wa_101_1-from_time.
              <wa_ord1>-to_time   = wa_101_1-to_time.
             endif.
            clear : wa_101_1.
          endloop.
"""""""""""""""""""""""""""""""end


          SELECT material,                         "#EC CI_NO_TRANSFORM
                 plant,
                 purchaseorder,
                 purchaseorderitem,
                 batch,
                 goodsmovementrefdoctype,
                 materialdocument,
                 materialdocumentyear,
                 quantityinbaseunit,
                 totalgoodsmvtamtincccrcy,
                 entryunit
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
         SELECT a~material,                         "#EC CI_NO_TRANSFORM
                 a~plant,
                 a~materialdocument,
                 a~orderid,
                 a~orderitem,
                 a~batch,
                 a~totalgoodsmvtamtincccrcy,
                 a~quantityinbaseunit,
                 a~entryunit,
                 b~creationTime
            FROM i_materialdocumentitem_2 as a
            inner join i_materialdocumentheader_2 as b
            on a~Materialdocument = b~materialdocument
            FOR ALL ENTRIES IN @it_ord01
            WHERE a~orderid = @it_ord01-orderid
            AND a~plant = @it_ord01-plant
            AND a~goodsmovementtype = '261'
            AND a~batch IN @so_combatch
            and b~CreationTime ge @it_ord01-from_time
            and b~creationTime le @it_ord01-to_time
            INTO TABLE @DATA(it_mat26101).

        ENDIF.

        """""""""""""""""""""""""""""""""""""""""""For 561/511 records
            IF IT_MAT26101 IS NOT INITIAL.
                SELECT material,                         "#EC CI_NO_TRANSFORM
                       plant,
                       materialdocument,
                       orderid,
                       orderitem,
                       batch,
                       quantityinbaseunit,
                       postingdate,
                       totalgoodsmvtamtincccrcy,
                       entryunit
                  FROM i_materialdocumentitem_2
                  FOR ALL ENTRIES IN @it_mat26101
                  WHERE batch = @it_mat26101-batch
                  and material = @it_mat26101-Material
                  AND goodsmovementtype in ( '561','511' )
                  AND plant = @it_mat26101-Plant
                  INTO TABLE @DATA(it_mat56101).
             ENDIF.


                IF it_mat56101 IS NOT INITIAL.

                  SELECT product,                          "#EC CI_NO_TRANSFORM
                         productdescription
                    FROM i_productdescription_2
                    FOR ALL ENTRIES IN @it_mat56101
                    WHERE product = @it_mat56101-material
                    INTO TABLE @DATA(it_compdesc56101).

                  SELECT product,                          "#EC CI_NO_TRANSFORM
                         producttype
                    FROM i_product
                    FOR ALL ENTRIES IN @it_mat56101
                    WHERE product = @it_mat56101-material
                    INTO TABLE @DATA(it_parprodtype56101).

                ENDIF.
""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""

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
                 quantityinbaseunit,
                 entryunit
            FROM i_materialdocumentitem_2
            FOR ALL ENTRIES IN @it_purord01
            WHERE MaterialDocument = @it_purord01-MaterialDocument
            and MaterialDocumentYear = @it_purord01-MaterialDocumentYear
            and purchaseorder = @it_purord01-purchaseorder
            AND plant = @it_purord01-plant
            AND goodsmovementtype = '543'
            AND batch IN @so_combatch
            INTO TABLE @DATA(it_mat54301).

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
            WHERE MaterialDocument = @it_purord01-MaterialDocument
            and MaterialDocumentYear = @it_purord01-MaterialDocumentYear
            and purchaseorder = @it_purord01-purchaseorder
            AND plant = @it_purord01-plant
            AND goodsmovementtype = '101'
            AND batch IN @so_combatch
            INTO TABLE @DATA(it_mat543_01).
        ENDIF.

""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""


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

        IF it_mat543_01 IS NOT INITIAL.

          SELECT product,                          "#EC CI_NO_TRANSFORM
                 productdescription
            FROM i_productdescription_2
            FOR ALL ENTRIES IN @it_mat543_01
            WHERE product = @it_mat543_01-material
            INTO TABLE @DATA(it_compdesc543_01).

          SELECT product,                          "#EC CI_NO_TRANSFORM
                 producttype
            FROM i_product
            FOR ALL ENTRIES IN @it_mat543_01
            WHERE product = @it_mat543_01-material
            INTO TABLE @DATA(it_parprodtype543_01).

        ENDIF.
*////////////////////////////////////////////////////////////////////////////////



""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
        IF it_matitem01 IS NOT INITIAL.
          LOOP AT it_matitem01 INTO DATA(wa_matitem01).
            READ TABLE it_proddesc01 INTO DATA(wa_proddesc01) WITH KEY product = wa_matitem01-material.
            READ TABLE it_parprodtype01 INTO DATA(wa_parprodtype01) WITH KEY product = wa_matitem01-material.
            IF it_ord01 IS NOT INITIAL.
              LOOP AT it_ord01 INTO DATA(wa_ord01) WHERE material = wa_matitem01-material
                                                 AND plant    = wa_matitem01-plant
                                                 AND batch = wa_matitem01-batch.
*              READ TABLE it_ord01 INTO DATA(wa_ord01) WITH KEY material = wa_matitem01-material
*                                                               plant    = wa_matitem01-plant
*                                                               batch = wa_matitem01-batch
*                                                             goodsmovementrefdoctype = 'F'.
                LOOP AT it_mat26101 INTO DATA(wa_mat26101) WHERE orderid = wa_ord01-orderid and creationtime between wa_ord01-from_time and wa_ord01-to_time.
                  READ TABLE it_compdesc01 INTO DATA(wa_compdesc01) WITH KEY product = wa_mat26101-material.
                  READ TABLE it_ptype1 INTO DATA(wa_ptype1) WITH KEY product = wa_mat26101-material.

                  lv_comp = wa_mat26101-material.
                  lv_prodtype = wa_ptype1-producttype.
                 if lv_prodtype = 'HALB'.
                      select single * from I_ProductionOrderComponent  where material = @wa_mat26101-Material and ProductionOrder = @wa_mat26101-OrderID into @wa_pcomp.
                      select single * from I_ProductionOrderItem where ProductionOrder = @wa_ord01-orderid and ProductionOrderItem = @wa_ord01-orderitem into @wa_pord.
                      read table it_mat261 into data(wa_261) with key Material = wa_matitem01-Material
                                                                         batch = wa_matitem01-batch.
                       wa_mat26101-QuantityInBaseUnit  = ( wa_mat26101-QuantityInBaseUnit / wa_MAtitem01-QuantityInBaseUnit ) * wa_261-QuantityInBaseUnit .."wa_mat261-quantityinbaseunit.
*                      wa_mat26101-QuantityInBaseUnit  = ( wa_pcomp-RequiredQuantity / wa_pord-PlannedTotalQty ) * wa_matitem-quantityinbaseunit .."wa_mat261-quantityinbaseunit.
                      IF WA_MAT26101-EntryUnit = 'NOS' OR WA_MAT26101-EntryUnit = 'EA'.
                          DATA(lv_qty)   = CONV decfloat34( wa_mat26101-QuantityInBaseUnit ).
                          DATA(lv_floor) = trunc( lv_qty ).

                          IF lv_qty - lv_floor > CONV decfloat34( '0.5' ).
                             lv_qty = lv_floor + 1.
                          ELSE.
                             lv_qty = lv_floor.
                          ENDIF.
                          wa_mat26101-QuantityInBaseUnit = lv_qty.
                      ENDIF.
                      modify : it_mat26101 from wa_mat26101.
                      clear : wa_pcomp,wa_pord.
                  endif.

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
                    wa_final-price = wa_mat26101-totalgoodsmvtamtincccrcy / wa_mat26101-quantityinbaseunit.
                    select single * from I_ProductionOrderComponent  where material = @wa_mat26101-Material and ProductionOrder = @wa_mat26101-OrderID into @wa_pcomp.
                    select single * from I_ProductionOrderItem where ProductionOrder = @wa_ord01-orderid and ProductionOrderItem = @wa_ord01-orderitem into @wa_pord.
                    read table it_mat261 into wa_261 with key Material = wa_matitem01-Material
                                                                 batch = wa_matitem01-batch..
*                    wa_final-compqty = ( wa_pcomp-RequiredQuantity / wa_pord-PlannedTotalQty ) * wa_261-QuantityInBaseUnit .."wa_mat261-quantityinbaseunit.
                    wa_final-compqty = ( wa_mat26101-QuantityInBaseUnit / wa_matitem01-QuantityInBaseUnit ) * wa_261-QuantityInBaseUnit .."wa_mat261-quantityinbaseunit.
                    wa_mat26101-QuantityInBaseUnit = wa_final-compqty.
                     IF WA_MAT26101-EntryUnit = 'NOS' OR WA_MAT26101-EntryUnit = 'EA'.
                          clear : lv_qty,lv_floor.
                          lv_qty   = CONV decfloat34( wa_mat26101-QuantityInBaseUnit ).
                          lv_floor = trunc( lv_qty ).
                          IF lv_qty - lv_floor > CONV decfloat34( '0.5' ).
                             lv_qty = lv_floor + 1.
                          ELSE.
                             lv_qty = lv_floor.
                          ENDIF.
                          wa_mat26101-QuantityInBaseUnit = lv_qty.
                          wa_final-compqty = lv_qty.
                     ENDIF.
                    modify : it_mat26101 from wa_mat26101.
                    clear : wa_pord,wa_pcomp,wa_261.
*                    wa_final-compqty = wa_mat26101-quantityinbaseunit.
                    wa_final-componantdesc = wa_compdesc01-productdescription.
                    wa_final-amount = wa_final-CompQty * wa_final-price.
                  ENDIF.
                  wa_final-level1 = '2'.
                 wa_final-budat = wa_matitem-postingdate.

                  APPEND: wa_final TO lt_final.
                  CLEAR: wa_final, wa_mat26101, wa_compdesc01, wa_ptype1.

                ENDLOOP.
                CLEAR :wa_ord01.
              ENDLOOP.
*              CLEAR: wa_matitem01, it_proddesc01, it_parprodtype01, wa_ord01.
            ENDIF.

            IF it_purord01 IS NOT INITIAL.
              LOOP AT it_purord01 INTO DATA(wa_purord01) WHERE material = wa_matitem01-material
                                                         AND plant    = wa_matitem01-plant.
*              READ TABLE it_purord01 INTO DATA(wa_purord01) WITH KEY material = wa_matitem01-material
*                                                               plant    = wa_matitem01-plant
*                                                             goodsmovementrefdoctype = 'B'.
              if it_mat54301 is not initial.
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
*                    wa_final-compqty = wa_mat54301-quantityinbaseunit.
                    read table it_mat261 into wa_261 with key Material = wa_matitem01-Material.
                    wa_final-compqty = ( wa_mat54301-quantityinbaseunit / wa_matitem01-quantityinbaseunit ) *  wa_261-quantityinbaseunit.
                    clear : wa_261.
                    if wa_mat54301-entryunit = 'NOS' OR wa_mat54301-entryunit = 'EA'.
                        clear : lv_qty,lv_floor.
                          lv_qty   = CONV decfloat34( wa_final-compqty ).
                          lv_floor = trunc( lv_qty ).
                          IF lv_qty - lv_floor > CONV decfloat34( '0.5' ).
                             lv_qty = lv_floor + 1.
                          ELSE.
                             lv_qty = lv_floor.
                          ENDIF.
                          wa_final-compqty = lv_qty.
                     endif.
                    wa_final-componantdesc = wa_compdesc54301-productdescription.
                    wa_final-price = wa_mat54301-totalgoodsmvtamtincccrcy / wa_mat54301-quantityinbaseunit.
                    wa_final-amount = wa_final-CompQty * wa_final-price.
                  ENDIF.
                  wa_final-level1 = '2'.
                  wa_final-budat = wa_matitem-PostingDate.

                  APPEND: wa_final TO lt_final.
                  CLEAR: wa_final, wa_mat54301, wa_compdesc54301, wa_ptype54301.
                ENDLOOP.
               else.""""""""""""""""for direct purchase

                  lv_comp = wa_purord01-material.
                  lv_prodtype = wa_parprodtype01-producttype.

                  wa_final-parentmat = gv_fg_mat.
                  wa_final-parentmatdesc = gv_mat_desc.
                  wa_final-prodord = gv_prod_ord.
                  wa_final-parentmatqty = gv_mat_qty.
                  wa_final-parentmatbatch = gv_mat_batch.
                  wa_final-plant = gv_plant.
                  wa_final-alterbom = gv_alt_bom.

*              IF lv_comp CP 'R*' OR lv_comp CP 'B*'.
*                  IF lv_prodtype = 'ROH' OR lv_prodtype = 'ZIMP' OR lv_prodtype = 'ZBOP'.
                    wa_final-componant = wa_purord01-material.
                    wa_final-compmatdocno = wa_purord01-materialdocument.
                    wa_final-compbatch = wa_purord01-batch.
*                    wa_final-compqty = wa_mat54301-quantityinbaseunit.
                    read table it_mat261 into wa_261 with key Material = wa_matitem01-Material.
                    wa_final-compqty = ( wa_purord01-quantityinbaseunit / wa_matitem01-quantityinbaseunit ) *  wa_261-quantityinbaseunit.
                    clear : wa_261.
                    if wa_purord01-entryunit = 'NOS' OR wa_purord01-entryunit = 'EA'.
                        clear : lv_qty,lv_floor.
                          lv_qty   = CONV decfloat34( wa_final-compqty ).
                          lv_floor = trunc( lv_qty ).
                          IF lv_qty - lv_floor > CONV decfloat34( '0.5' ).
                             lv_qty = lv_floor + 1.
                          ELSE.
                             lv_qty = lv_floor.
                          ENDIF.
                          wa_final-compqty = lv_qty.
                     endif.
                    wa_final-componantdesc = wa_proddesc01-productdescription.
                    wa_final-price = wa_purord01-totalgoodsmvtamtincccrcy / wa_purord01-quantityinbaseunit.
                    wa_final-amount = wa_final-CompQty * wa_final-price.
*                  ENDIF.
                  wa_final-level1 = '2'.
                  wa_final-budat = wa_matitem-PostingDate.

                  APPEND: wa_final TO lt_final.
                  CLEAR: wa_final, wa_mat54301, wa_compdesc54301, wa_ptype54301.
               endif.

              ENDLOOP.
            ENDIF.
""""""""""""""""""""""""""""""""""""""""""For 561/511 records
                 LOOP AT it_mat56101 INTO DATA(wa_mat56101).
                  READ TABLE it_compdesc56101 INTO DATA(wa_compdesc56101) WITH KEY product = wa_mat56101-material.
                  READ TABLE it_parprodtype56101 INTO DATA(wa_parprodtype56101) WITH KEY product = wa_mat56101-material.

                  lv_comp = wa_mat56101-material.
                  lv_comp01 = wa_matitem-material.
                  lv_prodtype = wa_parprodtype56101-producttype.

*                  if lv_prodtype = 'HALB'.
*                      wa_mat543-QuantityInBaseUnit  = ( wa_mat543-quantityinbaseunit / wa_matitem-quantityinbaseunit  ) * wa_matitem-quantityinbaseunit .."wa_mat261-quantityinbaseunit.
*                      modify : it_mat543 from wa_mat543.
*                      clear : wa_pcomp,wa_pord.
*                  endif.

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
                  IF lv_prodtype = 'ZASS' OR lv_prodtype = 'HALB'.
                    wa_final-componant = wa_mat56101-material.
                    wa_final-compmatdocno = wa_mat56101-materialdocument.
                    wa_final-compbatch = wa_mat56101-batch.
                    read table it_mat26101 into wa_mat26101 with key Material = wa_mat56101-material
                                                                        plant = wa_mat56101-plant.
                    read table it_mat261 into wa_261 with key Material = wa_matitem01-Material.
*                    wa_final-compqty = ( wa_mat56101-quantityinbaseunit / wa_matitem-quantityinbaseunit ) *  wa_matitem-quantityinbaseunit.
*
                    wa_final-compqty = ( wa_mat26101-QuantityInBaseUnit / wa_matitem01-QuantityInBaseUnit ) * wa_261-QuantityInBaseUnit .."wa_mat261-quantityinbaseunit.

                     IF WA_MAT26101-EntryUnit = 'NOS' OR WA_MAT26101-EntryUnit = 'EA'.
                          clear : lv_qty,lv_floor.
                          lv_qty   = CONV decfloat34( wa_final-compqty  ).
                          lv_floor = trunc( lv_qty ).
                          IF lv_qty - lv_floor > CONV decfloat34( '0.5' ).
                             lv_qty = lv_floor + 1.
                          ELSE.
                             lv_qty = lv_floor.
                          ENDIF.

                          wa_final-compqty = lv_qty.
                     ENDIF.

                    wa_final-componantdesc = wa_compdesc56101-productdescription.
                    wa_final-price = wa_mat56101-totalgoodsmvtamtincccrcy / wa_mat56101-quantityinbaseunit.
                    wa_final-amount = wa_final-CompQty * wa_final-price.

                  ENDIF.

                  wa_final-level1 = '1'.
                  wa_final-budat = wa_matitem-postingdate.

                  APPEND: wa_final TO lt_final.
                  CLEAR: wa_final, wa_mat56101, wa_compdesc56101, lv_comp,wa_mat261,wa_mat26101.

                ENDLOOP.


            CLEAR: wa_matitem01, it_proddesc01, it_parprodtype01.
          ENDLOOP.
        ENDIF.

        SORT lt_final ASCENDING BY componant.
        DELETE lt_final WHERE componant = ''.

*        SORT lt_final ASCENDING BY level1 parentmat componant parentmatqty compqty compbatch.
*        DELETE ADJACENT DUPLICATES FROM lt_final COMPARING level1 parentmat componant parentmatqty compqty compbatch.

*************************************Level 3*************************************
*************************************Query for Child Component Level 3*************************************
        IF it_mat26101 IS NOT INITIAL.
*          SELECT material,                         "#EC CI_NO_TRANSFORM
*                 plant,
*                 materialdocument,
*                 orderid,
*                 orderitem,
*                 batch,
*                 quantityinbaseunit
*             FROM i_materialdocumentitem_2
*             FOR ALL ENTRIES IN @it_mat26101
*             WHERE batch = @it_mat26101-batch
*             AND goodsmovementtype = '261'
*             AND plant IN @so_werks
*             INTO TABLE @DATA(it_matitem_02).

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
              and material = @it_mat26101-Material
              AND goodsmovementtype = '101'
              AND plant = @it_mat26101-Plant
              INTO TABLE @DATA(it_matitem_02).

*               if it_matitem_02 is initial.

*            endif.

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
                 quantityinbaseunit,
                 postingdate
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
                 goodsmovementrefdoctype,
                 materialdocument,
                 materialdocumentyear
            FROM i_materialdocumentitem_2
            FOR ALL ENTRIES IN @it_matitem02
            WHERE material = @it_matitem02-material
            AND batch = @it_matitem02-batch
            AND plant = @it_matitem02-plant
            AND goodsmovementrefdoctype = 'F'
            INTO TABLE @it_ord02.

""""""""""""""""""""""Added by Trupti to get the 261 associated with 101 document
         if it_ord02 is not initial.
         free : it_101.
             select materialdocument,
                    materialdocumentyear,
                    createdbyuser,
                    creationdate,
                    creationtime
               from I_MaterialDocumentHeader_2
               for ALL entries in @it_ord02
               where MaterialDocument =  @it_ord02-MaterialDocument
                 and MaterialDocumentYear = @it_ord02-MaterialDocumentYear
               into table @it_101.

           loop at it_101 ASSIGNING FIELD-SYMBOL(<ls_101_2>).
           clear : lv_new_date,lv_new_time.

                CONVERT DATE <ls_101_2>-creationdate
                TIME <ls_101_2>-creationtime
                INTO TIME STAMP lv_timestamp
                TIME ZONE 'UTC'.

                lv_new_timestamp = cl_abap_tstmp=>add(
                                     tstmp = lv_timestamp
                                     secs  = 10 ).

               CONVERT TIME STAMP lv_new_timestamp
                TIME ZONE 'UTC'
                INTO DATE lv_new_date
                     TIME lv_new_time.

             <ls_101_2>-from_time = <ls_101_2>-creationtime.
             <ls_101_2>-to_time   =  lv_new_time.

           endloop.
          endif.

          loop AT it_ord02  assigning field-symbol(<wa_ord2>).
            read table it_101 into data(wa_101_2) with key materialdocument     = <wa_ord2>-materialdocument
                                                           materialdocumentyear = <wa_ord2>-materialdocumentyear.
             if wa_101_2 is not initial.
              <wa_ord2>-from_time = wa_101_2-from_time.
              <wa_ord2>-to_time   = wa_101_2-to_time.
             endif.
            clear : wa_101_2.
          endloop.
"""""""""""""""""""""""""""""""end

          SELECT material,                         "#EC CI_NO_TRANSFORM
                 plant,
                 purchaseorder,
                 purchaseorderitem,
                 batch,
                 goodsmovementrefdoctype,
                 materialdocument,
                 materialdocumentyear,
                 quantityinbaseunit,
                 totalgoodsmvtamtincccrcy,
                 entryunit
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
                 quantityinbaseunit,
                 entryunit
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
         SELECT a~material,                         "#EC CI_NO_TRANSFORM
                 a~plant,
                 a~materialdocument,
                 a~orderid,
                 a~orderitem,
                 a~batch,
                 a~totalgoodsmvtamtincccrcy,
                 a~quantityinbaseunit,
                 a~entryunit,
                 b~creationTime
            FROM i_materialdocumentitem_2 as a
            inner join i_materialdocumentheader_2 as b
            on a~Materialdocument = b~materialdocument
            FOR ALL ENTRIES IN @it_ord02
            WHERE a~orderid = @it_ord02-orderid
            AND a~plant = @it_ord02-plant
            AND a~goodsmovementtype = '261'
            AND a~batch IN @so_combatch
            and b~CreationTime ge @it_ord02-from_time
            and b~creationTime le @it_ord02-to_time
            INTO TABLE @DATA(it_mat26102).

        ENDIF.

 """""""""""""""""""""""""""""""""""""""""""For 561/511 records
              if it_mat26102 is NOT initial.
                SELECT material,                         "#EC CI_NO_TRANSFORM
                       plant,
                       materialdocument,
                       orderid,
                       orderitem,
                       batch,
                       quantityinbaseunit,
                       postingdate,
                       totalgoodsmvtamtincccrcy,
                       entryunit
                  FROM i_materialdocumentitem_2
                  FOR ALL ENTRIES IN @it_mat26102
                  WHERE batch = @it_mat26102-batch
                  and material = @it_mat26102-Material
                  AND goodsmovementtype in ( '561','511' )
                  AND plant = @it_mat26102-Plant
                  INTO TABLE @DATA(it_mat56102).
            endif.



                IF it_mat56102 IS NOT INITIAL.

                  SELECT product,                          "#EC CI_NO_TRANSFORM
                         productdescription
                    FROM i_productdescription_2
                    FOR ALL ENTRIES IN @it_mat56102
                    WHERE product = @it_mat56102-material
                    INTO TABLE @DATA(it_compdesc56102).

                  SELECT product,                          "#EC CI_NO_TRANSFORM
                         producttype
                    FROM i_product
                    FOR ALL ENTRIES IN @it_mat56102
                    WHERE product = @it_mat56102-material
                    INTO TABLE @DATA(it_parprodtype56102).

                ENDIF.
""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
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
                 quantityinbaseunit,
                 entryunit
            FROM i_materialdocumentitem_2
            FOR ALL ENTRIES IN @it_purord02
            WHERE  MaterialDocument = @it_purord02-MaterialDocument
            and MaterialDocumentYear = @it_purord02-MaterialDocumentYear
            and purchaseorder = @it_purord02-purchaseorder
            AND plant = @it_purord02-plant
            AND goodsmovementtype = '543'
            AND batch IN @so_combatch
            INTO TABLE @DATA(it_mat54302).

          SELECT material,                         "#EC CI_NO_TRANSFORM
                 plant,
                 materialdocument,
                 purchaseorder,
                 purchaseorderitem,
                 batch,
                 totalgoodsmvtamtincccrcy,
                 quantityinbaseunit
            FROM i_materialdocumentitem_2
            FOR ALL ENTRIES IN @it_purord02
            WHERE   MaterialDocument = @it_purord02-MaterialDocument
            and MaterialDocumentYear = @it_purord02-MaterialDocumentYear
            and purchaseorder = @it_purord02-purchaseorder
            AND plant = @it_purord02-plant
            AND goodsmovementtype = '101'
*            AND batch IN @so_combatch
            INTO TABLE @DATA(it_mat543_02).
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

        IF it_mat543_02 IS NOT INITIAL.

          SELECT product,                          "#EC CI_NO_TRANSFORM
                 productdescription
            FROM i_productdescription_2
            FOR ALL ENTRIES IN @it_mat543_02
            WHERE product = @it_mat543_02-material
            INTO TABLE @DATA(it_compdesc543_02).

          SELECT product,                          "#EC CI_NO_TRANSFORM
                 producttype
            FROM i_product
            FOR ALL ENTRIES IN @it_mat543_02
            WHERE product = @it_mat543_02-material
            INTO TABLE @DATA(it_parprodtype543_02).

        ENDIF.
"""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
        IF it_matitem02 IS NOT INITIAL.
          LOOP AT it_matitem02 INTO DATA(wa_matitem02).
            READ TABLE it_proddesc02 INTO DATA(wa_proddesc02) WITH KEY product = wa_matitem02-material.
            READ TABLE it_parprodtype02 INTO DATA(wa_parprodtype02) WITH KEY product = wa_matitem02-material.
            IF it_ord02 IS NOT INITIAL.
              LOOP AT it_ord02 INTO DATA(wa_ord02) WHERE material = wa_matitem02-material
                                                   AND plant    = wa_matitem02-plant
                                                   AND batch = wa_matitem02-batch.
*            READ TABLE it_ord02 INTO DATA(wa_ord02) WITH KEY material = wa_matitem02-material
*                                                             plant    = wa_matitem02-plant
*                                                             batch = wa_matitem02-batch
*                                                           goodsmovementrefdoctype = 'F'.
                LOOP AT it_mat26102 INTO DATA(wa_mat26102) WHERE orderid = wa_ord02-orderid and creationtime between wa_ord02-from_time and wa_ord02-to_time.
                  READ TABLE it_compdesc02 INTO DATA(wa_compdesc02) WITH KEY product = wa_mat26102-material.
                  READ TABLE it_ptype2 INTO DATA(wa_ptype2) WITH KEY product = wa_mat26102-material.

                  lv_comp = wa_mat26102-material.
                  lv_prodtype = wa_ptype2-producttype.

                 if lv_prodtype = 'HALB'.
                      select single * from I_ProductionOrderComponent  where material = @wa_mat26102-Material and ProductionOrder = @wa_mat26102-OrderID into @wa_pcomp.
                      select single * from I_ProductionOrderItem where ProductionOrder = @wa_ord02-orderid and ProductionOrderItem = @wa_ord02-orderitem into @wa_pord.
                      read table it_mat26101 into wa_261 with key Material = wa_matitem02-Material
                                                                     batch = wa_matitem02-batch..
*                       wa_mat26102-QuantityInBaseUnit = ( wa_pcomp-RequiredQuantity / wa_pord-PlannedTotalQty ) * wa_261-quantityinbaseunit.
                       wa_mat26102-QuantityInBaseUnit = ( wa_mat26102-QuantityInBaseUnit / wa_matitem02-QuantityInBaseUnit ) * wa_261-quantityinbaseunit.
*                      wa_mat26102-QuantityInBaseUnit  = ( wa_pcomp-RequiredQuantity / wa_pord-PlannedTotalQty ) * wa_matitem-quantityinbaseunit .."wa_mat261-quantityinbaseunit.
                       clear : lv_qty,lv_floor.
                      lv_qty   = CONV decfloat34( wa_mat26102-QuantityInBaseUnit ).
                      lv_floor = trunc( lv_qty ).
                      IF lv_qty - lv_floor > CONV decfloat34( '0.5' ).
                         lv_qty = lv_floor + 1.
                      ELSE.
                         lv_qty = lv_floor.
                      ENDIF.
                      wa_mat26102-QuantityInBaseUnit = lv_qty.

                      modify : it_mat26102 from wa_mat26102.
                      clear : wa_pcomp,wa_pord.
                  endif.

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
                     wa_final-price = wa_mat26102-totalgoodsmvtamtincccrcy / wa_mat26102-quantityinbaseunit.
*                    wa_final-compqty = wa_mat26102-quantityinbaseunit.
                    select single * from I_ProductionOrderComponent  where material = @wa_mat26102-Material and ProductionOrder = @wa_mat26102-OrderID into @wa_pcomp.
                    select single * from I_ProductionOrderItem where ProductionOrder = @wa_ord02-orderid and ProductionOrderItem = @wa_ord02-orderitem into @wa_pord.
                    read table it_mat26101 into wa_261 with key Material = wa_matitem02-Material
                                                                   batch = wa_matitem02-batch..
                    wa_final-compqty = ( wa_pcomp-RequiredQuantity / wa_pord-PlannedTotalQty ) * wa_261-quantityinbaseunit.
                    wa_mat26102-QuantityInBaseUnit = wa_final-compqty.
                     if wa_mat26102-entryUnit = 'NOS' OR wa_mat26102-entryUnit = 'EA'.
                       clear : lv_qty,lv_floor.
                      lv_qty   = CONV decfloat34( wa_mat26102-QuantityInBaseUnit ).
                      lv_floor = trunc( lv_qty ).
                      IF lv_qty - lv_floor > CONV decfloat34( '0.5' ).
                         lv_qty = lv_floor + 1.
                      ELSE.
                         lv_qty = lv_floor.
                      ENDIF.
                      wa_mat26102-QuantityInBaseUnit = lv_qty.
                      wa_final-compqty = lv_qty.
                     endif.
                    modify : it_mat26102 from wa_mat26102.
                    clear : wa_pord,wa_pcomp,wa_261.
                    wa_final-componantdesc = wa_compdesc02-productdescription.
                    wa_final-amount = wa_final-CompQty * wa_final-price.
                  ENDIF.

                  wa_final-level1 = '3'.
                wa_final-budat = wa_matitem-postingdate.

                  APPEND: wa_final TO lt_final.
                  CLEAR: wa_final, wa_mat26102, wa_compdesc02, wa_ptype2.

                ENDLOOP.
                CLEAR: wa_ord02.

              ENDLOOP.
            ENDIF.

            IF it_purord02 IS NOT INITIAL.
              LOOP AT it_purord02 INTO DATA(wa_purord02) WHERE material = wa_matitem02-material
                                                         AND plant    = wa_matitem02-plant.
*              READ TABLE it_purord01 INTO DATA(wa_purord01) WITH KEY material = wa_matitem01-material
*                                                               plant    = wa_matitem01-plant
*                                                             goodsmovementrefdoctype = 'B'.
               if it_mat54302 is not initial.
                LOOP AT it_mat54302 INTO DATA(wa_mat54302) WHERE purchaseorder = wa_purord02-purchaseorder.
                  READ TABLE it_compdesc54302 INTO DATA(wa_compdesc54302) WITH KEY product = wa_mat54302-material.
                  READ TABLE it_ptype54302 INTO DATA(wa_ptype54302) WITH KEY product = wa_mat54302-material.

                  lv_comp = wa_mat54302-material.
                  lv_prodtype = wa_ptype54302-producttype.

                  wa_final-parentmat = gv_fg_mat.
                  wa_final-parentmatdesc = gv_mat_desc.
                  wa_final-prodord = gv_prod_ord.
                  wa_final-parentmatqty = gv_mat_qty.
                  wa_final-parentmatbatch = gv_mat_batch.
                  wa_final-plant = gv_plant.
                  wa_final-alterbom = gv_alt_bom.

*              IF lv_comp CP 'R*' OR lv_comp CP 'B*'.
                  IF lv_prodtype = 'ROH' OR lv_prodtype = 'ZIMP' OR lv_prodtype = 'ZBOP'.
                    wa_final-componant = wa_mat54302-material.
                    wa_final-compmatdocno = wa_mat54302-materialdocument.
                    wa_final-compbatch = wa_mat54302-batch.
*                    wa_final-compqty = wa_mat54302-quantityinbaseunit.
                    read table it_mat26101 into wa_261 with key Material = wa_matitem02-Material.
                    wa_final-compqty = ( wa_mat54302-quantityinbaseunit / wa_matitem02-quantityinbaseunit ) *  wa_261-quantityinbaseunit.
                    clear : wa_261.
                    if wa_mat54302-entryunit = 'NOS' OR wa_mat54302-entryunit = 'EA'.
                        clear : lv_qty,lv_floor.
                          lv_qty   = CONV decfloat34( wa_final-compqty ).
                          lv_floor = trunc( lv_qty ).
                          IF lv_qty - lv_floor > CONV decfloat34( '0.5' ).
                             lv_qty = lv_floor + 1.
                          ELSE.
                             lv_qty = lv_floor.
                          ENDIF.
                          wa_final-compqty = lv_qty.
                     endif.
                    wa_final-componantdesc = wa_compdesc54302-productdescription.
                    wa_final-price = wa_mat54302-totalgoodsmvtamtincccrcy / wa_mat54302-quantityinbaseunit.
                    wa_final-amount = wa_final-CompQty * wa_final-price.
                  ENDIF.
                  wa_final-level1 = '3'.
                  wa_final-budat = wa_matitem-postingdate.

                  APPEND: wa_final TO lt_final.
                  CLEAR: wa_final, wa_mat54302, wa_compdesc54302, wa_ptype54302.
                ENDLOOP.
               else.

                  lv_comp = wa_purord02-material.
                  lv_prodtype = wa_parprodtype02-producttype.

                  wa_final-parentmat = gv_fg_mat.
                  wa_final-parentmatdesc = gv_mat_desc.
                  wa_final-prodord = gv_prod_ord.
                  wa_final-parentmatqty = gv_mat_qty.
                  wa_final-parentmatbatch = gv_mat_batch.
                  wa_final-plant = gv_plant.
                  wa_final-alterbom = gv_alt_bom.

*              IF lv_comp CP 'R*' OR lv_comp CP 'B*'.
*                  IF lv_prodtype = 'ROH' OR lv_prodtype = 'ZIMP' OR lv_prodtype = 'ZBOP'.
                    wa_final-componant = wa_purord02-material.
                    wa_final-compmatdocno = wa_purord02-materialdocument.
                    wa_final-compbatch = wa_purord02-batch.
*                    wa_final-compqty = wa_mat54302-quantityinbaseunit.
                    read table it_mat26101 into wa_261 with key Material = wa_matitem02-Material.
                    wa_final-compqty = ( wa_purord02-quantityinbaseunit / wa_matitem02-quantityinbaseunit ) *  wa_261-quantityinbaseunit.
                    clear : wa_261.
                    if wa_purord02-entryunit = 'NOS' OR wa_purord02-entryunit = 'EA'.
                        clear : lv_qty,lv_floor.
                          lv_qty   = CONV decfloat34( wa_final-compqty ).
                          lv_floor = trunc( lv_qty ).
                          IF lv_qty - lv_floor > CONV decfloat34( '0.5' ).
                             lv_qty = lv_floor + 1.
                          ELSE.
                             lv_qty = lv_floor.
                          ENDIF.
                          wa_final-compqty = lv_qty.
                     endif.
                    wa_final-componantdesc = wa_proddesc02-productdescription.
                    wa_final-price = wa_purord02-totalgoodsmvtamtincccrcy / wa_purord02-quantityinbaseunit.
                    wa_final-amount = wa_final-CompQty * wa_final-price.
                  ENDIF.
                  wa_final-level1 = '3'.
                  wa_final-budat = wa_matitem-postingdate.

                  APPEND: wa_final TO lt_final.
                  CLEAR: wa_final, wa_mat54302, wa_compdesc54302, wa_ptype54302.
              ENDLOOP.
            ENDIF.
*               endif.


""""""""""""""""""""""""""""""""""""""""""For 561/511 records
                 LOOP AT it_mat56102 INTO DATA(wa_mat56102) .
                  READ TABLE it_compdesc56102 INTO DATA(wa_compdesc56102) WITH KEY product = wa_mat56102-material.
                  READ TABLE it_parprodtype56102 INTO DATA(wa_parprodtype56102) WITH KEY product = wa_mat56102-material.

                  lv_comp = wa_mat56102-material.
                  lv_comp01 = wa_matitem-material.
                  lv_prodtype = wa_parprodtype56102-producttype.

*                  if lv_prodtype = 'HALB'.
*                      wa_mat543-QuantityInBaseUnit  = ( wa_mat543-quantityinbaseunit / wa_matitem-quantityinbaseunit  ) * wa_matitem-quantityinbaseunit .."wa_mat261-quantityinbaseunit.
*                      modify : it_mat543 from wa_mat543.
*                      clear : wa_pcomp,wa_pord.
*                  endif.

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
                  IF lv_prodtype = 'ZASS' OR lv_prodtype = 'HALB'.
                    wa_final-componant = wa_mat56102-material.
                    wa_final-compmatdocno = wa_mat56102-materialdocument.
                    wa_final-compbatch = wa_mat56102-batch.
*                    wa_final-compqty = ( wa_mat56102-quantityinbaseunit / wa_matitem-quantityinbaseunit ) *  wa_matitem-quantityinbaseunit.
                    read table it_mat26102 into wa_mat26102 with key Material = wa_mat56102-material
                                                                        plant = wa_mat56102-plant.
                    read table it_mat26101 into wa_261 with key Material = wa_matitem02-Material.
*                    wa_final-compqty = ( wa_mat56101-quantityinbaseunit / wa_matitem-quantityinbaseunit ) *  wa_matitem-quantityinbaseunit.
*
                    wa_final-compqty = ( wa_mat26101-QuantityInBaseUnit / wa_matitem02-QuantityInBaseUnit ) * wa_261-QuantityInBaseUnit .."wa_mat261-quantityinbaseunit.

                     IF WA_MAT26101-EntryUnit = 'NOS' OR WA_MAT26101-EntryUnit = 'EA'.
                          clear : lv_qty,lv_floor.
                          lv_qty   = CONV decfloat34( wa_final-compqty  ).
                          lv_floor = trunc( lv_qty ).
                          IF lv_qty - lv_floor > CONV decfloat34( '0.5' ).
                             lv_qty = lv_floor + 1.
                          ELSE.
                             lv_qty = lv_floor.
                          ENDIF.

                          wa_final-compqty = lv_qty.
                     ENDIF.

                    wa_final-componantdesc = wa_compdesc56102-productdescription.
                    wa_final-price = wa_mat56102-totalgoodsmvtamtincccrcy / wa_mat56102-quantityinbaseunit.
                    wa_final-amount = wa_final-CompQty * wa_final-price.

                  ENDIF.

                  wa_final-level1 = '1'.
                  wa_final-budat = wa_matitem-postingdate.

                  APPEND: wa_final TO lt_final.
                  CLEAR: wa_final, wa_mat56102, wa_compdesc56102, lv_comp.

                ENDLOOP.



          ENDLOOP.

          CLEAR: wa_matitem02, it_proddesc02, it_parprodtype02.
        ENDIF.

        SORT lt_final ASCENDING BY componant.
        DELETE lt_final WHERE componant = ''.

*        SORT lt_final ASCENDING BY level1 parentmat componant parentmatqty compqty compbatch.
*        DELETE ADJACENT DUPLICATES FROM lt_final COMPARING level1 parentmat componant parentmatqty compqty compbatch.

*************************************Level 4*************************************

       IF it_mat26102 IS NOT INITIAL.
*          SELECT material,                         "#EC CI_NO_TRANSFORM
*                   plant,
*                   materialdocument,
*                   orderid,
*                   orderitem,
*                   batch,
*                   quantityinbaseunit
*              FROM i_materialdocumentitem_2
*              FOR ALL ENTRIES IN @it_mat26102
*              WHERE batch = @it_mat26102-batch
*              AND goodsmovementtype = '261'
*              AND plant IN @so_werks
*              INTO TABLE @DATA(it_matitem_03).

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
              and material = @it_mat26102-material
              AND goodsmovementtype = '101'
              AND plant = @it_mat26102-plant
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
                 quantityinbaseunit,
                 postingdate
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
                 goodsmovementrefdoctype,
                 materialdocument,
                 materialdocumentyear
            FROM i_materialdocumentitem_2
            FOR ALL ENTRIES IN @it_matitem03
            WHERE material = @it_matitem03-material
            AND batch = @it_matitem03-batch
            AND plant = @it_matitem03-plant
            AND goodsmovementrefdoctype = 'F'
            INTO TABLE @it_ord03.
""""""""""""""""""""""Added by Trupti to get the 261 associated with 101 document
         if it_ord03 is not initial.
         free : it_101.
             select materialdocument,
                    materialdocumentyear,
                    createdbyuser,
                    creationdate,
                    creationtime
               from I_MaterialDocumentHeader_2
               for ALL entries in @it_ord03
               where MaterialDocument =  @it_ord03-MaterialDocument
                 and MaterialDocumentYear = @it_ord03-MaterialDocumentYear
               into table @it_101.

           loop at it_101 ASSIGNING FIELD-SYMBOL(<ls_101_3>).
           clear : lv_new_date,lv_new_time.

                CONVERT DATE <ls_101_3>-creationdate
                TIME <ls_101_3>-creationtime
                INTO TIME STAMP lv_timestamp
                TIME ZONE 'UTC'.

                lv_new_timestamp = cl_abap_tstmp=>add(
                                     tstmp = lv_timestamp
                                     secs  = 10 ).

               CONVERT TIME STAMP lv_new_timestamp
                TIME ZONE 'UTC'
                INTO DATE lv_new_date
                     TIME lv_new_time.

             <ls_101_3>-from_time = <ls_101_3>-creationtime.
             <ls_101_3>-to_time   =  lv_new_time.

           endloop.
          endif.

          loop AT it_ord03  assigning field-symbol(<wa_ord3>).
            read table it_101 into data(wa_101_3) with key materialdocument     = <wa_ord3>-materialdocument
                                                           materialdocumentyear = <wa_ord3>-materialdocumentyear.
             if wa_101_3 is not initial.
              <wa_ord3>-from_time = wa_101_3-from_time.
              <wa_ord3>-to_time   = wa_101_3-to_time.
             endif.
            clear : wa_101_3.
          endloop.
"""""""""""""""""""""""""""""""end

          SELECT material,                         "#EC CI_NO_TRANSFORM
                 plant,
                 purchaseorder,
                 purchaseorderitem,
                 batch,
                 goodsmovementrefdoctype,
                 materialdocument,
                 materialdocumentyear,
                 quantityinbaseunit,
                 totalgoodsmvtamtincccrcy,
                 entryunit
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
                 quantityinbaseunit,
                 entryunit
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
*          SELECT material, "#EC CI_NO_TRANSFORM  "#EC CI_FAE_NO_LINES_OK
*                 plant,
*                 materialdocument,
*                 orderid,
*                 orderitem,
*                 batch,
*                 totalgoodsmvtamtincccrcy,
*                 quantityinbaseunit
*            FROM i_materialdocumentitem_2
*            FOR ALL ENTRIES IN @it_matitem03
*            WHERE orderid = @it_matitem03-orderid
*            AND plant = @it_matitem03-plant
*            AND goodsmovementtype = '261'
*            AND batch IN @so_combatch
*            INTO TABLE @DATA(it_mat26103).

          SELECT a~material,                         "#EC CI_NO_TRANSFORM
                 a~plant,
                 a~materialdocument,
                 a~orderid,
                 a~orderitem,
                 a~batch,
                 a~totalgoodsmvtamtincccrcy,
                 a~quantityinbaseunit,
                 a~entryunit,
                 b~creationTime
            FROM i_materialdocumentitem_2 as a
            inner join i_materialdocumentheader_2 as b
            on a~Materialdocument = b~materialdocument
            FOR ALL ENTRIES IN @it_ord03
            WHERE a~orderid = @it_ord03-orderid
            AND a~plant = @it_ord03-plant
            AND a~goodsmovementtype = '261'
            AND a~batch IN @so_combatch
            and b~CreationTime ge @it_ord03-from_time
            and b~creationTime le @it_ord03-to_time
            INTO TABLE @DATA(it_mat26103).
        ENDIF.

"""""""""""""""""""""""""""""""""""""""""""For 561/511 records
              if it_mat26103 is not initial.
                SELECT material,                         "#EC CI_NO_TRANSFORM
                       plant,
                       materialdocument,
                       orderid,
                       orderitem,
                       batch,
                       quantityinbaseunit,
                       postingdate,
                       totalgoodsmvtamtincccrcy,
                       entryunit
                  FROM i_materialdocumentitem_2
                  FOR ALL ENTRIES IN @it_mat26103
                  WHERE batch = @it_mat26103-batch
                  and material = @it_mat26103-Material
                  AND goodsmovementtype in ( '561','511' )
                  AND plant = @it_mat26103-Plant
                  INTO TABLE @DATA(it_mat56103).

            endif.



                IF it_mat56103 IS NOT INITIAL.

                  SELECT product,                          "#EC CI_NO_TRANSFORM
                         productdescription
                    FROM i_productdescription_2
                    FOR ALL ENTRIES IN @it_mat56103
                    WHERE product = @it_mat56103-material
                    INTO TABLE @DATA(it_compdesc56103).

                  SELECT product,                          "#EC CI_NO_TRANSFORM
                         producttype
                    FROM i_product
                    FOR ALL ENTRIES IN @it_mat56103
                    WHERE product = @it_mat56103-material
                    INTO TABLE @DATA(it_parprodtype56103).

                ENDIF.
""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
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
                 quantityinbaseunit,
                 entryunit
            FROM i_materialdocumentitem_2
            FOR ALL ENTRIES IN @it_purord03
            WHERE  MaterialDocument = @it_purord03-MaterialDocument
            and MaterialDocumentYear = @it_purord03-MaterialDocumentYear
            and purchaseorder = @it_purord03-purchaseorder
            AND plant = @it_purord03-plant
            AND goodsmovementtype = '543'
           " AND batch = @it_purord03-Batch "IN @so_combatch
            INTO TABLE @DATA(it_mat54303).

          SELECT material,                         "#EC CI_NO_TRANSFORM
                 plant,
                 materialdocument,
                 purchaseorder,
                 purchaseorderitem,
                 batch,
                 totalgoodsmvtamtincccrcy,
                 quantityinbaseunit
            FROM i_materialdocumentitem_2
            FOR ALL ENTRIES IN @it_purord03
            WHERE  MaterialDocument = @it_purord03-MaterialDocument
            and MaterialDocumentYear = @it_purord03-MaterialDocumentYear
            and purchaseorder = @it_purord03-purchaseorder
            AND plant = @it_purord03-plant
            AND goodsmovementtype = '101'
            AND batch IN @so_combatch
            INTO TABLE @DATA(it_mat543_03).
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

        IF it_mat543_03 IS NOT INITIAL.

          SELECT product,                          "#EC CI_NO_TRANSFORM
                 productdescription
            FROM i_productdescription_2
            FOR ALL ENTRIES IN @it_mat543_03
            WHERE product = @it_mat543_03-material
            INTO TABLE @DATA(it_compdesc543_03).

          SELECT product,                          "#EC CI_NO_TRANSFORM
                 producttype
            FROM i_product
            FOR ALL ENTRIES IN @it_mat543_03
            WHERE product = @it_mat543_03-material
            INTO TABLE @DATA(it_parprodtype543_03).

        ENDIF.

*////////////////////////////////////////////////////////////////////////////////
        IF it_matitem03 IS NOT INITIAL.
          LOOP AT it_matitem03 INTO DATA(wa_matitem03).
            READ TABLE it_proddesc03 INTO DATA(wa_proddesc03) WITH KEY product = wa_matitem03-material.
            READ TABLE it_parprodtype03 INTO DATA(wa_parprodtype03) WITH KEY product = wa_matitem03-material.
*            READ TABLE it_ord03 INTO DATA(wa_ord03) WITH KEY material = wa_matitem03-material
*                                                             plant    = wa_matitem03-plant
*                                                             batch = wa_matitem03-batch
*                                                           goodsmovementrefdoctype = 'F'.
            IF it_ord03 IS NOT INITIAL.
              LOOP AT it_ord03 INTO DATA(wa_ord03) WHERE material = wa_matitem03-material
                                                   AND plant    = wa_matitem03-plant
                                                   AND batch = wa_matitem03-batch.
                LOOP AT it_mat26103 INTO DATA(wa_mat26103) WHERE orderid = wa_ord03-orderid and creationtime between wa_ord03-from_time and wa_ord03-to_time.
                  READ TABLE it_compdesc03 INTO DATA(wa_compdesc03) WITH KEY product = wa_mat26103-material.
                  READ TABLE it_ptype3 INTO DATA(wa_ptype3) WITH KEY product = wa_mat26103-material.

                  lv_comp = wa_mat26103-material.
                  lv_prodtype = wa_ptype3-producttype.

                 if lv_prodtype = 'HALB'.
                      select single * from I_ProductionOrderComponent  where material = @wa_mat26103-Material and ProductionOrder = @wa_mat26103-OrderID into @wa_pcomp.
                      select single * from I_ProductionOrderItem where ProductionOrder = @wa_ord03-orderid and ProductionOrderItem = @wa_ord03-orderitem into @wa_pord.
                      read table it_mat26102 into wa_261 with key Material = wa_matitem03-Material
                                                                     batch = wa_matitem03-batch.
*                      wa_mat26103-QuantityInBaseUnit  = ( wa_pcomp-RequiredQuantity / wa_pord-PlannedTotalQty ) * wa_261-quantityinbaseunit.

                      wa_mat26103-QuantityInBaseUnit  = ( wa_mat26103-QuantityInBaseUnit / wa_matitem03-QuantityInBaseUnit ) * wa_261-quantityinbaseunit.
                      if wa_mat26103-EntryUnit = 'NOS' OR wa_mat26103-EntryUnit = 'EA'.
                           clear : lv_qty,lv_floor.
                          lv_qty   = CONV decfloat34( wa_mat26103-QuantityInBaseUnit ).
                          lv_floor = trunc( lv_qty ).
                          IF lv_qty - lv_floor > CONV decfloat34( '0.5' ).
                             lv_qty = lv_floor + 1.
                          ELSE.
                             lv_qty = lv_floor.
                          ENDIF.
                          wa_mat26103-QuantityInBaseUnit = lv_qty.
                      ENdif.
*                      wa_mat26103-QuantityInBaseUnit  = ( wa_pcomp-RequiredQuantity / wa_pord-PlannedTotalQty ) * wa_matitem-quantityinbaseunit .."wa_mat261-quantityinbaseunit.
                      modify : it_mat26103 from wa_mat26103.
                      clear : wa_pcomp,wa_pord.
                  endif.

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
                      wa_final-price = wa_mat26103-totalgoodsmvtamtincccrcy / wa_mat26103-quantityinbaseunit.
*                    wa_final-compqty = wa_mat26103-quantityinbaseunit.
                    select single * from I_ProductionOrderComponent  where material = @wa_mat26103-Material and ProductionOrder = @wa_mat26103-OrderID into @wa_pcomp.
                    select single * from I_ProductionOrderItem where ProductionOrder = @wa_ord03-orderid and ProductionOrderItem = @wa_ord03-orderitem into @wa_pord.
                    read table it_mat26102 into wa_261 with key Material = wa_matitem03-Material
                                                                   batch = wa_matitem03-batch.
*                    wa_final-compqty = ( wa_pcomp-RequiredQuantity / wa_pord-PlannedTotalQty ) * wa_261-quantityinbaseunit.
                     wa_final-compqty = ( wa_mat26103-QuantityInBaseUnit / wa_matitem03-QuantityInBaseUnit ) * wa_261-quantityinbaseunit.
                    wa_mat26103-QuantityInBaseUnit = wa_final-compqty.
                     if wa_mat26103-EntryUnit = 'NOS' OR wa_mat26103-EntryUnit = 'EA'.
                       clear : lv_qty,lv_floor.
                      lv_qty   = CONV decfloat34( wa_mat26103-QuantityInBaseUnit ).
                      lv_floor = trunc( lv_qty ).
                      IF lv_qty - lv_floor > CONV decfloat34( '0.5' ).
                         lv_qty = lv_floor + 1.
                      ELSE.
                         lv_qty = lv_floor.
                      ENDIF.
                      wa_mat26103-QuantityInBaseUnit = lv_qty.
                      wa_final-compqty = lv_qty.
                     endif.
                    modify : it_mat26103 from wa_mat26103.
                    clear : wa_pord,wa_pcomp,wa_261.

*                    wa_final-compqty = ( wa_pcomp-RequiredQuantity / wa_pord-PlannedTotalQty ) * wa_matitem03-quantityinbaseunit .."wa_mat261-quantityinbaseunit.
*                    clear : wa_pord,wa_pcomp.
                    wa_final-componantdesc = wa_compdesc03-productdescription.
                    wa_final-amount = wa_final-CompQty * wa_final-price.
                  ENDIF.

                  wa_final-level1 = '4'.
                  wa_final-budat = wa_matitem-postingdate.

                  APPEND: wa_final TO lt_final.
                  CLEAR: wa_final, wa_mat26103, wa_compdesc03, wa_ptype3.

                ENDLOOP.
                CLEAR: wa_ord03.

              ENDLOOP.
            ENDIF.

            IF it_purord03 IS NOT INITIAL.
              LOOP AT it_purord03 INTO DATA(wa_purord03) WHERE material = wa_matitem03-material
                                                         AND plant    = wa_matitem03-plant.
*              READ TABLE it_purord01 INTO DATA(wa_purord01) WITH KEY material = wa_matitem01-material
*                                                               plant    = wa_matitem01-plant
*                                                             goodsmovementrefdoctype = 'B'.
               if it_mat54303 is not initial.
                LOOP AT it_mat54303 INTO DATA(wa_mat54303) WHERE purchaseorder = wa_purord03-purchaseorder.

                  READ TABLE it_compdesc54303 INTO DATA(wa_compdesc54303) WITH KEY product = wa_mat54303-material.
                  READ TABLE it_ptype54303 INTO DATA(wa_ptype54303) WITH KEY product = wa_mat54303-material.

                  lv_comp = wa_mat54303-material.
                  lv_prodtype = wa_ptype54303-producttype.

                  wa_final-parentmat = gv_fg_mat.
                  wa_final-parentmatdesc = gv_mat_desc.
                  wa_final-prodord = gv_prod_ord.
                  wa_final-parentmatqty = gv_mat_qty.
                  wa_final-parentmatbatch = gv_mat_batch.
                  wa_final-plant = gv_plant.
                  wa_final-alterbom = gv_alt_bom.

*              IF lv_comp CP 'R*' OR lv_comp CP 'B*'.
                  IF lv_prodtype = 'ROH' OR lv_prodtype = 'ZIMP' OR lv_prodtype = 'ZBOP'.
                    wa_final-componant = wa_mat54303-material.
                    wa_final-compmatdocno = wa_mat54303-materialdocument.
                    wa_final-compbatch = wa_mat54303-batch.
*                    wa_final-compqty = wa_mat54303-quantityinbaseunit.
                    read table it_mat26103 into wa_261 with key Material = wa_matitem03-Material.
                    wa_final-compqty = ( wa_mat54303-quantityinbaseunit / wa_matitem03-quantityinbaseunit ) *  wa_261-quantityinbaseunit.
                    clear : wa_261.
                    if wa_mat54303-entryunit = 'NOS' OR wa_mat54303-entryunit = 'EA'.
                        clear : lv_qty,lv_floor.
                          lv_qty   = CONV decfloat34( wa_final-compqty ).
                          lv_floor = trunc( lv_qty ).
                          IF lv_qty - lv_floor > CONV decfloat34( '0.5' ).
                             lv_qty = lv_floor + 1.
                          ELSE.
                             lv_qty = lv_floor.
                          ENDIF.
                          wa_final-compqty = lv_qty.
                     endif.
                    wa_final-componantdesc = wa_compdesc54303-productdescription.
                    wa_final-price = wa_mat54303-totalgoodsmvtamtincccrcy / wa_mat54303-quantityinbaseunit.
                    wa_final-amount = wa_final-CompQty * wa_final-price.
                  ENDIF.
                  wa_final-level1 = '4'.
                  wa_final-budat = wa_matitem-postingdate.

                  APPEND: wa_final TO lt_final.
                  CLEAR: wa_final, wa_mat54303, wa_compdesc54303, wa_ptype54303.
                ENDLOOP.
               else.
                  lv_comp = wa_purord03-material.
                  lv_prodtype = wa_parprodtype03-producttype.

                  wa_final-parentmat = gv_fg_mat.
                  wa_final-parentmatdesc = gv_mat_desc.
                  wa_final-prodord = gv_prod_ord.
                  wa_final-parentmatqty = gv_mat_qty.
                  wa_final-parentmatbatch = gv_mat_batch.
                  wa_final-plant = gv_plant.
                  wa_final-alterbom = gv_alt_bom.

*              IF lv_comp CP 'R*' OR lv_comp CP 'B*'.
*                  IF lv_prodtype = 'ROH' OR lv_prodtype = 'ZIMP' OR lv_prodtype = 'ZBOP'.
                    wa_final-componant = wa_purord03-material.
                    wa_final-compmatdocno = wa_purord03-materialdocument.
                    wa_final-compbatch = wa_purord03-batch.
*                    wa_final-compqty = wa_mat54303-quantityinbaseunit.
                    read table it_mat26103 into wa_261 with key Material = wa_matitem03-Material.
                    wa_final-compqty = ( wa_purord03-quantityinbaseunit / wa_matitem03-quantityinbaseunit ) *  wa_261-quantityinbaseunit.
                    clear : wa_261.
                    if wa_purord03-entryunit = 'NOS' OR wa_purord03-entryunit = 'EA'.
                        clear : lv_qty,lv_floor.
                          lv_qty   = CONV decfloat34( wa_final-compqty ).
                          lv_floor = trunc( lv_qty ).
                          IF lv_qty - lv_floor > CONV decfloat34( '0.5' ).
                             lv_qty = lv_floor + 1.
                          ELSE.
                             lv_qty = lv_floor.
                          ENDIF.
                          wa_final-compqty = lv_qty.
                     endif.
                    wa_final-componantdesc = wa_compdesc03-productdescription.
                    wa_final-price = wa_purord03-totalgoodsmvtamtincccrcy / wa_purord03-quantityinbaseunit.
                    wa_final-amount = wa_final-CompQty * wa_final-price.
                  ENDIF.
                  wa_final-level1 = '4'.
                  wa_final-budat = wa_matitem-postingdate.

                  APPEND: wa_final TO lt_final.
                  CLEAR: wa_final, wa_mat54303, wa_compdesc54303, wa_ptype54303.
                 ENDLOOP.
            ENDIF.
*               endif.
"""""""""""""""""""""""""""""""""""""""""""For 561/511 records
                 LOOP AT it_mat56103 INTO DATA(wa_mat56103) .
                  READ TABLE it_compdesc56103 INTO DATA(wa_compdesc56103) WITH KEY product = wa_mat56103-material.
                  READ TABLE it_parprodtype56103 INTO DATA(wa_parprodtype56103) WITH KEY product = wa_mat56103-material.

                  lv_comp = wa_mat56103-material.
                  lv_comp01 = wa_matitem-material.
                  lv_prodtype = wa_parprodtype56103-producttype.

*                  if lv_prodtype = 'HALB'.
*                      wa_mat543-QuantityInBaseUnit  = ( wa_mat543-quantityinbaseunit / wa_matitem-quantityinbaseunit  ) * wa_matitem-quantityinbaseunit .."wa_mat261-quantityinbaseunit.
*                      modify : it_mat543 from wa_mat543.
*                      clear : wa_pcomp,wa_pord.
*                  endif.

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
                  IF lv_prodtype = 'ZASS' OR lv_prodtype = 'HALB'.
                    wa_final-componant = wa_mat56103-material.
                    wa_final-compmatdocno = wa_mat56103-materialdocument.
                    wa_final-compbatch = wa_mat56103-batch.
*                    wa_final-compqty = ( wa_mat56103-quantityinbaseunit / wa_matitem-quantityinbaseunit ) *  wa_matitem-quantityinbaseunit.

                    read table it_mat26103 into wa_mat26103 with key Material = wa_mat56103-material
                                                                        plant = wa_mat56103-plant.
                    read table it_mat26102 into wa_261 with key Material = wa_matitem03-Material
                                                                  batch  = wa_matitem03-batch.
*                    wa_final-compqty = ( wa_mat56101-quantityinbaseunit / wa_matitem-quantityinbaseunit ) *  wa_matitem-quantityinbaseunit.
*
                    wa_final-compqty = ( wa_mat26103-QuantityInBaseUnit / wa_matitem03-QuantityInBaseUnit ) * wa_261-QuantityInBaseUnit .."wa_mat261-quantityinbaseunit.

                     IF WA_MAT26103-EntryUnit = 'NOS' OR WA_MAT26103-EntryUnit = 'EA'.
                          clear : lv_qty,lv_floor.
                          lv_qty   = CONV decfloat34( wa_final-compqty  ).
                          lv_floor = trunc( lv_qty ).
                          IF lv_qty - lv_floor > CONV decfloat34( '0.5' ).
                             lv_qty = lv_floor + 1.
                          ELSE.
                             lv_qty = lv_floor.
                          ENDIF.

                          wa_final-compqty = lv_qty.
                     ENDIF.

                    wa_final-componantdesc = wa_compdesc56103-productdescription.
                    wa_final-price = wa_mat56103-totalgoodsmvtamtincccrcy / wa_mat56103-quantityinbaseunit.
                    wa_final-amount = wa_final-CompQty * wa_final-price.

                  ENDIF.

                  wa_final-level1 = '1'.
                  wa_final-budat = wa_matitem-postingdate.

                  APPEND: wa_final TO lt_final.
                  CLEAR: wa_final, wa_mat56103, wa_compdesc56103, lv_comp.

                ENDLOOP.



*              ENDLOOP.
*            ENDIF.

            CLEAR: wa_matitem03, it_proddesc03, it_parprodtype03.
          ENDLOOP.
        ENDIF.

        SORT lt_final ASCENDING BY componant.
        DELETE lt_final WHERE componant = ''.

*        SORT lt_final ASCENDING BY level1 parentmat componant parentmatqty compqty compbatch.
*        DELETE ADJACENT DUPLICATES FROM lt_final COMPARING level1 parentmat componant parentmatqty compqty compbatch.

*************************************Level 5*************************************
       IF it_mat26103 IS NOT INITIAL.
*          SELECT material,                         "#EC CI_NO_TRANSFORM
*                   plant,
*                   materialdocument,
*                   orderid,
*                   orderitem,
*                   batch,
*                   quantityinbaseunit
*              FROM i_materialdocumentitem_2
*              FOR ALL ENTRIES IN @it_mat26103
*              WHERE batch = @it_mat26103-batch
*              AND goodsmovementtype = '261'
*              AND plant IN @so_werks
*              INTO TABLE @DATA(it_matitem_04).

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
              and material = @it_mat26103-material
              AND goodsmovementtype = '101'
              AND plant = @it_mat26103-plant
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
                 quantityinbaseunit,
                 postingdate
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
                 goodsmovementrefdoctype,
                 materialdocument,
                 materialdocumentyear
            FROM i_materialdocumentitem_2
            FOR ALL ENTRIES IN @it_matitem04
            WHERE material = @it_matitem04-material
            AND batch = @it_matitem04-batch
            AND plant = @it_matitem04-plant
            AND goodsmovementrefdoctype = 'F'
            INTO TABLE @it_ord04.

""""""""""""""""""""""Added by Trupti to get the 261 associated with 101 document
         if it_ord04 is not initial.
             select materialdocument,
                    materialdocumentyear,
                    createdbyuser,
                    creationdate,
                    creationtime
               from I_MaterialDocumentHeader_2
               for ALL entries in @it_ord04
               where MaterialDocument =  @it_ord04-MaterialDocument
                 and MaterialDocumentYear = @it_ord04-MaterialDocumentYear
               into table @it_101.

           loop at it_101 ASSIGNING FIELD-SYMBOL(<ls_101_4>).
                CONVERT DATE <ls_101_4>-creationdate
                TIME <ls_101_4>-creationtime
                INTO TIME STAMP lv_timestamp
                TIME ZONE 'UTC'.

                lv_new_timestamp = cl_abap_tstmp=>add(
                                     tstmp = lv_timestamp
                                     secs  = 10 ).

               CONVERT TIME STAMP lv_new_timestamp
                TIME ZONE 'UTC'
                INTO DATE lv_new_date
                     TIME lv_new_time.

             <ls_101_4>-from_time = <ls_101_4>-creationtime.
             <ls_101_4>-to_time   =  lv_new_time.

           endloop.
          endif.

          loop AT it_ord04  assigning field-symbol(<wa_ord4>).
            read table it_101 into data(wa_101_4) with key materialdocument     = <wa_ord4>-materialdocument
                                                         materialdocumentyear = <wa_ord4>-materialdocumentyear.
             if wa_101_4 is not initial.
              <wa_ord4>-from_time = wa_101_4-from_time.
              <wa_ord4>-to_time   = wa_101_4-to_time.
             endif.
            clear : wa_101_4.
          endloop.
"""""""""""""""""""""""""""""""end

          SELECT material,                         "#EC CI_NO_TRANSFORM
                 plant,
                 purchaseorder,
                 purchaseorderitem,
                 batch,
                 goodsmovementrefdoctype,
                 materialdocument,
                 materialdocumentyear,
                 quantityinbaseunit,
                 totalgoodsmvtamtincccrcy,
                 entryunit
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
*          SELECT material, "#EC CI_NO_TRANSFORM "#EC CI_FAE_NO_LINES_OK
*                 plant,
*                 materialdocument,
*                 orderid,
*                 orderitem,
*                 batch,
*                 totalgoodsmvtamtincccrcy,
*                 quantityinbaseunit
*            FROM i_materialdocumentitem_2
*            FOR ALL ENTRIES IN @it_matitem04
*            WHERE orderid = @it_matitem04-orderid
*            AND plant = @it_matitem04-plant
*            AND goodsmovementtype = '261'
*            AND batch IN @so_combatch
*            INTO TABLE @DATA(it_mat26104).
          SELECT a~material,                         "#EC CI_NO_TRANSFORM
                 a~plant,
                 a~materialdocument,
                 a~orderid,
                 a~orderitem,
                 a~batch,
                 a~totalgoodsmvtamtincccrcy,
                 a~quantityinbaseunit,
                 a~entryunit,
                 b~creationTime
            FROM i_materialdocumentitem_2 as a
            inner join i_materialdocumentheader_2 as b
            on a~Materialdocument = b~materialdocument
            FOR ALL ENTRIES IN @it_ord04
            WHERE a~orderid = @it_ord04-orderid
            AND a~plant = @it_ord04-plant
            AND a~goodsmovementtype = '261'
            AND a~batch IN @so_combatch
            and b~CreationTime ge @it_ord04-from_time
            and b~creationTime le @it_ord04-to_time
            INTO TABLE @DATA(it_mat26104).
        ENDIF.

"""""""""""""""""""""""""""""""""""""""""""For 561/511 records
               if it_mat26104 is not initial.
                SELECT material,                         "#EC CI_NO_TRANSFORM
                       plant,
                       materialdocument,
                       orderid,
                       orderitem,
                       batch,
                       quantityinbaseunit,
                       postingdate,
                       totalgoodsmvtamtincccrcy,
                       entryunit
                  FROM i_materialdocumentitem_2
                  FOR ALL ENTRIES IN @it_mat26104
                  WHERE batch = @it_mat26104-batch
                  and material = @it_mat26104-Material
                  AND goodsmovementtype in ( '561','511' )
                  AND plant = @it_mat26104-Plant
                  INTO TABLE @DATA(it_mat56104).
            endif.



                IF it_mat56104 IS NOT INITIAL.

                  SELECT product,                          "#EC CI_NO_TRANSFORM
                         productdescription
                    FROM i_productdescription_2
                    FOR ALL ENTRIES IN @it_mat56104
                    WHERE product = @it_mat56104-material
                    INTO TABLE @DATA(it_compdesc56104).

                  SELECT product,                          "#EC CI_NO_TRANSFORM
                         producttype
                    FROM i_product
                    FOR ALL ENTRIES IN @it_mat56104
                    WHERE product = @it_mat56104-material
                    INTO TABLE @DATA(it_parprodtype56104).

                ENDIF.
""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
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
                 quantityinbaseunit,
                 entryUnit
            FROM i_materialdocumentitem_2
            FOR ALL ENTRIES IN @it_purord04
            WHERE  MaterialDocument = @it_purord04-MaterialDocument
            and MaterialDocumentYear = @it_purord04-MaterialDocumentYear
            and purchaseorder = @it_purord04-purchaseorder
            AND plant = @it_purord04-plant
            AND goodsmovementtype = '543'
*            AND batch IN @so_combatch
            INTO TABLE @DATA(it_mat54304).

          SELECT material,                         "#EC CI_NO_TRANSFORM
                 plant,
                 materialdocument,
                 purchaseorder,
                 purchaseorderitem,
                 batch,
                 totalgoodsmvtamtincccrcy,
                 quantityinbaseunit
            FROM i_materialdocumentitem_2
            FOR ALL ENTRIES IN @it_purord04
            WHERE MaterialDocument = @it_purord04-MaterialDocument
            and MaterialDocumentYear = @it_purord04-MaterialDocumentYear
            and purchaseorder = @it_purord04-purchaseorder
            AND plant = @it_purord04-plant
            AND goodsmovementtype = '101'
            AND batch IN @so_combatch
            INTO TABLE @DATA(it_mat543_04).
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

        IF it_mat543_04 IS NOT INITIAL.

          SELECT product,                          "#EC CI_NO_TRANSFORM
                 productdescription
            FROM i_productdescription_2
            FOR ALL ENTRIES IN @it_mat543_04
            WHERE product = @it_mat543_04-material
            INTO TABLE @DATA(it_compdesc543_04).

          SELECT product,                          "#EC CI_NO_TRANSFORM
                 producttype
            FROM i_product
            FOR ALL ENTRIES IN @it_mat543_04
            WHERE product = @it_mat543_04-material
            INTO TABLE @DATA(it_parprodtype543_04).

        ENDIF.

*////////////////////////////////////////////////////////////////////////////////
        IF it_matitem04 IS NOT INITIAL.
          LOOP AT it_matitem04 INTO DATA(wa_matitem04).
            READ TABLE it_proddesc04 INTO DATA(wa_proddesc04) WITH KEY product = wa_matitem04-material.
            READ TABLE it_parprodtype04 INTO DATA(wa_parprodtype04) WITH KEY product = wa_matitem04-material.
            IF it_ord04 IS NOT INITIAL.
              LOOP AT it_ord04 INTO DATA(wa_ord04) WHERE material = wa_matitem04-material
                                                   AND plant    = wa_matitem04-plant
                                                   AND batch = wa_matitem04-batch.
*            READ TABLE it_ord04 INTO DATA(wa_ord04) WITH KEY material = wa_matitem04-material
*                                                             plant    = wa_matitem04-plant
*                                                             batch = wa_matitem04-batch
*                                                           goodsmovementrefdoctype = 'F'.
                LOOP AT it_mat26104 INTO DATA(wa_mat26104) WHERE orderid = wa_ord04-orderid and creationtime between wa_ord04-from_time and wa_ord04-to_time.
                  READ TABLE it_compdesc04 INTO DATA(wa_compdesc04) WITH KEY product = wa_mat26104-material.
                  READ TABLE it_ptype4 INTO DATA(wa_ptype4) WITH KEY product = wa_mat26104-material.

                  lv_comp = wa_mat26104-material.
                  lv_prodtype = wa_ptype4-producttype.

                 if lv_prodtype = 'HALB'.
                      select single * from I_ProductionOrderComponent  where material = @wa_mat26104-Material and ProductionOrder = @wa_mat26104-OrderID into @wa_pcomp.
                      select single * from I_ProductionOrderItem where ProductionOrder = @wa_ord04-orderid and ProductionOrderItem = @wa_ord04-orderitem into @wa_pord.
                      read table it_mat26103 into wa_261 with key Material = wa_matitem04-Material
                                                                     batch = wa_matitem04-batch.
*                      wa_mat26104-QuantityInBaseUnit = ( wa_pcomp-RequiredQuantity / wa_pord-PlannedTotalQty ) * wa_261-quantityinbaseunit.
                      wa_mat26104-QuantityInBaseUnit = ( wa_mat26104-QuantityInBaseUnit / wa_matitem04-QuantityInBaseUnit ) * wa_261-quantityinbaseunit.
                     if wa_mat26104-EntryUnit = 'NOS' OR wa_mat26104-EntryUnit = 'EA'.
                       clear : lv_qty,lv_floor.
                      lv_qty   = CONV decfloat34( wa_mat26104-QuantityInBaseUnit ).
                      lv_floor = trunc( lv_qty ).
                      IF lv_qty - lv_floor > CONV decfloat34( '0.5' ).
                         lv_qty = lv_floor + 1.
                      ELSE.
                         lv_qty = lv_floor.
                      ENDIF.
                      wa_mat26104-QuantityInBaseUnit = lv_qty.
                     endif.
*                      wa_mat26104-QuantityInBaseUnit  = ( wa_pcomp-RequiredQuantity / wa_pord-PlannedTotalQty ) * wa_matitem-quantityinbaseunit .."wa_mat261-quantityinbaseunit.
                      modify : it_mat26104 from wa_mat26104.
                      clear : wa_pcomp,wa_pord.
                  endif.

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
                     wa_final-price = wa_mat26104-totalgoodsmvtamtincccrcy / wa_mat26104-quantityinbaseunit.
*                    wa_final-compqty = wa_mat26104-quantityinbaseunit.
                    select single * from I_ProductionOrderComponent  where material = @wa_mat26104-Material and ProductionOrder = @wa_mat26104-OrderID into @wa_pcomp.
                    select single * from I_ProductionOrderItem where ProductionOrder = @wa_ord04-orderid and ProductionOrderItem = @wa_ord04-orderitem into @wa_pord.
                    read table it_mat26103 into wa_261 with key Material = wa_matitem04-Material
                                                                   batch = wa_matitem04-batch.
*                    wa_final-compqty = ( wa_pcomp-RequiredQuantity / wa_pord-PlannedTotalQty ) * wa_261-quantityinbaseunit.
                     wa_final-compqty = ( wa_mat26104-QuantityInBaseUnit / wa_matitem04-QuantityInBaseUnit ) * wa_261-quantityinbaseunit.
                     wa_mat26104-QuantityInBaseUnit = wa_final-compqty.
                     if wa_mat26104-EntryUnit = 'NOS' OR wa_mat26104-EntryUnit = 'EA'.
                       clear : lv_qty,lv_floor.
                      lv_qty   = CONV decfloat34( wa_mat26104-QuantityInBaseUnit ).
                      lv_floor = trunc( lv_qty ).
                      IF lv_qty - lv_floor > CONV decfloat34( '0.5' ).
                         lv_qty = lv_floor + 1.
                      ELSE.
                         lv_qty = lv_floor.
                      ENDIF.
                      wa_mat26104-QuantityInBaseUnit = lv_qty.
                      wa_final-compqty = lv_qty.
                     endif.
                    modify : it_mat26104 from wa_mat26104.
                    clear : wa_pord,wa_pcomp,wa_261.

*                    wa_final-compqty = ( wa_pcomp-RequiredQuantity / wa_pord-PlannedTotalQty ) * wa_matitem04-quantityinbaseunit .."wa_mat261-quantityinbaseunit.
*                    clear : wa_pord,wa_pcomp.
                    wa_final-componantdesc = wa_compdesc04-productdescription.
                    wa_final-amount = wa_final-CompQty * wa_final-price.
                  ENDIF.
                  wa_final-level1 = '5'.
                  wa_final-budat = wa_matitem-postingdate.

                  APPEND: wa_final TO lt_final.
                  CLEAR: wa_final, wa_mat26104, wa_compdesc04, wa_ptype4.

                ENDLOOP.
                CLEAR: wa_ord04.
              ENDLOOP.
            ENDIF.

            IF it_purord04 IS NOT INITIAL.
              LOOP AT it_purord04 INTO DATA(wa_purord04) WHERE material = wa_matitem04-material
                                                         AND plant    = wa_matitem04-plant.
*              READ TABLE it_purord01 INTO DATA(wa_purord01) WITH KEY material = wa_matitem01-material
*                                                               plant    = wa_matitem01-plant
*                                                             goodsmovementrefdoctype = 'B'.
               if it_mat54304 is not initial.
                LOOP AT it_mat54304 INTO DATA(wa_mat54304) WHERE purchaseorder = wa_purord04-purchaseorder.
                  READ TABLE it_compdesc54304 INTO DATA(wa_compdesc54304) WITH KEY product = wa_mat54304-material.
                  READ TABLE it_ptype54304 INTO DATA(wa_ptype54304) WITH KEY product = wa_mat54304-material.

                  lv_comp = wa_mat54304-material.
                  lv_prodtype = wa_ptype54304-producttype.

                  wa_final-parentmat = gv_fg_mat.
                  wa_final-parentmatdesc = gv_mat_desc.
                  wa_final-prodord = gv_prod_ord.
                  wa_final-parentmatqty = gv_mat_qty.
                  wa_final-parentmatbatch = gv_mat_batch.
                  wa_final-plant = gv_plant.
                  wa_final-alterbom = gv_alt_bom.

*              IF lv_comp CP 'R*' OR lv_comp CP 'B*'.
                  IF lv_prodtype = 'ROH' OR lv_prodtype = 'ZIMP' OR lv_prodtype = 'ZBOP'.
                    wa_final-componant = wa_mat54304-material.
                    wa_final-compmatdocno = wa_mat54304-materialdocument.
                    wa_final-compbatch = wa_mat54304-batch.
*                    wa_final-compqty = wa_mat54304-quantityinbaseunit.
                    read table it_mat261 into wa_261 with key Material = wa_matitem04-Material.
                    wa_final-compqty = ( wa_mat54304-quantityinbaseunit / wa_matitem04-quantityinbaseunit ) *  wa_261-quantityinbaseunit.
                    if wa_mat54304-entryunit = 'NOS' OR wa_mat54304-entryunit = 'EA'.
                        clear : lv_qty,lv_floor.
                          lv_qty   = CONV decfloat34( wa_final-compqty ).
                          lv_floor = trunc( lv_qty ).
                          IF lv_qty - lv_floor > CONV decfloat34( '0.5' ).
                             lv_qty = lv_floor + 1.
                          ELSE.
                             lv_qty = lv_floor.
                          ENDIF.
                          wa_final-compqty = lv_qty.
                     endif.
                    wa_final-componantdesc = wa_compdesc54304-productdescription.
                    wa_final-price = wa_mat54304-totalgoodsmvtamtincccrcy / wa_mat54304-quantityinbaseunit.
                    wa_final-amount = wa_final-CompQty * wa_final-price.
                  ENDIF.
                  wa_final-level1 = '5'.
                  wa_final-budat = wa_matitem-postingdate.

                  APPEND: wa_final TO lt_final.
                  CLEAR: wa_final, wa_mat54304, wa_compdesc54304, wa_ptype54304.
                ENDLOOP.
                else.
                  lv_comp = wa_purord04-material.
                  lv_prodtype = wa_parprodtype04-producttype.

                  wa_final-parentmat = gv_fg_mat.
                  wa_final-parentmatdesc = gv_mat_desc.
                  wa_final-prodord = gv_prod_ord.
                  wa_final-parentmatqty = gv_mat_qty.
                  wa_final-parentmatbatch = gv_mat_batch.
                  wa_final-plant = gv_plant.
                  wa_final-alterbom = gv_alt_bom.

*              IF lv_comp CP 'R*' OR lv_comp CP 'B*'.
*                  IF lv_prodtype = 'ROH' OR lv_prodtype = 'ZIMP' OR lv_prodtype = 'ZBOP'.
                    wa_final-componant = wa_purord04-material.
                    wa_final-compmatdocno = wa_purord04-materialdocument.
                    wa_final-compbatch = wa_purord04-batch.
*                    wa_final-compqty = wa_mat54304-quantityinbaseunit.
                    read table it_mat261 into wa_261 with key Material = wa_matitem04-Material.
                    wa_final-compqty = ( wa_purord04-quantityinbaseunit / wa_purord04-quantityinbaseunit ) *  wa_261-quantityinbaseunit.
                    if wa_purord04-entryunit = 'NOS' OR wa_purord04-entryunit = 'EA'.
                        clear : lv_qty,lv_floor.
                          lv_qty   = CONV decfloat34( wa_final-compqty ).
                          lv_floor = trunc( lv_qty ).
                          IF lv_qty - lv_floor > CONV decfloat34( '0.5' ).
                             lv_qty = lv_floor + 1.
                          ELSE.
                             lv_qty = lv_floor.
                          ENDIF.
                          wa_final-compqty = lv_qty.
                     endif.
                    wa_final-componantdesc = wa_compdesc04-productdescription.
                    wa_final-price = wa_purord04-totalgoodsmvtamtincccrcy / wa_purord04-quantityinbaseunit.
                    wa_final-amount = wa_final-CompQty * wa_final-price.
                  ENDIF.
                  wa_final-level1 = '5'.
                  wa_final-budat = wa_matitem-postingdate.

                  APPEND: wa_final TO lt_final.
                  CLEAR: wa_final, wa_mat54304, wa_compdesc54304, wa_ptype54304.
*                endif.
              ENDLOOP.
            ENDIF.

*"""""""""""""""""""""""""""""""""""""""""""For 561/511 records
                 LOOP AT it_mat56104 INTO DATA(wa_mat56104).
                  READ TABLE it_compdesc56104 INTO DATA(wa_compdesc56104) WITH KEY product = wa_mat56104-material.
                  READ TABLE it_parprodtype56104 INTO DATA(wa_parprodtype56104) WITH KEY product = wa_mat56104-material.

                  lv_comp = wa_mat56104-material.
                  lv_comp01 = wa_matitem-material.
                  lv_prodtype = wa_parprodtype56104-producttype.

*                  if lv_prodtype = 'HALB'.
*                      wa_mat543-QuantityInBaseUnit  = ( wa_mat543-quantityinbaseunit / wa_matitem-quantityinbaseunit  ) * wa_matitem-quantityinbaseunit .."wa_mat261-quantityinbaseunit.
*                      modify : it_mat543 from wa_mat543.
*                      clear : wa_pcomp,wa_pord.
*                  endif.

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
                  IF lv_prodtype = 'ZASS' OR lv_prodtype = 'HALB'.
                    wa_final-componant = wa_mat56104-material.
                    wa_final-compmatdocno = wa_mat56104-materialdocument.
                    wa_final-compbatch = wa_mat56104-batch.
*                    wa_final-compqty = ( wa_mat56104-quantityinbaseunit / wa_matitem-quantityinbaseunit ) *  wa_matitem-quantityinbaseunit.

                    read table it_mat26104 into wa_mat26104 with key Material = wa_mat56104-material
                                                                        plant = wa_mat56104-plant.
                    read table it_mat26103 into wa_261 with key Material = wa_matitem04-Material.
*                    wa_final-compqty = ( wa_mat56101-quantityinbaseunit / wa_matitem-quantityinbaseunit ) *  wa_matitem-quantityinbaseunit.
*
                    wa_final-compqty = ( wa_mat26104-QuantityInBaseUnit / wa_matitem04-QuantityInBaseUnit ) * wa_261-QuantityInBaseUnit .."wa_mat261-quantityinbaseunit.

                     IF WA_MAT26104-EntryUnit = 'NOS' OR WA_MAT26104-EntryUnit = 'EA'.
                          clear : lv_qty,lv_floor.
                          lv_qty   = CONV decfloat34( wa_final-compqty  ).
                          lv_floor = trunc( lv_qty ).
                          IF lv_qty - lv_floor > CONV decfloat34( '0.5' ).
                             lv_qty = lv_floor + 1.
                          ELSE.
                             lv_qty = lv_floor.
                          ENDIF.

                          wa_final-compqty = lv_qty.
                     ENDIF.

                    wa_final-componantdesc = wa_compdesc56104-productdescription.
                    wa_final-price = wa_mat56104-totalgoodsmvtamtincccrcy / wa_mat56104-quantityinbaseunit.
                    wa_final-amount = wa_final-CompQty * wa_final-price.

                  ENDIF.

                  wa_final-level1 = '1'.
                  wa_final-budat = wa_matitem-postingdate.

                  APPEND: wa_final TO lt_final.
                  CLEAR: wa_final, wa_mat56104, wa_compdesc56104, lv_comp.

                ENDLOOP.






            CLEAR: wa_matitem04, it_proddesc04, it_parprodtype04.

          ENDLOOP.
        ENDIF.

        SORT lt_final ASCENDING BY componant.
        DELETE lt_final WHERE componant = ''.

*        SORT lt_final ASCENDING BY level1 parentmat componant parentmatqty compqty compbatch.
*        DELETE ADJACENT DUPLICATES FROM lt_final COMPARING level1 parentmat componant parentmatqty compqty compbatch.

*************************************level 6*************************************

        IF it_mat26104 IS NOT INITIAL.
*          SELECT material,                         "#EC CI_NO_TRANSFORM
*                   plant,
*                   materialdocument,
*                   orderid,
*                   orderitem,
*                   batch,
*                   quantityinbaseunit
*              FROM i_materialdocumentitem_2
*              FOR ALL ENTRIES IN @it_mat26104
*              WHERE batch = @it_mat26104-batch
*              AND goodsmovementtype = '261'
*              AND plant IN @so_werks
*              INTO TABLE @DATA(it_matitem_05).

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
               and material = @it_mat26104-material
              AND goodsmovementtype = '101'
              AND plant = @it_mat26104-plant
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
                 quantityinbaseunit,
                 postingdate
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
                 goodsmovementrefdoctype,
                 materialdocument,
                 materialdocumentyear
            FROM i_materialdocumentitem_2
            FOR ALL ENTRIES IN @it_matitem05
            WHERE material = @it_matitem05-material
            AND batch = @it_matitem05-batch
            AND plant = @it_matitem05-plant
            AND goodsmovementrefdoctype = 'F'
            INTO TABLE @it_ord05.

""""""""""""""""""""""Added by Trupti to get the 261 associated with 101 document
         if it_ord05 is not initial.
             select materialdocument,
                    materialdocumentyear,
                    createdbyuser,
                    creationdate,
                    creationtime
               from I_MaterialDocumentHeader_2
               for ALL entries in @it_ord05
               where MaterialDocument =  @it_ord05-MaterialDocument
                 and MaterialDocumentYear = @it_ord05-MaterialDocumentYear
               into table @it_101.

           loop at it_101 ASSIGNING FIELD-SYMBOL(<ls_101_5>).
                CONVERT DATE <ls_101_5>-creationdate
                TIME <ls_101_5>-creationtime
                INTO TIME STAMP lv_timestamp
                TIME ZONE 'UTC'.

                lv_new_timestamp = cl_abap_tstmp=>add(
                                     tstmp = lv_timestamp
                                     secs  = 10 ).

               CONVERT TIME STAMP lv_new_timestamp
                TIME ZONE 'UTC'
                INTO DATE lv_new_date
                     TIME lv_new_time.

             <ls_101_5>-from_time = <ls_101_5>-creationtime.
             <ls_101_5>-to_time   =  lv_new_time.

           endloop.
          endif.

          loop AT it_ord05  assigning field-symbol(<wa_ord5>).
            read table it_101 into data(wa_101_5) with key materialdocument     = <wa_ord5>-materialdocument
                                                         materialdocumentyear = <wa_ord5>-materialdocumentyear.
             if wa_101_5 is not initial.
              <wa_ord5>-from_time = wa_101_5-from_time.
              <wa_ord5>-to_time   = wa_101_5-to_time.
             endif.
            clear : wa_101_5.
          endloop.
"""""""""""""""""""""""""""""""end

          SELECT material,                         "#EC CI_NO_TRANSFORM
                 plant,
                 purchaseorder,
                 purchaseorderitem,
                 batch,
                 goodsmovementrefdoctype,
                 materialdocument,
                 materialdocumentyear,
                 quantityinbaseunit,
                 totalgoodsmvtamtincccrcy,
                 entryunit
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
*          SELECT material, "#EC CI_NO_TRANSFORM "#EC CI_FAE_NO_LINES_OK
*                 plant,
*                 materialdocument,
*                 orderid,
*                 orderitem,
*                 batch,
*                 totalgoodsmvtamtincccrcy,
*                 quantityinbaseunit
*            FROM i_materialdocumentitem_2
*            FOR ALL ENTRIES IN @it_matitem05
*            WHERE orderid = @it_matitem05-orderid
*            AND plant = @it_matitem05-plant
*            AND goodsmovementtype = '261'
*            AND batch IN @so_combatch
*            INTO TABLE @DATA(it_mat26105).

          SELECT a~material,                         "#EC CI_NO_TRANSFORM
                 a~plant,
                 a~materialdocument,
                 a~orderid,
                 a~orderitem,
                 a~batch,
                 a~totalgoodsmvtamtincccrcy,
                 a~quantityinbaseunit,
                 a~entryUnit,
                 b~creationTime
            FROM i_materialdocumentitem_2 as a
            inner join i_materialdocumentheader_2 as b
            on a~Materialdocument = b~materialdocument
            FOR ALL ENTRIES IN @it_ord05
            WHERE a~orderid = @it_ord05-orderid
            AND a~plant = @it_ord05-plant
            AND a~goodsmovementtype = '261'
            AND a~batch IN @so_combatch
            and b~CreationTime ge @it_ord05-from_time
            and b~creationTime le @it_ord05-to_time
            INTO TABLE @DATA(it_mat26105).

"""""""""""""""""""""""""""""""""""""""""""For 561/511 records
              if it_mat26103 is not initial.
                SELECT material,                         "#EC CI_NO_TRANSFORM
                       plant,
                       materialdocument,
                       orderid,
                       orderitem,
                       batch,
                       quantityinbaseunit,
                       postingdate,
                       totalgoodsmvtamtincccrcy,
                       entryunit
                  FROM i_materialdocumentitem_2
                  FOR ALL ENTRIES IN @it_mat26105
                  WHERE batch = @it_mat26105-batch
                  and material = @it_mat26105-Material
                  AND goodsmovementtype in ( '561','511' )
                  AND plant = @it_mat26105-Plant
                  INTO TABLE @DATA(it_mat56105).

            endif.



                IF it_mat56105 IS NOT INITIAL.

                  SELECT product,                          "#EC CI_NO_TRANSFORM
                         productdescription
                    FROM i_productdescription_2
                    FOR ALL ENTRIES IN @it_mat56105
                    WHERE product = @it_mat56105-material
                    INTO TABLE @DATA(it_compdesc56105).

                  SELECT product,                          "#EC CI_NO_TRANSFORM
                         producttype
                    FROM i_product
                    FOR ALL ENTRIES IN @it_mat56105
                    WHERE product = @it_mat56105-material
                    INTO TABLE @DATA(it_parprodtype56105).

                ENDIF.
""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""""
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
                 quantityinbaseunit,
                 entryunit
            FROM i_materialdocumentitem_2
            FOR ALL ENTRIES IN @it_purord05
            WHERE MaterialDocument = @it_purord05-MaterialDocument
            and MaterialDocumentYear = @it_purord05-MaterialDocumentYear
            and purchaseorder = @it_purord05-purchaseorder
            AND plant = @it_purord05-plant
            AND goodsmovementtype = '543'
*            AND batch IN @so_combatch
            INTO TABLE @DATA(it_mat54305).

          SELECT material,                         "#EC CI_NO_TRANSFORM
                 plant,
                 materialdocument,
                 purchaseorder,
                 purchaseorderitem,
                 batch,
                 totalgoodsmvtamtincccrcy,
                 quantityinbaseunit
            FROM i_materialdocumentitem_2
            FOR ALL ENTRIES IN @it_purord05
            WHERE  MaterialDocument = @it_purord05-MaterialDocument
            and MaterialDocumentYear = @it_purord05-MaterialDocumentYear
            and purchaseorder = @it_purord05-purchaseorder
            AND plant = @it_purord05-plant
            AND goodsmovementtype = '101'
            AND batch IN @so_combatch
            INTO TABLE @DATA(it_mat543_05).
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

        IF it_mat543_05 IS NOT INITIAL.

          SELECT product,                          "#EC CI_NO_TRANSFORM
                 productdescription
            FROM i_productdescription_2
            FOR ALL ENTRIES IN @it_mat543_05
            WHERE product = @it_mat543_05-material
            INTO TABLE @DATA(it_compdesc543_05).

          SELECT product,                          "#EC CI_NO_TRANSFORM
                 producttype
            FROM i_product
            FOR ALL ENTRIES IN @it_mat543_05
            WHERE product = @it_mat543_05-material
            INTO TABLE @DATA(it_parprodtype543_05).

        ENDIF.

        IF it_matitem05 IS NOT INITIAL.
          LOOP AT it_matitem05 INTO DATA(wa_matitem05).
            READ TABLE it_proddesc05 INTO DATA(wa_proddesc05) WITH KEY product = wa_matitem05-material.
            READ TABLE it_parprodtype05 INTO DATA(wa_parprodtype05) WITH KEY product = wa_matitem05-material.
            IF it_ord05 IS NOT INITIAL.
              LOOP AT it_ord05 INTO DATA(wa_ord05) WHERE material = wa_matitem05-material
                                                   AND plant    = wa_matitem05-plant
                                                   AND batch = wa_matitem05-batch.
*            READ TABLE it_ord05 INTO DATA(wa_ord05) WITH KEY material = wa_matitem05-material
*                                                             plant    = wa_matitem05-plant
*                                                             batch    = wa_matitem05-batch
*                                                           goodsmovementrefdoctype = 'F'.
                LOOP AT it_mat26105 INTO DATA(wa_mat26105) WHERE orderid = wa_ord05-orderid and creationtime between wa_ord05-from_time and wa_ord05-to_time.
                  READ TABLE it_compdesc05 INTO DATA(wa_compdesc05) WITH KEY product = wa_mat26105-material.
                  READ TABLE it_ptype5 INTO DATA(wa_ptype5) WITH KEY product = wa_mat26105-material.

                  lv_comp = wa_mat26105-material.
                  lv_prodtype = wa_ptype5-producttype.

                 if lv_prodtype = 'HALB'.
                      select single * from I_ProductionOrderComponent  where material = @wa_mat26105-Material and ProductionOrder = @wa_mat26105-OrderID into @wa_pcomp.
                      select single * from I_ProductionOrderItem where ProductionOrder = @wa_ord05-orderid and ProductionOrderItem = @wa_ord05-orderitem into @wa_pord.
                      read table it_mat26104 into wa_261 with key Material = wa_matitem05-Material
                                                                     batch = wa_matitem05-batch.

*                       wa_mat26105-QuantityInBaseUnit  = ( wa_pcomp-RequiredQuantity / wa_pord-PlannedTotalQty ) * wa_261-quantityinbaseunit.
                        wa_mat26105-QuantityInBaseUnit  = ( wa_mat26105-QuantityInBaseUnit / wa_matitem05-QuantityInBaseUnit ) * wa_261-quantityinbaseunit.

                       clear : lv_qty,lv_floor.
                     if wa_mat26105-EntryUnit = 'NOS' OR wa_mat26105-EntryUnit = 'EA'.
                      lv_qty   = CONV decfloat34( wa_mat26105-QuantityInBaseUnit ).
                      lv_floor = trunc( lv_qty ).
                      IF lv_qty - lv_floor > CONV decfloat34( '0.5' ).
                         lv_qty = lv_floor + 1.
                      ELSE.
                         lv_qty = lv_floor.
                      ENDIF.
                      wa_mat26105-QuantityInBaseUnit = lv_qty.
                     endif.
*                      wa_mat26105-QuantityInBaseUnit  = ( wa_pcomp-RequiredQuantity / wa_pord-PlannedTotalQty ) * wa_matitem-quantityinbaseunit .."wa_mat261-quantityinbaseunit.
                      modify : it_mat26105 from wa_mat26105.
                      clear : wa_pcomp,wa_pord.
                  endif.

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
                    wa_final-price = wa_mat26105-totalgoodsmvtamtincccrcy / wa_mat26105-quantityinbaseunit.
*                    wa_final-compqty = wa_mat26105-quantityinbaseunit.
                    select single * from I_ProductionOrderComponent  where material = @wa_mat26105-Material and ProductionOrder = @wa_mat26105-OrderID into @wa_pcomp.
                    select single * from I_ProductionOrderItem where ProductionOrder = @wa_ord05-orderid and ProductionOrderItem = @wa_ord05-orderitem into @wa_pord.
                    read table it_mat26104 into wa_261 with key Material = wa_matitem05-Material
                                                                   batch = wa_matitem05-batch.

*                    wa_final-compqty = ( wa_pcomp-RequiredQuantity / wa_pord-PlannedTotalQty ) * wa_261-quantityinbaseunit.

                      wa_final-compqty  = ( wa_mat26105-QuantityInBaseUnit / wa_matitem05-QuantityInBaseUnit ) * wa_261-quantityinbaseunit.
                      wa_mat26105-QuantityInBaseUnit = wa_final-compqty.
                     if wa_mat26105-EntryUnit = 'NOS' OR wa_mat26105-EntryUnit = 'EA'.
                       clear : lv_qty,lv_floor.
                      lv_qty   = CONV decfloat34( wa_mat26105-QuantityInBaseUnit ).
                      lv_floor = trunc( lv_qty ).
                      IF lv_qty - lv_floor > CONV decfloat34( '0.5' ).
                         lv_qty = lv_floor + 1.
                      ELSE.
                         lv_qty = lv_floor.
                      ENDIF.
                      wa_mat26105-QuantityInBaseUnit = lv_qty.
                      wa_final-compqty = lv_qty.
                     endif.
                    modify : it_mat26105 from wa_mat26105.
                    clear : wa_pord,wa_pcomp.
                    wa_final-componantdesc = wa_compdesc05-productdescription.
                    wa_final-amount = wa_final-CompQty * wa_final-price.
                  ENDIF.
                  wa_final-level1 = '6'.
                  wa_final-budat = wa_matitem-postingdate.

                  APPEND: wa_final TO lt_final.
                  CLEAR: wa_final, wa_mat26105, wa_compdesc05,wa_ptype5.

                ENDLOOP.
                CLEAR: wa_ord05.
              ENDLOOP.
            ENDIF.

            IF it_purord05 IS NOT INITIAL.
              LOOP AT it_purord05 INTO DATA(wa_purord05) WHERE material = wa_matitem05-material
                                                         AND plant    = wa_matitem05-plant.
*              READ TABLE it_purord01 INTO DATA(wa_purord01) WITH KEY material = wa_matitem01-material
*                                                               plant    = wa_matitem01-plant
*                                                             goodsmovementrefdoctype = 'B'.
              if it_mat54305 is not initial.
                LOOP AT it_mat54305 INTO DATA(wa_mat54305) WHERE purchaseorder = wa_purord05-purchaseorder.
                  READ TABLE it_compdesc54305 INTO DATA(wa_compdesc54305) WITH KEY product = wa_mat54305-material.
                  READ TABLE it_ptype54305 INTO DATA(wa_ptype54305) WITH KEY product = wa_mat54305-material.

                  lv_comp = wa_mat54305-material.
                  lv_prodtype = wa_ptype54305-producttype.

                  wa_final-parentmat = gv_fg_mat.
                  wa_final-parentmatdesc = gv_mat_desc.
                  wa_final-prodord = gv_prod_ord.
                  wa_final-parentmatqty = gv_mat_qty.
                  wa_final-parentmatbatch = gv_mat_batch.
                  wa_final-plant = gv_plant.
                  wa_final-alterbom = gv_alt_bom.

*              IF lv_comp CP 'R*' OR lv_comp CP 'B*'.
                  IF lv_prodtype = 'ROH' OR lv_prodtype = 'ZIMP' OR lv_prodtype = 'ZBOP'.
                    wa_final-componant = wa_mat54305-material.
                    wa_final-compmatdocno = wa_mat54305-materialdocument.
                    wa_final-compbatch = wa_mat54305-batch.
                    wa_final-compqty = wa_mat54305-quantityinbaseunit.
                    if wa_mat54305-entryunit = 'NOS' OR wa_mat54305-entryunit = 'EA'.
                        clear : lv_qty,lv_floor.
                          lv_qty   = CONV decfloat34( wa_final-compqty ).
                          lv_floor = trunc( lv_qty ).
                          IF lv_qty - lv_floor > CONV decfloat34( '0.5' ).
                             lv_qty = lv_floor + 1.
                          ELSE.
                             lv_qty = lv_floor.
                          ENDIF.
                          wa_final-compqty = lv_qty.
                     endif.
                    wa_final-componantdesc = wa_compdesc54305-productdescription.
                    wa_final-price = wa_mat54305-totalgoodsmvtamtincccrcy / wa_mat54305-quantityinbaseunit.
                    wa_final-amount = wa_final-CompQty * wa_final-price.
                  ENDIF.
                  wa_final-level1 = '6'.
                  wa_final-budat = wa_matitem-postingdate.

                  APPEND: wa_final TO lt_final.
                  CLEAR: wa_final, wa_mat54305, wa_compdesc54305, wa_ptype54305.
                ENDLOOP.
               else.
                  lv_comp = wa_purord05-material.
                  lv_prodtype = wa_parprodtype05-producttype.

                  wa_final-parentmat = gv_fg_mat.
                  wa_final-parentmatdesc = gv_mat_desc.
                  wa_final-prodord = gv_prod_ord.
                  wa_final-parentmatqty = gv_mat_qty.
                  wa_final-parentmatbatch = gv_mat_batch.
                  wa_final-plant = gv_plant.
                  wa_final-alterbom = gv_alt_bom.

*              IF lv_comp CP 'R*' OR lv_comp CP 'B*'.
*                  IF lv_prodtype = 'ROH' OR lv_prodtype = 'ZIMP' OR lv_prodtype = 'ZBOP'.
                    wa_final-componant = wa_purord05-material.
                    wa_final-compmatdocno = wa_purord05-materialdocument.
                    wa_final-compbatch = wa_purord05-batch.
                    wa_final-compqty = wa_purord05-quantityinbaseunit.
                    if wa_purord05-entryunit = 'NOS' OR wa_purord05-entryunit = 'EA'.
                        clear : lv_qty,lv_floor.
                          lv_qty   = CONV decfloat34( wa_final-compqty ).
                          lv_floor = trunc( lv_qty ).
                          IF lv_qty - lv_floor > CONV decfloat34( '0.5' ).
                             lv_qty = lv_floor + 1.
                          ELSE.
                             lv_qty = lv_floor.
                          ENDIF.
                          wa_final-compqty = lv_qty.
                     endif.
                    wa_final-componantdesc = wa_proddesc05-productdescription.
                    wa_final-price = wa_purord05-totalgoodsmvtamtincccrcy / wa_purord05-quantityinbaseunit.
                    wa_final-amount = wa_final-CompQty * wa_final-price.
                  ENDIF.
                  wa_final-level1 = '6'.
                  wa_final-budat = wa_matitem-postingdate.

                  APPEND: wa_final TO lt_final.
                  CLEAR: wa_final, wa_mat54305, wa_compdesc54305, wa_ptype54305.
*               endif.
              ENDLOOP.
            ENDIF.

"""""""""""""""""""""""""""""""""""""""""""For 561/511 records
                 LOOP AT it_mat56105 INTO DATA(wa_mat56105).
                  READ TABLE it_compdesc56105 INTO DATA(wa_compdesc56105) WITH KEY product = wa_mat56105-material.
                  READ TABLE it_parprodtype56105 INTO DATA(wa_parprodtype56105) WITH KEY product = wa_mat56105-material.

                  lv_comp = wa_mat56105-material.
                  lv_comp01 = wa_matitem-material.
                  lv_prodtype = wa_parprodtype56105-producttype.

*                  if lv_prodtype = 'HALB'.
*                      wa_mat543-QuantityInBaseUnit  = ( wa_mat543-quantityinbaseunit / wa_matitem-quantityinbaseunit  ) * wa_matitem-quantityinbaseunit .."wa_mat261-quantityinbaseunit.
*                      modify : it_mat543 from wa_mat543.
*                      clear : wa_pcomp,wa_pord.
*                  endif.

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
                  IF lv_prodtype = 'ZASS' OR lv_prodtype = 'HALB'.
                    wa_final-componant = wa_mat56105-material.
                    wa_final-compmatdocno = wa_mat56105-materialdocument.
                    wa_final-compbatch = wa_mat56105-batch.
*                    wa_final-compqty = ( wa_mat56104-quantityinbaseunit / wa_matitem-quantityinbaseunit ) *  wa_matitem-quantityinbaseunit.

                    read table it_mat26105 into wa_mat26105 with key Material = wa_mat56105-material
                                                                        plant = wa_mat56105-plant.
                    read table it_mat26104 into wa_261 with key Material = wa_matitem05-Material.
*                    wa_final-compqty = ( wa_mat56101-quantityinbaseunit / wa_matitem-quantityinbaseunit ) *  wa_matitem-quantityinbaseunit.
*
                    wa_final-compqty = ( wa_mat26105-QuantityInBaseUnit / wa_matitem05-QuantityInBaseUnit ) * wa_261-QuantityInBaseUnit .."wa_mat261-quantityinbaseunit.

                     IF WA_MAT26105-EntryUnit = 'NOS' OR WA_MAT26105-EntryUnit = 'EA'.
                          clear : lv_qty,lv_floor.
                          lv_qty   = CONV decfloat34( wa_final-compqty  ).
                          lv_floor = trunc( lv_qty ).
                          IF lv_qty - lv_floor > CONV decfloat34( '0.5' ).
                             lv_qty = lv_floor + 1.
                          ELSE.
                             lv_qty = lv_floor.
                          ENDIF.

                          wa_final-compqty = lv_qty.
                     ENDIF.

                    wa_final-componantdesc = wa_compdesc56104-productdescription.
                    wa_final-price = wa_mat56104-totalgoodsmvtamtincccrcy / wa_mat56104-quantityinbaseunit.
                    wa_final-amount = wa_final-CompQty * wa_final-price.

                  ENDIF.

                  wa_final-level1 = '1'.
                  wa_final-budat = wa_matitem-postingdate.

                  APPEND: wa_final TO lt_final.
                  CLEAR: wa_final, wa_mat56104, wa_compdesc56104, lv_comp.

                ENDLOOP.


            CLEAR: wa_matitem05, it_proddesc05, it_parprodtype05.

          ENDLOOP.
        ENDIF.
ENDLOOP."""""""""""""""""""""""""""""""""""""""end of first loop it_maitem
        SORT lt_final ASCENDING BY componant.
        DELETE lt_final WHERE componant = ''.


*            SORT lt_final ASCENDING BY level1 parentmat componant parentmatqty compqty compbatch.
*        DELETE ADJACENT DUPLICATES FROM lt_final COMPARING level1 parentmat componant parentmatqty compqty compbatch.
        SORT lt_final ASCENDING BY parentmat ParentMatbatch level1.

        DATA(lv_order) = |SRNUM |."matnr, idnrk, posnr, stlnr|.
************************************** End Code Implement ************************************
        DATA : lv_cnt TYPE i.

        LOOP AT lt_final INTO wa_final.
          lv_cnt = lv_cnt + 1.
          wa_final-srnum = lv_cnt.
          MODIFY : lt_final FROM wa_final.
          clear : wa_final.
        ENDLOOP.


        lt_final_temp = lt_final.
        sort lt_final_temp by parentmat parentmatbatch.
        delete ADJACENT DUPLICATES FROM lt_final_temp comparing  parentmat parentmatbatch.

        loop AT lt_final_temp assigning FIELD-SYMBOL(<ls_temp>).
           select billingdocument,
                  billingdocumentitem,
                  product,
                  batch,
                  billingquantity,
                  costamount,
                  referencesddocument,
                  referencesddocumentitem
              from i_billingdocumentitem
              where batch =  @<ls_temp>-parentmatbatch
                and product = @<ls_temp>-parentmat

                into table @data(lt_batch).

          if lt_batch is not initial.
            select outbounddelivery,
                   outbounddeliveryitem,
                   actualdeliveryquantity
            from I_OutboundDeliveryItem
            for all entries in @lt_batch
            where OutboundDelivery     = @lt_batch-ReferenceSDDocument
              and OutboundDeliveryItem = @lt_batch-ReferenceSDDocumentItem
              into table @data(lt_outbound).
          endif.
*           select billingdocument,
*                  totalnetamount ,
*                  totaltaxamount
*              from i_billingdocument
*              for all entries in @lt_batch
*              where BillingDocument = @lt_batch-billingdocument
*                into table @data(lt_amount).

            clear : lv_totalqty,lv_totalnetamount.
            LOOP AT lt_batch ASSIGNING FIELD-SYMBOL(<ls_qty>).
              lv_totalnetamount += <ls_qty>-costamount.
*              lv_totaltaxamount += <ls_amount>-totaltaxamount.
            ENDLOOP.

            LOOP AT lt_outbound ASSIGNING FIELD-SYMBOL(<ls_outbound>).
              lv_totalqty += <ls_outbound>-ActualDeliveryQuantity.
*              lv_totaltaxamount += <ls_amount>-totaltaxamount.
            ENDLOOP.


            LOOP at lt_final into wa_final where parentmat      = <ls_temp>-parentmat
                                             and parentmatbatch = <ls_temp>-parentmatbatch.
                lv_price = lv_price + wa_final-amount. "wa_final-price.
*                lv_pqty  = lv_pqty  + wa_final-ParentMatQty.
                 select
                 single *
                 from I_INVENTORYPRICEBYKEYDATE( p_calendardate = @sy-datum )
                 where material = @wa_final-Componant
                   and valuationarea = @wa_final-plant
                   and ledgervalncrcyroleisusedinlogs = 'X'
                   and InventorySpecialStockType = ''
                  into @data(ls_maprice) .


                if ls_maprice-MaterialPriceControl = 'S'.
                   wa_final-movingAveragePrice = ls_maprice-standardprice.
                else.
                  if ls_maprice-MaterialPriceControl = 'V'.
                     wa_final-movingAveragePrice = ls_maprice-inventoryprice.
                  endif.
                endif.

                wa_final-movingAverageAmount = wa_final-movingAveragePrice * wa_final-CompQty.
                lv_map = lv_map + wa_final-movingAverageAmount.

                modify : lt_final from wa_final.
                clear : wa_final,ls_maprice.
            endloop.

             <ls_temp>-price = lv_price.
             <ls_temp>-movingAverageAmount = lv_map.
*             <ls_temp>-ParentMatQty = lv_pqty.
             if lv_totalqty gt 0.
              <ls_temp>-SalesPrice = lv_totalnetamount / lv_totalqty.
             endif.
             clear : lv_price,wa_final,lv_totalnetamount.
             free : lt_batch, lt_outbound.
        endloop.

        loop AT lt_final_temp assigning FIELD-SYMBOL(<ls_temp1>).
            loop at lt_final into wa_final where parentmat      = <ls_temp1>-parentmat
                                             and parentmatbatch = <ls_temp1>-parentmatbatch.

.
*
                wa_final-LandedPrice = <ls_temp1>-price / <ls_temp1>-ParentMatQty.
                wa_final-SalesPrice  = <ls_temp1>-SalesPrice.
                wa_final-LandedPriceMAp = <ls_temp1>-movingAverageAmount / <ls_temp1>-ParentMatQty.


                modify : lt_final from wa_final.
                clear : ls_maprice,wa_final.
            endloop.

             clear : wa_final.
*             UNASSIGN <ls_temp1>.
        endloop.


        delete lt_final where CompQty = 0.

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
