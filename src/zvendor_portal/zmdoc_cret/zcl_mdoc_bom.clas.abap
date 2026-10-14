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

*    types : ty_bom_table type d_billofmaterialexplodebomr,
*            tt_bom_table type standard table of d_billofmaterialexplodebomr with default key.

    types : begin of ty_keys,
               purord_no type ebeln,
               purord_item type ebelp,
            end of ty_keys,
            tt_keys type standard table of ty_keys with default key.

    types : begin of ty_gr_cret_tmp.
            INCLUDE TYPE ty_gr_cret.
    types : doctyp type c length 3,
            end of ty_gr_cret_tmp,
            tt_gr_cret_tmp type standard table of ty_gr_cret_tmp with empty key.

    types : begin of ty_bom_table.
            INCLUDE TYPE d_billofmaterialexplodebomr.
    types : fgmat type matnr,
            end of ty_bom_table,
            tt_bom_table type standard table of ty_bom_table with default key.

    types : tt_range_month type range of budat.

    METHODS :   recalculatebom  importing   keys        type    tt_keys_rbom
                                exporting   ep_tabl     type    tt_gr_bom
                                changing    mapped      type    tt_map_early
                                            failed      type    tt_fail_early
                                            reported    TYPE    tt_rept_early.

   CLASS-METHODS :  get_bom importing ip_data type tt_gr_cret_tmp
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
    data : ls_keys type ty_keys,
           lt_keys type tt_keys,
           ls_key_param type ty_gr_cret_tmp,
           lt_key_param type tt_gr_cret_tmp.

    if keys is not initial.

        select *
          from zdt_gr_cret
           for all entries in @keys
         where gate_no eq @keys-%param-gate_no
           and purord_no eq @keys-%param-purord_no
           and purord_item ne @keys-%param-purord_item
          into table @data(lt_enty).

        loop at keys into data(ls_key).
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
*               and SupplierIsSubcontractor eq 'X'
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
*                   and SupplierIsSubcontractor eq 'X'
                  into @data(ls_vend_por).
            endif.

            if ls_vend_sch is not initial.
                if ls_vend_sch-PurchasingDocumentItemCategory eq 3.
*                    data(lt_bom) = zcl_mdoc_cret=>get_bom( ip_data = CORRESPONDING #( ls_key-%param ) ip_dctyp = 'SCH' ).
*                     ls_key_param = CORRESPONDING #( ls_key-%param ).
                    ls_key_param-sap_uuid               = ls_key-%param-sap_uuid.
                    ls_key_param-gate_no                = ls_key-%param-gate_no.
                    ls_key_param-mdn_no                 = ls_key-%param-mdn_no.
                    ls_key_param-gate_cret_at           = ls_key-%param-gate_cret_at.
                    ls_key_param-created_by             = ls_key-%param-created_by.
                    ls_key_param-display_by             = ls_key-%param-display_by.
                    ls_key_param-created_at             = ls_key-%param-created_at.
                    ls_key_param-vendor_no              = ls_key-%param-vendor_no.
                    ls_key_param-material               = ls_key-%param-bm_material.
                    ls_key_param-mat_grp                = ls_key-%param-mat_grp.
                    ls_key_param-item_cat               = ls_key-%param-item_cat.
                    ls_key_param-batch                  = ls_key-%param-batch.
                    ls_key_param-purord_no              = ls_key-%param-purord_no.
                    ls_key_param-purord_item            = ls_key-%param-purord_item.
                    ls_key_param-comp_code              = ls_key-%param-comp_code.
                    ls_key_param-plant                  = ls_key-%param-plant.
                    ls_key_param-str_loc                = ls_key-%param-str_loc.
                    ls_key_param-sch_open_qty           = ls_key-%param-sch_open_qty.
                    ls_key_param-actual_qty             = ls_key-%param-actual_qty.
                    ls_key_param-quantity               = ls_key-%param-quantity.
                    ls_key_param-unit                   = ls_key-%param-unit.
                    ls_key_param-qty_alt_unit           = ls_key-%param-qty_alt_unit.
                    ls_key_param-alt_unit               = ls_key-%param-alt_unit.
                    ls_key_param-factor                 = ls_key-%param-factor.
                    ls_key_param-del_note_qty           = ls_key-%param-del_note_qty.
                    ls_key_param-del_note_unit          = ls_key-%param-del_note_unit.
                    ls_key_param-net_amount             = ls_key-%param-net_amount.
                    ls_key_param-qty_per                = ls_key-%param-qty_per.
                    ls_key_param-total_amount           = ls_key-%param-total_amount.
                    ls_key_param-dir_ind                = ls_key-%param-dir_ind.
                    ls_key_param-mat_text               = ls_key-%param-mat_text.
                    ls_key_param-vend_inv_no            = ls_key-%param-vend_inv_no.
                    ls_key_param-vend_inv_date          = ls_key-%param-vend_inv_date.
                    ls_key_param-vehicle_no             = ls_key-%param-vehicle_no.
                    ls_key_param-matdoc_no              = ls_key-%param-matdoc_no.
                    ls_key_param-matdoc_yr              = ls_key-%param-matdoc_yr.
                    ls_key_param-cust_mat_code          = ls_key-%param-cust_mat_code.
                    ls_key_param-vend_name              = ls_key-%param-vend_name.
                    ls_key_param-stat_ind               = ls_key-%param-stat_ind.
                    ls_key_param-reason_code            = ls_key-%param-reason_code.
                    ls_key_param-matdoc_item            = ls_key-%param-matdoc_item.
                    ls_key_param-category               = ls_key-%param-category.
                    ls_key_param-conf_id                = ls_key-%param-conf_id.
                    ls_key_param-last_changed_by        = ls_key-%param-last_changed_by.
                    ls_key_param-local_last_changed_at  = ls_key-%param-local_last_changed_at.
                    ls_key_param-last_changed_at        = ls_key-%param-last_changed_at.
                    ls_key_param-doctyp = 'SCH'.

                     append : ls_key_param to lt_key_param.
                      clear : ls_key_param.
                endif.
            elseif ls_vend_por is not initial.
                if ls_vend_por-PurchaseOrderItemCategory eq 3.
*                    lt_bom = zcl_mdoc_cret=>get_bom( ip_data = CORRESPONDING #( ls_key-%param ) ip_dctyp = 'POR' ).
*                     ls_key_param = CORRESPONDING #( ls_key-%param ).
                    ls_key_param-sap_uuid               = ls_key-%param-sap_uuid.
                    ls_key_param-gate_no                = ls_key-%param-gate_no.
                    ls_key_param-mdn_no                 = ls_key-%param-mdn_no.
                    ls_key_param-gate_cret_at           = ls_key-%param-gate_cret_at.
                    ls_key_param-created_by             = ls_key-%param-created_by.
                    ls_key_param-display_by             = ls_key-%param-display_by.
                    ls_key_param-created_at             = ls_key-%param-created_at.
                    ls_key_param-vendor_no              = ls_key-%param-vendor_no.
                    ls_key_param-material               = ls_key-%param-bm_material.
                    ls_key_param-mat_grp                = ls_key-%param-mat_grp.
                    ls_key_param-item_cat               = ls_key-%param-item_cat.
                    ls_key_param-batch                  = ls_key-%param-batch.
                    ls_key_param-purord_no              = ls_key-%param-purord_no.
                    ls_key_param-purord_item            = ls_key-%param-purord_item.
                    ls_key_param-comp_code              = ls_key-%param-comp_code.
                    ls_key_param-plant                  = ls_key-%param-plant.
                    ls_key_param-str_loc                = ls_key-%param-str_loc.
                    ls_key_param-sch_open_qty           = ls_key-%param-sch_open_qty.
                    ls_key_param-actual_qty             = ls_key-%param-actual_qty.
                    ls_key_param-quantity               = ls_key-%param-quantity.
                    ls_key_param-unit                   = ls_key-%param-unit.
                    ls_key_param-qty_alt_unit           = ls_key-%param-qty_alt_unit.
                    ls_key_param-alt_unit               = ls_key-%param-alt_unit.
                    ls_key_param-factor                 = ls_key-%param-factor.
                    ls_key_param-del_note_qty           = ls_key-%param-del_note_qty.
                    ls_key_param-del_note_unit          = ls_key-%param-del_note_unit.
                    ls_key_param-net_amount             = ls_key-%param-net_amount.
                    ls_key_param-qty_per                = ls_key-%param-qty_per.
                    ls_key_param-total_amount           = ls_key-%param-total_amount.
                    ls_key_param-dir_ind                = ls_key-%param-dir_ind.
                    ls_key_param-mat_text               = ls_key-%param-mat_text.
                    ls_key_param-vend_inv_no            = ls_key-%param-vend_inv_no.
                    ls_key_param-vend_inv_date          = ls_key-%param-vend_inv_date.
                    ls_key_param-vehicle_no             = ls_key-%param-vehicle_no.
                    ls_key_param-matdoc_no              = ls_key-%param-matdoc_no.
                    ls_key_param-matdoc_yr              = ls_key-%param-matdoc_yr.
                    ls_key_param-cust_mat_code          = ls_key-%param-cust_mat_code.
                    ls_key_param-vend_name              = ls_key-%param-vend_name.
                    ls_key_param-stat_ind               = ls_key-%param-stat_ind.
                    ls_key_param-reason_code            = ls_key-%param-reason_code.
                    ls_key_param-matdoc_item            = ls_key-%param-matdoc_item.
                    ls_key_param-category               = ls_key-%param-category.
                    ls_key_param-conf_id                = ls_key-%param-conf_id.
                    ls_key_param-last_changed_by        = ls_key-%param-last_changed_by.
                    ls_key_param-local_last_changed_at  = ls_key-%param-local_last_changed_at.
                    ls_key_param-last_changed_at        = ls_key-%param-last_changed_at.
                    ls_key_param-doctyp = 'POR'.

                     append : ls_key_param to lt_key_param.
                      clear : ls_key_param.
                endif.
            endif.
            clear : ls_key, ls_vend_por, ls_vend_sch, ls_keys.
        endloop.

        if lt_key_param is not initial.
            read table lt_key_param into data(ls_doctyp) index 1.

            loop at lt_enty into data(ls_enty).
                ls_key_param-sap_uuid               = ls_enty-sap_uuid.
                ls_key_param-gate_no                = ls_enty-gate_no.
                ls_key_param-mdn_no                 = ls_enty-mdn_no.
                ls_key_param-gate_cret_at           = ls_enty-gate_cret_at.
                ls_key_param-created_by             = ls_enty-created_by.
                ls_key_param-display_by             = ls_enty-display_by.
                ls_key_param-created_at             = ls_enty-created_at.
                ls_key_param-vendor_no              = ls_enty-vendor_no.
                ls_key_param-material               = ls_enty-material.
                ls_key_param-mat_grp                = ls_enty-mat_grp.
                ls_key_param-item_cat               = ls_enty-item_cat.
                ls_key_param-batch                  = ls_enty-batch.
                ls_key_param-purord_no              = ls_enty-purord_no.
                ls_key_param-purord_item            = ls_enty-purord_item.
                ls_key_param-comp_code              = ls_enty-comp_code.
                ls_key_param-plant                  = ls_enty-plant.
                ls_key_param-str_loc                = ls_enty-str_loc.
                ls_key_param-sch_open_qty           = ls_enty-sch_open_qty.
                ls_key_param-actual_qty             = ls_enty-actual_qty.
                ls_key_param-quantity               = ls_enty-quantity.
                ls_key_param-unit                   = ls_enty-unit.
                ls_key_param-qty_alt_unit           = ls_enty-qty_alt_unit.
                ls_key_param-alt_unit               = ls_enty-alt_unit.
                ls_key_param-factor                 = ls_enty-factor.
                ls_key_param-del_note_qty           = ls_enty-del_note_qty.
                ls_key_param-del_note_unit          = ls_enty-del_note_unit.
                ls_key_param-net_amount             = ls_enty-net_amount.
                ls_key_param-qty_per                = ls_enty-qty_per.
                ls_key_param-total_amount           = ls_enty-total_amount.
                ls_key_param-dir_ind                = ls_enty-dir_ind.
                ls_key_param-mat_text               = ls_enty-mat_text.
                ls_key_param-vend_inv_no            = ls_enty-vend_inv_no.
                ls_key_param-vend_inv_date          = ls_enty-vend_inv_date.
                ls_key_param-vehicle_no             = ls_enty-vehicle_no.
                ls_key_param-matdoc_no              = ls_enty-matdoc_no.
                ls_key_param-matdoc_yr              = ls_enty-matdoc_yr.
                ls_key_param-cust_mat_code          = ls_enty-cust_mat_code.
                ls_key_param-vend_name              = ls_enty-vend_name.
                ls_key_param-stat_ind               = ls_enty-stat_ind.
                ls_key_param-reason_code            = ls_enty-reason_code.
                ls_key_param-matdoc_item            = ls_enty-matdoc_item.
                ls_key_param-category               = ls_enty-category.
                ls_key_param-conf_id                = ls_enty-conf_id.
                ls_key_param-last_changed_by        = ls_enty-last_changed_by.
                ls_key_param-local_last_changed_at  = ls_enty-local_last_changed_at.
                ls_key_param-last_changed_at        = ls_enty-last_changed_at.
                ls_key_param-doctyp = ls_doctyp-doctyp.

                 append : ls_key_param to lt_key_param.
                  clear : ls_key_param.
            endloop.


            data(lt_bom) = zcl_mdoc_cret=>get_bom( ip_data = lt_key_param ).
        endif.

        if lt_bom is not initial.
            APPEND LINES OF lt_bom to ep_tabl.
        endif.

     endif.
     free : lt_key_param, lt_bom, ls_vend_por, ls_vend_sch, lt_keys, lt_enty.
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
                ls_bom_table-BOMHdrRootMatlHierNode = ls_bom_result-Material.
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
   types : tt_por_result type table for read result i_purchaseordertp_2\\purchaseorderscheduleline\_subcontractingcomponent,
            tt_sch_result type table for read result i_schedgagrmthdrtp_2\\purschedgagrmtitmscheduleline\_schedgagrmtsubcontrgcomp.

    data : ls_por_bom type ty_gr_bom,
           lt_por_bom type tt_gr_bom,
           ls_sch_bom type ty_gr_bom,
           lt_sch_bom type tt_gr_bom,
           lt_bom_por_data type tt_bom_table,
           lt_bom_sch_data type tt_bom_table,
           lt_bom_data type tt_bom_table,
           ls_dat_inpt type ty_gr_cret_tmp,
           lt_dat_inpt type tt_gr_cret_tmp,
           ls_bom_inpt type ty_bom_input,
           lt_bom_inpt type standard table of ty_bom_input with default key,
           lt_por_result_tmp type tt_por_result,
           lt_por_result type tt_por_result,
           lt_sch_result_tmp type tt_sch_result,
           lt_sch_result type tt_sch_result.

    data : lv_bquan type menge_d,
           lv_blqty type menge_d,
           lv_cnqty type menge_d.

    lt_dat_inpt = CORRESPONDING #( ip_data ).

    if lt_dat_inpt is not initial.
        loop at lt_dat_inpt into ls_dat_inpt.
            case ls_dat_inpt-doctyp.
                WHEN 'POR'.
                    ls_bom_inpt-fgmat = ls_dat_inpt-material.
                    ls_bom_inpt-plant = ls_dat_inpt-plant.

                    lt_bom_por_data = zcl_mdoc_cret=>get_bom_data( ip_data = ls_bom_inpt ).

                    if lt_bom_por_data is not initial.
                        APPEND LINES OF lt_bom_por_data to lt_bom_data.
                    endif.

                    select *
                      from I_PurOrdScheduleLineAPI01"#EC CI_ALL_FIELDS_NEEDED
                     where PurchaseOrder eq @ls_dat_inpt-purord_no
                       and PurchaseOrderItem eq @ls_dat_inpt-purord_item
                      into table @data(lt_p_schl).

                    if lt_p_schl is not initial.
                        sort lt_p_schl by PurchaseOrder ASCENDING PurchaseOrderItem ASCENDING PurchaseOrderScheduleLine DESCENDING.
                        delete ADJACENT DUPLICATES FROM lt_p_schl COMPARING PurchaseOrder PurchaseOrderItem.
                        read table lt_p_schl into data(ls_p_schl) index 1.

                        READ ENTITIES OF I_PurchaseOrderTP_2 ##EML_IN_LOOP_OK
                        ENTITY PurchaseOrderScheduleLine
                        BY \_SubcontractingComponent
                        ALL FIELDS WITH VALUE #( ( %key-PurchaseOrder = ls_dat_inpt-purord_no
                                                   %key-PurchaseOrderItem = ls_dat_inpt-purord_item
                                                   %key-ScheduleLine = ls_p_schl-PurchaseOrderScheduleLine ) )

                        LINK DATA(lt_por_result_lnk)
                        RESULT lt_por_result_tmp
                        FAILED DATA(lt_por_failed)
                        REPORTED DATA(lt_por_reported).

                        if lt_por_result_tmp is not initial.
                            APPEND LINES OF lt_por_result_tmp to lt_por_result.
                        endif.
                    endif.

                    free : lt_por_result_tmp, lt_por_failed, lt_por_reported, lt_p_schl, lt_bom_por_data.
                WHEN 'SCH'.

                    data(lt_date) = zcl_mdoc_bom=>get_month_dates( ip_sydate =  cl_abap_context_info=>get_system_date( ) ).

                    ls_bom_inpt-fgmat = ls_dat_inpt-material.
                    ls_bom_inpt-plant = ls_dat_inpt-plant.

                    lt_bom_sch_data = zcl_mdoc_cret=>get_bom_data( ip_data = ls_bom_inpt ).

                    if lt_bom_sch_data is not initial.
                        APPEND LINES of lt_bom_sch_data to lt_bom_data.
                    endif.

                    select *
                      from I_SchedglineApi01
*                       for all entries in @lt_resb
                     where SchedulingAgreement eq @ls_dat_inpt-purord_no "lt_resb-PurchasingDocument
                       and SchedulingAgreementItem eq @ls_dat_inpt-purord_item "lt_retsb-PurchasingDocumentItem
*                       and ScheduleLineDeliveryDate in @lt_date
                      into table @data(lt_s_schl).

                    if lt_s_schl is not initial.
                        sort lt_s_schl by SchedulingAgreement SchedulingAgreementItem ScheduleLineDeliveryDate DESCENDING.
                        delete ADJACENT DUPLICATES FROM lt_s_schl COMPARING SchedulingAgreement SchedulingAgreementItem.

                        read table lt_s_schl into data(ls_s_schl) index 1.

                         READ ENTITIES OF I_SchedgAgrmtHdrTP_2 ##EML_IN_LOOP_OK
                         ENTITY PurSchedgAgrmtItmScheduleLine
                         BY \_SchedgAgrmtSubcontrgComp
                         ALL FIELDS WITH VALUE #( ( %key-SchedulingAgreement = ls_dat_inpt-purord_no
                                                    %key-SchedulingAgreementItem = ls_dat_inpt-purord_item
                                                    %key-ScheduleLine = ls_s_schl-ScheduleLine ) )
                         RESULT lt_sch_result_tmp
                         FAILED DATA(lt_sch_failed)
                         REPORTED DATA(lt_sch_reported).

                         if lt_sch_result_tmp is not initial.
                            APPEND LINES OF lt_sch_result_tmp to lt_sch_result.
                         endif.
                    endif.

                    free : lt_sch_result_tmp, lt_sch_failed, lt_sch_reported, lt_s_schl, lt_bom_sch_data.
            endcase.
            clear : ls_dat_inpt.
        endloop.

        if lt_por_result is not initial.
            select *
              from zi_mdoc_batch_stock
               for all entries in @lt_por_result
             where Material eq @lt_por_result-Material
               and Plant eq @lt_por_result-Plant
               and Supplier is not initial
               and Batch is not initial
               and TotalStock gt 0
              into table @data(lt_chrg).

            select *
              from zi_mdoc_stock
               for all entries in @lt_por_result
             where Material eq @lt_por_result-Material
               and Plant eq @lt_por_result-Plant
               and Supplier is not initial
              into table @data(lt_chrg_total).

            sort lt_chrg by Material ASCENDING Plant ASCENDING StorageLocation ASCENDING batch ASCENDING.
            sort lt_chrg_total by Material ASCENDING Plant ASCENDING StorageLocation ASCENDING.


            loop at lt_por_result into data(ls_por_result).
                read table lt_dat_inpt into ls_dat_inpt with key doctyp = 'POR'
                                                                 purord_no = ls_por_result-PurchaseOrder
                                                                 purord_item = ls_por_result-PurchaseOrderItem
                                                                 plant = ls_por_result-Plant.
                read table lt_bom_data into data(ls_bom_data) with key BillOfMaterialComponent = ls_por_result-Material
                                                                       BOMHdrRootMatlHierNode = ls_dat_inpt-material.

                if ls_bom_data is not initial.
                    lv_bquan = ls_dat_inpt-actual_qty * ls_bom_data-ComponentQuantityInCompUoM. "ls_bom_data-BillOfMaterialItemQuantity.

                    if lt_chrg is not initial.
                        if lv_bquan gt 0.
                            lv_blqty = lv_bquan.
                            loop at lt_chrg into data(ls_chrg) where Material = ls_por_result-Material
                                                                 and Supplier = ls_dat_inpt-vendor_no.
                                if lv_blqty gt 0 and ls_chrg-TotalStock gt 0.
                                    ls_por_bom-sap_uuid = zcl_mdoc_cret=>get_uuid( ).
                                    ls_por_bom-material = ls_por_result-Material.
                                    ls_por_bom-mat_text = zcl_mdoc_bom=>get_mat_text( ip_matnr = ls_por_bom-material ).
                                    ls_por_bom-fg_uuid = ls_dat_inpt-sap_uuid.
                                    ls_por_bom-fgmaterial = ls_dat_inpt-material.
                                    ls_por_bom-fg_mat_text = ls_dat_inpt-mat_text.
                                    ls_por_bom-batch = ls_chrg-Batch.
                                    ls_por_bom-bom_qty = COND #( WHEN lv_blqty lt ls_chrg-TotalStock THEN lv_blqty
                                                                 ELSE ls_chrg-TotalStock ).
                                    ls_por_bom-bom_unit = ls_chrg-MaterialBaseUnit. "ls_por_result-EntryUnit.
                                    ls_por_bom-gate_no = ls_dat_inpt-gate_no.
                                    ls_por_bom-plant  = ls_chrg-Plant.
                                    ls_por_bom-str_loc = ls_dat_inpt-str_loc. "ls_por_result-StorageLocation.
                                    ls_por_bom-purord_no = ls_dat_inpt-purord_no.
                                    ls_por_bom-purord_item = ls_dat_inpt-purord_item.
                                    ls_por_bom-vendor_no = ls_dat_inpt-vendor_no.
                                    ls_por_bom-created_by = cl_abap_context_info=>get_user_technical_name( ).
                                    ls_por_bom-display_by = cl_abap_context_info=>get_user_technical_name( ).
                                    GET TIME STAMP FIELD ls_por_bom-created_at.

                                    lv_cnqty = lv_cnqty + ls_por_bom-bom_qty.
                                    lv_blqty = lv_blqty - ls_por_bom-bom_qty.
                                    ls_chrg-TotalStock = ls_chrg-TotalStock - ls_por_bom-bom_qty.

                                    append : ls_por_bom to lt_por_bom.
                                    modify : lt_chrg from ls_chrg.
                                     clear : ls_por_bom, ls_chrg.
                                    if lv_blqty eq 0.
                                        exit.
                                    endif.
                                endif.
                            endloop.
                        elseif lv_bquan lt 0.
                            ls_por_bom-sap_uuid = zcl_mdoc_cret=>get_uuid( ).
                            ls_por_bom-material = ls_por_result-Material.
                            ls_por_bom-mat_text = zcl_mdoc_bom=>get_mat_text( ip_matnr = ls_por_bom-material ).
                            ls_por_bom-fg_uuid = ls_dat_inpt-sap_uuid.
                            ls_por_bom-fgmaterial = ls_dat_inpt-material.
                            ls_por_bom-fg_mat_text = ls_dat_inpt-mat_text.
                            ls_por_bom-bom_qty = lv_bquan.
                            ls_por_bom-bom_unit = zcl_mdoc_cret=>get_unit( ip_unit = ls_bom_data-BillOfMaterialItemUnit ). "ls_por_result-EntryUnit.
                            ls_por_bom-gate_no = ls_dat_inpt-gate_no.
                            ls_por_bom-plant  = ls_dat_inpt-Plant.
                            ls_por_bom-str_loc = ls_dat_inpt-str_loc. "ls_por_result-StorageLocation.
*                            ls_por_bom-purord_no = ip_data-purord_no.
*                            ls_por_bom-purord_item = ip_data-purord_item.
                            ls_por_bom-vendor_no = ls_dat_inpt-vendor_no.
                            ls_por_bom-created_by = cl_abap_context_info=>get_user_technical_name( ).
                            ls_por_bom-display_by = cl_abap_context_info=>get_user_technical_name( ).
                            GET TIME STAMP FIELD ls_por_bom-created_at.

                            append : ls_por_bom to lt_por_bom.
                             clear : ls_por_bom.
                        endif.
                    endif.
                endif.
                clear : ls_por_result, ls_dat_inpt, lv_blqty, ls_bom_data.
            endloop.

            if lt_por_bom is not initial.
                rt_tabl = CORRESPONDING #( lt_por_bom ).
            endif.
        endif.

        if lt_sch_result is not initial.
            select *
              from ZI_MDOC_BATCH_STOCK
               for all entries in @lt_sch_result
             where Material eq @lt_sch_result-Material
               and Plant eq @lt_sch_result-Plant
               and Supplier is not initial
               and Batch is not initial
               and TotalStock gt 0
              into table @lt_chrg.

            select *
              from ZI_MDOC_STOCK
               for all entries in @lt_sch_result
             where Material eq @lt_sch_result-Material
               and Plant eq @lt_sch_result-Plant
               and Supplier is not initial
              into table @lt_chrg_total.

            sort lt_chrg by Material ASCENDING Plant ASCENDING StorageLocation ASCENDING batch ASCENDING.
            sort lt_chrg_total by Material ASCENDING Plant ASCENDING StorageLocation ASCENDING.

            loop at lt_sch_result into data(ls_sch_result).
                read table lt_dat_inpt into ls_dat_inpt with key doctyp = 'SCH'
                                                                 purord_no = ls_sch_result-SchedulingAgreement
                                                                 purord_item = ls_sch_result-SchedulingAgreementItem
                                                                 plant = ls_sch_result-Plant.
                read table lt_bom_data into ls_bom_data with key BillOfMaterialComponent = ls_sch_result-Material
                                                                 BOMHdrRootMatlHierNode = ls_dat_inpt-material.
                lv_bquan = ls_dat_inpt-actual_qty * ls_bom_data-ComponentQuantityInCompUoM. "ls_bom_data-BillOfMaterialItemQuantity.
                if lt_chrg is not initial.
                    if lv_bquan gt 0.
                        lv_blqty = lv_bquan.
                        loop at lt_chrg into ls_chrg where Material = ls_sch_result-Material
                                                       and Supplier = ls_dat_inpt-vendor_no.

                            if lv_blqty gt 0 and ls_chrg-TotalStock gt 0.
                                ls_sch_bom-sap_uuid = zcl_mdoc_cret=>get_uuid( ).
                                ls_sch_bom-material = ls_sch_result-Material.
                                ls_sch_bom-mat_text = zcl_mdoc_bom=>get_mat_text( ip_matnr = ls_sch_bom-material ).
                                ls_sch_bom-fg_uuid = ls_dat_inpt-sap_uuid.
                                ls_sch_bom-fgmaterial = ls_dat_inpt-material.
                                ls_sch_bom-fg_mat_text = ls_dat_inpt-mat_text.
                                ls_sch_bom-batch = ls_chrg-Batch.
                                ls_sch_bom-bom_qty = COND #( WHEN lv_blqty lt ls_chrg-TotalStock THEN lv_blqty
                                                             ELSE ls_chrg-TotalStock ).
                                ls_sch_bom-bom_unit = zcl_mdoc_cret=>get_unit( ip_unit = ls_chrg-MaterialBaseUnit ). "ls_sch_result-EntryUnit.
                                ls_sch_bom-gate_no = ls_dat_inpt-gate_no.
                                ls_sch_bom-plant  = ls_chrg-Plant.
                                ls_sch_bom-str_loc = ls_dat_inpt-str_loc. "ls_sch_result-StorageLocation.
                                ls_sch_bom-purord_no = ls_dat_inpt-purord_no.
                                ls_sch_bom-purord_item = ls_dat_inpt-purord_item.
                                ls_sch_bom-vendor_no = ls_dat_inpt-vendor_no.
                                ls_sch_bom-created_by = cl_abap_context_info=>get_user_technical_name( ).
                                ls_sch_bom-display_by = cl_abap_context_info=>get_user_technical_name( ).
                                GET TIME STAMP FIELD ls_sch_bom-created_at.

                                lv_cnqty = lv_cnqty + ls_por_bom-bom_qty.

                                lv_blqty = lv_blqty - ls_sch_bom-bom_qty.

                                ls_chrg-TotalStock = ls_chrg-TotalStock - ls_sch_bom-bom_qty.

                                append : ls_sch_bom to lt_sch_bom.
                                modify : lt_chrg from ls_chrg.
                                 clear : ls_chrg, ls_sch_bom.

                                if lv_blqty eq 0.
                                    exit.
                                endif.
                            endif.
                        endloop.
                    elseif lv_bquan lt 0.
                        ls_sch_bom-sap_uuid = zcl_mdoc_cret=>get_uuid( ).
                        ls_sch_bom-material = ls_sch_result-Material.
                        ls_sch_bom-mat_text = zcl_mdoc_bom=>get_mat_text( ip_matnr = ls_sch_bom-material ).
                        ls_sch_bom-fg_uuid = ls_dat_inpt-sap_uuid.
                        ls_sch_bom-fgmaterial = ls_dat_inpt-material.
                        ls_sch_bom-fg_mat_text = ls_dat_inpt-mat_text.
                        ls_sch_bom-bom_qty = COND #( WHEN lv_bquan lt 0 THEN lv_bquan ).
                        ls_sch_bom-bom_unit = zcl_mdoc_cret=>get_unit( ip_unit =  ls_bom_data-BillOfMaterialItemUnit ). "ls_sch_result-EntryUnit.
                        ls_sch_bom-gate_no = ls_dat_inpt-gate_no.
                        ls_sch_bom-plant  = ls_chrg-Plant.
                        ls_sch_bom-str_loc = ls_dat_inpt-str_loc. "ls_sch_result-StorageLocation.
*                        ls_sch_bom-purord_no = ls_dat_inpt-purord_no.
*                        ls_sch_bom-purord_item = ls_dat_inpt-purord_item.
                        ls_sch_bom-vendor_no = ls_dat_inpt-vendor_no.
                        ls_sch_bom-created_by = cl_abap_context_info=>get_user_technical_name( ).
                        ls_sch_bom-display_by = cl_abap_context_info=>get_user_technical_name( ).
                        GET TIME STAMP FIELD ls_sch_bom-created_at.

                        append : ls_sch_bom to lt_sch_bom.
                         clear : ls_sch_bom.
                    endif.
                endif.
                clear : ls_sch_result, ls_dat_inpt, lv_blqty, ls_bom_data.
            endloop.

            if lt_sch_bom is not initial.
                rt_tabl = CORRESPONDING #( lt_sch_bom ).
            endif.
        endif.

        free : lt_por_result, lt_chrg, lt_chrg_total, lt_dat_inpt, lt_bom_data,
               lt_sch_result, lv_bquan, lv_cnqty.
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
