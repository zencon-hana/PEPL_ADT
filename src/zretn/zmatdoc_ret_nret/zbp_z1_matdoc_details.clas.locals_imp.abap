CLASS lhc_zz1_matdoc_items DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.

    METHODS check_quan FOR VALIDATE ON SAVE
      IMPORTING keys FOR zz1_matdoc_items~check_quan.
    METHODS material FOR DETERMINE ON MODIFY
      IMPORTING keys FOR zz1_matdoc_items~material.
*    METHODS get_instance_features FOR INSTANCE FEATURES
*      IMPORTING keys REQUEST requested_features FOR zz1_matdoc_items RESULT result.

ENDCLASS.

CLASS lhc_zz1_matdoc_items IMPLEMENTATION.

  METHOD check_quan.
    READ ENTITIES OF zz1_matdoc_details IN LOCAL MODE
    ENTITY zz1_matdoc_details
    ALL FIELDS WITH CORRESPONDING  #( keys )
    RESULT DATA(lt_header)
    BY \_Items
    ALL FIELDS WITH CORRESPONDING #( keys )
    RESULT DATA(lt_materials).

    LOOP AT lt_materials INTO DATA(ls_material).
      IF lt_header[ 1 ]-Mtype = '942'.
        IF ls_material-QuantityInBaseUnit > ls_material-RemQuantityinbaseunit.
          APPEND VALUE  #( %tky = ls_material-%tky %is_draft = ls_material-%is_draft  ) TO failed-zz1_matdoc_items .
          APPEND  VALUE #(  %tky = ls_material-%tky
                                                   %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
                                                                                 text = |Enter Quantity Exceeds Remaining Quantity| )
                                                   %element-quantityinbaseunit = if_abap_behv=>mk-on
                      ) TO reported-zz1_matdoc_items .
        ENDIF.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.



  METHOD material.
    IF  zbp_z1_matdoc_details=>gv_limit <> 'X'.
      READ ENTITIES OF zz1_matdoc_details IN LOCAL MODE
      ENTITY zz1_matdoc_items
      ALL FIELDS WITH CORRESPONDING  #( keys )
      RESULT DATA(lt_item)
      BY \_header
      ALL FIELDS WITH CORRESPONDING  #( keys )
      RESULT DATA(lt_header).

      DATA(ls_keys) = keys[ 1 ].

      CHECK ls_keys-%is_draft = '01'.

      DATA(ls_header) = lt_header[ 1 ].

      LOOP AT lt_item INTO DATA(ls_item).

        SELECT SINGLE ProductName FROM I_ProductText WHERE Product = @ls_item-Material INTO @DATA(lv_ProductName).
        SELECT SINGLE BaseUnit FROM i_product WHERE Product = @ls_item-Material INTO @DATA(lv_base_unit).

        IF sy-subrc = 0 .

          zbp_z1_matdoc_details=>gv_limit = 'X'.

          MODIFY ENTITIES OF zz1_matdoc_details IN LOCAL MODE
          ENTITY zz1_matdoc_items
          UPDATE FIELDS ( MaterialBaseUnit ProductName )
          WITH VALUE #(  ( %is_draft = ls_header-%is_draft
                           %tky = ls_item-%tky
                           MaterialBaseUnit = lv_base_unit
                           ProductName = lv_ProductName
                           %control = VALUE #( MaterialBaseUnit = if_abap_behv=>mk-on
                                               ProductName = if_abap_behv=>mk-on  )  ) ).

        ENDIF.
      ENDLOOP.

    ENDIF.
  ENDMETHOD.

*  METHOD get_instance_features.
*
*  IF keys IS NOT INITIAL.
*
*  ENDIF.
*
*  ENDMETHOD.

ENDCLASS.

CLASS lhc_zz1_matdoc_details DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zz1_matdoc_details RESULT result.
    METHODS create_matdoc FOR DETERMINE ON SAVE
      IMPORTING keys FOR zz1_matdoc_details~create_matdoc.
    METHODS create_inbound FOR MODIFY
      IMPORTING keys FOR ACTION zz1_matdoc_details~create_inbound.
    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR zz1_matdoc_details RESULT result.
    METHODS check_amount FOR VALIDATE ON SAVE
      IMPORTING keys FOR zz1_matdoc_details~check_amount.
    METHODS get_emp_limit FOR DETERMINE ON MODIFY
      IMPORTING keys FOR zz1_matdoc_details~get_emp_limit.
    METHODS precheck_create FOR PRECHECK
      IMPORTING entities FOR CREATE zz1_matdoc_details.


ENDCLASS.

CLASS lhc_zz1_matdoc_details IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD create_matdoc.

** Data Declration
    DATA lt_matdocitem TYPE TABLE FOR CREATE i_materialdocumenttp\_materialdocumentitem.
    DATA lt_matdocheader TYPE TABLE FOR CREATE i_materialdocumenttp.
    DATA lt_matdoc     TYPE STANDARD TABLE OF zmatdoc_ret_nret.



*    TRY.
*        DATA(lv_cid) = cl_uuid_factory=>create_system_uuid( )->create_uuid_x16( ).
*      CATCH cx_uuid_error.
*        "Error handling
*    ENDTRY.


    TRY.
        " Generate a UUID using the factory method
        DATA(lv_cid) = cl_uuid_factory=>create_system_uuid( )->create_uuid_x16( ).
      CATCH cx_uuid_error INTO DATA(lx_uuid_error).
        " Handle the exception
        DATA(lv_error_message) = lx_uuid_error->get_text( ).
        " Raise a new custom exception with a meaningful message
*    RAISE EXCEPTION TYPE cx_static_check
*      EXPORTING
*        textid = cx_static_check=>default_text
*        previous = lx_uuid_error
*        text = |Failed to generate UUID: { lv_error_message }|.
    ENDTRY.



** read data
    READ ENTITIES OF zz1_matdoc_details IN LOCAL MODE
    ENTITY zz1_matdoc_details
    ALL FIELDS WITH CORRESPONDING  #( keys )
    RESULT DATA(lt_header)
    BY \_Items
    ALL FIELDS WITH CORRESPONDING #( keys )
    RESULT DATA(lt_materials).


    DATA(ls_matdocheader) = lt_header[ 1 ].
    DATA : lv_mcode(2) TYPE c.

    CHECK ls_matdocheader-%is_draft = '00'.

    IF ls_matdocheader-Mtype = 951 OR ls_matdocheader-Mtype = 952.

      IF ls_matdocheader-Mtype = 952.
      DATA(lv_sobkz) = 'O'.
      ENDIF.
      lv_mcode = '03'.
    ELSE.
      lv_mcode = '04'.
    ENDIF.

    zbp_z1_matdoc_details=>gs_matdoc = CORRESPONDING #( ls_matdocheader MAPPING FROM ENTITY ).

    lt_matdocheader = VALUE #( ( %cid                          = 'CID_001'
                                             goodsmovementcode             = lv_mcode
                                             postingdate                   = sy-datum
                                             documentdate                  = COND #( WHEN ls_matdocheader-Mtype = '942' THEN  ls_matdocheader-Doumentdate  ELSE sy-datum )
                                             "referencedocument             = ls_matdocheader-referencedocument
*                                             materialdocumentheadertext    = COND #( WHEN ls_matdocheader-Mtype = '942' THEN  ls_matdocheader-HeaderText  ELSE ls_matdocheader-Remrk )
                                             VersionForPrintingSlip         = '3'
                                             ManualPrintIsTriggered         = 'X'
                                             %control-goodsmovementcode    = cl_abap_behv=>flag_changed
                                             %control-postingdate          = cl_abap_behv=>flag_changed
                                             %control-documentdate         = cl_abap_behv=>flag_changed
                                             "%control-referencedocument    = cl_abap_behv=>flag_changed
*                                             %control-materialdocumentheadertext = cl_abap_behv=>flag_changed
*                                             %control-VersionForPrintingSlip = cl_abap_behv=>flag_changed
*                                             %control-ManualPrintIsTriggered = cl_abap_behv=>flag_changed
                                         ) ).

    SELECT _valuation~* FROM zz1_i_productvaluation AS _valuation
    INNER JOIN @lt_materials AS _product ON _valuation~Product = _product~Material
                                        AND _valuation~ValuationArea = @ls_matdocheader-Werks
    INTO TABLE @DATA(lt_productvalue).


    SELECT _hsn~*
    FROM I_ProductPlantBasic WITH PRIVILEGED ACCESS AS _hsn
    INNER JOIN @lt_materials AS _prod ON _hsn~Product = _prod~Material
                                     AND _hsn~plant   = @ls_matdocheader-Werks
    INTO TABLE @DATA(it_hsn).

    SELECT _lfa1~*
    FROM i_supplier WITH PRIVILEGED ACCESS AS _lfa1
    WHERE supplier = @ls_matdocheader-Lifnr
    INTO TABLE @DATA(it_supl).



    DATA(lv_posnr) = |0000|.
    DATA lv_amount TYPE stprs.

    APPEND INITIAL LINE TO lt_matdocitem.

    ASSIGN lt_matdocitem[ 1 ] TO FIELD-SYMBOL(<ls_matdocitem>).


    LOOP AT lt_materials INTO DATA(ls_matdocitem).
      READ TABLE it_hsn INTO DATA(wa_hsn) WITH KEY product = ls_matdocitem-material
                                                   plant   = ls_matdocheader-werks.
      READ TABLE it_supl INTO DATA(wa_supl) WITH KEY supplier = ls_matdocheader-lifnr.
      READ TABLE lt_productvalue INTO DATA(wa_val) WITH KEY Product = ls_matdocitem-Material
                                                      ValuationArea = ls_matdocheader-Werks.


      if ls_matdocheader-Mtype = '942'.
        select
        single batch
        from I_MaterialDocumentItem_2 WITH PRIVILEGED ACCESS
        where MaterialDocument = @ls_matdocheader-RefMatdoc
          and Material         = @ls_matdocitem-Material
          and StorageLocation is not initial
        into @data(lv_batch).

      endif.

      SELECT
      SINGLE *
      FROM I_ProductText  WITH PRIVILEGED ACCESS
      WHERE Product = @ls_matdocitem-Material
        AND Language = @sy-langu
      INTO @DATA(wa_maktx).

      lv_posnr = lv_posnr + 10.

      TRY.
          lv_amount = ( lt_productvalue[ Product = ls_matdocitem-Material ValuationArea = ls_matdocheader-Werks ]-Price * ls_matdocitem-QuantityInBaseUnit ) + lv_amount.
        CATCH cx_sy_itab_line_not_found INTO DATA(lx_itab_error).
          lv_amount = lv_amount.
      ENDTRY.

      READ TABLE <ls_matdocitem>-%target ASSIGNING FIELD-SYMBOL(<lfs_target>) WITH KEY Material = ls_matdocitem-Material.
      IF sy-subrc = 0.
        <lfs_target>-quantityinentryunit = <lfs_target>-QuantityInBaseUnit  = <lfs_target>-QuantityInBaseUnit + ls_matdocitem-QuantityInBaseUnit.

      ELSE.

        IF ( ls_matdocheader-Mtype = '942' AND ls_matdocitem-QuantityInBaseUnit <> 0 ) OR
             ls_matdocheader-Mtype NE '942' .

          if ls_matdocheader-mtype = '942'.
             ls_matdocitem-Batch = lv_batch.
             clear : lv_batch.
          ENDIF.

          APPEND VALUE #(    %cid                           = |CID_ITM_001{ lv_posnr }|
                                                             plant                          = ls_matdocheader-Werks
                                                             material                       = ls_matdocitem-Material
                                                             materialdocumentline           = lv_posnr
                                                             goodsmovementtype              = ls_matdocheader-Mtype
                                                             InventorySpecialStockType      = lv_sobkz
                                                             storagelocation                = ls_matdocheader-Lgort
                                                             quantityinbaseunit             = ls_matdocitem-QuantityInBaseUnit
                                                             materialbaseunit               = ls_matdocitem-MaterialBaseUnit
                                                             quantityinentryunit            = ls_matdocitem-QuantityInBaseUnit
                                                             entryunit                      = ls_matdocitem-MaterialBaseUnit
                                                             batch                          = ls_matdocitem-Batch
                                                             CostCenter                     = COND #( WHEN ls_matdocheader-Mtype <> '941' THEN ls_matdocheader-kostl )
                                                             supplier                       = ls_matdocheader-Lifnr
                                                             YY1_vehno_MMI                  = ls_matdocheader-Vehno
                                                             YY1_item_rate1_MMI              = wa_val-Price
*                                                             yy1_hsn_code1_mmi               = wa_hsn-ConsumptionTaxCtrlCode
                                                             YY1_HSN_CODE1_MMI              = wa_hsn-ConsumptionTaxCtrlCode
                                                              YY1_vend_gstin_MMI             = wa_supl-TaxNumber3
                                                             yy1_maktx_mmi                  = wa_maktx-ProductName
                                                             yy1_vname_mmi                  = wa_supl-suppliername
                                                             yy1_supplier_no_mmi            = wa_supl-supplier
                                                             YY1_HeaderText_MMI            = ls_matdocheader-Remrk

                                                                   %control-materialdocumentline  = cl_abap_behv=>flag_changed
                                                                   %control-plant                 = cl_abap_behv=>flag_changed
                                                                   %control-material              = cl_abap_behv=>flag_changed
                                                                   %control-goodsmovementtype     = cl_abap_behv=>flag_changed
                                                                   %control-InventorySpecialStockType = cl_abap_behv=>flag_changed
                                                                   %control-storagelocation       = cl_abap_behv=>flag_changed
                                                                   %control-quantityinentryunit   = cl_abap_behv=>flag_changed
                                                                   %control-entryunit             = cl_abap_behv=>flag_changed
                                                                   %control-quantityinbaseunit    = cl_abap_behv=>flag_changed
                                                                   %control-materialbaseunit      = cl_abap_behv=>flag_changed
                                                                   %control-Batch                 = cl_abap_behv=>flag_changed
                                                                   %control-supplier              = cl_abap_behv=>flag_changed
                                                                   %control-YY1_vehno_MMI         = cl_abap_behv=>flag_changed
                                                                   %control-YY1_item_rate1_MMI     = cl_abap_behv=>flag_changed
                                                                   %control-YY1_HSN_CODE1_MMI     = cl_abap_behv=>flag_changed
                                                                   %control-YY1_vend_gstin_MMI    = cl_abap_behv=>flag_changed
                                                                   %control-YY1_maktx_MMI         = cl_abap_behv=>flag_changed
                                                                   %control-CostCenter            = cl_abap_behv=>flag_changed
                                                                   %control-yy1_supplier_no_mmi   = cl_abap_behv=>flag_changed
                                                                   %control-yy1_vname_mmi         = cl_abap_behv=>flag_changed
                                                                    %control-yy1_headertext_mmi         = cl_abap_behv=>flag_changed
                                                               )   TO   <ls_matdocitem>-%target.
        ENDIF.
      ENDIF.


    ENDLOOP.

    <ls_matdocitem>-%cid_ref = 'CID_001'.

    zbp_z1_matdoc_details=>gs_matdoc-amount = COND #( WHEN ls_matdocheader-Mtype = '942'  THEN lv_amount * -1
                                                      WHEN ls_matdocheader-Mtype = '941'  THEN lv_amount

                                                      ELSE 0  ).
*     zbp_z1_matdoc_details=>gs_matdoc-mtype = COND #(  when ls_matdocheader-Mtype is INITIAL THEN '941' ELSE ls_matdocheader-Mtype ).

    MODIFY ENTITIES OF i_materialdocumenttp PRIVILEGED
               ENTITY materialdocument
               CREATE FROM lt_matdocheader
               ENTITY materialdocument
               CREATE BY \_materialdocumentitem
               FROM lt_matdocitem
               MAPPED   DATA(ls_create_mapped)
               FAILED   DATA(ls_create_failed)
               REPORTED DATA(ls_create_reported).

CLEAR ls_create_reported.""""""""added by trupti

    IF ls_create_failed IS INITIAL.
      zbp_z1_matdoc_details=>gt_mapped = ls_create_mapped.
    ENDIF.


  clear : ls_matdocitem,lv_batch.
  ENDMETHOD.




*  METHOD get_instance_features.
*
*     data(lv_create_retun) = COND #( when keys[ 1 ]-%is_draft = '00' THEN if_abap_behv=>fc-o-disabled ELSE if_abap_behv=>fc-o-enabled ).
*     data(lv_fields)       = COND #( when keys[ 1 ]-Matdoc is NOT INITIAL THEN if_abap_behv=>fc-f-read_only ELSE if_abap_behv=>fc-f-mandatory ).
*      result = value #( for ls_keys in keys ( %tky = ls_keys-%tky  %features-%action-create_inbound = lv_create_retun %is_draft = ls_keys-%is_draft
*                         ) ).
*
*                         %field = VALUE #( Lgort = lv_fields  Lifnr = lv_fields Remrk = lv_fields Vehno = lv_fields Werks = lv_fields employee = lv_fields )
*  ENDMETHOD.


  METHOD create_inbound.

    DATA(ls_input) = keys[ 1 ].

    READ ENTITIES OF zz1_matdoc_details IN LOCAL MODE
    ENTITY zz1_matdoc_details
    ALL FIELDS WITH CORRESPONDING  #( keys )
    RESULT DATA(lt_header)
    BY \_Items
    ALL FIELDS WITH CORRESPONDING #( keys )
    RESULT DATA(lt_materials).

    MODIFY ENTITIES OF zz1_matdoc_details IN LOCAL MODE
    ENTITY zz1_matdoc_details
    CREATE FROM VALUE #( FOR ls_header IN lt_header ( %cid = ls_input-%cid
                                                      %is_draft = '01'
                                                      Mtype = '942'
                                                      Lgort = ls_header-Lgort
                                                      Lifnr = ls_header-Lifnr
                                                      RefMatdoc = ls_header-Matdoc
                                                      Remrk = ls_input-%param-remrk
                                                      Vehno = ls_input-%param-vehno
                                                      employee = ls_header-employee
                                                      Werks = ls_header-Werks
                                                      kostl = ls_header-kostl
                                                      HeaderText = ls_input-%param-ChallanNum
                                                      Doumentdate = ls_input-%param-DocumentDate

                           %control = VALUE #(        Mtype = if_abap_behv=>mk-on
                                                      Lgort = if_abap_behv=>mk-on
                                                      Lifnr = if_abap_behv=>mk-on
                                                      RefMatdoc = if_abap_behv=>mk-on
                                                      Remrk = if_abap_behv=>mk-on
                                                      Vehno = if_abap_behv=>mk-on
                                                      employee = if_abap_behv=>mk-on
                                                      Werks = if_abap_behv=>mk-on
                                                      kostl = if_abap_behv=>mk-on
                                                      HeaderText = if_abap_behv=>mk-on
                                                      Doumentdate = if_abap_behv=>mk-on )
                            ) )
    CREATE BY \_Items
    FROM VALUE #( FOR ls_material IN lt_materials ( %cid_ref = ls_input-%cid
                                                    %is_draft = '01'
                                                    %target = VALUE #( ( %is_draft = '01'
                                                                       %cid = |{ ls_material-Material }|
                                                                       Material = ls_material-Material
                                                                       QuantityInBaseUnit = 0
                                                                       MaterialBaseUnit = ls_material-MaterialBaseUnit
                                                                       RemQuantityinbaseunit = ls_material-RemQuantityinbaseunit
                                                                       %control = VALUE #( Material = if_abap_behv=>mk-on
                                                                       QuantityInBaseUnit = if_abap_behv=>mk-on
                                                                       MaterialBaseUnit = if_abap_behv=>mk-on
                                                                       RemQuantityinbaseunit = if_abap_behv=>mk-on )
                                                                         ) )  ) )
    MAPPED DATA(ls_mapped)
    REPORTED DATA(ls_reported)
    FAILED DATA(ls_failed).

    mapped = CORRESPONDING #( DEEP ls_mapped ).


  ENDMETHOD.

  METHOD get_instance_features.
    READ ENTITIES OF zz1_matdoc_details IN LOCAL MODE
    ENTITY zz1_matdoc_details
    ALL FIELDS WITH CORRESPONDING  #( keys )
    RESULT DATA(lt_header)
    BY \_Items
    ALL FIELDS WITH CORRESPONDING #( keys )
    RESULT DATA(lt_materials).


    DATA(lv_item_create) = COND #( WHEN lt_header[ 1 ]-Mtype = '942' OR lt_header[ 1 ]-Matdoc IS NOT INITIAL
                                   THEN if_abap_behv=>fc-o-disabled ELSE if_abap_behv=>fc-o-enabled  ).
    DATA(lv_matdoc_update) = COND #( WHEN lt_header[ 1 ]-Mtype = '941' AND lt_header[ 1 ]-Matdoc IS NOT INITIAL
                                   THEN if_abap_behv=>fc-o-disabled ELSE if_abap_behv=>fc-o-enabled  ).

    result = VALUE #( FOR ls_key IN lt_header ( %key = ls_key-%key
                                           %tky  = ls_key-%tky
                                           %is_draft = ls_key-%is_draft
                                           %action-create_inbound = COND #( WHEN ls_key-Mtype = '941' THEN if_abap_behv=>fc-o-enabled ELSE if_abap_behv=>fc-o-disabled )
                                           %features-%assoc-_Items = lv_item_create )   ).


  ENDMETHOD.


  METHOD check_amount.
    READ ENTITIES OF zz1_matdoc_details IN LOCAL MODE
    ENTITY zz1_matdoc_details
    FIELDS ( employee amount  mtype werks ) WITH CORRESPONDING  #( keys )
    RESULT DATA(lt_header)
    BY \_Items
    ALL FIELDS WITH CORRESPONDING #( keys )
    RESULT DATA(lt_item).

    READ TABLE lt_header INTO DATA(wa_head) INDEX 1.

    SELECT _valuation~*
    FROM zz1_i_productvaluation AS _valuation
    INNER JOIN @lt_item AS _product ON _valuation~Product = _product~Material
                                   AND _valuation~ValuationArea = @wa_head-Werks
    INTO TABLE @DATA(lt_productvalue).


    LOOP AT lt_item INTO DATA(wa_item).
      READ TABLE lt_productvalue INTO DATA(wa_value) WITH KEY product = wa_item-material
                                                        ValuationArea = wa_head-werks.

      LOOP AT lt_header INTO DATA(ls_header).

        ls_header-amount = wa_item-QuantityInBaseUnit * wa_value-price.

        SELECT SINGLE Vlimit FROM zr_emp_master WHERE Empid = @ls_header-employee INTO @DATA(ls_emp_amt).

        SELECT SINGLE SUM( amount ) FROM zmatdoc_ret_nret WHERE Employee = @ls_header-employee GROUP BY employee INTO @DATA(ls_emp_amt_used).

        IF ( ls_emp_amt - ls_emp_amt_used ) < ls_header-amount AND ls_header-Mtype = '941'.
          APPEND VALUE  #( %tky = ls_header-%tky %is_draft = ls_header-%is_draft  ) TO failed-zz1_matdoc_details .
          APPEND  VALUE #(  %tky = ls_header-%tky
                            %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
                                                          text = |Limit Exceeded| )
                      ) TO reported-zz1_matdoc_details .
        ENDIF.
*      ENDIF.

      ENDLOOP.
    ENDLOOP.

  ENDMETHOD.

  METHOD get_emp_limit.
    READ ENTITIES OF zz1_matdoc_details IN LOCAL MODE
    ENTITY zz1_matdoc_details
    ALL FIELDS WITH CORRESPONDING  #( keys )
    RESULT DATA(lt_header).

    CHECK keys[ 1 ]-%is_draft = '01'.

    LOOP AT lt_header INTO DATA(ls_header).


      SELECT SINGLE * FROM zz1_i_employe_limit WHERE empid = @ls_header-employee INTO @DATA(ls_emp_limt).

      IF sy-subrc = 0 AND zbp_z1_matdoc_details=>gv_limit <> 'X'.

        zbp_z1_matdoc_details=>gv_limit = 'X'.

        MODIFY ENTITIES OF zz1_matdoc_details IN LOCAL MODE
        ENTITY zz1_matdoc_details
        UPDATE FIELDS ( Limit ConsumedLimit RemainingLimit )
        WITH VALUE #(  ( %is_draft = ls_header-%is_draft
                                                   %tky = ls_header-%tky
                                                   Limit = ls_emp_limt-AmountLimit
                                                   ConsumedLimit = ls_emp_limt-consumed_amont
                                                   RemainingLimit = ls_emp_limt-AmountLimit - ls_emp_limt-consumed_amont
                                                   HideMatdocItem = COND #( WHEN ls_emp_limt-AmountLimit <= ls_emp_limt-consumed_amont THEN 'X' )
                         %control = VALUE #( Limit = if_abap_behv=>mk-on ConsumedLimit  = if_abap_behv=>mk-on RemainingLimit  = if_abap_behv=>mk-on
                                             HideMatdocItem  = if_abap_behv=>mk-on )  ) ).
      ENDIF.

    ENDLOOP.

  ENDMETHOD.

  METHOD precheck_create.
    LOOP AT entities INTO DATA(ls_entities).
      IF ls_entities-Mtype = '951' AND ls_entities-kostl IS INITIAL.

        APPEND VALUE  #( %cid = ls_entities-%cid %is_draft = ls_entities-%is_draft  ) TO failed-zz1_matdoc_details.
        APPEND  VALUE #(  %cid = ls_entities-%cid
                                         %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
                                                                       text = |Cost center is mandatory for movement type 951| )

            ) TO reported-zz1_matdoc_details .
      ENDIF.
    ENDLOOP.
  ENDMETHOD.

ENDCLASS.

CLASS lsc_ZZ1_MATDOC_DETAILS DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS adjust_numbers REDEFINITION.

    METHODS save_modified REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_ZZ1_MATDOC_DETAILS IMPLEMENTATION.

  METHOD adjust_numbers.
  ENDMETHOD.

  METHOD save_modified.

    CHECK zbp_z1_matdoc_details=>gt_mapped IS NOT INITIAL.
    LOOP AT zbp_z1_matdoc_details=>gt_mapped-materialdocument ASSIGNING FIELD-SYMBOL(<fs_matdoc>).
      CONVERT KEY OF I_MaterialDocumentTP FROM <fs_matdoc>-%pid TO DATA(ls_billingdocument).


      zbp_z1_matdoc_details=>gs_matdoc-matdoc = ls_billingdocument-MaterialDocument.
      zbp_z1_matdoc_details=>gs_matdoc-mjahr  = ls_billingdocument-MaterialDocumentYear.

      MODIFY zmatdoc_ret_nret FROM  @(  zbp_z1_matdoc_details=>gs_matdoc ).

"""""""""""""""""""""""""added by zipl trupti
  data(lv_matdoc) = ls_billingdocument-MaterialDocument.
          APPEND VALUE #(
        %msg = new_message_with_text(
                   severity = if_abap_behv_message=>severity-success
                   text = |Material Document { lv_matdoc } created successfully|
                )
      ) TO reported-zz1_matdoc_details.

"""""""""""""""""""""""""""""""""""""
    ENDLOOP.

  ENDMETHOD.

  METHOD cleanup_finalize.
  ENDMETHOD.

ENDCLASS.
