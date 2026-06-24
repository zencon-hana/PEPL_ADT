CLASS lhc_BinMatodcPost DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR BinMatodcPost RESULT result.

    METHODS create_madoc FOR MODIFY
      IMPORTING keys FOR ACTION BinMatodcPost~create_madoc RESULT result.
    METHODS create_madoc_return FOR MODIFY
      IMPORTING keys FOR ACTION BinMatodcPost~create_madoc_return RESULT result.
    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR BinMatodcPost RESULT result.
    METHODS precheck_create_madoc_return FOR PRECHECK
      IMPORTING keys FOR ACTION binmatodcpost~create_madoc_return.
    METHODS precheck_create_madoc FOR PRECHECK
      IMPORTING keys FOR ACTION binmatodcpost~create_madoc.

ENDCLASS.

CLASS lhc_BinMatodcPost IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD create_madoc.
** Data Declration
    DATA lt_matdocitem TYPE TABLE FOR CREATE i_materialdocumenttp\_materialdocumentitem.
    DATA lt_matdocheader TYPE TABLE FOR CREATE i_materialdocumenttp.
** Read Selected Entity

    READ ENTITIES OF zr_bin_track_matdoc IN LOCAL MODE
    ENTITY BinMatodcPost ALL FIELDS WITH CORRESPONDING #( keys )
    RESULT DATA(lt_DATA).

   clear zbp_r_bin_track_matdoc=>gt_bin_matdoc.

    LOOP AT lt_DATA INTO DATA(lg_matdocitem) GROUP BY ( customer = lg_matdocitem-Customer ).

      APPEND INITIAL LINE TO lt_matdocitem.
      ASSIGN lt_matdocitem[ 1 ] TO FIELD-SYMBOL(<ls_matdocitem>).
      <ls_matdocitem>-%cid_ref = lg_matdocitem-Customer.

*    select
*    single *
*      from I_Customer
*      where customer = @lg_matdocitem-Customer
*      into @data(wa_cust)
*      .

     select single customer,
                   TaxNumber3
       from I_Customer
       where customer = @lg_matdocitem-Customer
       into @data(wa_cust).

      DATA(lv_posnr) = |0000|.

      LOOP AT GROUP lg_matdocitem INTO DATA(ls_matdocitem).
        lv_posnr = lv_posnr + 10.

        APPEND  VALUE #(     %cid                           = |{ ls_matdocitem-Customer }{ lv_posnr }|
                                                            plant                          = ls_matdocitem-Plant
                                                            material                       = ls_matdocitem-packingmaterial
                                                            Customer                       = ls_matdocitem-ShipToParty
                                                            materialdocumentline           = lv_posnr
                                                            goodsmovementtype              = '621'
                                                            storagelocation                = ls_matdocitem-PackagingMatStoLocation
                                                            QuantityInEntryUnit             = CONV #( ls_matdocitem-PackingMaterialRequired )
                                                            EntryUnit                       = ls_matdocitem-BinQuantityUnit
                                                            YY1_vehno1_MMI                   = ls_matdocitem-VehicleNumber
                                                            yy1_supplier_no_mmi             = ls_matdocitem-customer
                                                            yy1_vname_mmi                   = ls_matdocitem-customername
                                                            yy1_vend_gstin_mmi             = wa_cust-TaxNumber3


                                                                  %control-materialdocumentline  = if_abap_behv=>mk-on
                                                                  %control-plant                 = if_abap_behv=>mk-on
                                                                  %control-material              = if_abap_behv=>mk-on
                                                                  %control-goodsmovementtype     = if_abap_behv=>mk-on
                                                                  %control-storagelocation       = if_abap_behv=>mk-on
                                                                  %control-Customer              = if_abap_behv=>mk-on
                                                                  %control-QuantityInEntryUnit    = if_abap_behv=>mk-on
                                                                  %control-EntryUnit      = if_abap_behv=>mk-on
                                                                  %control-yy1_vehno_mmi   = if_abap_behv=>mk-on
                                                                  %control-yy1_supplier_no_mmi   = if_abap_behv=>mk-on
                                                                  %control-yy1_vname_mmi   = if_abap_behv=>mk-on
                                                                  %control-yy1_vend_gstin_mmi    = if_abap_behv=>mk-on
                                                              ) to <ls_matdocitem>-%target .



      APPEND  VALUE #(  Billingdocument = ls_matdocitem-BillingDocument
                        Billingdocumentitem = ls_matdocitem-BillingDocumentitem
                        materialdocument  = lg_matdocitem-Customer
                        matdocquan   = ls_matdocitem-PackingMaterialRequired
                        matdocquanunit = ls_matdocitem-BinQuantityUnit
                        fgmaterial = ls_matdocitem-Material
                        packmaterial = ls_matdocitem-PackingMaterial )  TO zbp_r_bin_track_matdoc=>gt_bin_matdoc.

      ENDLOOP.

      MODIFY ENTITIES OF i_materialdocumenttp
      ENTITY MaterialDocument
      CREATE FROM VALUE #( ( %cid = lg_matdocitem-Customer
                              goodsmovementcode = '06'
                              materialdocumentheadertext = lg_matdocitem-BillingDocument
                              postingdate = cl_abap_context_info=>get_system_date( )
                              documentdate = cl_abap_context_info=>get_system_date( )

                              %control-goodsmovementcode = if_abap_behv=>mk-on
                              %control-materialdocumentheadertext = if_abap_behv=>mk-on
                              %control-postingdate = if_abap_behv=>mk-on
                              %control-documentdate = if_abap_behv=>mk-on ) )
      ENTITY MaterialDocument
      CREATE BY \_MaterialDocumentItem
      FROM lt_matdocitem
      MAPPED DATA(ls_create_mapped)
      FAILED DATA(ls_create_failed)
      REPORTED DATA(ls_create_reported).

    ENDLOOP.


    IF ls_create_failed IS INITIAL.
      zbp_r_bin_track_matdoc=>gt_mapped =  ls_create_mapped .
    ENDIF.

    READ ENTITIES OF zr_bin_track_matdoc IN LOCAL MODE
    ENTITY BinMatodcPost ALL FIELDS WITH CORRESPONDING #( keys )
    RESULT DATA(lt_result).

    result = VALUE #( FOR ls_result IN lt_result ( %key = ls_result-%key
                                                   %param = CORRESPONDING #( ls_result ) ) ).

  ENDMETHOD.

  METHOD create_madoc_return.
** Data Declration
    DATA lt_matdocitem TYPE TABLE FOR CREATE i_materialdocumenttp\_materialdocumentitem.
    DATA lt_matdocheader TYPE TABLE FOR CREATE i_materialdocumenttp.
** Read Selected Entity

    READ ENTITIES OF zr_bin_track_matdoc IN LOCAL MODE
    ENTITY BinMatodcPost ALL FIELDS WITH CORRESPONDING #( keys )
    RESULT DATA(lt_DATA).


   clear zbp_r_bin_track_matdoc=>gt_bin_matdoc.

    LOOP AT lt_DATA INTO DATA(lg_matdocitem) GROUP BY ( customer = lg_matdocitem-Customer ).

      APPEND INITIAL LINE TO lt_matdocitem.
      ASSIGN lt_matdocitem[ 1 ] TO FIELD-SYMBOL(<ls_matdocitem>).
      <ls_matdocitem>-%cid_ref = lg_matdocitem-Customer.



    DATA(lv_posnr) = |0000|.

      LOOP AT GROUP lg_matdocitem INTO DATA(ls_matdocitem).
        lv_posnr = lv_posnr + 10.

        APPEND  VALUE #(     %cid                           = |CID_ITM_001{ lv_posnr }|
                                                            plant                          = ls_matdocitem-Plant
                                                            material                       = ls_matdocitem-packingmaterial
                                                            Customer                       = ls_matdocitem-ShipToParty
                                                            materialdocumentline           = lv_posnr
                                                            goodsmovementtype              = '622'
                                                            storagelocation                = ls_matdocitem-PackagingMatStoLocation
                                                            QuantityInEntryUnit             = CONV #( keys[ 1 ]-%param-ReturnQuan )
                                                            EntryUnit                       = ls_matdocitem-BinQuantityUnit
                                                            YY1_vehno_MMI                  = ls_matdocitem-VehicleNumber



                                                                  %control-materialdocumentline  = if_abap_behv=>mk-on
                                                                  %control-plant                 = if_abap_behv=>mk-on
                                                                  %control-material              = if_abap_behv=>mk-on
                                                                  %control-goodsmovementtype     = if_abap_behv=>mk-on
                                                                  %control-storagelocation       = if_abap_behv=>mk-on
                                                                  %control-Customer              = if_abap_behv=>mk-on
                                                                  %control-QuantityInEntryUnit   = if_abap_behv=>mk-on
                                                                  %control-EntryUnit             = if_abap_behv=>mk-on
                                                                  %control-yy1_supplier_no_mmi   = if_abap_behv=>mk-on

                                                              )  TO  <ls_matdocitem>-%target .



        APPEND  VALUE #(  Billingdocument = ls_matdocitem-BillingDocument
                          Billingdocumentitem = ls_matdocitem-BillingDocumentitem
                        materialdocument  = lg_matdocitem-Customer
                          referencmatdoc = ls_matdocitem-MaterialDocument
                          materialdocumentyear = ls_matdocitem-MaterialDocumentyear
                          matdocquan   = keys[ 1 ]-%param-ReturnQuan
                          matdocquanunit = ls_matdocitem-BinQuantityUnit
                          fgmaterial = ls_matdocitem-Material
                          packmaterial = ls_matdocitem-PackingMaterial )  TO zbp_r_bin_track_matdoc=>gt_bin_matdoc.

      ENDLOOP.

      MODIFY ENTITIES OF i_materialdocumenttp
       ENTITY MaterialDocument
       CREATE FROM VALUE #( ( %cid = lg_matdocitem-Customer
                               goodsmovementcode = '06'
                               postingdate = cl_abap_context_info=>get_system_date( )
                               documentdate = cl_abap_context_info=>get_system_date( )

                               %control-goodsmovementcode = if_abap_behv=>mk-on
                               %control-postingdate = if_abap_behv=>mk-on
                               %control-documentdate = if_abap_behv=>mk-on ) )
       ENTITY MaterialDocument
       CREATE BY \_MaterialDocumentItem
       FROM lt_matdocitem
       MAPPED DATA(ls_create_mapped)
       FAILED DATA(ls_create_failed)
       REPORTED DATA(ls_create_reported).

      IF ls_create_failed IS INITIAL.
        zbp_r_bin_track_matdoc=>gt_mapped = ls_create_mapped.
      ENDIF.

    ENDLOOP.

    READ ENTITIES OF zr_bin_track_matdoc IN LOCAL MODE
    ENTITY BinMatodcPost ALL FIELDS WITH CORRESPONDING #( keys )
    RESULT DATA(lt_result).

    result = VALUE #( FOR ls_result IN lt_result ( %key = ls_result-%key
                                                   %param = CORRESPONDING #( ls_result ) ) ).
  ENDMETHOD.

  METHOD get_instance_features.
    READ ENTITIES OF zr_bin_track_matdoc IN LOCAL MODE
    ENTITY BinMatodcPost ALL FIELDS WITH CORRESPONDING #( keys )
    RESULT DATA(lt_DATA).

    result = VALUE #( FOR ls_data IN lt_data ( %tky = ls_data-%tky
                                               %action-create_madoc = COND #( WHEN ls_data-MaterialDocument IS INITIAL THEN if_abap_behv=>fc-o-enabled
                                                                              ELSE if_abap_behv=>fc-o-disabled )
                                               %action-create_madoc_return = COND #( WHEN ls_data-MaterialDocument IS INITIAL THEN if_abap_behv=>fc-o-disabled
                                                                                     WHEN ls_data-ReturnRemainingQuan = 0 then if_abap_behv=>fc-o-disabled
                                                                              ELSE if_abap_behv=>fc-o-enabled  )  ) ).

  ENDMETHOD.



  METHOD precheck_create_madoc_return.

    READ ENTITIES OF zr_bin_track_matdoc IN LOCAL MODE
    ENTITY BinMatodcPost ALL FIELDS WITH CORRESPONDING #( keys )
    RESULT DATA(lt_DATA).


    LOOP AT lt_data INTO DATA(ls_data).
      IF  keys[ 1 ]-%param-ReturnQuan  > ls_data-ReturnRemainingQuan  OR
       keys[ 1 ]-%param-ReturnQuan  > ls_data-PackingMaterialRequired .

        APPEND VALUE #( %tky = ls_data-%tky ) TO failed-binmatodcpost.
        APPEND VALUE #( %tky = ls_data-%tky
                        %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
                                                      text = 'No Quantity left to return' )
                       ) TO reported-binmatodcpost.

      ENDIF.

    ENDLOOP.

  ENDMETHOD.

  METHOD precheck_create_madoc.
    READ ENTITIES OF zr_bin_track_matdoc IN LOCAL MODE
    ENTITY BinMatodcPost ALL FIELDS WITH CORRESPONDING #( keys )
    RESULT DATA(lt_DATA).

    DELETE ADJACENT DUPLICATES FROM lt_data COMPARING Customer.

    IF lines( lt_data ) <> 1.

*    LOOP AT lt_data INTO DATA(ls_data).

        APPEND VALUE #( %tky = lt_data[ 1 ]-%tky ) TO failed-binmatodcpost.
        APPEND VALUE #( %tky = lt_data[ 1 ]-%tky
                        %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
                                                      text = 'Only One Customer Allowed at a time' )
                       ) TO reported-binmatodcpost.


*    ENDLOOP.
    ENDIF.

  ENDMETHOD.

ENDCLASS.

CLASS lsc_ZR_BIN_TRACK_MATDOC DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS save_modified REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_ZR_BIN_TRACK_MATDOC IMPLEMENTATION.

  METHOD save_modified.


    LOOP AT zbp_r_bin_track_matdoc=>gt_mapped-materialdocument ASSIGNING FIELD-SYMBOL(<keys_item>).
      CONVERT KEY OF i_materialdocumenttp FROM <keys_item>-%pid
      TO DATA(ls_matdoc).

      LOOP AT zbp_r_bin_track_matdoc=>gt_bin_matdoc INTO DATA(ls_modify) WHERE materialdocument = <keys_item>-%cid.

        IF ls_modify-referencmatdoc IS INITIAL.

          MODIFY ztb_bin_matdoc FROM TABLE @( VALUE #( ( billingdocument = ls_modify-Billingdocument
                                                         billingdocumentitem = ls_modify-Billingdocumentitem
                                                         materialdocument = ls_matdoc-Materialdocument
                                                         materialdocumentyear = ls_matdoc-MaterialDocumentyear
                                                         fgmaterial  = ls_modify-Fgmaterial
                                                         packmaterial = ls_modify-packmaterial
                                                         matdocquan = ls_modify-Matdocquan
                                                         matdocquanunit = ls_modify-Matdocquanunit ) ) ).
        ELSE.
          MODIFY ztb_bin_matdoc FROM TABLE @( VALUE #( ( billingdocument  = ls_modify-Billingdocument
                                                         billingdocumentitem  = ls_modify-Billingdocumentitem
                                                         materialdocument     = ls_matdoc-Materialdocument
                                                         materialdocumentyear = ls_matdoc-MaterialDocumentyear
                                                         fgmaterial  = ls_modify-Fgmaterial
                                                         packmaterial = ls_modify-packmaterial
                                                         referencmatdoc = ls_modify-referencmatdoc
                                                         matdocquan = ls_modify-Matdocquan
                                                         matdocquanunit = ls_modify-Matdocquanunit ) ) ).
        ENDIF.

      ENDLOOP.
    ENDLOOP.
  ENDMETHOD.

  METHOD cleanup_finalize.
  ENDMETHOD.

ENDCLASS.
