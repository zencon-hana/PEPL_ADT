CLASS lhc_zcpr_r_create_billing DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zcpr_r_create_billing RESULT result.

    METHODS create_inv FOR MODIFY
      IMPORTING keys FOR ACTION zcpr_r_create_billing~create_inv RESULT result.
    METHODS create_invs FOR MODIFY
      IMPORTING keys FOR ACTION zcpr_r_create_billing~create_invs RESULT result.
    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR zcpr_r_create_billing RESULT result.

ENDCLASS.

CLASS lhc_zcpr_r_create_billing IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD create_inv.
    DATA : lt_create_billing TYPE TABLE FOR ACTION IMPORT       i_billingdocumenttp~createfromsddocument,
           lv_quantity       TYPE zcpr_r_create_billing-fkimg,
           lt_xref_billing   TYPE STANDARD TABLE OF zcpr_r_create_billing.

    READ ENTITIES OF zcpr_r_create_billing IN LOCAL MODE
    ENTITY zcpr_r_create_billing
    ALL FIELDS WITH CORRESPONDING #( keys )
    RESULT DATA(lt_items).

*    TRY.
*        DATA(lv_collective) = keys[ 1 ]-%param-collective.
*      CATCH cx_sy_itab_line_not_found.
*    ENDTRY.

    lt_xref_billing = CORRESPONDING #( lt_items ).

    LOOP AT lt_items INTO DATA(ls_item_group) GROUP BY ( amdid = ls_item_group-amdid
                                                         aubel = ls_item_group-aubel
                                                         aupos = ls_item_group-aupos ).


      LOOP AT GROUP ls_item_group ASSIGNING FIELD-SYMBOL(<ls_item>).

        lv_quantity = lv_quantity + <ls_item>-fkimg.

        APPEND CORRESPONDING #( <ls_item> MAPPING amdid = amdid vgbel = vgbel ) TO zbp_cpr_r_create_billing2=>gt_billing.


      ENDLOOP.

      APPEND VALUE #(  %cid = ls_item_group-amdid  %param = VALUE #( _reference = VALUE #( ( sddocument = ls_item_group-aubel
                                                                                        _item = VALUE #( ( billingquantity = lv_quantity
                                                                                                           sddocumentitem  = ls_item_group-aupos
                                                                                                           %control      = VALUE #( billingquantity = if_abap_behv=>mk-on
                                                                                                                                    sddocumentitem  = if_abap_behv=>mk-on )  ) )

                                                                %control = VALUE #( sddocument = if_abap_behv=>mk-on  _item = if_abap_behv=>mk-on  ) ) )

                                                                _control = VALUE #(  defaultbillingdocumentdate = sy-datum
                                                                %control = VALUE #( defaultbillingdocumentdate = if_abap_behv=>mk-on ) )

                                                                %control =  VALUE #( _reference = if_abap_behv=>mk-on _control = if_abap_behv=>mk-on ) ) )   TO lt_create_billing .
    ENDLOOP.

    IF lv_quantity = 0.

      failed-zcpr_r_create_billing = VALUE #( ( %key = keys[ 1 ]-%key ) ).

      APPEND VALUE #( %tky = keys[ 1 ]-%tky
                     %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
                                                   text = 'Hint : Kindly Check Posted Billing Document.' ) ) TO reported-zcpr_r_create_billing.
      APPEND VALUE #( %tky = keys[ 1 ]-%tky
                     %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
                                                   text = 'Billing Quantity Can not be zero.' ) ) TO reported-zcpr_r_create_billing.


      RETURN.
    ELSE.

      MODIFY ENTITIES OF i_billingdocumenttp FORWARDING PRIVILEGED
                 ENTITY billingdocument
                 EXECUTE createfromsddocument
                 FROM lt_create_billing
      RESULT DATA(lt_result_modify)
                 FAILED DATA(ls_failed_modify)
                 REPORTED DATA(ls_reported_modify).

      IF ls_failed_modify IS INITIAL.
        APPEND LINES OF lt_result_modify  TO zbp_cpr_r_create_billing2=>gt_create_billing_resut.
      ELSE.
        APPEND VALUE #( %tky = keys[ 1 ]-%tky  )  TO failed-zcpr_r_create_billing.
        reported-zcpr_r_create_billing = CORRESPONDING #( DEEP ls_reported_modify-billingdocument  ).
      ENDIF.


    ENDIF.

    READ ENTITIES OF zcpr_r_create_billing IN LOCAL MODE
    ENTITY zcpr_r_create_billing
    ALL FIELDS WITH CORRESPONDING #( keys )
    RESULT DATA(lt_item).

*    result = CORRESPONDING #( deep lt_item ).

    result = VALUE #( FOR ls_item IN lt_item
                  ( %tky   = ls_item-%tky
                    %param  = ls_item "VALUE #( amdid = ls_item-amdid
                               "        amdno = ls_item-amdno )
                                ) ).
  ENDMETHOD.

  METHOD create_invs.
    DATA : lt_create_billing TYPE TABLE FOR ACTION IMPORT       i_billingdocumenttp~createfromsddocument,
           lv_quantity       TYPE zcpr_r_create_billing-fkimg,
           lt_xref_billing   TYPE STANDARD TABLE OF zcpr_r_create_billing.

    READ ENTITIES OF zcpr_r_create_billing IN LOCAL MODE
    ENTITY zcpr_r_create_billing
    ALL FIELDS WITH CORRESPONDING #( keys )
    RESULT DATA(lt_items).

*    TRY.
*        DATA(lv_collective) = keys[ 1 ]-%param-collective.
*      CATCH cx_sy_itab_line_not_found.
*    ENDTRY.

    lt_xref_billing = CORRESPONDING #( lt_items ).

    LOOP AT lt_items INTO DATA(ls_item_group) .

      APPEND CORRESPONDING #( ls_item_group MAPPING amdid = amdid vgbel = vgbel ) TO zbp_cpr_r_create_billing2=>gt_billing.



      APPEND VALUE #(  %cid = ls_item_group-amdid  %param = VALUE #( _reference = VALUE #( ( sddocument = ls_item_group-aubel
                                                                                        _item = VALUE #( ( billingquantity = ls_item_group-fkimg
                                                                                                           sddocumentitem  = ls_item_group-aupos
                                                                                                           %control      = VALUE #( billingquantity = if_abap_behv=>mk-on
                                                                                                                                    sddocumentitem  = if_abap_behv=>mk-on ) ) )

                                                                %control = VALUE #( sddocument = if_abap_behv=>mk-on _item = if_abap_behv=>mk-on  ) ) )

                                                                _control = VALUE #(  defaultbillingdocumentdate = sy-datum
                                                                 %control = VALUE #( defaultbillingdocumentdate = if_abap_behv=>mk-on ) )

                                                                %control =  VALUE #( _reference = if_abap_behv=>mk-on _control = if_abap_behv=>mk-on ) )  ) TO lt_create_billing .
    ENDLOOP.

    IF ls_item_group-fkimg = 0.

      failed-zcpr_r_create_billing = VALUE #( ( %key = keys[ 1 ]-%key ) ).

      APPEND VALUE #( %tky = keys[ 1 ]-%tky
                     %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
                                                   text = 'Hint : Kindly Check Posted Billing Document.' ) ) TO reported-zcpr_r_create_billing.
      APPEND VALUE #( %tky = keys[ 1 ]-%tky
                     %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
                                                   text = 'Billing Quantity Can not be zero.' ) ) TO reported-zcpr_r_create_billing.

      RETURN.
    ELSE.
      MODIFY ENTITIES OF i_billingdocumenttp FORWARDING PRIVILEGED
                 ENTITY billingdocument
                 EXECUTE createfromsddocument
                 FROM lt_create_billing
      RESULT DATA(lt_result_modify)
                 FAILED DATA(ls_failed_modify)
                 REPORTED DATA(ls_reported_modify).

      IF ls_failed_modify IS INITIAL.
        APPEND LINES OF lt_result_modify  TO zbp_cpr_r_create_billing2=>gt_create_billing_resut.
      ELSE.
        APPEND VALUE #( %tky = keys[ 1 ]-%tky  )  TO failed-zcpr_r_create_billing.
        reported-zcpr_r_create_billing = CORRESPONDING #(  ls_reported_modify-billingdocument  ).
      ENDIF.


      READ ENTITIES OF zcpr_r_create_billing IN LOCAL MODE
      ENTITY zcpr_r_create_billing
      ALL FIELDS WITH CORRESPONDING #( keys )
      RESULT DATA(lt_item).
    ENDIF.

    result = VALUE #( FOR ls_item IN lt_item ( %tky   = ls_item-%tky
                                               %param = ls_item  ) ).
  ENDMETHOD.

  METHOD get_instance_features.
    READ ENTITIES OF zcpr_r_create_billing IN LOCAL MODE
    ENTITY zcpr_r_create_billing
    FIELDS ( Vbeln cancel )
    WITH CORRESPONDING #( keys )
    RESULT DATA(lt_results).
*
    result = VALUE #( FOR ls_result IN lt_results ( %tky = ls_result-%tky
                                                    %action-create_invs = COND #( WHEN ls_result-Vbeln IS NOT INITIAL AND ls_result-cancel = ' ' THEN if_abap_behv=>fc-o-disabled ELSE if_abap_behv=>fc-o-enabled  )
                                                    %action-create_inv  = COND #( WHEN ls_result-Vbeln IS NOT INITIAL AND ls_result-cancel = ' ' THEN if_abap_behv=>fc-o-disabled ELSE if_abap_behv=>fc-o-enabled  ) ) ).
  ENDMETHOD.

ENDCLASS.

CLASS lsc_zcpr_r_create_billing DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS save_modified REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_zcpr_r_create_billing IMPLEMENTATION.

  METHOD save_modified.

    SELECT _xref~* FROM zcpr_xref AS _xref
    INNER JOIN @zbp_cpr_r_create_billing2=>gt_billing AS _billing
    ON _xref~amdid = _billing~amdid
    AND _xref~vgbel = _billing~vgbel
    INTO TABLE @DATA(lt_xref).

    DELETE ADJACENT DUPLICATES FROM zbp_cpr_r_create_billing2=>gt_create_billing_resut.

    LOOP AT zbp_cpr_r_create_billing2=>gt_create_billing_resut INTO DATA(ls_create_billing).

      CONVERT KEY OF i_billingdocumenttp FROM ls_create_billing-%param-%pid TO DATA(ls_billingdocument).

*      DATA(lv_amdid) = CONV char10( ls_create_billing-%cid ).  //Commented by Sukhwinder

      DATA lv_amdid TYPE c LENGTH 10.
      lv_amdid = CONV #( ls_create_billing-%cid ).


      LOOP AT lt_xref INTO DATA(ls_xref) WHERE amdid = lv_amdid.

        ls_xref-vbeln = ls_billingdocument-billingdocument.
        ls_xref-posnr = '000010'.

        MODIFY zcpr_xref FROM @ls_xref.

      ENDLOOP.


    ENDLOOP.

    CLEAR : zbp_cpr_r_create_billing2=>gt_billing,
            zbp_cpr_r_create_billing2=>gt_create_billing_resut.
  ENDMETHOD.

  METHOD cleanup_finalize.
  ENDMETHOD.

ENDCLASS.
