CLASS zcpr_read_api1 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_rap_query_provider.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCPR_READ_API1 IMPLEMENTATION.


  METHOD if_rap_query_provider~select.


* IF io_request->is_data_requested( ).

    DATA: lt_request  TYPE TABLE FOR FUNCTION IMPORT i_slsprcgconditionrecordtp_2~getconditionrecord,
          lt_request1 TYPE TABLE FOR FUNCTION IMPORT i_slsprcgconditionrecordtp_2~getconditionrecord,
          lt_request2 TYPE TABLE FOR FUNCTION IMPORT i_slsprcgconditionrecordtp_2~getconditionrecord,
          lt_result   TYPE TABLE FOR FUNCTION RESULT i_slsprcgconditionrecordtp_2~getconditionrecord,
          ls_reported TYPE RESPONSE FOR REPORTED i_slsprcgconditionrecordtp_2,
          ls_failed   TYPE RESPONSE FOR FAILED i_slsprcgconditionrecordtp_2,
          lv_cnt      TYPE i.

    DATA(lv_top)     = io_request->get_paging( )->get_page_size( ).
*      IF lv_top < 0.
*        lv_top = 1.
*      ENDIF.
*    DATA: top TYPE i.
*    top = io_request->get_paging( )->get_page_size( ).
*    IF top = -1.
*      top = 20.
*    ENDIF.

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
      lv_orderby = 'BSTNK'.
    ENDIF.

*     SELECT * FROM zdisp_data
*        WHERE (lv_conditions)
*        ORDER BY (lv_orderby)
*        INTO TABLE @DATA(it_results)

    IF lv_top > 0.
      SELECT * FROM zdisp_data
        WHERE (lv_conditions)
        ORDER BY (lv_orderby)
        INTO TABLE @DATA(it_results)
        OFFSET @lv_skip
      UP TO @lv_top ROWS.

    ELSE.

      SELECT *
        FROM zdisp_data
        WHERE (lv_conditions)
        ORDER BY (lv_orderby)
        INTO TABLE @it_results.

    ENDIF.

    DATA(it_temp) = it_results.
    DELETE it_results WHERE auart NE 'TA'.
    DELETE it_temp WHERE auart NE 'LZ'.

    INSERT LINES OF it_temp INTO TABLE it_results.

    LOOP AT it_results ASSIGNING FIELD-SYMBOL(<wa_results>).

      lv_cnt = lv_cnt + 1.
      <wa_results>-srnum = lv_cnt.
      CLEAR : lt_result,lt_request,lt_request1.
      lt_request1 = VALUE #( ( %cid = 'Test1'
           %param = VALUE #(
*         conditionvaliditystartdate = <wa_results>-oldfr
*         conditionvalidityenddate = '99991231'
           deltdconditionrecordisexcluded = 'X'

           _conditionrecordcriteriaitem = VALUE #( ( _conditiontype = VALUE #( ( pricingconditiontyperangesign = 'I' prcgconditiontyperangeoption = 'EQ' pricingconditiontyperangelow = 'ZR00' ) )
           _conditiontable = VALUE #( ( pricingconditiontablerangesign = 'I' prcgconditiontablerangeoption = 'EQ' pricingconditiontablerangelow = '630' )
                                      ( pricingconditiontablerangesign = 'I' prcgconditiontablerangeoption = 'EQ' pricingconditiontablerangelow = '630' ) )

           _conditionfield = VALUE #(
           ( prcgconditionfieldrangename = 'MATERIAL'            prcgconditionfieldrangesign = 'I' prcgconditionfieldrangeoption = 'EQ' prcgconditionfieldrangelow = <wa_results>-material )
           ( prcgconditionfieldrangename = 'SALESORGANIZATION'   prcgconditionfieldrangesign = 'I' prcgconditionfieldrangeoption = 'EQ' prcgconditionfieldrangelow = <wa_results>-vkorg )
           ( prcgconditionfieldrangename = 'CUSTOMER'            prcgconditionfieldrangesign = 'I' prcgconditionfieldrangeoption = 'EQ' prcgconditionfieldrangelow = <wa_results>-kunnr )
           ( prcgconditionfieldrangename = 'DISTRIBUTIONCHANNEL' prcgconditionfieldrangesign = 'I' prcgconditionfieldrangeoption = 'EQ' prcgconditionfieldrangelow = <wa_results>-vtweg )
           ( prcgconditionfieldrangename = 'DIVISION'            prcgconditionfieldrangesign = 'I' prcgconditionfieldrangeoption = 'EQ' prcgconditionfieldrangelow = <wa_results>-spart )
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


      IF lt_result IS NOT INITIAL.
        SORT lt_result DESCENDING BY %param-conditionrecord.
        DELETE lt_result WHERE %param-conditionvalidityenddate NE '99991231'.

*    delete lt_result where %param-ConditionValidityStartDate ne  <wa_results>-oldfr.
** Update the Condition Records
        TRY.

            <wa_results>-oldfr = lt_result[ 1 ]-%param-conditionvaliditystartdate.
            <wa_results>-oldpr = CONV #( lt_result[ 1 ]-%param-conditionratevalue ).


          CATCH cx_sy_itab_line_not_found INTO DATA(lx_itab).
            DATA(lv_error) = lx_itab->get_text( ).

*           RAISE EXCEPTION NEW /dmo/cx_rap_query( textid = /dmo/cx_rap_query=>technical_error
*                                                    text = lx_root->get_text( ) ).
        ENDTRY.
      ENDIF.
    ENDLOOP.

    DELETE it_results WHERE oldfr = '0000000'.
    io_response->set_total_number_of_records( lines( it_results ) ).
    io_response->set_data( it_results ).


  ENDMETHOD.
ENDCLASS.
