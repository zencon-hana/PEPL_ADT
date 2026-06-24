CLASS zcl_ret_nret_rep DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
  INTERFACES if_rap_query_provider .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_RET_NRET_REP IMPLEMENTATION.


 METHOD if_rap_query_provider~select.

    DATA: so_gjhar TYPE RANGE OF zret_nret_rep-MaterialDocumentYear,
          so_mblnr TYPE RANGE OF zret_nret_rep-MaterialDocument,
          so_matnr TYPE RANGE OF zret_nret_rep-Material,
          so_werks TYPE RANGE OF zret_nret_rep-Plant,
          so_budat TYPE RANGE OF zret_nret_rep-PostingDate,
          so_emp   TYPE RANGE OF zret_nret_rep-Employee,
          so_menge TYPE RANGE OF zret_nret_rep-RemainingQuantity,
          so_key   TYPE RANGE OF zret_nret_rep-keydate.

    DATA lt_final TYPE TABLE OF zret_nret_rep.
    DATA lw_final TYPE zret_nret_rep.
    DATA wa_prev TYPE zret_nret_rep.

    DATA: top TYPE i.
    top = io_request->get_paging( )->get_page_size( ).
    IF top = -1.
      top = 20.
    ENDIF.

*    DATA(top)     = io_request->get_paging( )->get_page_size( ).
*    DATA(top)     = 20.
    DATA(skip)    = io_request->get_paging( )->get_offset( ).
    DATA(requested_fields)  = io_request->get_requested_elements( ).
    DATA(sort_order)    = io_request->get_sort_elements( ).

    TYPES: BEGIN OF ty_ret,
             vehno      TYPE zmatdoc_ret_nret-vehno,
             employee   TYPE zmatdoc_ret_nret-employee,
             remrk      TYPE zmatdoc_ret_nret-remrk,
*             mtype    TYPE zmatdoc_ret_nret-mtype,
             mtype      TYPE I_MaterialDocumentItem_2-GoodsMovementType,
             matdoc     TYPE zmatdoc_ret_nret-matdoc,
             mjahr      TYPE zmatdoc_ret_nret-mjahr,
             ref_matdoc TYPE zmatdoc_ret_nret-ref_matdoc,
           END OF ty_ret.

    TYPES : BEGIN OF ty_matdocitem,
              MaterialDocumentYear   TYPE I_MaterialDocumentItem_2-MaterialDocumentYear,
              MaterialDocument       TYPE I_MaterialDocumentItem_2-MaterialDocument,
              MaterialDocumentItem   TYPE I_MaterialDocumentItem_2-MaterialDocumentItem,
              GoodsMovementType      TYPE I_MaterialDocumentItem_2-GoodsMovementType,
              Material               TYPE I_MaterialDocumentItem_2-Material,
              Plant                  TYPE I_MaterialDocumentItem_2-Plant,
              StorageLocation        TYPE I_MaterialDocumentItem_2-StorageLocation,
              CostCenter             TYPE I_MaterialDocumentItem_2-CostCenter,
              PostingDate            TYPE I_MaterialDocumentItem_2-PostingDate,
              Supplier               TYPE I_MaterialDocumentItem_2-Supplier,
              QuantityInBaseUnit     TYPE I_MaterialDocumentItem_2-QuantityInBaseUnit,
              MaterialBaseUnit       TYPE I_MaterialDocumentItem_2-MaterialBaseUnit,
              IsAutomaticallyCreated TYPE I_MaterialDocumentItem_2-IsAutomaticallyCreated,
            END OF ty_matdocitem.

    TYPES : BEGIN OF ty_valuation,
              Product                     TYPE I_ProductValuationBasic-Product,
              ValuationArea               TYPE I_ProductValuationBasic-ValuationArea,
              InventoryValuationProcedure TYPE I_ProductValuationBasic-InventoryValuationProcedure,
              StandardPrice               TYPE I_ProductValuationBasic-StandardPrice,
              MovingAveragePrice          TYPE I_ProductValuationBasic-MovingAveragePrice,
            END OF ty_valuation.

    TYPES : BEGIN OF TY_emp,
              Empnm  TYPE zr_emp_master-Empnm,
              Vlimit TYPE zr_emp_master-Vlimit,
              Waers  TYPE zr_emp_master-Waers,
              Deptid TYPE zr_emp_master-Deptid,
              Empid  TYPE zr_emp_master-Empid,
            END OF TY_emp.

*    tyPES : beGIN OF ty_matdocreturn,
*            end OF ty_matdocreturn.

    TYPES : BEGIN OF ty_proddesc,
              Product            TYPE I_ProductDescription-Product,
              ProductDescription TYPE I_ProductDescription-ProductDescription,
            END OF ty_proddesc.

    TYPES : BEGIN OF ty_supp,
              Supplier     TYPE I_Supplier-Supplier,
              SupplierName TYPE I_Supplier-SupplierName,
            END OF ty_supp.

    TYPES : BEGIN OF ty_matdocitem1,
              MaterialDocument     TYPE I_MaterialDocumentItem_2-MaterialDocument,
              MaterialDocumentYear TYPE I_MaterialDocumentItem_2-MaterialDocumentYear,
              Material             TYPE I_MaterialDocumentItem_2-Material,
              plant                TYPE I_MaterialDocumentItem_2-Plant,
            END OF ty_matdocitem1.

    TYPES: BEGIN OF ty_ret1,
             mtype      TYPE I_MaterialDocumentItem_2-GoodsMovementType,
             matdoc     TYPE zmatdoc_ret_nret-matdoc,
             mjahr      TYPE zmatdoc_ret_nret-mjahr,
             ref_matdoc TYPE zmatdoc_ret_nret-ref_matdoc,
           END OF ty_ret1.

    TYPES : BEGIN OF ty_matdocitem2,
              MaterialDocumentYear   TYPE I_MaterialDocumentItem_2-MaterialDocumentYear,
              MaterialDocument       TYPE I_MaterialDocumentItem_2-MaterialDocument,
              MaterialDocumentItem   TYPE I_MaterialDocumentItem_2-MaterialDocumentItem,
              GoodsMovementType      TYPE I_MaterialDocumentItem_2-GoodsMovementType,
              Material               TYPE I_MaterialDocumentItem_2-Material,
              Plant                  TYPE I_MaterialDocumentItem_2-Plant,
              PostingDate            TYPE I_MaterialDocumentItem_2-PostingDate,
              QuantityInBaseUnit     TYPE I_MaterialDocumentItem_2-QuantityInBaseUnit,
              MaterialBaseUnit       TYPE I_MaterialDocumentItem_2-MaterialBaseUnit,
              IsAutomaticallyCreated TYPE I_MaterialDocumentItem_2-IsAutomaticallyCreated,
            END OF ty_matdocitem2.

    DATA : lt_ret         TYPE STANDARD TABLE OF ty_ret,
           lw_ret         TYPE                   ty_ret,
           lt_matdocitem  TYPE STANDARD TABLE OF ty_matdocitem,
           lw_matdocitem  TYPE                   ty_matdocitem,
           lt_valuation   TYPE STANDARD TABLE OF ty_valuation,
           lw_valuation   TYPE                   ty_valuation,
           lt_emp         TYPE STANDARD TABLE OF ty_emp,
           lw_emp         TYPE                   ty_emp,
           lt_proddesc    TYPE STANDARD TABLE OF ty_proddesc,
           lw_proddesc    TYPE                   ty_proddesc,
           lt_supp        TYPE STANDARD TABLE OF ty_supp,
           lw_supp        TYPE                   ty_supp,
*           lt_matdocitem1 TYPE STANDARD TABLE OF ty_matdocitem1,
*           lw_matdocitem1 TYPE                   ty_matdocitem1,
           lt_ret1        TYPE STANDARD TABLE OF ty_ret1,
           lw_ret1        TYPE                   ty_ret1,
           lt_matdocitem2 TYPE STANDARD TABLE OF ty_matdocitem2,
           lw_matdocitem2 TYPE                   ty_matdocitem2.

    TRY.
        DATA(lt_filter)  = io_request->get_filter(  )->get_as_ranges(  ).
      CATCH cx_rap_query_filter_no_range INTO DATA(lx_filter).
      CLEAR lt_filter.

        "handle exception
    ENDTRY.

    LOOP AT lt_filter INTO DATA(ls_filter).
      CASE ls_filter-name.
        WHEN 'MATERIALDOCUMENTYEAR'.
          so_gjhar = CORRESPONDING #( ls_filter-range ).
        WHEN 'MATERIALDOCUMENT'.
          so_mblnr = CORRESPONDING #( ls_filter-range ).
        WHEN 'MATERIAL'.
          so_matnr = CORRESPONDING #( ls_filter-range ).
        WHEN 'PLANT'.
          so_werks = CORRESPONDING #( ls_filter-range ).
        WHEN 'POSTINGDATE'.
          so_budat = CORRESPONDING #( ls_filter-range ).
        WHEN 'EMPLOYEE'.
          so_emp  = CORRESPONDING #( ls_filter-range ).
        WHEN 'REMAININGQUANTITY'.
          so_menge = CORRESPONDING #( ls_filter-range ).
        WHEN 'KEYDATE'.
          so_key = CORRESPONDING #( ls_filter-range ).
      ENDCASE.
    ENDLOOP.

    TRY.
************************************* Start Code Implement ************************************

        SELECT vehno,
               employee,
               remrk,
               mtype,
               matdoc,
               mjahr,
               ref_matdoc
          FROM zmatdoc_ret_nret
          WHERE mtype = '941'
*          OR mtype = '951' )
          AND matdoc IN @so_mblnr
          AND mjahr IN @so_gjhar
          and employee in @so_emp
          INTO TABLE @lt_ret.

        IF lt_ret[] IS NOT INITIAL.
          SELECT MaterialDocumentYear,
                 MaterialDocument,
                 MaterialDocumentItem,
                 GoodsMovementType,
                 Material,
                 Plant,
                 StorageLocation,
                 CostCenter,
                 PostingDate,
                 Supplier,
                 QuantityInBaseUnit,
                 MaterialBaseUnit,
                 IsAutomaticallyCreated
             FROM I_MaterialDocumentItem_2
             FOR ALL ENTRIES IN @lt_ret     "#EC CI_NO_TRANSFORM
             WHERE Material IN @so_matnr
             AND MaterialDocument = @lt_ret-matdoc
             AND MaterialDocumentYear = @lt_ret-mjahr
             AND GoodsMovementType = @lt_ret-mtype
             AND IsAutomaticallyCreated <> 'X'
             AND PostingDate IN @so_budat
             and Plant in @so_werks
             INTO TABLE @lt_matdocitem.

          SELECT Empnm,
                 Vlimit,
                 Waers,
                 Deptid,
                 Empid
            FROM zr_emp_master
            FOR ALL ENTRIES IN @lt_ret "#EC CI_NO_TRANSFORM
            WHERE Empid = @lt_ret-employee
            INTO TABLE @lt_emp.

          SELECT mtype,
                 matdoc,
                 mjahr,
                 ref_matdoc
        FROM zmatdoc_ret_nret
        FOR ALL ENTRIES IN @lt_ret "#EC CI_NO_TRANSFORM
        WHERE ref_matdoc = @lt_ret-matdoc
*        AND mjahr = @lt_ret-mjahr
        AND mtype = '942'
        INTO TABLE @lt_ret1.
        ENDIF.

        IF lt_matdocitem[] IS NOT INITIAL.
          SELECT Product,
                 ValuationArea,
                 InventoryValuationProcedure,
                 StandardPrice,
                 MovingAveragePrice
             FROM I_ProductValuationBasic
             FOR ALL ENTRIES IN @lt_matdocitem "#EC CI_NO_TRANSFORM
             WHERE Product = @lt_matdocitem-material
             AND ValuationArea = @lt_matdocitem-plant
             INTO TABLE @lt_valuation.

          SELECT Product,
                 ProductDescription
             FROM I_ProductDescription
             FOR ALL ENTRIES IN @lt_matdocitem "#EC CI_NO_TRANSFORM
             WHERE Product = @lt_matdocitem-material
             INTO TABLE @lt_proddesc.

          SELECT Supplier,
                 SupplierName
             FROM I_Supplier
             FOR ALL ENTRIES IN @lt_matdocitem "#EC CI_NO_TRANSFORM
             WHERE Supplier = @lt_matdocitem-supplier
             INTO TABLE @lt_supp.
        ENDIF.

        IF lt_ret1[] IS NOT INITIAL.

          SELECT MaterialDocumentYear,
                 MaterialDocument,
                 MaterialDocumentItem,
                 GoodsMovementType,
                 Material,
                 Plant,
                 PostingDate,
                 QuantityInBaseUnit,
                 MaterialBaseUnit,
                 IsAutomaticallyCreated
             FROM I_MaterialDocumentItem_2
             FOR ALL ENTRIES IN @lt_ret1 "#EC CI_NO_TRANSFORM
             WHERE MaterialDocument = @lt_ret1-matdoc
*             AND MaterialDocumentYear = @lt_ret1-mjahr
             AND GoodsMovementType = '942'
             AND IsAutomaticallyCreated <> 'X'
             INTO TABLE @lt_matdocitem2.

          SORT lt_matdocitem2 ASCENDING BY materialdocument material.

        ENDIF.

        SORT lt_matdocitem ASCENDING BY MaterialDocument MaterialDocumentItem MaterialDocumentYear.

        LOOP AT lt_matdocitem INTO lw_matdocitem.
          READ TABLE lt_valuation INTO lw_valuation WITH KEY product = lw_matdocitem-material
                                                             valuationarea = lw_matdocitem-plant.
          READ TABLE lt_proddesc INTO lw_proddesc WITH KEY product = lw_matdocitem-material.
          READ TABLE lt_supp INTO lw_supp WITH KEY supplier = lw_matdocitem-supplier.
          READ TABLE lt_ret INTO lw_ret WITH KEY matdoc = lw_matdocitem-materialdocument
                                                 mjahr = lw_matdocitem-materialdocumentyear.
          READ TABLE lt_emp INTO lw_emp WITH KEY empid = lw_ret-employee.

          lw_final-MaterialDocumentYear = lw_matdocitem-MaterialDocumentYear.
          lw_final-MaterialDocument     = lw_matdocitem-MaterialDocument.
          lw_final-MaterialDocumentItem = lw_matdocitem-MaterialDocumentItem.
          lw_final-GoodsMovementType    = lw_matdocitem-GoodsMovementType.
          lw_final-Material             = lw_matdocitem-Material.
          lw_final-Plant                = lw_matdocitem-Plant.
          lw_final-StorageLocation      = lw_matdocitem-StorageLocation.
          lw_final-CostCenter           = lw_matdocitem-CostCenter.
          lw_final-PostingDate          = lw_matdocitem-PostingDate.
          lw_final-Supplier             = lw_matdocitem-Supplier.
          lw_final-QuantityInBaseUnit   = lw_matdocitem-QuantityInBaseUnit.
          lw_final-MaterialBaseUnit     = lw_matdocitem-MaterialBaseUnit.
          lw_final-ProductDescription   = lw_proddesc-productdescription.
          lw_final-SupplierName         = lw_supp-suppliername.
          lw_final-VechileNumber        = lw_ret-vehno.
          lw_final-Employee             = lw_ret-employee.
          lw_final-Remark               = lw_ret-remrk.
          lw_final-EmployeeName         = lw_emp-empnm.
          lw_final-EmployeeLimit        = lw_emp-Vlimit.
          lw_final-Currency             = lw_emp-Waers.
          lw_final-Department           = lw_emp-Deptid.
          lw_final-RefMaterialDocument  = lw_ret1-ref_matdoc.

          DATA : lv_material TYPE I_MaterialDocumentItem_2-Material.

          lv_material = lw_final-material.

          DATA: lv_sum TYPE I_MaterialDocumentItem_2-QuantityInBaseUnit.

          CLEAR lv_sum.
          LOOP AT lt_ret1 INTO lw_ret1 WHERE ref_matdoc = lw_ret-matdoc.
            LOOP AT lt_matdocitem2 INTO lw_matdocitem2
                 WHERE materialdocument = lw_ret1-matdoc.

              "Check if material is the one we are processing
              IF lw_matdocitem2-material = lv_material.
                lv_sum = lv_sum + lw_matdocitem2-quantityinbaseunit.
              ENDIF.

            ENDLOOP.

            lw_final-returnquantity = lv_sum.
          ENDLOOP.

          IF lw_valuation-inventoryvaluationprocedure = 'S'.
            lw_final-price = lw_valuation-standardprice.
          ELSE.
            lw_final-price = lw_valuation-movingaverageprice.
          ENDIF.

          lw_final-TotalAmount = lw_final-QuantityInBaseUnit * lw_final-price.
          lw_final-RetunTotalAmount = lw_final-ReturnQuantity * lw_final-price.
          lw_final-RemainingQuantity = lw_final-QuantityInBaseUnit - lw_final-ReturnQuantity.
          lw_final-RemainingAmount = lw_final-TotalAmount - lw_final-RetunTotalAmount.

          DATA: p_keydate TYPE sy-datum.
          LOOP AT so_key INTO DATA(lw_key).
            p_keydate = lw_key-low.
          ENDLOOP.
          DATA(lv_date) = p_keydate.
          lw_final-tnage = lv_date - lw_final-PostingDate.

          IF lw_final-tnage BETWEEN 000 AND 030.
            lw_final-ag030 = lw_final-RemainingQuantity.
          ENDIF.

          IF lw_final-tnage BETWEEN 031 AND 060.
            lw_final-ag060 = lw_final-RemainingQuantity.
          ENDIF.

          IF lw_final-tnage BETWEEN 061 AND 090.
            lw_final-ag090 = lw_final-RemainingQuantity.
          ENDIF.

          IF lw_final-tnage BETWEEN 091 AND 120.
            lw_final-ag0120 = lw_final-RemainingQuantity.
          ENDIF.

          IF lw_final-tnage BETWEEN 121 AND 150.
            lw_final-ag0150 = lw_final-RemainingQuantity.
          ENDIF.

          IF lw_final-tnage BETWEEN 151 AND 180.
            lw_final-ag0180 = lw_final-RemainingQuantity.
          ENDIF.

          IF lw_final-tnage GT 180.
            lw_final-ag0999 = lw_final-RemainingQuantity.
          ENDIF.

          lw_final-keydate = p_keydate.

          """"""""""""""""""""""""""""""""""""""""""""""""""""""""""""
          IF so_menge IS NOT INITIAL.

            DATA(lv_pass) = abap_false.

            LOOP AT so_menge INTO DATA(ls_menge).

              DATA(lv_val) = lw_final-RemainingQuantity.

              CASE ls_menge-option.

                WHEN 'GT'.  " >
                  IF lv_val > ls_menge-low.
                    lv_pass = abap_true.
                  ENDIF.

                WHEN 'GE'.  " >=
                  IF lv_val >= ls_menge-low.
                    lv_pass = abap_true.
                  ENDIF.

                WHEN 'LT'.  " <
                  IF lv_val < ls_menge-low.
                    lv_pass = abap_true.
                  ENDIF.

                WHEN 'LE'.  " <=
                  IF lv_val <= ls_menge-low.
                    lv_pass = abap_true.
                  ENDIF.

                WHEN 'EQ'.
                  IF lv_val = ls_menge-low.
                    lv_pass = abap_true.
                  ENDIF.

                WHEN 'NE'.
                  IF lv_val <> ls_menge-low.
                    lv_pass = abap_true.
                  ENDIF.

                WHEN 'BT'.  " between
                  IF lv_val BETWEEN ls_menge-low AND ls_menge-high.
                    lv_pass = abap_true.
                  ENDIF.

              ENDCASE.

            ENDLOOP.

            " If NONE of the conditions matched → skip row
            IF lv_pass = abap_false.
              CONTINUE.
            ENDIF.

          ENDIF.

          """"""""""""""""""""""""""""""""""""""""""""""""""""""""""""

          APPEND: lw_final TO lt_final.
          CLEAR : lw_final, lw_matdocitem, lw_valuation, lw_proddesc, lw_supp, lw_ret, lw_emp, lw_ret1, lw_matdocitem2.

        ENDLOOP.

        SORT lt_final ASCENDING BY MaterialDocument MaterialDocumentItem MaterialDocumentYear.

        DATA(lv_order) = |srnum|."matnr, idnrk, posnr, stlnr|.
************************************** End Code Implement ************************************

*        DATA : lv_cnt TYPE i.
*
*        LOOP AT lt_final INTO wa_final.
*          lv_cnt = lv_cnt + 1.
*          wa_final-srnum = lv_cnt.
*          MODIFY : lt_final FROM wa_final.
*        ENDLOOP.

        SELECT *
        FROM @lt_final AS _final
        ORDER BY (lv_order)
        INTO TABLE @DATA(it_final_resp)
        UP TO @top ROWS
        OFFSET @skip.

        io_response->set_total_number_of_records( lines( lt_final ) ).
        io_response->set_data( it_final_Resp ).

      CATCH cx_root INTO DATA(exception).
        DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( exception )->if_message~get_longtext( ).

    ENDTRY.

  ENDMETHOD.
ENDCLASS.
