CLASS zcpr_billing_read DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
  TYPES : tty_datum TYPE RANGE OF datum.
    METHODS get_condition_record
      IMPORTING is_conditionfieldvalue TYPE zcpr_r_invl_list
      CHANGING  ct_conditionrecord     TYPE tty_datum.

    INTERFACES if_rap_query_provider.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCPR_BILLING_READ IMPLEMENTATION.


METHOD get_condition_record.

    READ ENTITIES OF i_slsprcgconditionrecordtp_2
           ENTITY salespricingconditionrecord
           EXECUTE getconditionrecord
           FROM VALUE #( ( %cid = 'Test1'
           %param = VALUE #(   conditionvaliditystartdate     = is_conditionfieldvalue-newfr
                               conditionvalidityenddate       = '99991231'
                               deltdconditionrecordisexcluded = 'X'

           _conditionrecordcriteriaitem = VALUE #( ( _conditiontype = VALUE #( ( pricingconditiontyperangesign = 'I' prcgconditiontyperangeoption = 'EQ' pricingconditiontyperangelow = 'ZR00' ) )
           _conditiontable = VALUE #( ( pricingconditiontablerangesign = 'I' prcgconditiontablerangeoption = 'EQ' pricingconditiontablerangelow = '630' )
                                      ( pricingconditiontablerangesign = 'I' prcgconditiontablerangeoption = 'EQ' pricingconditiontablerangelow = '630' ) )

           _conditionfield = VALUE #(
           ( prcgconditionfieldrangename = 'MATERIAL'            prcgconditionfieldrangesign = 'I' prcgconditionfieldrangeoption = 'EQ' prcgconditionfieldrangelow = is_conditionfieldvalue-matnr )
           ( prcgconditionfieldrangename = 'SALESORGANIZATION'   prcgconditionfieldrangesign = 'I' prcgconditionfieldrangeoption = 'EQ' prcgconditionfieldrangelow = is_conditionfieldvalue-vkorg )
           ( prcgconditionfieldrangename = 'CUSTOMER'            prcgconditionfieldrangesign = 'I' prcgconditionfieldrangeoption = 'EQ' prcgconditionfieldrangelow = is_conditionfieldvalue-kunnr )
           ( prcgconditionfieldrangename = 'DISTRIBUTIONCHANNEL' prcgconditionfieldrangesign = 'I' prcgconditionfieldrangeoption = 'EQ' prcgconditionfieldrangelow = is_conditionfieldvalue-vtweg )
           ( prcgconditionfieldrangename = 'DIVISION'            prcgconditionfieldrangesign = 'I' prcgconditionfieldrangeoption = 'EQ' prcgconditionfieldrangelow = is_conditionfieldvalue-Spart )
           ( prcgconditionfieldrangename = 'SALESDOCUMENTTYPE'   prcgconditionfieldrangesign = 'I' prcgconditionfieldrangeoption = 'EQ' prcgconditionfieldrangelow = is_conditionfieldvalue-salesdocumenttype )
*           ( prcgconditionfieldrangename = 'YY1_ABLAD_PCI'      prcgconditionfieldrangesign = 'I' prcgconditionfieldrangeoption = 'EQ' prcgconditionfieldrangelow = is_conditionfieldvalue-ablad  )
           ) ) ) ) ) )


           RESULT DATA(lt_result)
           FAILED DATA(ls_failed)
           REPORTED DATA(ls_reported).

           delete lt_result where %param-ConditionValidityStartDate ne is_conditionfieldvalue-newfr.

    TRY.

        DATA(lt_conditiorecord) = VALUE tty_datum( FOR ls_condition_record IN lt_result
                                     LET lv_newto =  COND datab_kk( WHEN ls_condition_record-%param-_validity[ 1 ]-conditionvalidityenddate LE ls_condition_record-%param-creationdate
                                                                    THEN ls_condition_record-%param-_validity[ 1 ]-conditionvalidityenddate
                                                                    ELSE ls_condition_record-%param-creationdate )

                                      IN
                                      ( sign = 'I'
                                        option = 'BT'
                                        high   =  lv_newto
                                        low    = is_conditionfieldvalue-newfr  )
                                                                    ).
        DELETE ADJACENT DUPLICATES FROM lt_conditiorecord.
        clear : ct_conditionrecord.
        APPEND LINES OF  lt_conditiorecord TO ct_conditionrecord.

        DELETE ADJACENT DUPLICATES FROM ct_conditionrecord.

        CLEAR: lt_result , lt_conditiorecord.

      CATCH cx_sy_itab_line_not_found INTO DATA(lx_itab).
      DATA(lv_error) = lx_itab->get_text( ).


    ENDTRY.



  ENDMETHOD.


  METHOD if_rap_query_provider~select.

    IF io_request->is_data_requested( ).

      DATA:lt_conditiorecord2 TYPE RANGE OF datum.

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

      SELECT * FROM zcpr_r_invl_list
        WHERE (lv_conditions)
        ORDER BY (lv_orderby)
        INTO TABLE @DATA(it_results).

      DATA(lt_final) = it_results.

      SORT lt_final BY matnr vkorg kunnr vtweg.

      DELETE ADJACENT DUPLICATES FROM lt_final COMPARING amdid matnr vkorg kunnr vtweg.


      LOOP AT lt_final INTO DATA(ls_final).
      CLEAR lt_conditiorecord2.
        get_condition_record( EXPORTING is_conditionfieldvalue = ls_final
                              CHANGING  ct_conditionrecord     = lt_conditiorecord2   ).
       if lt_conditiorecord2 is not initial.

          DELETE it_results WHERE ( cgrdt NOT IN  lt_conditiorecord2 and amdid = ls_final-amdid ).
       else.
           DELETE it_results WHERE amdid = ls_final-amdid.
       endif.
      ENDLOOP.

  select *
  from @it_results as _final
  ORDER BY (lv_orderby)
  into table @data(it_final_resp)
  up to @lv_top ROWS OFFSET @lv_skip.

*      DELETE it_results WHERE cgrdt NOT IN lt_conditiorecord2.

      io_response->set_total_number_of_records( lines( it_results ) ).
      io_response->set_data( it_final_resp ).

    ENDIF.



  ENDMETHOD.
ENDCLASS.
