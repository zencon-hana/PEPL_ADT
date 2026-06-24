CLASS zcl_mdoc_bom DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    TYPES : tt_map_early type response for mapped early zi_mdoc_bom,
            tt_fail_early type response for failed early zi_mdoc_bom,
            tt_rept_early type response for reported early zi_mdoc_bom.

    TYPES : tt_keys_rbom type table for action import zi_mdoc_bom~recalculatebom.

    TYPES : ty_gr_cret type zdt_gr_cret,
            ty_gr_bom type zdt_gr_bom,
            tt_gr_bom type standard table of zdt_gr_bom with default key.

    TYPES : ty_matnr type c length 18,
            ty_werks type c length 4,
            ty_lifnr type c length 10,
            ty_dctyp type c length 3.

    types : begin of ty_bom_input,
                fgmat type matnr,
                plant type werks_d,
            end of ty_bom_input.

    types : ty_bom_table type d_billofmaterialexplodebomr,
            tt_bom_table type standard table of d_billofmaterialexplodebomr with default key.

    types : tt_range_month type range of budat.

    METHODS :   recalculatebom  importing   keys        type    tt_keys_rbom
                                exporting   ep_tabl     type    tt_gr_bom
                                changing    mapped      type    tt_map_early
                                            failed      type    tt_fail_early
                                            reported    TYPE    tt_rept_early.

   CLASS-METHODS :  get_bom importing ip_data type ty_gr_cret
                                      ip_dctyp type ty_dctyp optional
                            returning value(rt_tabl) type tt_gr_bom,
                    get_bom_data importing ip_data type ty_bom_input
                                returning value(rt_data) type tt_bom_table.
    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
    CLASS-METHODS : get_month_dates importing ip_sydate type d
                                    returning value(rt_date) type tt_range_month,
                    get_mat_text importing ip_matnr type ty_matnr
                                 returning value(rt_text) type txz01.
ENDCLASS.



CLASS ZCL_MDOC_BOM IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
  ENDMETHOD.


  METHOD recalculatebom.
    types : begin of ty_keys,
               purord_no type ebeln,
               purord_item type ebelp,
            end of ty_keys,
            tt_keys type standard table of ty_keys with default key.

    data : ls_keys type ty_keys,
           lt_keys type tt_keys.

    if keys is not initial.

        read table keys into data(ls_key) index 1.

        ls_keys-purord_no = ls_key-%param-purord_no.
        ls_keys-purord_item = ls_key-%param-purord_item.

        select
        single SchedulingAgreement,
               SchedulingAgreementItem,
               Subcontractor,
               SupplierIsSubcontractor,
               PurchasingDocumentItemCategory
          from I_SchedgAgrmtItmTP_2
         where SchedulingAgreement eq @ls_keys-purord_no
           and SchedulingAgreementItem eq @ls_keys-purord_item
*           and SupplierIsSubcontractor eq 'X'
          into @data(ls_vend_sch).

        if ls_vend_sch is initial.
            select
            single PurchaseOrder,
                   PurchaseOrderItem,
                   Subcontractor,
                   SupplierIsSubcontractor,
                   PurchaseOrderItemCategory
              from I_PurchaseOrderItemAPI01
             where PurchaseOrder eq @ls_keys-purord_no
               and PurchaseOrderItem eq @ls_keys-purord_item
*               and SupplierIsSubcontractor eq 'X'
              into @data(ls_vend_por).
        endif.

        if ls_vend_sch is not initial.
            if ls_vend_sch-PurchasingDocumentItemCategory eq 3.
                data(lt_bom) = zcl_mdoc_cret=>get_bom( ip_data = CORRESPONDING #( ls_key-%param ) ip_dctyp = 'SCH' ).
            endif.
        elseif ls_vend_por is not initial.
            if ls_vend_por-PurchaseOrderItemCategory eq 3.
                lt_bom = zcl_mdoc_cret=>get_bom( ip_data = CORRESPONDING #( ls_key-%param ) ip_dctyp = 'POR' ).
            endif.
        endif.

        if lt_bom is not initial.
            APPEND LINES OF lt_bom to ep_tabl.
        endif.

     endif.

  ENDMETHOD.


  METHOD get_bom_data.
 data : ls_bom_table type ty_bom_table,
           lt_bom_table type tt_bom_table.

    select
    single *
      from I_ProductionVersionTP "#EC CI_ALL_FIELDS_NEEDED
     where Material eq @ip_data-fgmat
       and Plant eq @ip_data-plant
*       and BillOfOperationsGroup is initial
      into @data(ls_pver).

    READ ENTITIES OF i_productionversiontp
    ENTITY ProductionVersion
    ALL FIELDS WITH VALUE #( (  Material = ls_pver-Material
                                Plant = ls_pver-Plant
                                ProductionVersion = ls_pver-ProductionVersion ) )
    RESULT DATA(lt_pver_result)
    FAILED DATA(lt_pver_failed)
    REPORTED DATA(lt_pver_reported).

    if lt_pver_result is not initial.
        loop at lt_pver_result into data(ls_pver_result).
            READ ENTITIES OF I_BillOfMaterialTP_2  ##EML_IN_LOOP_OK
            ENTITY BillOfMaterial
            EXECUTE ExplodeBOM
            FROM VALUE #(   (   plant                    = ls_pver_result-Plant
                                material                 = ls_pver_result-Material
                                billofmaterialvariant    = ls_pver_result-billofmaterialvariant

                                %param-bomexplosionapplication = 'PP01'
                                %param-requiredquantity        = 1
                                %param-explodebomlevelvalue    = 0
                                %param-bomexplosionismultilevel = ' ' ) )
            RESULT DATA(lt_bom_result)
            FAILED DATA(lt_bom_failed)
            REPORTED DATA(lt_bom_reported).
        endloop.

        if lt_bom_result is not initial.
            loop at lt_bom_result into data(ls_bom_result).
                ls_bom_table = CORRESPONDING #( ls_bom_result-%param ).
                append : ls_bom_table to lt_bom_table.
                 clear : ls_bom_table.
            endloop.

            if lt_bom_result is not initial.
                rt_data = CORRESPONDING #( lt_bom_table ).
            endif.
        endif.
    endif.
  ENDMETHOD.


  METHOD get_bom.
data : ls_por_bom type ty_gr_bom,
           lt_por_bom type tt_gr_bom,
           ls_sch_bom type ty_gr_bom,
           lt_sch_bom type tt_gr_bom,
           ls_bom_inpt type ty_bom_input,
           lt_bom_inpt type standard table of ty_bom_input with default key.

    data : lv_bquan type menge_d,
           lv_blqty type menge_d,
           lv_cnqty type menge_d.

    if ip_dctyp eq 'POR'.

        ls_bom_inpt-fgmat = ip_data-material.
        ls_bom_inpt-plant = ip_data-plant.

        data(lt_bom_data) = zcl_mdoc_cret=>get_bom_data( ip_data = ls_bom_inpt ).

        select *
          from I_PurOrdScheduleLineAPI01 "#EC CI_ALL_FIELDS_NEEDED
         where PurchaseOrder eq @ip_data-purord_no
           and PurchaseOrderItem eq @ip_data-purord_item
          into table @data(lt_pline).

        sort lt_pline by PurchaseOrder ASCENDING PurchaseOrderItem ASCENDING PurchaseOrderScheduleLine DESCENDING.
        delete ADJACENT DUPLICATES FROM lt_pline COMPARING PurchaseOrder PurchaseOrderItem.
        read table lt_pline into data(ls_pline) index 1.

        READ ENTITIES OF I_PurchaseOrderTP_2
        ENTITY PurchaseOrderScheduleLine
        BY \_SubcontractingComponent
        ALL FIELDS WITH VALUE #( ( %key-PurchaseOrder = ip_data-purord_no
                                   %key-PurchaseOrderItem = ip_data-purord_item
                                   %key-ScheduleLine = ls_pline-PurchaseOrderScheduleLine ) )
        RESULT DATA(lt_por_result)
        FAILED DATA(lt_por_failed)
        REPORTED DATA(lt_por_reported).

        if lt_por_result is not initial.
            select *
              from ZI_MDOC_BATCH_STOCK
               for all entries in @lt_por_result
             where Material eq @lt_por_result-Material
               and Plant eq @lt_por_result-Plant
               and Supplier eq @ip_data-vendor_no
               and Batch is not initial
               and TotalStock gt 0
              into table @data(lt_chrg).

            sort lt_chrg by Material batch ASCENDING.

            loop at lt_por_result into data(ls_por_result).
                loop at lt_bom_data into data(ls_bom_data) where BillOfMaterialComponent eq ls_por_result-Material.
                    lv_bquan = ip_data-actual_qty * ls_bom_data-ComponentQuantityInCompUoM. "ls_bom_data-BillOfMaterialItemQuantity.
                    if lt_chrg is not initial.
                        if lv_bquan gt 0.
                            lv_blqty = lv_bquan.

                            loop at lt_chrg into data(ls_chrg) where Material = ls_por_result-Material
                                                                 and Supplier = ip_data-vendor_no.
                                if lv_blqty gt 0.
                                    ls_por_bom-sap_uuid = zcl_mdoc_cret=>get_uuid( ).
                                    ls_por_bom-material = ls_por_result-Material.
                                    ls_por_bom-mat_text = zcl_mdoc_bom=>get_mat_text( ip_matnr = ls_por_bom-material ).
                                    ls_por_bom-fg_uuid = ip_data-sap_uuid.
                                    ls_por_bom-fgmaterial = ip_data-material.
                                    ls_por_bom-fg_mat_text = ip_data-mat_text.
                                    ls_por_bom-batch = ls_chrg-Batch.
                                    ls_por_bom-bom_qty = COND #( WHEN lv_blqty lt ls_chrg-TotalStock THEN lv_blqty
                                                                 ELSE ls_chrg-TotalStock ).
                                    ls_por_bom-bom_unit = ls_chrg-MaterialBaseUnit. "ls_por_result-EntryUnit.
                                    ls_por_bom-gate_no = ip_data-gate_no.
                                    ls_por_bom-plant  = ls_chrg-Plant.
                                    ls_por_bom-str_loc = ip_data-str_loc. "ls_por_result-StorageLocation.
*                                    ls_por_bom-purord_no = ip_data-purord_no.
*                                    ls_por_bom-purord_item = ip_data-purord_item.
                                    ls_por_bom-vendor_no = ip_data-vendor_no.
                                    ls_por_bom-created_by = cl_abap_context_info=>get_user_technical_name( ).
                                    ls_por_bom-display_by = cl_abap_context_info=>get_user_technical_name( ).
                                    GET TIME STAMP FIELD ls_por_bom-created_at.

                                    lv_blqty = lv_blqty - ls_por_bom-bom_qty.

                                    append : ls_por_bom to lt_por_bom.
                                     clear : ls_por_bom, ls_chrg, ls_por_result.
                                endif.
                            endloop.
                        elseif lv_bquan gt 0.
                            ls_por_bom-sap_uuid = zcl_mdoc_cret=>get_uuid( ).
                            ls_por_bom-material = ls_por_result-Material.
                            ls_por_bom-mat_text = zcl_mdoc_bom=>get_mat_text( ip_matnr = ls_por_bom-material ).
                            ls_por_bom-fg_uuid = ip_data-sap_uuid.
                            ls_por_bom-fgmaterial = ip_data-material.
                            ls_por_bom-fg_mat_text = ip_data-mat_text.
                            ls_por_bom-bom_qty = lv_bquan.
                            ls_por_bom-bom_unit = zcl_mdoc_cret=>get_unit( ip_unit = ls_bom_data-BillOfMaterialItemUnit ). "ls_por_result-EntryUnit.
                            ls_por_bom-gate_no = ip_data-gate_no.
                            ls_por_bom-plant  = ls_chrg-Plant.
                            ls_por_bom-str_loc = ip_data-str_loc. "ls_por_result-StorageLocation.
*                            ls_por_bom-purord_no = ip_data-purord_no.
*                            ls_por_bom-purord_item = ip_data-purord_item.
                            ls_por_bom-vendor_no = ip_data-vendor_no.
                            ls_por_bom-created_by = cl_abap_context_info=>get_user_technical_name( ).
                            ls_por_bom-display_by = cl_abap_context_info=>get_user_technical_name( ).
                            GET TIME STAMP FIELD ls_por_bom-created_at.

                            append : ls_por_bom to lt_por_bom.
                             clear : ls_por_bom.
                        endif.
                    endif.
                    clear : lv_bquan, lv_blqty, ls_bom_data.
                endloop.
                clear : ls_por_result.
            endloop.

            if lt_por_bom is not initial.
                rt_tabl = CORRESPONDING #( lt_por_bom ).
            endif.
        endif.

        free : lt_por_bom, lt_chrg, lt_por_result, lt_por_failed, lt_por_reported, lt_pline.
    endif.

    if ip_dctyp eq 'SCH'.
        data(lt_date) = zcl_mdoc_bom=>get_month_dates( ip_sydate =  cl_abap_context_info=>get_system_date( ) ).

        ls_bom_inpt-fgmat = ip_data-material.
        ls_bom_inpt-plant = ip_data-plant.

        lt_bom_data = zcl_mdoc_bom=>get_bom_data( ip_data = ls_bom_inpt ).

        select *
          from I_SchedglineApi01
*           for all entries in @lt_resb
         where SchedulingAgreement eq @ip_data-purord_no "lt_resb-PurchasingDocument
           and SchedulingAgreementItem eq @ip_data-purord_item "lt_retsb-PurchasingDocumentItem
*           and ScheduleLineDeliveryDate in @lt_date
          into table @data(lt_s_schl).

        if lt_s_schl is not initial.
            sort lt_s_schl by SchedulingAgreement SchedulingAgreementItem ScheduleLineDeliveryDate DESCENDING.
            delete ADJACENT DUPLICATES FROM lt_s_schl COMPARING SchedulingAgreement SchedulingAgreementItem.

            read table lt_s_schl into data(ls_s_schl) index 1.

             READ ENTITIES OF I_SchedgAgrmtHdrTP_2
             ENTITY PurSchedgAgrmtItmScheduleLine
             BY \_SchedgAgrmtSubcontrgComp
             ALL FIELDS WITH VALUE #( ( %key-SchedulingAgreement = ip_data-purord_no
                                        %key-SchedulingAgreementItem = ip_data-purord_item
                                        %key-ScheduleLine = ls_s_schl-ScheduleLine ) )
             RESULT DATA(lt_sch_result)
             FAILED DATA(lt_sch_failed)
             REPORTED DATA(lt_sch_reported).

             if lt_sch_result is not initial.
                select *
                  from ZI_MDOC_BATCH_STOCK
                   for all entries in @lt_sch_result
                 where Material eq @lt_sch_result-Material
                   and Plant eq @lt_sch_result-Plant
                   and Supplier eq @ip_data-vendor_no
                   and Batch is not initial
                   and TotalStock gt 0
                  into table @lt_chrg.

                sort lt_chrg by Material batch ASCENDING.

                loop at lt_sch_result into data(ls_sch_result).
                    loop at lt_bom_data into ls_bom_data where BillOfMaterialComponent eq ls_sch_result-Material.
                        lv_bquan = ip_data-actual_qty * ls_bom_data-ComponentQuantityInCompUoM. "ls_bom_data-BillOfMaterialItemQuantity.
                        if lt_chrg is not initial.
                            if lv_bquan gt 0.
                                lv_blqty = lv_bquan.
                                loop at lt_chrg into ls_chrg where Material = ls_bom_data-BillOfMaterialComponent
                                                               and Supplier = ip_data-vendor_no.

                                    if lv_blqty gt 0.
                                        ls_sch_bom-sap_uuid = zcl_mdoc_cret=>get_uuid( ).
                                        ls_sch_bom-material = ls_sch_result-Material.
                                        ls_sch_bom-mat_text = zcl_mdoc_bom=>get_mat_text( ip_matnr = ls_sch_bom-material ).
                                        ls_sch_bom-fg_uuid = ip_data-sap_uuid.
                                        ls_sch_bom-fgmaterial = ip_data-material.
                                        ls_sch_bom-fg_mat_text = ip_data-mat_text.
                                        ls_sch_bom-batch = ls_chrg-Batch.
                                        ls_sch_bom-bom_qty = COND #( WHEN lv_blqty lt ls_chrg-TotalStock THEN lv_blqty
                                                                     ELSE ls_chrg-TotalStock ).
                                        ls_sch_bom-bom_unit = zcl_mdoc_cret=>get_unit( ip_unit = ls_chrg-MaterialBaseUnit ). "ls_sch_result-EntryUnit.
                                        ls_sch_bom-gate_no = ip_data-gate_no.
                                        ls_sch_bom-plant  = ls_chrg-Plant.
                                        ls_sch_bom-str_loc = ip_data-str_loc. "ls_sch_result-StorageLocation.
*                                        ls_sch_bom-purord_no = ip_data-purord_no.
*                                        ls_sch_bom-purord_item = ip_data-purord_item.
                                        ls_sch_bom-vendor_no = ip_data-vendor_no.
                                        ls_sch_bom-created_by = cl_abap_context_info=>get_user_technical_name( ).
                                        ls_sch_bom-display_by = cl_abap_context_info=>get_user_technical_name( ).
                                        GET TIME STAMP FIELD ls_sch_bom-created_at.

                                        lv_blqty = lv_blqty - ls_sch_bom-bom_qty.

                                        append : ls_sch_bom to lt_sch_bom.
                                         clear : ls_chrg, ls_sch_bom.
                                    endif.
                                endloop.
                            elseif lv_bquan lt 0.
                                ls_sch_bom-sap_uuid = zcl_mdoc_cret=>get_uuid( ).
                                ls_sch_bom-material = ls_sch_result-Material.
                                ls_sch_bom-mat_text = zcl_mdoc_bom=>get_mat_text( ip_matnr = ls_sch_bom-material ).
                                ls_sch_bom-fg_uuid = ip_data-sap_uuid.
                                ls_sch_bom-fgmaterial = ip_data-material.
                                ls_sch_bom-fg_mat_text = ip_data-mat_text.
                                ls_sch_bom-bom_qty = COND #( WHEN lv_bquan lt 0 THEN lv_bquan ).
                                ls_sch_bom-bom_unit = zcl_mdoc_cret=>get_unit( ip_unit =  ls_bom_data-BillOfMaterialItemUnit ). "ls_sch_result-EntryUnit.
                                ls_sch_bom-gate_no = ip_data-gate_no.
                                ls_sch_bom-plant  = ls_chrg-Plant.
                                ls_sch_bom-str_loc = ip_data-str_loc. "ls_sch_result-StorageLocation.
                                ls_sch_bom-purord_no = ip_data-purord_no.
                                ls_sch_bom-purord_item = ip_data-purord_item.
                                ls_sch_bom-vendor_no = ip_data-vendor_no.
                                ls_sch_bom-created_by = cl_abap_context_info=>get_user_technical_name( ).
                                ls_sch_bom-display_by = cl_abap_context_info=>get_user_technical_name( ).
                                GET TIME STAMP FIELD ls_sch_bom-created_at.

                                append : ls_sch_bom to lt_sch_bom.
                                 clear : ls_sch_bom.
                            endif.
                        endif.
                        clear : lv_bquan, lv_blqty, ls_bom_data.
                    endloop.
                    clear : ls_sch_result.
                endloop.

                if lt_sch_bom is not initial.
                    rt_tabl = CORRESPONDING #( lt_sch_bom ).
                endif.
             endif.
        endif.
        free : lt_sch_bom, lt_chrg, lt_sch_result, lt_sch_failed, lt_sch_reported, lt_s_schl, lt_bom_data.
    endif.
  ENDMETHOD.


  METHOD get_mat_text.
    select
    single *
      from I_ProductDescription
     where Product eq @ip_matnr
       and Language eq 'E'
      into @data(ls_text).

    if ls_text is not initial.
        rt_text = ls_text-ProductDescription.
    endif.

    clear : ls_text.
  ENDMETHOD.


  METHOD get_month_dates.
     data : lv_first_day type d,
           lv_last_day type d.

    lv_first_day = ip_sydate.

    lv_first_day+6(2) = '01'.

    lv_last_day = lv_first_day + 31.

    lv_last_day+6(2) = '01'. "forcefully make it one.

    lv_last_day = lv_last_day - 1. "to get the last day of month.

    rt_date = VALUE #( ( sign       = 'I'
                         option     = 'BT'
                         low        = lv_first_day
                         high       = lv_last_day ) ).
  ENDMETHOD.
ENDCLASS.
