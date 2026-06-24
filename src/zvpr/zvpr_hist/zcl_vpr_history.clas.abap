CLASS zcl_vpr_history DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

  INTERFACES if_rap_query_provider .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_VPR_HISTORY IMPLEMENTATION.


METHOD if_rap_query_provider~select.

    DATA: so_werks TYPE RANGE OF werks_d,
          so_ebeln TYPE RANGE OF ebeln,
          so_ebelp TYPE RANGE OF ebelp,
          so_matnr TYPE RANGE OF matnr,
          so_lifnr TYPE RANGE OF lifnr,
          sp_erdat TYPE datum.


    DATA lt_final TYPE TABLE OF zz1_ce_vpr_hist_api.
    DATA wa_final TYPE zz1_ce_vpr_hist_api.
    DATA wa_prev TYPE zz1_ce_vpr_hist_api.
    DATA(top)     = io_request->get_paging( )->get_page_size( ).
    DATA(skip)    = io_request->get_paging( )->get_offset( ).
    DATA(requested_fields)  = io_request->get_requested_elements( ).
    DATA(sort_order)    = io_request->get_sort_elements( ).

    TRY.
        DATA(lt_filter)  = io_request->get_filter(  )->get_as_ranges(  ).
      CATCH cx_rap_query_filter_no_range INTO DATA(lx_filter).

    " Exception Handling
    CLEAR lt_filter.
        "handle exception
    ENDTRY.

    LOOP AT lt_filter INTO DATA(ls_filter).
      CASE ls_filter-name.
        WHEN 'WERKS'.
          so_werks = CORRESPONDING #( ls_filter-range ).
        WHEN 'LIFNR'.
          so_lifnr = CORRESPONDING #( ls_filter-range ).
        WHEN 'EBELN'.
          so_ebeln = CORRESPONDING #( ls_filter-range ).
        WHEN 'EBELP'.
          so_ebelp = CORRESPONDING #( ls_filter-range ).
        WHEN 'MATNR'.
          so_matnr = CORRESPONDING #( ls_filter-range ).
        WHEN 'ERDAT'.
          sp_erdat = ls_filter-range[ 1 ]-low.
      ENDCASE.
    ENDLOOP.

    TRY.

************************************* Start Code Implement **********************************
        SELECT b~SchedulingAgreement,
               b~SchedulingAgreementitem,
               b~material,
               b~PurchasingDocumentItemText,
               b~plant,
               b~NetPriceQuantity ,
               a~supplier,
               a~PurchasingDocumentType,
               a~PurchasingDocumentCategory,
               a~ValidityStartDate,
               a~ValidityEndDate,
               b~PurchasingDocumentDeletionCode
          FROM I_SchedgagrmthdrApi01 AS a"#EC CI_NO_TRANSFORM
          INNER JOIN I_SchedgAgrmtItmApi01 AS b
          ON b~SchedulingAgreement = a~SchedulingAgreement
          WHERE a~SchedulingAgreement IN @so_ebeln
              AND b~SchedulingAgreementItem IN @so_ebelp
              AND b~Material IN @so_matnr
              AND b~Plant IN @so_werks
              AND a~Supplier IN @so_lifnr
              INTO TABLE @DATA(it_ekpo).

        SORT it_ekpo BY SchedulingAgreement SchedulingAgreementItem.
        IF it_ekpo IS NOT INITIAL.
          SELECT supplier,
                 supplierFullName
            FROM I_Supplier"#EC CI_NO_TRANSFORM
            FOR ALL ENTRIES IN @it_ekpo
            WHERE supplier = @it_ekpo-supplier
            INTO TABLE @DATA(it_lfa1).

*          SELECT *          //Commented by Sukhwinder
*          FROM I_SchedgAgrmtItmCndnamountTP_2
*          FOR ALL ENTRIES IN @it_ekpo
*          WHERE ConditionApplication = 'M'
*            AND SchedulingAgreement = @it_ekpo-SchedulingAgreement
*            AND SchedulingAgreementItem = @it_ekpo-SchedulingAgreementItem
*            AND ConditionType  IN ( 'PPR0' , 'ZPR0' )
*            INTO TABLE @DATA(it_cond).

          SELECT ConditionType,
                 ConditionRecord,
                 conditionvaliditystartdate,
                 conditionvalidityenddate,
                 ConditionRateValue,
                 SchedulingAgreement,
                 SchedulingAgreementItem
             FROM I_SchedgAgrmtItmCndnamountTP_2"#EC CI_NO_TRANSFORM
             FOR ALL ENTRIES IN @it_ekpo
             WHERE ConditionApplication = 'M'
             AND SchedulingAgreement = @it_ekpo-SchedulingAgreement
             AND SchedulingAgreementItem = @it_ekpo-SchedulingAgreementItem
             AND ConditionType  IN ( 'PPR0' , 'ZPR0' )
             INTO TABLE @DATA(it_cond).
        ENDIF.

*    if it_cond is not initial.          //Commented by Sukhwinder
*         select *
*         from i_purgprcgconditionrecord
*         for all entries in @it_cond
*         where ConditionRecord = @it_cond-ConditionRecord
*         into table @data(it_cond1).
*    endif.

        IF it_cond IS NOT INITIAL.
          SELECT ConditionRecord,
                 CreationDate
          FROM i_purgprcgconditionrecord"#EC CI_NO_TRANSFORM
          FOR ALL ENTRIES IN @it_cond
          WHERE ConditionRecord = @it_cond-ConditionRecord
          INTO TABLE @DATA(it_cond1).
        ENDIF.

        IF sp_erdat IS NOT INITIAL.
          DELETE it_cond WHERE conditionvaliditystartdate GT sp_erdat.
          DELETE it_cond WHERE conditionvalidityenddate LT sp_erdat.
        ENDIF.

        SORT it_cond ASCENDING BY SchedulingAgreement SchedulingAgreementItem ConditionRecord.
        SORT it_cond1 BY conditionrecord.


        LOOP AT it_ekpo INTO DATA(wa_ekpo).
          READ TABLE it_lfa1 INTO DATA(wa_lfa1) WITH KEY supplier = wa_ekpo-supplier.
          READ TABLE it_cond INTO DATA(wa_cond) WITH KEY SchedulingAgreement     = wa_ekpo-SchedulingAgreement
                                                         SchedulingAgreementitem = wa_ekpo-SchedulingAgreementitem
                                                         BINARY SEARCH.

          IF sy-subrc EQ 0.
            LOOP AT it_cond INTO wa_cond FROM sy-tabix.
              READ TABLE it_cond1 INTO DATA(wa_cond1) WITH KEY conditionrecord = wa_cond-conditionrecord
                                                          BINARY SEARCH.
              wa_final-lifnr = wa_ekpo-supplier.
              wa_final-ebeln = wa_ekpo-SchedulingAgreement.
              wa_final-ebelp = wa_ekpo-SchedulingAgreementItem.
              wa_final-bstyp = wa_ekpo-PurchasingDocumentCategory.
              wa_final-bsart = wa_ekpo-PurchasingDocumentType.
              wa_final-matnr = wa_ekpo-Material.
              wa_final-txz01 = wa_ekpo-PurchasingDocumentItemText.
              wa_final-werks = wa_ekpo-plant.

              wa_final-kschl = wa_cond-ConditionType.
              wa_final-knumh = wa_cond-ConditionRecord.
              wa_final-newfr = wa_cond-conditionvaliditystartdate.
              wa_final-newto = wa_cond-conditionvalidityenddate.

              wa_final-name1 = wa_lfa1-SupplierFullName.

              wa_final-erdat = wa_cond1-CreationDate.
              wa_final-newpr = wa_cond-ConditionRateValue.

              wa_final-oldpr = wa_prev-newpr.
              wa_final-oldfr = wa_prev-newfr.
              wa_final-oldto = wa_prev-newto.
              wa_final-netpr = wa_final-newpr - wa_final-oldpr.

              IF wa_prev IS NOT INITIAL.
                wa_final-netch = wa_prev-netch + wa_final-netpr.
              ELSE.
                wa_final-orgpr = 'X'.
              ENDIF.
              IF wa_final-orgpr = 'X'.
                IF sp_erdat IS NOT INITIAL.
                  wa_final-cline = space.
                ELSE.
                  wa_final-cline = 'C510'.
                ENDIF.
              ENDIF.

              wa_prev       = wa_final.
              APPEND : wa_final TO lt_final.
              CLEAR : wa_final.
              AT END OF SchedulingAgreementitem.
                CLEAR : wa_prev.
                EXIT.
              ENDAT.
            ENDLOOP.
          ENDIF.
          CLEAR : wa_lfa1.
        ENDLOOP.

        DATA(lv_order) = |ebeln, ebelp|.

************************************** End Code Implement ************************************

        SELECT *
        FROM @lt_final AS _final"#EC CI_NO_TRANSFORM
        ORDER BY (lv_order)
        INTO TABLE @DATA(it_final_resp)
        UP TO @top ROWS OFFSET @skip.


        io_response->set_total_number_of_records( lines( lt_final ) ).
        io_response->set_data( it_final_Resp ).

      CATCH cx_root INTO DATA(exception).
        DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( exception )->if_message~get_longtext( ).
    ENDTRY.


  ENDMETHOD.
ENDCLASS.
