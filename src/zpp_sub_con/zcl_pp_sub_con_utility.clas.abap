CLASS zcl_pp_sub_con_utility DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    INTERFACES if_abap_parallel.

    TYPES: BEGIN OF tys_material_doc,
             mblnr TYPE mblnr,
             mjahr TYPE mjahr,
           END OF tys_material_doc.

    TYPES: tyt_sub_con_po       TYPE TABLE FOR READ RESULT zc_pp_sub_con_po,
           tys_sub_con_po       TYPE LINE OF tyt_sub_con_po,
           tyt_material_comp    TYPE TABLE FOR READ RESULT zi_pp_sub_con_mat_comp,
           tys_material_comp    TYPE LINE OF tyt_material_comp,
           tys_keys             TYPE TABLE FOR ACTION IMPORT zi_pp_sub_con_mat_comp~createdocs,
           tys_ematdoc_reported TYPE RESPONSE FOR REPORTED EARLY i_materialdocumenttp,
           tys_lmatdoc_reported TYPE RESPONSE FOR REPORTED LATE i_materialdocumenttp,
           tys_ebill_reported   TYPE RESPONSE FOR REPORTED EARLY i_billingdocumenttp,
           tys_lbill_reported   TYPE RESPONSE FOR REPORTED LATE i_billingdocumenttp.

    DATA: mt_sub_con_po             TYPE tyt_sub_con_po,
          mt_material_comp          TYPE tyt_material_comp,
          ms_keys                   TYPE tys_keys,
          ms_parameters             TYPE zrk_a_sub_con_po,
          mt_pp_sub_con_po_reported TYPE RESPONSE FOR REPORTED EARLY zc_pp_sub_con_po.

    METHODS : constructor IMPORTING it_sub_con_po    TYPE tyt_sub_con_po
                                    it_material_comp TYPE tyt_material_comp
                                    is_keys          TYPE tys_keys
                                    is_parameters    TYPE zrk_a_sub_con_po.
  PROTECTED SECTION.
  PRIVATE SECTION.
    METHODS:
      do_541_movement IMPORTING is_sub_con_po       TYPE tys_sub_con_po
*                                it_sub_con_po       TYPE tyt_sub_con_po
                      RETURNING VALUE(rs_matdoc_no) TYPE tys_material_doc,
      build_sub_con IMPORTING is_sub_con_po TYPE tys_sub_con_po
                              is_matdoc_no  TYPE tys_material_doc,

      prepare_ematdoc_reported
        IMPORTING is_sub_con_po      TYPE tys_sub_con_po
                  is_reported_modify TYPE tys_ematdoc_reported,

      prepare_lmatdoc_reported
        IMPORTING is_sub_con_po      TYPE tys_sub_con_po
                  is_reported_modify TYPE tys_lmatdoc_reported,

      prepare_ebilling_reported
        IMPORTING is_sub_con_po      TYPE tys_sub_con_po
                  is_reported_modify TYPE tys_ebill_reported,

      prepare_lbilling_reported
        IMPORTING is_sub_con_po      TYPE tys_sub_con_po
                  is_reported_modify TYPE tys_lbill_reported.

ENDCLASS.



CLASS ZCL_PP_SUB_CON_UTILITY IMPLEMENTATION.


  METHOD build_sub_con.
    DATA: lt_items    TYPE TABLE FOR ACTION IMPORT i_billingdocumenttp~CreateFromExternalData,
          lv_supplier TYPE n LENGTH 10.
    CHECK is_matdoc_no IS NOT INITIAL.

    SELECT MaterialDocumentYear,
           MaterialDocument,
           MaterialDocumentItem,
           CompanyCodeCurrency,
           plant,
           Material,
           Supplier,
           quantityinbaseunit
 FROM I_MaterialDocumentItem_2
    WHERE MaterialDocument = @is_matdoc_no-mblnr
      AND MaterialDocumentYear = @is_matdoc_no-mjahr
      AND InventorySpecialStockType = 'O'
    INTO TABLE @DATA(lt_matdocitem).

    lt_items =  VALUE #( ( %cid = is_matdoc_no-mblnr
                           %param = VALUE #( referencelogicalsystem = zif_cons_var=>log_sys_dev
                           _billabledocument = VALUE #( ( referencedocument = is_matdoc_no-mblnr
                           _item = VALUE #( FOR ls_matdoc IN lt_matdocitem
                                            ( referencedocumentitem = ls_matdoc-MaterialDocumentItem
                                                salesdocumenttype = 'TA' "'EOX1'
                                                salesdocumentitemcategory = 'TAN' "'CIX5'
                                                billingdocumenttype = 'JSN' "'CIX5'
                                                salesorganization = '1100'  "ls_matdoc-CompanyCode
                                                distributionchannel = '50'
                                                division = '23'
                                                transactioncurrency = ls_matdoc-CompanyCodeCurrency
                                                plant = ls_matdoc-plant
                                                product = ls_matdoc-Material
                                                soldtoparty = |{ ls_matdoc-Supplier ALPHA = OUT }|
                                                billingrequestedquantity = ls_matdoc-quantityinbaseunit
                                                billingrequestedquantityunit = ls_matdoc-quantityinbaseunit
                                                %control = VALUE #( referencedocumentitem = if_abap_behv=>mk-on
                                                                    salesdocumenttype = if_abap_behv=>mk-on
                                                                    salesdocumentitemcategory = if_abap_behv=>mk-on
                                                                    billingdocumenttype = if_abap_behv=>mk-on
                                                                    salesorganization = if_abap_behv=>mk-on
                                                                    distributionchannel = if_abap_behv=>mk-on
                                                                    division = if_abap_behv=>mk-on
                                                                    transactioncurrency = if_abap_behv=>mk-on
                                                                    product = if_abap_behv=>mk-on
                                                                    plant = if_abap_behv=>mk-on
                                                                    soldtoparty = if_abap_behv=>mk-on
                                                                    billingrequestedquantity = if_abap_behv=>mk-on
                                                                    billingrequestedquantityunit = if_abap_behv=>mk-on ) ) )
                         %control = VALUE #( referencedocument = if_abap_behv=>mk-on
                         _item = if_abap_behv=>mk-on ) ) )
                         %control = VALUE #( referencelogicalsystem = if_abap_behv=>mk-on
                                             _billabledocument = if_abap_behv=>mk-on ) ) ) ).

    MODIFY ENTITIES OF i_billingdocumenttp
    ENTITY billingdocument
    EXECUTE createfromexternaldata "AUTO FILL CID WITH  lt_items
    FROM lt_items
    MAPPED DATA(ls_mapped_modify)
    FAILED DATA(ls_failed_modify)
    REPORTED DATA(ls_reported_modify).
    IF ls_failed_modify IS NOT INITIAL.
      prepare_ebilling_reported( is_sub_con_po = is_sub_con_po  is_reported_modify = ls_reported_modify ).
    ELSE.
      COMMIT ENTITIES BEGIN
       RESPONSE OF I_BillingDocumentTP
       FAILED DATA(ls_failed_commit)
       REPORTED DATA(ls_reported_commit).
      IF ls_failed_commit IS INITIAL.
        CONVERT KEY OF I_BillingDocumentTP FROM ls_mapped_modify-billingdocument[ 1 ]-%pid TO DATA(ls_billingdocument).
      ENDIF.
      COMMIT ENTITIES END.
      prepare_lbilling_reported( is_sub_con_po = is_sub_con_po  is_reported_modify = ls_reported_commit ).
    ENDIF.

  ENDMETHOD.


  METHOD constructor.
    mt_sub_con_po = it_sub_con_po.
    mt_material_comp = it_material_comp.
    ms_keys = is_keys.
    ms_parameters = is_parameters.
  ENDMETHOD.


  METHOD do_541_movement.
    DATA: lt_matdocitem       TYPE TABLE FOR CREATE i_materialdocumenttp\_materialdocumentitem,
          lv_itemno           TYPE I_MaterialDocumentItemTP-MaterialDocumentLine,
          lv_headertxt        TYPE string,
          lt_zsubcon_mat_comp TYPE TABLE OF zsubcon_mat_comp,
          lv_pqty             type menge_d,
          lv_rem_qty          type menge_d,
          lv_grqty            TYPE menge_d.

    if mt_material_comp is not initial.
*        select *             "#EC CI_ALL_FIELDS_NEEDED
*        from I_MaterialStock_2
*        for ALL entries in @mt_material_comp
*        where material                  = @mt_material_comp-BillOfMaterialComponent
*          and Plant                     = @mt_material_comp-Plant
*          and StorageLocation           = @mt_material_comp-StorageLocation
*          and InventoryStockType        =  '01'
*          and InventorySpecialStockType = ''
*          and Supplier is initial
*          and batch is not initial
*          and MatlWrhsStkQtyInMatlBaseUnit gt 0
*          into table @data(lt_batch).

            select *
              from I_StockQuantityCurrentValue_2( P_DISPLAYCURRENCY = 'INR' )"#EC CI_ALL_FIELDS_NEEDED
              for ALL entries in @mt_material_comp
             where Product eq @mt_material_comp-BillOfMaterialComponent
               and Plant eq @mt_material_comp-Plant
               and StorageLocation eq @mt_material_comp-StorageLocation
               and batch is not initial
               and Supplier eq ''
               and InventoryStockType eq '01'
               and ValuationAreaType eq '1'
               and MatlWrhsStkQtyInMatlBaseUnit gt 0
              into table @data(lt_batch).

    endif.
    sort lt_batch ASCENDING by product plant storageLocation Batch .




    CONCATENATE ms_parameters-vehicle_no '|' ms_parameters-transporter_name INTO lv_headertxt .

    APPEND INITIAL LINE TO lt_matdocitem ASSIGNING FIELD-SYMBOL(<ls_matdocitem>).
    <ls_matdocitem>-%cid_ref = 'CID_001'.
    LOOP AT mt_material_comp ASSIGNING FIELD-SYMBOL(<ls_material_comp>)
    WHERE PurchaseOrder = is_sub_con_po-PurchaseOrder
*      AND PurchaseOrderItem = is_sub_con_po-PurchaseOrderItem
*      AND Material = is_sub_con_po-Material
      AND PostQuantity IS NOT INITIAL.

        lv_pqty = <ls_material_comp>-PostQuantity.
     loop at lt_batch into data(ls_batch) where Product          = <ls_material_comp>-BillOfMaterialComponent
                                            and Plant            = <ls_material_comp>-Plant
                                            and StorageLocation  = <ls_material_comp>-StorageLocation.

      IF lv_pqty <= 0.
        EXIT.
      ENDIF.

      IF ls_batch-MatlWrhsStkQtyInMatlBaseUnit >= lv_pqty.
        lv_grqty = lv_pqty.
        lv_pqty = 0.
      ELSE.
        lv_grqty = ls_batch-MatlWrhsStkQtyInMatlBaseUnit.
        lv_pqty = lv_pqty - lv_grqty.
      ENDIF.

      lv_itemno += 10.
      APPEND VALUE #(  %cid = lv_itemno
                                            materialdocumentline           = lv_itemno
                                            supplier                       = is_sub_con_po-Supplier
                                            plant                          = <ls_material_comp>-Plant
                                            material                       = <ls_material_comp>-BillOfMaterialComponent
                                            GoodsMovementType              = '541'
                                            storagelocation                = <ls_material_comp>-StorageLocation
                                            QuantityInEntryUnit            = lv_grqty "<ls_material_comp>-PostQuantity
                                            entryunit                      = <ls_material_comp>-PurchaseOrderQuantityUnit
                                            quantityinbaseunit             = <ls_material_comp>-PostQuantity
                                            materialbaseunit               = <ls_material_comp>-PurchaseOrderQuantityUnit
*                                            inventoryspecialstocktype      = 'O'
                                            materialdocumentitemtext       = <ls_material_comp>-MatdocItemtext
                                            purchaseorder                  = <ls_material_comp>-PurchaseOrder
                                            batch                          = ls_batch-batch
*                                            purchaseorderitem              = <ls_material_comp>-PurchaseOrderItem
                                            YY1_vehno_MMI                  = ms_parameters-vehicle_no
                                            yy1_ztnam_mmi                  = ms_parameters-transporter_name
                                            yy1_zlrno_mmi                  = ms_parameters-lr_number
*                                          CostCenter                     = COND #( WHEN ls_matdocheader-Mtype <> '941' THEN ls_matdocheader-kostl )
*                                          YY1_item_rate_MMI              = wa_val-Price
*                                          yy1_hsn_code_mmi               = wa_hsn-ConsumptionTaxCtrlCode
*                                          YY1_vend_gstin_MMI             = wa_supl-TaxNumber3
*                                          yy1_maktx_mmi                  = wa_maktx-ProductName
*                                          yy1_vname_mmi                  = wa_supl-suppliername
*                                          yy1_supplier_no_mmi            = wa_supl-supplier

                                            %control-materialdocumentline   = cl_abap_behv=>flag_changed
                                            %control-supplier               = cl_abap_behv=>flag_changed
                                            %control-plant                  = cl_abap_behv=>flag_changed
                                            %control-material               = cl_abap_behv=>flag_changed
                                            %control-GoodsMovementType      = cl_abap_behv=>flag_changed
                                            %control-storagelocation        = cl_abap_behv=>flag_changed
                                            %control-QuantityInEntryUnit    = cl_abap_behv=>flag_changed
                                            %control-entryunit              = cl_abap_behv=>flag_changed
                                            %control-quantityinbaseunit     = cl_abap_behv=>flag_changed
                                            %control-materialbaseunit       = cl_abap_behv=>flag_changed
*                                            %control-inventoryspecialstocktype = cl_abap_behv=>flag_changed
                                            %control-materialdocumentitemtext = cl_abap_behv=>flag_changed
                                            %control-purchaseorder          = cl_abap_behv=>flag_changed
*                                            %control-purchaseorderitem      = cl_abap_behv=>flag_changed
                                            %control-batch                  = cl_abap_behv=>flag_changed
                                            %control-YY1_vehno_MMI          = cl_abap_behv=>flag_changed
                                            %control-yy1_ztnam_mmi          = cl_abap_behv=>flag_changed
                                            %control-yy1_zlrno_mmi          = cl_abap_behv=>flag_changed  ) TO <ls_matdocitem>-%target.
      APPEND VALUE #( purchaseorder           =  <ls_material_comp>-PurchaseOrder
*                      purchaseorderitem       =  <ls_material_comp>-PurchaseOrderItem
*                      material                =  <ls_material_comp>-Material
                      billofmaterialcomponent =  <ls_material_comp>-BillOfMaterialComponent ) TO lt_zsubcon_mat_comp.


    clear : ls_batch.
    ENDLOOP.
   endloop.


    MODIFY ENTITIES OF i_materialdocumenttp
     ENTITY MaterialDocument
     CREATE FROM VALUE #( ( %cid = 'CID_001'
                             goodsmovementcode = '04'
                             postingdate = cl_abap_context_info=>get_system_date( )
                             documentdate = cl_abap_context_info=>get_system_date( )
                             MaterialDocumentHeaderText = lv_headertxt
                             ReferenceDocument = ms_parameters-remark
                             VersionForPrintingSlip = '3'

                             %control-goodsmovementcode = cl_abap_behv=>flag_changed
                             %control-postingdate = cl_abap_behv=>flag_changed
                             %control-documentdate = cl_abap_behv=>flag_changed
                             %control-MaterialDocumentHeaderText = cl_abap_behv=>flag_changed
                             %control-ReferenceDocument = cl_abap_behv=>flag_changed
                             %control-VersionForPrintingSlip = cl_abap_behv=>flag_changed ) )
     ENTITY MaterialDocument
     CREATE BY \_MaterialDocumentItem
     FROM lt_matdocitem
     MAPPED DATA(ls_create_mapped)
     FAILED DATA(ls_create_failed)
     REPORTED DATA(ls_create_reported).
    IF ls_create_failed IS NOT INITIAL.
      prepare_ematdoc_reported( is_sub_con_po = is_sub_con_po  is_reported_modify = ls_create_reported ).
    ELSE.
      COMMIT ENTITIES BEGIN
     RESPONSE OF i_materialdocumenttp
      FAILED DATA(ls_commit_failed)
      REPORTED DATA(ls_commit_reported).
      IF ls_commit_failed IS INITIAL.
        CONVERT KEY OF i_materialdocumenttp FROM ls_create_mapped-materialdocument[ 1 ]-%pid TO DATA(ls_matdoc_key).
        rs_matdoc_no = VALUE #( mblnr = ls_matdoc_key-MaterialDocument
                                mjahr = ls_matdoc_key-MaterialDocumentYear ).

        LOOP AT lt_zsubcon_mat_comp ASSIGNING FIELD-SYMBOL(<ls_zsubcon_mat_comp>).
          UPDATE zsubcon_mat_comp SET post_quantity = 0
             WHERE purchaseorder           =  @<ls_zsubcon_mat_comp>-PurchaseOrder
*               AND purchaseorderitem       =  @<ls_zsubcon_mat_comp>-PurchaseOrderItem
*               AND material                =  @<ls_zsubcon_mat_comp>-Material
               AND billofmaterialcomponent =  @<ls_zsubcon_mat_comp>-BillOfMaterialComponent.
        ENDLOOP.
      ENDIF.
*      LOOP AT ls_create_mapped-materialdocument ASSIGNING FIELD-SYMBOL(<keys_header>).
**        CONVERT KEY OF i_materialdocumentTp FROM <keys_header>-%pid TO DATA(ls_matdoc_key).
*      CONVERT KEY OF i_materialdocumentTp FROM <keys_header>-%pid TO <keys_header>-%key.
**      CONVERT KEY OF I_OutboundDeliveryTP FROM ls_mapped-outbounddelivery[ 1 ]-%pid TO DATA(ls_final_key).
*      ENDLOOP.
      COMMIT ENTITIES END.
      prepare_lmatdoc_reported( is_sub_con_po = is_sub_con_po  is_reported_modify = ls_commit_reported ).


    ENDIF.
  ENDMETHOD.


  METHOD if_abap_parallel~do.
    DATA: lt_sub_con_po             TYPE tyt_sub_con_po.

*    LOOP AT mt_sub_con_po ASSIGNING FIELD-SYMBOL(<ls_mat_comp>)
*    GROUP BY ( purchaseorder = <ls_mat_comp>-PurchaseOrder
*                   size = GROUP SIZE
*                   index = GROUP INDEX )
*        ASCENDING
*        REFERENCE INTO DATA(lo_po_components).
*      CLEAR lt_sub_con_po[].
*      LOOP AT GROUP lo_po_components ASSIGNING FIELD-SYMBOL(<ls_po_components>).
*        APPEND <ls_po_components> TO lt_sub_con_po.
*      ENDLOOP.
*      DATA(ls_matdoc_no) = do_541_movement( is_sub_con_po = lt_sub_con_po[ 1 ]  it_sub_con_po = lt_sub_con_po ).
**      build_sub_con( is_sub_con_po = <ls_mat_comp> is_matdoc_no = ls_matdoc_no ).
*    ENDLOOP.
    LOOP AT mt_sub_con_po ASSIGNING FIELD-SYMBOL(<ls_mat_comp>).
      DATA(ls_matdoc_no) = do_541_movement( is_sub_con_po = <ls_mat_comp> ).
*      build_sub_con( is_sub_con_po = <ls_mat_comp> is_matdoc_no = ls_matdoc_no ).
    ENDLOOP.
  ENDMETHOD.


  METHOD prepare_ebilling_reported.
    mt_pp_sub_con_po_reported-zc_pp_sub_con_po = VALUE #( BASE mt_pp_sub_con_po_reported-zc_pp_sub_con_po
                                                        FOR ls_billingdocument IN is_reported_modify-billingdocument
                                                         ( %cid = is_sub_con_po-PurchaseOrder
                                                           PurchaseOrder = is_sub_con_po-PurchaseOrder
*                                                           PurchaseOrderItem = is_sub_con_po-PurchaseOrderItem
*                                                           Material = is_sub_con_po-Material
                                                           %msg                 = ls_billingdocument-%msg ) ).
*                                                             %action-createsuccessordocs = if_abap_behv=>mk-on
    mt_pp_sub_con_po_reported-zc_pp_sub_con_po = VALUE #( BASE mt_pp_sub_con_po_reported-zc_pp_sub_con_po
                                                          FOR ls_billingdocumentitem IN is_reported_modify-billingdocumentitem
                                                           ( %cid               = is_sub_con_po-PurchaseOrder
                                                             PurchaseOrder      = is_sub_con_po-PurchaseOrder
*                                                             PurchaseOrderItem  = is_sub_con_po-PurchaseOrderItem
*                                                             Material           = is_sub_con_po-Material
                                                             %msg               = ls_billingdocumentitem-%msg ) ).
  ENDMETHOD.


  METHOD prepare_ematdoc_reported.
    mt_pp_sub_con_po_reported-zc_pp_sub_con_po = VALUE #( BASE mt_pp_sub_con_po_reported-zc_pp_sub_con_po
                                                        FOR ls_matdoc IN is_reported_modify-materialdocument
                                                         ( %cid = is_sub_con_po-PurchaseOrder
                                                           %key = VALUE #( PurchaseOrder = is_sub_con_po-PurchaseOrder )
*                                                                           PurchaseOrderItem = is_sub_con_po-PurchaseOrderItem
*                                                                           Material = is_sub_con_po-Material  )
                                                           PurchaseOrder = is_sub_con_po-PurchaseOrder
*                                                           PurchaseOrderItem = is_sub_con_po-PurchaseOrderItem
*                                                           Material = is_sub_con_po-Material
                                                           %msg                 = ls_matdoc-%msg ) ).
*                                                             %action-createsuccessordocs = if_abap_behv=>mk-on
    mt_pp_sub_con_po_reported-zc_pp_sub_con_po = VALUE #( BASE mt_pp_sub_con_po_reported-zc_pp_sub_con_po
                                                            FOR ls_ls_matdocitem IN is_reported_modify-materialdocumentitem
                                                             ( %cid               = is_sub_con_po-PurchaseOrder
                                                               %key = VALUE #( PurchaseOrder = is_sub_con_po-PurchaseOrder )
*                                                                               PurchaseOrderItem = is_sub_con_po-PurchaseOrderItem
*                                                                               Material = is_sub_con_po-Material )
                                                               PurchaseOrder      = is_sub_con_po-PurchaseOrder
*                                                               PurchaseOrderItem  = is_sub_con_po-PurchaseOrderItem
*                                                               Material           = is_sub_con_po-Material
                                                               %msg               = ls_ls_matdocitem-%msg ) ).
  ENDMETHOD.


  METHOD prepare_lbilling_reported.
    mt_pp_sub_con_po_reported-zc_pp_sub_con_po = VALUE #( BASE mt_pp_sub_con_po_reported-zc_pp_sub_con_po
                                                        FOR ls_billingdocument IN is_reported_modify-billingdocument
                                                         ( %cid = is_sub_con_po-PurchaseOrder
                                                           PurchaseOrder = is_sub_con_po-PurchaseOrder
*                                                           PurchaseOrderItem = is_sub_con_po-PurchaseOrderItem
*                                                           Material = is_sub_con_po-Material
                                                           %msg                 = ls_billingdocument-%msg ) ).
*                                                             %action-createsuccessordocs = if_abap_behv=>mk-on
    mt_pp_sub_con_po_reported-zc_pp_sub_con_po = VALUE #( BASE mt_pp_sub_con_po_reported-zc_pp_sub_con_po
                                                          FOR ls_billingdocumentitem IN is_reported_modify-billingdocumentitem
                                                           ( %cid               = is_sub_con_po-PurchaseOrder
                                                             PurchaseOrder      = is_sub_con_po-PurchaseOrder
*                                                             PurchaseOrderItem  = is_sub_con_po-PurchaseOrderItem
*                                                             Material           = is_sub_con_po-Material
                                                             %msg               = ls_billingdocumentitem-%msg ) ).
  ENDMETHOD.


  METHOD prepare_lmatdoc_reported.
    mt_pp_sub_con_po_reported-zc_pp_sub_con_po = VALUE #( BASE mt_pp_sub_con_po_reported-zc_pp_sub_con_po
                                                        FOR ls_matdoc IN is_reported_modify-materialdocument
                                                         ( %cid = is_sub_con_po-PurchaseOrder
                                                           PurchaseOrder = is_sub_con_po-PurchaseOrder
*                                                           PurchaseOrderItem = is_sub_con_po-PurchaseOrderItem
*                                                           Material = is_sub_con_po-Material
                                                           %msg                 = ls_matdoc-%msg ) ).
*                                                             %action-createsuccessordocs = if_abap_behv=>mk-on
    mt_pp_sub_con_po_reported-zc_pp_sub_con_po = VALUE #( BASE mt_pp_sub_con_po_reported-zc_pp_sub_con_po
                                                          FOR ls_ls_matdocitem IN is_reported_modify-materialdocumentitem
                                                           ( %cid               = is_sub_con_po-PurchaseOrder
                                                             PurchaseOrder      = is_sub_con_po-PurchaseOrder
*                                                             PurchaseOrderItem  = is_sub_con_po-PurchaseOrderItem
*                                                             Material           = is_sub_con_po-Material
                                                             %msg               = ls_ls_matdocitem-%msg ) ).




  ENDMETHOD.
ENDCLASS.
