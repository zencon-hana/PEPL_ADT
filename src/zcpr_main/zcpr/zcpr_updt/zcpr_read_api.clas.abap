CLASS zcpr_read_api DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
  INTERFACES if_rap_query_provider.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCPR_READ_API IMPLEMENTATION.


METHOD if_rap_query_provider~select.

* IF io_request->is_data_requested( ).

     DATA: lt_request  TYPE TABLE FOR FUNCTION IMPORT i_slsprcgconditionrecordtp_2~getconditionrecord,
           lt_request1 TYPE TABLE FOR FUNCTION IMPORT i_slsprcgconditionrecordtp_2~getconditionrecord,
           lt_request2 TYPE TABLE FOR FUNCTION IMPORT i_slsprcgconditionrecordtp_2~getconditionrecord,
           lt_result   TYPE TABLE FOR FUNCTION RESULT i_slsprcgconditionrecordtp_2~getconditionrecord,
           ls_reported TYPE RESPONSE FOR REPORTED i_slsprcgconditionrecordtp_2,
           ls_failed   TYPE RESPONSE FOR FAILED i_slsprcgconditionrecordtp_2.

      DATA(lv_top)     = io_request->get_paging( )->get_page_size( ).
      IF lv_top < 0.
        lv_top = 1.
      ENDIF.

      DATA(lv_skip)    = io_request->get_paging( )->get_offset( ).
      DATA(lt_sort)    = io_request->get_sort_elements( ).
      DATA(lv_conditions) =  io_request->get_filter( )->get_as_sql_string( ).
      DATA : lv_orderby TYPE string.

      LOOP AT lt_sort INTO DATA(ls_sort).
        IF ls_sort-descending = abap_true.
          lv_orderby = |'{ lv_orderby } { ls_sort-element_name } DESCENDING '|.
        ELSE.
          lv_orderby = |'{ lv_orderby } { ls_sort-element_name } ASCENDING '|.
        ENDIF.
      ENDLOOP.

      IF lv_orderby IS INITIAL.
        lv_orderby = 'AMDID'.
      ENDIF.


      SELECT * FROM zcpr_c_results
        WHERE (lv_conditions)
        ORDER BY (lv_orderby)
        INTO TABLE @DATA(it_results).

 delete adjacent DUPLICATES FROM it_results comparing amdno amdid bstnk posex kdmat.
    loop at it_results ASSIGNING FIELD-SYMBOL(<wa_results>).

    lt_request1 = VALUE #( ( %cid = 'Test1'
         %param = VALUE #(
         conditionvaliditystartdate = <wa_results>-oldfr
         conditionvalidityenddate = '99991231'
         deltdconditionrecordisexcluded = 'X'

         _conditionrecordcriteriaitem = VALUE #( ( _conditiontype = VALUE #( ( pricingconditiontyperangesign = 'I' prcgconditiontyperangeoption = 'EQ' pricingconditiontyperangelow = 'ZR00' ) )
         _conditiontable = VALUE #( ( pricingconditiontablerangesign = 'I' prcgconditiontablerangeoption = 'EQ' pricingconditiontablerangelow = '630' )
                                    ( pricingconditiontablerangesign = 'I' prcgconditiontablerangeoption = 'EQ' pricingconditiontablerangelow = '630' ) )

         _conditionfield = VALUE #(
         ( prcgconditionfieldrangename = 'MATERIAL'            prcgconditionfieldrangesign = 'I' prcgconditionfieldrangeoption = 'EQ' prcgconditionfieldrangelow = <wa_results>-matnr )
         ( prcgconditionfieldrangename = 'SALESORGANIZATION'   prcgconditionfieldrangesign = 'I' prcgconditionfieldrangeoption = 'EQ' prcgconditionfieldrangelow = <wa_results>-vkorg )
         ( prcgconditionfieldrangename = 'CUSTOMER'            prcgconditionfieldrangesign = 'I' prcgconditionfieldrangeoption = 'EQ' prcgconditionfieldrangelow = <wa_results>-kunnr )
         ( prcgconditionfieldrangename = 'DISTRIBUTIONCHANNEL' prcgconditionfieldrangesign = 'I' prcgconditionfieldrangeoption = 'EQ' prcgconditionfieldrangelow = <wa_results>-vtweg )
         ( prcgconditionfieldrangename = 'SALESDOCUMENTTYPE'   prcgconditionfieldrangesign = 'I' prcgconditionfieldrangeoption = 'EQ' prcgconditionfieldrangelow = <wa_results>-auart )
*         ( prcgconditionfieldrangename = 'YY1_ABLAD_PCI'      prcgconditionfieldrangesign = 'I' prcgconditionfieldrangeoption = 'EQ' prcgconditionfieldrangelow = <wa_results>-ablad  )
         ) ) ) ) ) )
         .

        .
        APPEND LINES OF lt_request1 TO lt_request.

        READ ENTITIES OF i_slsprcgconditionrecordtp_2
         ENTITY salespricingconditionrecord
         EXECUTE getconditionrecord
         FROM lt_request

         RESULT lt_result
         FAILED ls_failed
         REPORTED ls_reported.

*    delete lt_result where %param-ConditionValidityStartDate ne  <wa_results>-oldfr.

    LOOP AT lt_result ASSIGNING FIELD-SYMBOL(<fs_result>).

  " Check deep table of validity
          READ TABLE <fs_result>-%param-_validity ASSIGNING FIELD-SYMBOL(<fs_validity>) INDEX 1. "assuming only one entry per record, else use WHERE condition

          IF sy-subrc = 0 AND <fs_validity>-ConditionValidityStartDate ne <wa_results>-oldfr.
            DELETE lt_result INDEX sy-tabix.
          ENDIF.

    ENDLOOP.

** Update the Condition Records
         TRy.

         <wa_results>-knumh = lt_result[ 1 ]-%param-ConditionRecord.

         <wa_results>-kmein = conv #( lt_result[ 1 ]-%param-ConditionQuantityUnit ).
         <wa_results>-kpein = conv #( lt_result[ 1 ]-%param-ConditionQuantity ).
         <wa_results>-newto = '99991231' .
         <wa_results>-sdate = '99991231'.

         CATCH cx_sy_itab_line_not_found INTO DATA(lx_itab).
         DATA(lv_error) = lx_itab->get_text( ).

         ENDTRY.
      endloop.
*    ENDIF.

        delete adjacent DUPLICATES FROM it_results comparing amdno amdid bstnk posex kdmat.
        io_response->set_total_number_of_records( lines( IT_RESULTS ) ).
        io_response->set_data( IT_RESULTS ).



  ENDMETHOD.
ENDCLASS.
