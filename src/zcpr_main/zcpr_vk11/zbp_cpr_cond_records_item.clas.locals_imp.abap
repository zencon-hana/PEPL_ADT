CLASS lsc_zcpr_cond_records_item DEFINITION INHERITING FROM cl_abap_behavior_saver.

  PROTECTED SECTION.

    METHODS save_modified REDEFINITION.


ENDCLASS.

CLASS lsc_zcpr_cond_records_item IMPLEMENTATION.

  METHOD save_modified.

   if zbp_cpr_cond_records_item=>ls_cond_rec is INITIAL.

    LOOP AT zbp_cpr_cond_records_item=>lt_map ASSIGNING FIELD-SYMBOL(<fs_mapped_record>).

      SELECT SINGLE * FROM zcpr_item_db_01
      WHERE amdno = @<fs_mapped_record>-%cid+0(10)
        AND amdid = @<fs_mapped_record>-%cid+10(10)
      INTO @DATA(ls_item_upd).

      CONVERT KEY OF i_slsprcgconditionrecordtp_2 FROM <fs_mapped_record>-%pid TO FINAL(ls_record_key).

      ls_item_upd-nknumh = ls_record_key-conditionrecord.

      MODIFY zcpr_item_db_01 FROM @ls_item_upd.

    ENDLOOP.

  ELSE.

     SELECT SINGLE * FROM zcpr_item_db_01
      WHERE amdno = @zbp_cpr_cond_records_item=>ls_cond_rec-Amendmentno
        AND amdid = @zbp_cpr_cond_records_item=>ls_cond_rec-amendmentid
      INTO @ls_item_upd.


      ls_item_upd-nknumh = zbp_cpr_cond_records_item=>ls_cond_rec-NewCondRec.

      MODIFY zcpr_item_db_01 FROM @ls_item_upd.

  ENDIF.
  ENDMETHOD.

ENDCLASS.

CLASS lhc_zcpr_cond_records_item DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    TYPES : tty_condrec  TYPE TABLE OF zcpr_cond_records_item,
            tty_reported TYPE RESPONSE FOR REPORTED zcpr_cond_records_item,
            tty_failed   TYPE RESPONSE FOR FAILED zcpr_cond_records_item.

    METHODS get_condition_record
      IMPORTING is_record        TYPE zcpr_cond_records_item
      RETURNING VALUE(rv_exists) TYPE abap_boolean.

    METHODS get_condition_record_crdr
      IMPORTING is_record        TYPE zcpr_cond_records_item
      RETURNING VALUE(rv_exists) TYPE abap_boolean.

    METHODS check_error
      IMPORTING it_item     TYPE tty_condrec
      EXPORTING et_reported TYPE tty_reported.
    .
    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR zcpr_cond_records_item RESULT result.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zcpr_cond_records_item RESULT result.

    METHODS post FOR MODIFY
      IMPORTING keys FOR ACTION zcpr_cond_records_item~post RESULT result.
    METHODS precheck_post FOR PRECHECK
      IMPORTING keys FOR ACTION zcpr_cond_records_item~post.
    METHODS simulate FOR MODIFY
      IMPORTING keys FOR ACTION zcpr_cond_records_item~simulate.
*    METHODS post2 FOR MODIFY
*      IMPORTING keys FOR ACTION zcpr_cond_records_item~post2 RESULT result.

*    METHODS precheck_post2 FOR PRECHECK
*      IMPORTING keys FOR ACTION zcpr_cond_records_item~post2.

ENDCLASS.

CLASS lhc_zcpr_cond_records_item IMPLEMENTATION.

  METHOD get_instance_features.


    READ ENTITIES OF zcpr_cond_records_item IN LOCAL MODE
    ENTITY  zcpr_cond_records_item
    FIELDS ( condreccriticlty ) WITH CORRESPONDING #( keys )
    RESULT DATA(lt_item).

    result = VALUE #( FOR ls_item IN lt_item
                      ( %key                 = ls_item-%key
                        %action-post = COND #( WHEN ls_item-condreccriticlty = '2' THEN if_abap_behv=>fc-o-enabled
                                                       ELSE if_abap_behv=>fc-o-disabled ) ) ).


  ENDMETHOD.

  METHOD get_instance_authorizations.


    READ ENTITIES OF zcpr_cond_records_item IN LOCAL MODE
    ENTITY  zcpr_cond_records_item
    FIELDS ( condreccriticlty ) WITH CORRESPONDING #( keys )
    RESULT DATA(lt_item).

    result = VALUE #( FOR ls_item IN lt_item
                      ( %key                 = ls_item-%key
                        %action-post = COND #( WHEN ls_item-condreccriticlty = '2' THEN if_abap_behv=>fc-o-enabled
                                                       ELSE if_abap_behv=>fc-o-disabled ) ) ).
  ENDMETHOD.

  METHOD post.

    READ ENTITIES OF zcpr_cond_records_item IN LOCAL MODE
    ENTITY  zcpr_cond_records_item
    ALL FIELDS WITH CORRESPONDING #( keys )
    RESULT DATA(lt_result).

    data : lv_rate type  ZCPR_COND_RECORDS_ITEM-rateDiff.

    LOOP AT lt_result INTO DATA(ls_result).

      if ls_result-rateDiff lt 0.
       lv_rate = ls_result-rateDiff * -1.
      else.
      lv_rate = ls_result-rateDiff.
      endif.

      zbp_cpr_cond_records_item=>ls_cond_rec = CORRESPONDING #( ls_result  ).
      IF get_condition_record( VALUE #( material = ls_result-material
                                        salesorg = ls_result-salesorg
                                        customer = ls_result-customer
                                        dchaln   = ls_result-dchaln
                                        Division = ls_result-Division
*                                        unloadlocn = ls_result-unloadlocn
                                        salesdoctype = ls_result-salesdoctype
                                        NewFrom  = ls_result-NewFrom ) ) = abap_false.

        MODIFY ENTITIES OF i_slsprcgconditionrecordtp_2
        ENTITY salespricingconditionrecord
          CREATE FROM VALUE #( ( %cid     = |{ ls_result-amendmentno  }{ ls_result-amendmentid }|
                                 %data    = VALUE #( conditionrecord      = '$$00000001'
                                                     conditiontype        = 'ZR00'
                                                     conditiontable       = '630'
                                                     conditionrateamount  = ls_result-newrate
                                                     conditioncurrency    = ls_result-curr
                                                     ) ) )
          CREATE BY \_validity FROM VALUE #( ( %cid_ref                   = |{ ls_result-amendmentno  }{ ls_result-amendmentid }|
                                               %target                    = VALUE #( ( %cid = |{ ls_result-amendmentid  }{ ls_result-amendmentno  }001|
                                               conditionrecord            = '$$00000001'
                                               conditionvaliditystartdate = ls_result-newfrom
                                               conditionvalidityenddate   = '99991231' "ls_result-newupto
                                               salesorganization          = ls_result-salesorg
                                               distributionchannel        = ls_result-dchaln
                                               material                   = ls_result-material
*                                               yy1_ablad_pci              = ls_result-unloadlocn
                                               customer                   = ls_result-customer
                                               salesdocumenttype          = ls_result-salesdoctype
                                               division                   = ls_result-division
                                               ) ) ) )

         MAPPED   DATA(ls_mapped)
         FAILED   DATA(ls_failed1)
         REPORTED DATA(ls_reported1).

        CLEAR zbp_cpr_cond_records_item=>lt_map.

        IF ls_mapped IS NOT INITIAL AND ls_failed1 IS INITIAL.
          zbp_cpr_cond_records_item=>lt_map =  ls_mapped-salespricingconditionrecord .
        ENDIF.

      ENDIF.

      IF get_condition_record_crdr( VALUE #( material = ls_result-material
                                             salesorg = ls_result-salesorg
                                             customer = ls_result-customer
                                              dchaln   = ls_result-dchaln
                                              Division = ls_result-Division
                                              NewFrom  = ls_result-NewFrom
                                              salesdoctype = COND #( WHEN ls_result-ratediff > 0 THEN 'L2' ELSE 'G2' ) ) ) = abap_false.
*
*** Create Cndition Records based on the CR/DR
        MODIFY ENTITIES OF i_slsprcgconditionrecordtp_2
        ENTITY salespricingconditionrecord
          CREATE FROM VALUE #( ( %cid     = |CR/DR_{ ls_result-amendmentno  }|
                                 %data    = VALUE #( conditionrecord      = '$$00000002'
                                                     conditiontype        = 'ZR00'
                                                     conditiontable       = '630'
                                                     conditionrateamount  = lv_rate "ls_result-ratediff
                                                     conditioncurrency    = ls_result-curr
                                                     ) ) )
          CREATE BY \_validity FROM VALUE #( ( %cid_ref                   = |CR/DR_{ ls_result-amendmentno  }|
                                               %target                    = VALUE #( ( %cid = |CR/DR_{ ls_result-amendmentid  }{ ls_result-amendmentno  }|
                                               conditionrecord            = '$$00000002'
                                               conditionvaliditystartdate = ls_result-newfrom
                                               conditionvalidityenddate   = '99991231'
                                               salesorganization          = ls_result-salesorg
                                               distributionchannel        = ls_result-dchaln
                                               material                   = ls_result-material
*                                             yy1_ablad1_pci             = ls_result-unloadlocn
                                               customer                   = ls_result-customer
                                               salesdocumenttype          = COND #( WHEN ls_result-ratediff > 0 THEN 'L2' ELSE 'G2' )
                                               division                   = ls_result-division
                                               ) ) ) )



         MAPPED   DATA(ls_mapped_crdr)
         FAILED   DATA(ls_failed1_cr_dr)
         REPORTED DATA(ls_reported1_cr_dr).

      ENDIF.

    ENDLOOP.


    READ ENTITIES OF zcpr_cond_records_item IN LOCAL MODE
    ENTITY  zcpr_cond_records_item
    ALL FIELDS WITH CORRESPONDING #( keys )
    RESULT DATA(lt_item).

    result = VALUE #( FOR ls_item IN lt_item
              ( %tky   = ls_item-%tky
                %param = CORRESPONDING #( ls_item ) ) ).


  ENDMETHOD.

  METHOD precheck_post.

    READ ENTITIES OF zcpr_cond_records_item IN LOCAL MODE
    ENTITY  zcpr_cond_records_item
    ALL FIELDS WITH CORRESPONDING #( keys )
    RESULT DATA(lt_result).

    me->check_error( EXPORTING it_item = CORRESPONDING #( lt_result  )
                     IMPORTING et_reported = reported ).

    IF reported IS NOT INITIAL.
      failed-zcpr_cond_records_item =  VALUE #( FOR ls_result IN lt_result (  %tky =  ls_result-%tky )  ) .
    ENDIF.
  ENDMETHOD.

  METHOD simulate.

    READ ENTITIES OF zcpr_cond_records_item IN LOCAL MODE
    ENTITY  zcpr_cond_records_item
    ALL FIELDS WITH CORRESPONDING #( keys )
    RESULT DATA(lt_result).

    me->check_error( EXPORTING it_item = CORRESPONDING #( lt_result  )
                     IMPORTING et_reported = reported ).

    IF reported IS NOT INITIAL .
      failed-zcpr_cond_records_item =  VALUE #( FOR ls_result IN lt_result (  %tky =  ls_result-%tky )   ) .
    ELSE.
      APPEND VALUE #( " %tky =  ls_item-%tky
                                 %msg = new_message_with_text(
                                    severity = if_abap_behv_message=>severity-success
                                    text = 'No Error Found in Data Selected'
                                  )  ) TO reported-zcpr_cond_records_item.
    ENDIF.

  ENDMETHOD.

  METHOD check_error.
    LOOP AT it_item INTO DATA(ls_item).

      IF ls_item-oldcondition IS INITIAL.
        APPEND VALUE #( " %tky =  ls_item-%tky
                         %msg = new_message_with_text(
                            severity = if_abap_behv_message=>severity-error
                            text = 'Missing - Old Condition'
                          )  ) TO et_reported-zcpr_cond_records_item.
      ENDIF.

      IF ls_item-salesorg IS INITIAL.
        APPEND VALUE #( " %tky =  ls_item-%tky
                         %msg = new_message_with_text(
                            severity = if_abap_behv_message=>severity-error
                            text = 'Missing - Sales Org'
                          )  ) TO et_reported-zcpr_cond_records_item.
      ENDIF.

      IF ls_item-dchaln IS INITIAL.
        APPEND VALUE #(  "%tky =  ls_item-%tky
                         %msg = new_message_with_text(
                            severity = if_abap_behv_message=>severity-error
                            text = 'Missing - Distr Channel'
                          )  ) TO et_reported-zcpr_cond_records_item.
      ENDIF.

      IF ls_item-division IS INITIAL.
        APPEND VALUE #(  "%tky = ls_item-%tky
                         %msg = new_message_with_text(
                            severity = if_abap_behv_message=>severity-error
                            text = 'Missing - Sales Division'
                          )  ) TO et_reported-zcpr_cond_records_item.
      ENDIF.



      IF ls_item-salesdoctype IS INITIAL.
        APPEND VALUE #(  "%tky = ls_item-%tky
                         %msg = new_message_with_text(
                            severity = if_abap_behv_message=>severity-error
                            text = 'Missing - Document Type'
                          )  ) TO et_reported-zcpr_cond_records_item.
      ENDIF.

      IF ls_item-material IS  INITIAL.
        APPEND VALUE #(  "%tky = ls_item-%tky
                         %msg = new_message_with_text(
                            severity = if_abap_behv_message=>severity-error
                            text = 'Missing - Material Code'
                          )  ) TO et_reported-zcpr_cond_records_item.
      ENDIF.

*      IF ls_item-unloadlocn IS INITIAL.
*        APPEND VALUE #(  "%tky = ls_item-%tky
*                         %msg = new_message_with_text(
*                            severity = if_abap_behv_message=>severity-error
*                            text = 'Missing - Uloading Loc'
*                          )  ) TO et_reported-zcpr_cond_records_item.
*      ENDIF.

      IF ls_item-customer IS INITIAL.
        APPEND VALUE #(  "%tky = ls_item-%tky
                         %msg = new_message_with_text(
                            severity = if_abap_behv_message=>severity-error
                            text = 'Missing - Customer'
                          )  ) TO et_reported-zcpr_cond_records_item.
      ENDIF.
*
*      IF ls_item-supupto IS INITIAL.
*        APPEND VALUE #(  "%tky =  ls_item-%tky
*                         %msg = new_message_with_text(
*                            severity = if_abap_behv_message=>severity-error
*                            text = 'Missing - Suppl Date'
*                          )  ) TO et_reported-zcpr_cond_records_item.
*      ENDIF.
*
*      IF ls_item-newupto IS INITIAL.
*        APPEND VALUE #(  "%tky =  ls_item-%tky
*                         %msg = new_message_with_text(
*                            severity = if_abap_behv_message=>severity-error
*                            text = 'Missing - New Upto Date'
*                          )  ) TO et_reported-zcpr_cond_records_item.
*      ENDIF.



    ENDLOOP.

  ENDMETHOD.

*  METHOD Post2.
*
*   READ ENTITIES OF zcpr_cond_records_item IN LOCAL MODE
*    ENTITY  zcpr_cond_records_item
*    ALL FIELDS WITH CORRESPONDING #( keys )
*    RESULT DATA(lt_result).
*
*    LOOP AT lt_result INTO DATA(ls_result).
*
*
**
**
**** Create Cndition Records based on the CR/DR
*      MODIFY ENTITIES OF i_slsprcgconditionrecordtp_2
*      ENTITY salespricingconditionrecord
*        CREATE FROM VALUE #( ( %cid     = |CR/DR_{ ls_result-amendmentno  }|
*                               %data    = VALUE #( conditionrecord      = '$$00000001'
*                                                   conditiontype        = 'ZR00'
*                                                   conditiontable       = '901'
*                                                   conditionrateamount  = ls_result-ratediff
*                                                   conditioncurrency    = ls_result-curr
*                                                   ) ) )
*        CREATE BY \_validity FROM VALUE #( ( %cid_ref                   = |CR/DR_{ ls_result-amendmentno  }|
*                                             %target                    = VALUE #( ( %cid = |CR/DR_{ ls_result-amendmentid  }{ ls_result-amendmentno  }|
*                                             conditionrecord            = '$$00000001'
*                                             conditionvaliditystartdate = ls_result-newfrom
*                                             conditionvalidityenddate   = '99991231'
*                                             salesorganization          = ls_result-salesorg
*                                             distributionchannel        = ls_result-dchaln
*                                             material                   = ls_result-material
**                                             yy1_ablad1_pci             = ls_result-unloadlocn
*                                             customer                   = ls_result-customer
*                                             salesdocumenttype          = COND #( WHEN ls_result-ratediff > 0 THEN 'L2' ELSE 'G2' )
*                                             division                   = ls_result-division
*                                             ) ) ) )
*
*
*
*       MAPPED   DATA(ls_mapped_crdr)
*       FAILED   DATA(ls_failed1_cr_dr)
*       REPORTED DATA(ls_reported1_cr_dr).
*
*
*
*    ENDLOOP.
*
*
*    READ ENTITIES OF zcpr_cond_records_item IN LOCAL MODE
*    ENTITY  zcpr_cond_records_item
*    ALL FIELDS WITH CORRESPONDING #( keys )
*    RESULT DATA(lt_item).
*
*    result = VALUE #( FOR ls_item IN lt_item
*              ( %tky   = ls_item-%tky
*                %param = ls_item ) ).
*
*
*  ENDMETHOD.

*  METHOD precheck_Post2.

*  READ ENTITIES OF zcpr_cond_records_item IN LOCAL MODE
*    ENTITY  zcpr_cond_records_item
*    ALL FIELDS WITH CORRESPONDING #( keys )
*    RESULT DATA(lt_result).

*me->check_error( EXPORTING it_item = CORRESPONDING #( lt_result  )
*                     IMPORTING et_reported = reported ).
*
*    failed-zcpr_cond_records_item =  VALUE #( FOR ls_result IN lt_result (  %tky =  COND #( WHEN reported IS NOT INITIAL THEN ls_result-%tky ) )  ) .
*  ENDMETHOD.

  METHOD get_condition_record.

    READ ENTITIES OF i_slsprcgconditionrecordtp_2
             ENTITY salespricingconditionrecord
             EXECUTE getconditionrecord
             FROM VALUE #( ( %cid = 'Test1'
             %param = VALUE #(   conditionvaliditystartdate     = is_record-newfrom
                                 conditionvalidityenddate       = '99991231'
                                 deltdconditionrecordisexcluded = 'X'
                                 %control = VALUE #( conditionvaliditystartdate     = if_abap_behv=>mk-on
                                                     conditionvalidityenddate       = if_abap_behv=>mk-on
                                                     deltdconditionrecordisexcluded = if_abap_behv=>mk-on )


             _conditionrecordcriteriaitem = VALUE #( ( _conditiontype = VALUE #( ( pricingconditiontyperangesign = 'I' prcgconditiontyperangeoption = 'EQ' pricingconditiontyperangelow = 'ZR00' ) )
             _conditiontable = VALUE #( ( pricingconditiontablerangesign = 'I' prcgconditiontablerangeoption = 'EQ' pricingconditiontablerangelow = '904' )
                                        ( pricingconditiontablerangesign = 'I' prcgconditiontablerangeoption = 'EQ' pricingconditiontablerangelow = '904' ) )

             _conditionfield = VALUE #(
             ( prcgconditionfieldrangename = 'MATERIAL'            prcgconditionfieldrangesign = 'I' prcgconditionfieldrangeoption = 'EQ' prcgconditionfieldrangelow = is_record-material )
             ( prcgconditionfieldrangename = 'SALESORGANIZATION'   prcgconditionfieldrangesign = 'I' prcgconditionfieldrangeoption = 'EQ' prcgconditionfieldrangelow = is_record-salesorg )
             ( prcgconditionfieldrangename = 'CUSTOMER'            prcgconditionfieldrangesign = 'I' prcgconditionfieldrangeoption = 'EQ' prcgconditionfieldrangelow = is_record-customer )
             ( prcgconditionfieldrangename = 'DISTRIBUTIONCHANNEL' prcgconditionfieldrangesign = 'I' prcgconditionfieldrangeoption = 'EQ' prcgconditionfieldrangelow = is_record-dchaln )
             ( prcgconditionfieldrangename = 'DIVISION'            prcgconditionfieldrangesign = 'I' prcgconditionfieldrangeoption = 'EQ' prcgconditionfieldrangelow = is_record-Division )
             ( prcgconditionfieldrangename = 'SALESDOCUMENTTYPE'   prcgconditionfieldrangesign = 'I' prcgconditionfieldrangeoption = 'EQ' prcgconditionfieldrangelow = is_record-salesdoctype )
*             ( prcgconditionfieldrangename = 'YY1_ABLAD_PCI'      prcgconditionfieldrangesign = 'I' prcgconditionfieldrangeoption = 'EQ' prcgconditionfieldrangelow = is_record-unloadlocn  )
             ) ) ) ) ) )


             RESULT DATA(lt_result)
             FAILED DATA(ls_failed)
             REPORTED DATA(ls_reported).

    DELETE lt_result WHERE %param-conditionvaliditystartdate NE  is_record-newfrom.
    if lines( lt_result ) = 1.
      rv_exists = abap_true.
      zbp_cpr_cond_records_item=>ls_cond_rec-NewCondRec = lt_result[ 1 ]-%param-ConditionRecord.
    ELSE.
      clear zbp_cpr_cond_records_item=>ls_cond_rec.
      rv_exists = abap_false.
    ENDIF.
*
  ENDMETHOD.

  METHOD get_condition_record_crdr.
    READ ENTITIES OF i_slsprcgconditionrecordtp_2
             ENTITY salespricingconditionrecord
             EXECUTE getconditionrecord
             FROM VALUE #( ( %cid = 'Test1'
             %param = VALUE #(   conditionvaliditystartdate     = is_record-newfrom
                                 conditionvalidityenddate       = '99991231'
                                 deltdconditionrecordisexcluded = 'X'
                                 %control = VALUE #( conditionvaliditystartdate     = if_abap_behv=>mk-on
                                                     conditionvalidityenddate       = if_abap_behv=>mk-on
                                                     deltdconditionrecordisexcluded = if_abap_behv=>mk-on )


             _conditionrecordcriteriaitem = VALUE #( ( _conditiontype = VALUE #( ( pricingconditiontyperangesign = 'I' prcgconditiontyperangeoption = 'EQ' pricingconditiontyperangelow = 'ZR00' ) )
             _conditiontable = VALUE #( ( pricingconditiontablerangesign = 'I' prcgconditiontablerangeoption = 'EQ' pricingconditiontablerangelow = '630' )
                                        ( pricingconditiontablerangesign = 'I' prcgconditiontablerangeoption = 'EQ' pricingconditiontablerangelow = '630' ) )

             _conditionfield = VALUE #(
             ( prcgconditionfieldrangename = 'MATERIAL'            prcgconditionfieldrangesign = 'I' prcgconditionfieldrangeoption = 'EQ' prcgconditionfieldrangelow = is_record-material )
             ( prcgconditionfieldrangename = 'SALESORGANIZATION'   prcgconditionfieldrangesign = 'I' prcgconditionfieldrangeoption = 'EQ' prcgconditionfieldrangelow = is_record-salesorg )
             ( prcgconditionfieldrangename = 'CUSTOMER'            prcgconditionfieldrangesign = 'I' prcgconditionfieldrangeoption = 'EQ' prcgconditionfieldrangelow = is_record-customer )
             ( prcgconditionfieldrangename = 'DISTRIBUTIONCHANNEL' prcgconditionfieldrangesign = 'I' prcgconditionfieldrangeoption = 'EQ' prcgconditionfieldrangelow = is_record-dchaln )
             ( prcgconditionfieldrangename = 'DIVISION'            prcgconditionfieldrangesign = 'I' prcgconditionfieldrangeoption = 'EQ' prcgconditionfieldrangelow = is_record-Division )
             ( prcgconditionfieldrangename = 'SALESDOCUMENTTYPE'   prcgconditionfieldrangesign = 'I' prcgconditionfieldrangeoption = 'EQ' prcgconditionfieldrangelow = is_record-salesdoctype )
             "( prcgconditionfieldrangename = 'YY1_ABLAD1_PCI'      prcgconditionfieldrangesign = 'I' prcgconditionfieldrangeoption = 'EQ' prcgconditionfieldrangelow = is_record-unloadlocn  )
             ) ) ) ) ) )


             RESULT DATA(lt_result)
             FAILED DATA(ls_failed)
             REPORTED DATA(ls_reported).

    DELETE lt_result WHERE %param-conditionvaliditystartdate NE  is_record-newfrom.

    if lines( lt_result ) = 1.
      rv_exists = abap_true.
    ELSE.
      rv_exists = abap_false.
    ENDIF.
  ENDMETHOD.

ENDCLASS.
