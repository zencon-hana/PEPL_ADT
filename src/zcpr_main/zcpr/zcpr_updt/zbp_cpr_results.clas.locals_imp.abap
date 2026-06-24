CLASS lhc_cprupdate DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
    METHODS get_condition_record
      CHANGING is_conditionfieldvalue TYPE zcpr_results.
    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR cprupdate RESULT result.
    METHODS postdocument FOR MODIFY
      IMPORTING keys FOR ACTION cprupdate~postdocument RESULT result.
    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR cprupdate RESULT result.


ENDCLASS.

CLASS lhc_cprupdate IMPLEMENTATION.

  METHOD get_instance_authorizations.

    READ ENTITIES OF zcpr_results IN LOCAL MODE
    ENTITY cprupdate
    FIELDS ( status ) WITH CORRESPONDING #( keys )
    RESULT DATA(lt_item).

*    result = VALUE #( FOR ls_item IN lt_item
*                      ( %key                 = ls_item-%key
*                        %action-postdocument = COND #( WHEN ls_item-status = abap_true THEN if_abap_behv=>fc-o-enabled
*                                                       ELSE if_abap_behv=>fc-o-enabled ) ) ).

  ENDMETHOD.


  METHOD postdocument.

    DATA :lt_data TYPE STANDARD TABLE OF zcpr_results WITH DEFAULT KEY.

    READ ENTITIES OF zcpr_results IN LOCAL MODE
    ENTITY cprupdate
    ALL FIELDS WITH CORRESPONDING #( keys )
    RESULT DATA(lt_item).

** Prepare Update structure

    GET TIME STAMP FIELD DATA(lv_timestamp).

    lt_data = CORRESPONDING #( lt_item ).

    LOOP AT lt_data INTO DATA(ls_item).

      get_condition_record( CHANGING is_conditionfieldvalue = ls_item ).

*      TYPES: BEGIN OF ty_upld_key,
*         knumh TYPE zcpr_upld-knumh,
*       END OF ty_upld_key.
*
*      DATA ls_key_upld TYPE STRUCTURE FOR KEY OF ENTITY zcpr_upld.
*      ls_key_upld-knumh = ls_key_res-knumh.

      MODIFY  ENTITIES OF zcpr_upld
      ENTITY zcpr_upld
      UPDATE FIELDS ( knumh refno ritem vkorg vtweg spart kunnr kunwe matnr werks lgort vstel kschl status last_changed_at last_changed_by auart kpein kmein mwskz newto sdate )
      WITH VALUE #(
                    ( %key  = keys[ 1 ]-%key
                      knumh = ls_item-knumh
                      refno = ls_item-refno
                      ritem = ls_item-ritem
                      vkorg = ls_item-vkorg
                      vtweg = ls_item-vtweg
                      spart = ls_item-spart
                      kunnr = ls_item-kunnr
                      kunwe = ls_item-kunwe
                      werks = ls_item-werks
                      lgort = ls_item-lgort
                      vstel = ls_item-vstel
                      kschl = ls_item-kschl
                      matnr = ls_item-matnr
                      auart = ls_item-auart
                      kpein = ls_item-kpein
                      kmein = ls_item-kmein
                      mwskz = '29'
                      waers = ls_item-waers
                      newto = ls_item-newto
                      sdate = ls_item-sdate
                      txz01 = ls_item-txz01
                      last_changed_at = lv_timestamp
                      last_changed_by = sy-uname
                      status = abap_true ) ).
    ENDLOOP.

    CLEAR lt_item.

    READ ENTITIES OF zcpr_results IN LOCAL MODE
    ENTITY cprupdate
    ALL FIELDS WITH CORRESPONDING #( keys )
    RESULT DATA(lt_item2).

    result = VALUE #( FOR ls_item2 IN lt_item2
              ( %tky   = ls_item2-%tky
                %param = ls_item2 ) ).

  ENDMETHOD.

  METHOD get_instance_features.

    READ ENTITIES OF zcpr_results IN LOCAL MODE
    ENTITY cprupdate
    FIELDS ( status ) WITH CORRESPONDING #( keys )
    RESULT DATA(lt_item).

*    result = VALUE #( FOR ls_item IN lt_item
*                      ( %key                 = ls_item-%key
*                        %action-postdocument = COND #( WHEN ls_item-status = abap_true THEN if_abap_behv=>fc-o-disabled
*                                                       ELSE if_abap_behv=>fc-o-enabled ) ) ).


  ENDMETHOD.

  METHOD get_condition_record.

    READ ENTITIES OF i_slsprcgconditionrecordtp_2
         ENTITY salespricingconditionrecord
         EXECUTE getconditionrecord
         FROM VALUE #( ( %cid = 'Test1'
         %param = VALUE #(   conditionvaliditystartdate     = is_conditionfieldvalue-oldfr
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
         ( prcgconditionfieldrangename = 'SALESDOCUMENTTYPE'   prcgconditionfieldrangesign = 'I' prcgconditionfieldrangeoption = 'EQ' prcgconditionfieldrangelow = is_conditionfieldvalue-auart )
         ( prcgconditionfieldrangename = 'DIVISION'            prcgconditionfieldrangesign = 'I' prcgconditionfieldrangeoption = 'EQ' prcgconditionfieldrangelow = is_conditionfieldvalue-spart )
*         ( prcgconditionfieldrangename = 'YY1_ABLAD_PCI'      prcgconditionfieldrangesign = 'I' prcgconditionfieldrangeoption = 'EQ' prcgconditionfieldrangelow = is_conditionfieldvalue-ablad  )
         ) ) ) ) ) )


         RESULT DATA(lt_result)
         FAILED DATA(ls_failed)
         REPORTED DATA(ls_reported).

*delete lt_result where %param-ConditionValidityStartDate ne  is_conditionfieldvalue-oldfr.
    LOOP AT lt_result ASSIGNING FIELD-SYMBOL(<fs_result>).

      " Check deep table of validity
      READ TABLE <fs_result>-%param-_validity ASSIGNING FIELD-SYMBOL(<fs_validity>) INDEX 1. "assuming only one entry per record, else use WHERE condition

      IF sy-subrc = 0 AND <fs_validity>-ConditionValidityStartDate NE is_conditionfieldvalue-oldfr.
        DELETE lt_result INDEX sy-tabix.
      ENDIF.

    ENDLOOP.
    TRY.
        DATA(ls_condrec) = lt_result[ 1 ]-%param.
        is_conditionfieldvalue-knumh = ls_condrec-conditionrecord.
        is_conditionfieldvalue-kpein = CONV #( ls_condrec-conditionquantity ).
        is_conditionfieldvalue-kmein = CONV #( ls_condrec-conditionquantityunit ).
        is_conditionfieldvalue-sdate = '99991231'.
        is_conditionfieldvalue-newto = '99991231'.
      CATCH cx_sy_itab_line_not_found.##NO_HANDLER
    ENDTRY.

  ENDMETHOD.

ENDCLASS.
