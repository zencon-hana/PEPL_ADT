CLASS zcl_pord_cret DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    types : tt_get_keys     type table for action import zi_pord_cret~getprddata,
            tt_get_pln_keys type table for action import zi_pord_cret~getplndata,
            tt_cret_keys    type table for action import zi_pord_cret~crtprdord,
            tt_cret_rslt    type table for action result zi_pord_cret~crtprdord.

    types : tt_map_cret_early type response for mapped early i_productionordertp,
            tt_cret_pln TYPE TABLE FOR CREATE I_ProductionOrderTP.

    TYPES : begin of ty_cret_map,
                mapped type tt_map_cret_early,
            end of ty_cret_map,
            tt_cret_map type standard table of ty_cret_map with default key.

    types : tt_map_early    type response for mapped early zi_pord_cret,
            tt_fail_early   type response for failed early zi_pord_cret,
            tt_resp_early   type response for reported early zi_pord_cret.

    TYPES : ty_bom_dt_item_table type zdt_pord_cr_item,
            tt_bom_dt_item_table type standard table of zdt_pord_cr_item,
            ty_bom_dt_head_table type zdt_pord_cr_head,
            tt_bom_dt_head_table type standard table of zdt_pord_cr_head,
            ty_bom_table type d_billofmaterialexplodebomr,
            tt_bom_table type standard table of d_billofmaterialexplodebomr.

    types : begin of ty_bom_input,
                fgmat type matnr,
                prdvr type verid,
                plant type werks_d,
                fquan type menge_d,
                bomvr type c length 2,
            end of ty_bom_input.

    types : begin of ty_message,
                msgid type sy-msgid,
                msgno type sy-msgno,
                msgty type sy-msgty,
                msgv1 type sy-msgv1,
                msgv2 type sy-msgv2,
                msgv3 type sy-msgv3,
                msgv4 type sy-msgv4,
                mesag type string,
            end of ty_message,
            tt_message type standard table of ty_message with default key.

    types : begin of ty_bkfls,
                stats type c length 1,
                compo type matnr,
            end of ty_bkfls,
            tt_bkfls type standard table of ty_bkfls with default key.

    types : ty_cnt type c length 1.

    class-data : ls_message type ty_message,
                 lt_message type tt_message.

    METHODS : getprddata    importing   keys            type tt_get_keys
                            exporting   ep_data_head    type tt_bom_dt_head_table
                                        ep_data_bom     type tt_bom_dt_item_table
                            changing    mapped          type tt_map_early
                                        failed          type tt_fail_early
                                        reported        type tt_resp_early,

              getplndata    importing   keys        type tt_get_pln_keys
                            exporting   ep_data_head    type tt_bom_dt_head_table
                                        ep_data_bom     type tt_bom_dt_item_table
                            changing    mapped      type tt_map_early
                                        failed      type tt_fail_early
                                        reported    type tt_resp_early,

              crtprdord     importing   keys        type tt_cret_keys
                            exporting   ep_mapp     type tt_cret_map "tt_map_cret_early
                                        ep_eror     type tt_message
                            changing    result      type tt_cret_rslt
                                        mapped      type tt_map_early
                                        failed      type tt_fail_early
                                        reported    type tt_resp_early,

              addfunc       importing   ip_mapped   type tt_map_cret_early
                                        ip_keys     type tt_cret_keys,

              pord_rels     importing   ip_mapped   type tt_map_cret_early
                                        ip_keys     type tt_cret_keys
                            exporting   ep_stat     type string
                                        ep_eror     type tt_message.

            CLASS-METHODS : time_out importing  ip_gdate type d
                                                ip_gtime type t
                            returning value(rt_flag) type string,
                            get_ord importing ip_order type aufnr
                                    returning value(rt_aufnr) type aufnr,
                            check_rwkqty importing ip_order type aufnr
                                         returning value(rt_menge) type menge_d,
                            check_bkfls importing ip_fgmat type matnr
                                                  ip_werks type werks_d optional
                                                  ip_verid type verid optional
                                                  ip_menge type menge_d optional
                                        returning value(rt_data) type tt_bkfls,
                            get_unrs_stk importing ip_matnr type matnr
                                                   ip_werks type werks_d
                                                   ip_lgort type lgort_d
                                         returning value(rt_quan) type menge_d,
                            get_ver_count importing ip_matnr type matnr
                                                    ip_plant type werks_d
                                          returning value(rt_count) type ty_cnt,
                            get_bom importing ip_data type ty_bom_input
                                    exporting ep_data type tt_bom_table
                                              ep_bomn type d_billofmaterialexplodebomr-ParentBillOfMaterial,
                            get_pln_bom importing   ip_data type ty_bom_input
                                        exporting   ep_data type tt_bom_table
                                                    ep_bomn type d_billofmaterialexplodebomr-ParentBillOfMaterial.
  PROTECTED SECTION.
  PRIVATE SECTION.
  CLASS-METHODS :   get_unit importing ip_unit type meins optional
                             returning value(rt_unit) type meins,
                    create_pord importing ip_head type tt_bom_dt_head_table
                                          ip_item type tt_bom_dt_item_table
                                exporting ep_map type tt_map_cret_early
                                          ep_eror type tt_message,
                    create_pln_pord importing   ip_head type ty_bom_dt_head_table
                                    exporting   ep_map type tt_map_cret_early
                                                ep_eror type tt_message.
ENDCLASS.



CLASS ZCL_PORD_CRET IMPLEMENTATION.


METHOD getprddata.
    data : ls_param type za_pord_cret,
           lt_head_data type tt_bom_dt_head_table,
           ls_head_data type ty_bom_dt_head_table,
           lt_item_data type tt_bom_dt_item_table,
           ls_item_data type ty_bom_dt_item_table,
           ls_bom_inpt  type ty_bom_input,
           lv_tims type timestamp.

    if keys is not initial.

*        call method zcl_table_clear=>clean_pord_head_dt( ).
*        call method zcl_table_clear=>clean_pord_item_dt( ).

        read table keys into data(ls_keys) index 1.

        ls_param-product    = ls_keys-%param-product.
        ls_param-plant      = ls_keys-%param-plant.
        ls_param-ordtyp     = to_upper( ls_keys-%param-ordtyp ).
        ls_param-quant      = ls_keys-%param-quant.
        ls_param-qunit      = ls_keys-%param-qunit.
        ls_param-verid      = ls_keys-%param-verid.

        TRY.
            data(lv_sylang) = cl_abap_context_info=>get_user_language_abap_format( ).
        CATCH CX_ABAP_CONTEXT_INFO_ERROR into data(lx_lang).
            DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( lx_lang )->if_message~get_longtext( ).
        ENDTRY.

        select
        single *
          from I_ProductionVersionTP
         where ProductionVersion eq @ls_param-verid
           and Material eq @ls_param-product
           and Plant eq @ls_param-plant
          into @data(ls_pver).

        select
        single *
          from I_Product as a
         inner join I_ProductDescription as b
            on b~Product eq a~Product
           and b~Language eq @lv_sylang
         where a~Product eq @ls_param-product
          into @data(ls_mat).

        select
        single Product,
               Plant,
               ProductionInvtryManagedLoc
          from I_ProductPlantBasic
         where Product eq @ls_param-product
           and Plant eq @ls_param-plant
          into @data(ls_mrp).

        select
        single *
          from I_plant"#EC CI_ALL_FIELDS_NEEDED
         where Plant = @ls_param-plant
          into @data(ls_plnt).

        if ls_pver is not initial.
            READ ENTITIES OF i_productionversiontp
            ENTITY ProductionVersion
            ALL FIELDS WITH VALUE #( (  Material = ls_pver-Material
                                        Plant = ls_pver-Plant
                                        ProductionVersion = ls_pver-ProductionVersion ) )
            RESULT DATA(lt_pver_result)
            FAILED DATA(lt_pver_failed)
            REPORTED DATA(lt_pver_reported).

            read table lt_pver_result into data(ls_pver_result) index 1.

            ls_head_data-matnr = ls_mat-a-Product.
            ls_head_data-maktx = ls_mat-b-ProductDescription.
            ls_head_data-werks = ls_param-plant.
            data(lv_mver_cnt) = zcl_pord_cret=>get_ver_count(   ip_matnr = ls_head_data-matnr ip_plant = ls_head_data-werks ).
            ls_head_data-mlver = lv_mver_cnt.
*            ls_head_data-mlcriticality = COND #( WHEN lv_mver_cnt gt 1 THEN 3
*                                                 ELSE 0 ).
            ls_head_data-strlc = ls_mrp-ProductionInvtryManagedLoc.
            ls_head_data-pname = ls_plnt-PlantName.
            ls_head_data-prver = ls_param-verid.
            ls_head_data-autyp = ls_param-ordtyp.
            ls_head_data-menge = ls_param-quant.
            ls_head_data-meins = zcl_pord_cret=>get_unit(   ip_unit = ls_param-qunit ).
            ls_head_data-altbm = ls_pver_result-BillOfMaterialVariant.
            ls_head_data-bmusg = ls_pver_result-BillOfMaterialVariantUsage.

            if ls_param-ordtyp eq 'REWK'.
                ls_head_data-aucat = 'RWK'.
            elseif ls_param-ordtyp eq 'DISM'.
                ls_head_data-aucat = 'DIS'.
            elseif ls_param-ordtyp eq 'SCRP'.
                ls_head_data-aucat = 'SCR'.
            elseif ls_mat-a-ProductType eq 'ZNFG' or ls_mat-a-ProductType eq 'UNBW' or ls_mat-a-ProductType eq 'ZNSF'.
                ls_head_data-aucat = 'NVM'.
            else.
                ls_head_data-aucat = 'NRM'.
            endif.

            GET TIME STAMP FIELD lv_tims.

            try.
                convert time stamp lv_tims
                        time zone cl_abap_context_info=>get_user_time_zone( )
                        into date ls_head_data-budat
                             time ls_head_data-ezeit.

              catch cx_abap_context_info_error into data(lx_error).
                exception_message = cl_message_helper=>get_latest_t100_exception( lx_error )->if_message~get_longtext( ).
                "handle exception
            endtry.

            ls_head_data-ernam = cl_abap_context_info=>get_user_technical_name( ).

            DATA(getprd_uuid) = cl_uuid_factory=>create_system_uuid( ).

            TRY.
              ls_head_data-sap_uuid    = getprd_uuid->create_uuid_x16( ).
              CATCH cx_uuid_error into data(lx_uuid) .
                exception_message = cl_message_helper=>get_latest_t100_exception( lx_uuid )->if_message~get_longtext( ).
                ##NO_HANDLER
            ENDTRY.

            ls_bom_inpt-fgmat = ls_mat-a-Product.
            ls_bom_inpt-prdvr = ls_param-verid.
            ls_bom_inpt-plant = ls_param-plant.
            ls_bom_inpt-fquan = ls_param-quant.

            call method zcl_pord_cret=>get_bom
              EXPORTING
                ip_data = ls_bom_inpt
              IMPORTING
                ep_data = data(lt_bom_data)
                ep_bomn = ls_head_data-bomno.

            append : ls_head_data to lt_head_data.

            if ls_param-ordtyp ne 'SCRP'.
                if lt_bom_data is not initial.
                    loop at lt_bom_data into data(ls_bom_data).
                        TRY.
                          ls_item_data-sap_uuid = getprd_uuid->create_uuid_x16( ).
                          CATCH cx_uuid_error into lx_uuid .
                            exception_message = cl_message_helper=>get_latest_t100_exception( lx_uuid )->if_message~get_longtext( ).
                            ##NO_HANDLER
                        ENDTRY.

                        ls_item_data-prver = ls_bom_data-ProductionVersion.
                        ls_item_data-fg_uuid = ls_head_data-sap_uuid.
                        ls_item_data-matnr = ls_param-product.
                        ls_item_data-maktx = ls_mat-b-ProductDescription.
                        ls_item_data-fquan = ls_bom_data-BOMHeaderQuantityInBaseUnit.
                        ls_item_data-funit = ls_bom_data-BOMHeaderBaseUnit.
                        ls_item_data-compo = ls_bom_data-BillOfMaterialComponent.
                        ls_item_data-cptxt = ls_bom_data-ComponentDescription.
                        ls_item_data-cmpqt = ls_bom_data-BillOfMaterialItemQuantity.
                        ls_item_data-cmput = ls_bom_data-BillOfMaterialItemUnit.
                        ls_item_data-cmclq = COND #( WHEN ls_head_data-aucat eq 'DIS' THEN ( ls_bom_data-ComponentQuantityInBaseUoM * -1 )
                                                     ELSE ls_bom_data-ComponentQuantityInBaseUoM ). "( ls_param-quant * ls_bom_data-ComponentQuantityInCompUoM ).
                        ls_item_data-cmclu = ls_bom_data-BillOfMaterialItemUnit.
                        ls_item_data-plant = ls_bom_data-Plant.
                        ls_item_data-stloc = ls_bom_data-ProdOrderIssueLocation.
                        ls_item_data-unrst = zcl_pord_cret=>get_unrs_stk(   ip_matnr = ls_item_data-compo
                                                                            ip_werks = ls_item_data-plant
                                                                            ip_lgort = ls_item_data-stloc ).
                        ls_item_data-stuom = ls_item_data-cmclu.
                        ls_item_data-ernam = CL_ABAP_CONTEXT_INFO=>get_user_technical_name( ).
                        ls_item_data-ortyp = ls_head_data-aucat.
                        ls_item_data-upflg = COND #( WHEN ls_head_data-aucat eq 'DIS' THEN 'X'
                                                     ELSE space ). "( ls_param-quant * ls_bom_data-ComponentQuantityInCompUoM ).

                        append : ls_item_data to lt_item_data.
                         clear : ls_item_data.
                    endloop.

                    if ls_head_data-aucat eq 'DIS'.
                        ls_item_data-prver = ls_head_data-prver.
                        ls_item_data-fg_uuid = ls_head_data-sap_uuid.
                        ls_item_data-matnr = ls_param-product.
                        ls_item_data-maktx = ls_mat-b-ProductDescription.
                        ls_item_data-fquan = ls_param-quant. "ls_bom_data-BOMHeaderQuantityInBaseUnit.
                        ls_item_data-funit = ls_param-qunit. "ls_bom_data-BOMHeaderBaseUnit.
                        ls_item_data-compo = ls_param-product. "ls_bom_data-BillOfMaterialComponent.
                        ls_item_data-cptxt = ls_mat-b-ProductDescription. "ls_bom_data-ComponentDescription.
                        ls_item_data-cmpqt = ls_param-quant. "ls_bom_data-BillOfMaterialItemQuantity.
                        ls_item_data-cmput = ls_param-qunit. "ls_bom_data-BillOfMaterialItemUnit.
                        ls_item_data-cmclq = ls_param-quant. "ls_bom_data-ComponentQuantityInBaseUoM.
                        ls_item_data-cmclu = ls_param-qunit. "ls_bom_data-BillOfMaterialItemUnit.
                        ls_item_data-plant = ls_head_data-werks. "ls_bom_data-Plant.
                        ls_item_data-stloc = ls_head_data-strlc. "ls_bom_data-StorageLocation.
                        ls_item_data-unrst = zcl_pord_cret=>get_unrs_stk(   ip_matnr = ls_item_data-compo
                                                                            ip_werks = ls_item_data-plant
                                                                            ip_lgort = ls_item_data-stloc ).
                        ls_item_data-stuom = ls_item_data-cmclu.
                        ls_item_data-ernam = CL_ABAP_CONTEXT_INFO=>get_user_technical_name( ).
                        ls_item_data-ortyp = ls_head_data-aucat.
                        ls_item_data-crflg = 'X'.

                        append : ls_item_data to lt_item_data.
                         clear : ls_item_data.
                    endif.
                endif.
            endif.

            if lt_head_data is not initial.
                ep_data_head = CORRESPONDING #( lt_head_data ).
            endif.
            if lt_item_data is not initial.
                ep_data_bom = CORRESPONDING #( lt_item_data ).
            endif.

            clear : ls_head_data, getprd_uuid, ls_pver_result, ls_plnt,
                    ls_mat, ls_pver, ls_param, lv_sylang, lv_tims.
        endif.
    endif.

    free : lt_item_data, lt_head_data, lt_bom_data, lt_pver_result, lt_pver_failed, lt_pver_reported.
  ENDMETHOD.


  METHOD get_bom.

    data : ls_bom_table type ty_bom_table,
           lt_bom_table type tt_bom_table.

    select
    single *
      from I_ProductionVersionTP"#EC CI_ALL_FIELDS_NEEDED
     where ProductionVersion eq @ip_data-prdvr
       and Material eq @ip_data-fgmat
       and Plant eq @ip_data-plant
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
                                %param-requiredquantity        = ip_data-fquan
                                %param-explodebomlevelvalue    = 0
                                %param-bomexplosionismultilevel = ' ' ) )
            RESULT DATA(lt_bom_result)
            FAILED DATA(lt_bom_failed)
            REPORTED DATA(lt_bom_reported).
        endloop.

        if lt_bom_result is not initial.
            loop at lt_bom_result into data(ls_bom_result).
                ls_bom_table = CORRESPONDING #( ls_bom_result-%param ).
                ep_bomn = ls_bom_table-ParentBillOfMaterial.
                append : ls_bom_table to lt_bom_table.
                 clear : ls_bom_table.
            endloop.

            if lt_bom_result is not initial.
                ep_data = CORRESPONDING #( lt_bom_table ).
            endif.
        endif.
    endif.

    clear : ls_pver, ls_bom_table.
    free : lt_bom_table, lt_bom_result, lt_bom_failed, lt_bom_reported,
           lt_pver_result, lt_pver_failed, lt_pver_reported.
  ENDMETHOD.


  METHOD get_unit.
    if ip_unit is not initial.
      SELECT
      SINGLE UnitOfMeasure,
             UnitOfMeasureISOCode,
             UnitOfMeasure_E
        FROM I_UnitOfMeasure
       WHERE UnitOfMeasure EQ @ip_unit
        INTO @DATA(ls_punit).

      rt_unit = ls_punit-UnitOfMeasure_E.
      CONDENSE rt_unit NO-GAPS.
      CLEAR : ls_punit.
    endif.
  ENDMETHOD.


  METHOD CRTPRDORD.
    data : ls_cret_map type ty_cret_map,
           lt_cret_map type tt_cret_map,
           lt_cret_pln type tt_cret_pln.

    if keys is not initial.
        select *
          from zi_pord_cret
           for all entries in @keys
         where Sap_Uuid eq @keys-Sap_Uuid
           and Matnr eq @keys-Matnr
           and Aucat ne 'PLN'
          into table @data(lt_enty).

        select *
          from zi_pord_cret
           for all entries in @keys
         where Sap_Uuid eq @keys-Sap_Uuid
           and Matnr eq @keys-Matnr
           and Aucat eq 'PLN'
          into table @data(lt_pln_enty).

        if lt_enty is not initial.
            select *
              from zdt_pord_cr_head
               for all entries in @keys
             where Sap_Uuid eq @keys-Sap_Uuid
               and Matnr eq @keys-Matnr
              into table @data(lt_head).

            if lt_head is not initial.
                select *
                  from zdt_pord_cr_item"#EC CI_NO_TRANSFORM
                   for all entries in @lt_head"#EC CI_ALL_FIELDS_NEEDED
                 where matnr eq @lt_head-matnr
                  into table @data(lt_item).
            endif.

            loop at lt_enty into data(ls_enty).
                if ls_enty-Strlc is not initial.

                    call method zcl_pord_cret=>create_pord
                      EXPORTING
                        ip_head = lt_head
                        ip_item = lt_item
                      IMPORTING
                        ep_map  = data(ls_tmp_map)
                        ep_eror = ep_eror.

                    ls_cret_map-mapped = CORRESPONDING #( ls_tmp_map ).

                    append : ls_cret_map to lt_cret_map.
                     clear : ls_cret_map.

                elseif ls_enty-Strlc is initial.
                    ls_message-msgid = 'ZMCL_PORD_CRET'.
                    ls_message-msgno = '004'.
                    ls_message-msgty = 'E'.
                    ls_message-msgv1 = ls_enty-Matnr.
                    ls_message-msgv2 = ls_enty-Werks.

                    append : ls_message to lt_message.
                     clear : ls_message.

                    ep_eror = CORRESPONDING #( lt_message ).
                endif.
                clear : ls_enty, ls_tmp_map.
            endloop.

            if lt_cret_map is not initial.
                ep_mapp = CORRESPONDING #( lt_cret_map ).
            endif.

            if lt_enty is not initial.
                result = VALUE #( for ls_result in lt_enty ( %key-Sap_Uuid = ls_result-Sap_Uuid
                                                             %key-Matnr = ls_result-Matnr
                                                             %param = CORRESPONDING #( ls_result ) ) ).
            endif.
            free : lt_cret_map.
        endif.

        if lt_pln_enty is not initial.
            select *
              from zdt_pord_cr_head "#EC CI_NO_TRANSFORM
               for all entries in @lt_pln_enty
             where Sap_Uuid eq @lt_pln_enty-Sap_Uuid
               and matnr eq @lt_pln_enty-Matnr
               and plnor eq @lt_pln_enty-Plnor
              into table @lt_head.

            if lt_head is not initial.

                loop at lt_head into data(ls_head).
                    call method zcl_pord_cret=>create_pln_pord
                      EXPORTING
                        ip_head = ls_head
                      IMPORTING
                        ep_map  = ls_tmp_map
                        ep_eror = data(lt_tmp_err).

                    if ls_tmp_map is not initial.
                        ls_cret_map-mapped = CORRESPONDING #( ls_tmp_map ).
                        append : ls_cret_map to lt_cret_map.
                         clear : ls_cret_map, ls_tmp_map.
                    endif.

                    if lt_tmp_err is not initial.
                        append lines of lt_tmp_err to ep_eror.
                    endif.
                endloop.
                if lt_cret_map is not initial.
                    ep_mapp = CORRESPONDING #( lt_cret_map ).
                endif.

            endif.

            if lt_pln_enty is not initial.
                result = VALUE #( for ls_pln_result in lt_pln_enty ( %key-Sap_Uuid = ls_pln_result-Sap_Uuid
                                                             %key-Matnr = ls_pln_result-Matnr
                                                             %param = CORRESPONDING #( ls_pln_result ) ) ).
            endif.
        endif.
    endif.
    free : lt_enty, lt_head, lt_item, lt_message, lt_cret_map, lt_pln_enty.
  ENDMETHOD.


  METHOD GET_ORD.
    if ip_order is not initial.
        select
        single ManufacturingOrder
          from I_manufacturingorder
         where ReferenceOrder = @ip_order
           and ManufacturingOrderType = 'REWK'
          into @data(lv_aufnr).

        if lv_aufnr is not initial.
            rt_aufnr = lv_aufnr.
        endif.
    endif.
    clear : lv_aufnr.
  ENDMETHOD.


  METHOD CHECK_RWKQTY.
    if ip_order is not initial.
        select ManufacturingOrder,
               ManufacturingOrderOperation_2,
               ConfirmationReworkQuantity
          from I_MfgOrderConfirmation
         where ManufacturingOrder = @ip_order
          into table @data(lt_oprn).

        if lt_oprn is not initial.
            sort lt_oprn by ManufacturingOrder ASCENDING ManufacturingOrderOperation_2 DESCENDING.

            read table lt_oprn into data(ls_oprn) index 1.

            rt_menge = ls_oprn-ConfirmationReworkQuantity.
        endif.
    endif.
    clear : ls_oprn.
    free : lt_oprn.
  ENDMETHOD.


  METHOD CHECK_BKFLS.
    if ip_fgmat is not initial.
        select *
          from zi_pord_bom
         where Matnr eq @ip_fgmat
          into table @data(lt_bom).

        if lt_bom is not initial.
            select *
              from I_ProductSupplyPlanning"#EC CI_NO_TRANSFORM
               for all entries in @lt_bom
             where Product eq @lt_bom-Compo
               and Plant eq @lt_bom-Plant
               and MatlCompIsMarkedForBackflush eq ''
              into table @data(lt_bkfls).

            if lt_bkfls is not initial.
                rt_data = VALUE #( for ls_bkfls in lt_bkfls ( stats = 'X' compo = ls_bkfls-Product ) ).
            endif.
        endif.
    endif.
    free : lt_bkfls, lt_bom.
  ENDMETHOD.


  METHOD GET_UNRS_STK.
*    select
*    single *
*      from I_StockQuantityCurrentValue_2( P_DISPLAYCURRENCY = 'INR' )"#EC CI_ALL_FIELDS_NEEDED
*     where Product eq @ip_matnr
*       and Plant eq @ip_werks
*       and StorageLocation eq @ip_lgort
*       and Supplier eq ''
*       and InventoryStockType eq '01'
*       and ValuationAreaType eq '1'
*      into @data(ls_mblb).

    select
    single *
      from I_StockQuantityValueByType"#EC CI_ALL_FIELDS_NEEDED
     where Material eq @ip_matnr
       and Plant eq @ip_werks
       and StorageLocation eq @ip_lgort
       and InventoryStockType eq '01'
       and ValuationAreaType eq '1'
      into @data(ls_mblb).

    if ls_mblb is not initial.
        rt_quan = ls_mblb-MatlWrhsStkQtyInMatlBaseUnit.
    endif.
    clear : ls_mblb.
  ENDMETHOD.


  METHOD ADDFUNC.
    TYPES : ty_bom_dt_item_table type zdt_pord_cr_item,
            tt_bom_dt_item_table type standard table of zdt_pord_cr_item,
            ty_bom_dt_head_table type zdt_pord_cr_head,
            tt_bom_dt_head_table type standard table of zdt_pord_cr_head.

    TYPES : begin of ty_comp_keys,
              reservation type rsnum,
              reservationitem type rspos,
              reservationrecordtype   type rsart,
              requiredquantity type bdmng,
              matlcompismarkedfordeletion type abap_boolean,
            end of ty_comp_keys.

    types : tt_updt_comp_rslt type table for read result i_productionordertp\\productionorder\_component,
            ty_updt_comp_rslt type structure for read result i_productionordertp\\productionorder\_component.

    types : begin of ty_updt_comp_indx.
            INCLUDE TYPE ty_updt_comp_rslt.
    types : index type i,
            srnum type i,
            end of ty_updt_comp_indx,
            tt_updt_comp_indx type standard table of ty_updt_comp_indx with default key.

    types : begin of ty_updt_item.
            INCLUDE TYPE ty_bom_dt_item_table.
    types : index type i,
            srnum type i,
            end of ty_updt_item,
            tt_updt_item type STANDARD TABLE OF ty_updt_item with default key.


    data : lv_updt_matnr type matnr,
           lv_index type i,
           lv_srnum type i.

    data : lt_item type tt_bom_dt_item_table,
           ls_item type ty_bom_dt_item_table,
           lt_head type tt_bom_dt_head_table,
           ls_head type ty_bom_dt_head_table,
           lt_add type tt_bom_dt_item_table,
           ls_add type ty_bom_dt_item_table,
           lt_delt type tt_bom_dt_item_table,
           ls_delt type ty_bom_dt_item_table,
           lt_updt type tt_bom_dt_item_table,
           ls_updt type ty_bom_dt_item_table,
           lt_updt_item type tt_updt_item,
           ls_updt_item type ty_updt_item,
           ls_comp type ty_comp_keys,
           lt_comp type standard table of ty_comp_keys,
           lt_updt_comp_tmp type tt_updt_comp_rslt,
           ls_updt_comp_tmp type ty_updt_comp_rslt,
           ls_updt_comp_indx type ty_updt_comp_indx,
           lt_updt_comp_indx type tt_updt_comp_indx.

    data(lo_aobj) = new zcl_pord_cret(  ).


    data(lt_mapped) = ip_mapped .
    data(lt_keys) = ip_keys.


    if lt_keys is not initial.
        select *
          from zdt_pord_cr_head
           for all entries in @lt_keys
         where sap_uuid eq @lt_keys-Sap_Uuid
           and matnr eq @lt_keys-Matnr
           and aucat in ( 'SCR', 'DIS' )
          into table @lt_head.

        if lt_head is not initial.
            select *
              from zdt_pord_cr_item"#EC CI_NO_TRANSFORM
               for all entries in @lt_head"#EC CI_NOORDER
             where fg_uuid eq @lt_head-sap_uuid"#EC CI_ALL_FIELDS_NEEDED
               and matnr eq @lt_head-matnr
              into table @lt_item.

            lt_add = CORRESPONDING #( lt_item ).
            lt_delt = CORRESPONDING #( lt_item ).
            lt_updt = CORRESPONDING #( lt_item ).

            delete lt_add where crflg eq space.
            delete lt_delt where dlflg eq space.
            delete lt_updt where upflg eq space.

            read table lt_head into ls_head index 1."#EC CI_NOORDER

            if lt_add is not initial.
                loop at lt_add into ls_add.
                    READ ENTITIES OF i_productionordertp PRIVILEGED  ##EML_IN_LOOP_OK
                    ENTITY ProductionOrder
                    BY \_Operation
                    ALL FIELDS WITH VALUE #( ( %pky = lt_mapped-productionorder[ 1 ]-%pky ) )
                    RESULT   DATA(lt_opr_result)
                    FAILED   DATA(lt_opr_failed)
                    REPORTED DATA(lt_opr_reported).

                    if lt_opr_result is not initial.
                        sort lt_opr_result DESCENDING by ProductionOrderOperation.
                        read table lt_opr_result into data(ls_opr_result) index 1.
                        delete lt_opr_result where ProductionOrderOperation ne ls_opr_result-ProductionOrderOperation.

                        MODIFY ENTITIES OF i_productionordertp PRIVILEGED ##EML_IN_LOOP_OK
                        ENTITY productionorderoperation
                        CREATE BY \_operationcomponent
                        AUTO FILL CID
                        FIELDS (   material
                                   billofmaterialitemcategory
                                   requiredquantity
                                   StorageLocation
                                   baseunit    )
                        WITH VALUE #(  (   %key-orderinternalid = lt_opr_result[ 1 ]-%key-OrderInternalID
                                           %key-orderoperationinternalid = lt_opr_result[ 1 ]-%key-OrderOperationInternalID
                                           %target = VALUE #(  (   %data-material = ls_add-compo
                                                                   %data-billofmaterialitemcategory = 'L'
                                                                   %data-requiredquantity = ls_add-cmclq
                                                                   %data-StorageLocation = ls_add-stloc
                                                                   %data-baseunit = ls_add-cmclu   )   )   )   )
                        FAILED DATA(lt_add_failed)
                        REPORTED DATA(lt_add_reported)
                        MAPPED DATA(lt_add_mapped).

                    endif.

                    clear : ls_add, ls_opr_result.

                    free : lt_add_failed, lt_add_reported, lt_add_mapped,
                           lt_opr_result, lt_opr_failed, lt_opr_reported.
                endloop.
            endif.

            if lt_delt is not initial.
                READ ENTITIES OF i_productionordertp PRIVILEGED
                ENTITY ProductionOrder
                BY \_Component
                ALL FIELDS WITH VALUE #( ( %pky = lt_mapped-productionorder[ 1 ]-%pky ) )
                RESULT   DATA(lt_comp_result)
                FAILED   DATA(lt_comp_failed)
                REPORTED DATA(lt_comp_reported).

                if lt_comp_result is not initial.
                    loop at lt_comp_result into data(ls_comp_result).
                        loop at lt_delt into ls_delt where compo = ls_comp_result-Material.
                            if ls_delt-dlflg eq 'X'.
                                ls_comp-reservation = ls_comp_result-Reservation.
                                ls_comp-reservationitem = ls_comp_result-ReservationItem.
                                ls_comp-reservationrecordtype = ls_comp_result-ReservationRecordType.
                                ls_comp-matlcompismarkedfordeletion = abap_true.
                                append : ls_comp to lt_comp.
                                 clear : ls_comp.
                            endif.
                            clear : ls_comp_result.
                        endloop.
                    endloop.
                endif.

                if lt_comp is not initial.
                     MODIFY ENTITIES OF i_productionordertp
                     ENTITY ProductionOrderComponent
                     EXECUTE Delete
                     FROM VALUE #( FOR ls_comp_data IN lt_comp ( %key-Reservation = ls_comp_data-reservation
                                                                 %key-ReservationItem = ls_comp_data-reservationitem
                                                                 %key-ReservationRecordType = ls_comp_data-reservationrecordtype  ) )
                     FAILED   DATA(lt_del_failed)
                     REPORTED DATA(lt_del_reported)
                     MAPPED  DATA(lt_del_mapped).

                endif.

                free : lt_comp.
            endif.

            if lt_updt is not initial.
                READ ENTITIES OF i_productionordertp PRIVILEGED
                ENTITY ProductionOrder
                BY \_Component
                ALL FIELDS WITH VALUE #( ( %pky = lt_mapped-productionorder[ 1 ]-%pky ) )
                RESULT   DATA(lt_updt_comp_result)
                FAILED   DATA(lt_updt_comp_failed)
                REPORTED DATA(lt_updt_comp_reported).

                if lt_updt_comp_result is not initial.
                    lt_updt_comp_tmp = CORRESPONDING #( lt_updt_comp_result ).

                    loop at lt_updt_comp_tmp into ls_updt_comp_tmp.
                        read table lt_updt into ls_updt with key compo = ls_updt_comp_tmp-Material.
                        if ls_updt is initial.
                            delete lt_updt_comp_tmp where Reservation = ls_updt_comp_tmp-Reservation
                                                      and ReservationItem = ls_updt_comp_tmp-ReservationItem
                                                      and Material = ls_updt_comp_tmp-Material.
                        endif.
                        clear : ls_updt, ls_updt_comp_tmp.
                    endloop.

                    sort lt_updt_comp_tmp by Material ASCENDING.

                    lv_index = 0.
                    lv_srnum = 0.

                    loop at lt_updt_comp_tmp into ls_updt_comp_tmp.
                        if lv_updt_matnr ne ls_updt_comp_tmp-Material.
                            clear : lv_updt_matnr.
                            lv_index = lv_index + 1.
                            lv_srnum = 0.
                            lv_updt_matnr = ls_updt_comp_tmp-Material.
                        endif.
                        ls_updt_comp_indx = CORRESPONDING #( ls_updt_comp_tmp ).
                        ls_updt_comp_indx-index = lv_index.
                        lv_srnum = lv_srnum + 1.
                        ls_updt_comp_indx-srnum = lv_srnum.

                        append : ls_updt_comp_indx to lt_updt_comp_indx.
                         clear : ls_updt_comp_indx, ls_updt_comp_tmp.
                    endloop.

                    sort lt_updt by compo ASCENDING.

                    lv_index = 0.
                    lv_srnum = 0.

                    loop at lt_updt into ls_updt.
                        if lv_updt_matnr ne ls_updt-compo.
                            clear : lv_updt_matnr.
                            lv_index = lv_index + 1.
                            lv_srnum = 0.
                            lv_updt_matnr = ls_updt-compo.
                        endif.
                        ls_updt_item = CORRESPONDING #( ls_updt ).
                        ls_updt_item-index = lv_index.
                        lv_srnum = lv_srnum + 1.
                        ls_updt_item-srnum = lv_srnum.

                        append : ls_updt_item to lt_updt_item.
                         clear : ls_updt_item, ls_updt.
                    endloop.

                    loop at lt_updt_comp_indx into ls_updt_comp_indx.
                        loop at lt_updt_item into ls_updt_item where compo = ls_updt_comp_indx-Material
                                                                 and index = ls_updt_comp_indx-index
                                                                 and srnum = ls_updt_comp_indx-srnum.
                            if ls_updt_item-upflg eq 'X'.
                                ls_comp-reservation = ls_updt_comp_indx-Reservation.
                                ls_comp-reservationitem = ls_updt_comp_indx-ReservationItem.
                                ls_comp-reservationrecordtype = ls_updt_comp_indx-ReservationRecordType.
                                ls_comp-requiredquantity = ls_updt_item-cmclq.
                                append : ls_comp to lt_comp.
                                 clear : ls_comp, ls_updt_item.
                            endif.
                        endloop.
                        clear : ls_updt_comp_indx.
                    endloop.
                endif.

                if lt_comp is not initial.
                     MODIFY ENTITIES OF i_productionordertp
                     ENTITY productionordercomponent
                     UPDATE FIELDS ( requiredquantity )
                     WITH VALUE #( FOR ls_comp_data IN lt_comp ( %key-Reservation = ls_comp_data-reservation
                                                                   %key-ReservationItem = ls_comp_data-reservationitem
                                                                   %key-ReservationRecordType = ls_comp_data-reservationrecordtype
                                                                   %data-requiredquantity = ls_comp_data-requiredquantity  ) )
                     FAILED DATA(failed_updt)
                     REPORTED DATA(reported_updt)
                     MAPPED DATA(mapped_updt).
                endif.
                free : lt_updt_comp_tmp, lt_updt_comp_indx, lt_updt_item.
            endif.
        endif.
    endif.
    free : lt_delt, lt_add, lt_head, lt_item, lt_mapped, lt_keys, lt_comp,
           lt_opr_result, lt_opr_failed, lt_opr_reported.
  ENDMETHOD.


  METHOD CREATE_PORD.
    data : lt_head type standard table of zdt_pord_cr_head,
           ls_head type zdt_pord_cr_head,
           lt_item type standard table of zdt_pord_cr_item,
           ls_item type zdt_pord_cr_item.

    free : lt_message, ls_message.

    lt_head = CORRESPONDING #( ip_head )."#EC CI_NOORDER
    lt_item = CORRESPONDING #( ip_item ).

    read table lt_head into ls_head index 1."#EC CI_NOORDER

    if ls_head-refor is initial.

    MODIFY ENTITIES OF I_ProductionOrderTP PRIVILEGED  ##EML_IN_LOOP_OK
    ENTITY ProductionOrder
    CREATE FIELDS (
     product
     productionplant
     productionversion
     productionordertype
     orderplannedtotalqty
     productionunit
     basicschedulingtype
     ProductionOrderText
    )
    AUTO FILL CID WITH VALUE #(
     (
        %data-product = ls_head-matnr
        %data-productionplant = ls_head-werks
        %data-StorageLocation = ls_head-strlc
        %data-productionversion = ls_head-prver
        %data-productionordertype = ls_head-autyp
        %data-orderplannedtotalqty = ls_head-menge
        %data-productionunit = ls_head-meins
        %data-basicschedulingtype = '4'
        %data-ProductionOrderText = ls_head-refor
      )
    )
    FAILED DATA(lt_failed)
    REPORTED DATA(lt_reported)
    MAPPED DATA(lt_mapped).

    elseif ls_head-refor is not initial.
        MODIFY ENTITIES OF I_ProductionOrderTP PRIVILEGED  ##EML_IN_LOOP_OK
        ENTITY ProductionOrder
        CREATE FIELDS (
         productionplant
         productionordertype
         orderplannedtotalqty
         ReferenceOrder
        )
        AUTO FILL CID WITH VALUE #(
         (
            %data-productionplant = ls_head-werks
            %data-ReferenceOrder = ls_head-refor
            %data-productionordertype = ls_head-autyp
            %data-orderplannedtotalqty = ls_head-menge
          )
        )
        FAILED lt_failed
        REPORTED lt_reported
        MAPPED lt_mapped.
    endif.

    if lt_mapped is not initial.
       ep_map = CORRESPONDING #( lt_mapped ).
    elseif lt_failed is not initial and lt_reported is not initial.
        loop at lt_reported-productionorder into data(ls_reported).
            data(lo_ceror) = ls_reported-%msg.

            if lo_ceror->m_severity eq if_abap_behv_message=>severity-error.
                ls_message-msgid = lo_ceror->if_t100_message~t100key-msgid.
                ls_message-msgno = lo_ceror->if_t100_message~t100key-msgno.
*                case lo_ceror->m_severity.
*                    WHEN if_abap_behv_message=>severity-error.
*                        ls_message-msgty = 'E'.
*                    WHEN if_abap_behv_message=>severity-success.
*                        ls_message-msgty = 'S'.
*                endcase.
                ls_message-msgty = lo_ceror->if_t100_dyn_msg~msgty.
                ls_message-msgv1 = lo_ceror->if_t100_dyn_msg~msgv1. "lo_ceror->if_t100_message~t100key-attr1.
                ls_message-msgv2 = lo_ceror->if_t100_dyn_msg~msgv2. "lo_ceror->if_t100_message~t100key-attr2.
                ls_message-msgv3 = lo_ceror->if_t100_dyn_msg~msgv3. "lo_ceror->if_t100_message~t100key-attr3.
                ls_message-msgv4 = lo_ceror->if_t100_dyn_msg~msgv4. "lo_ceror->if_t100_message~t100key-attr4.

                append : ls_message to lt_message.
                 clear : ls_message, ls_reported.
            endif.
        endloop.
        if lt_message is not initial.
            ep_eror = CORRESPONDING #( lt_message ).
        endif.
    endif.

    free : lt_failed, lt_reported, lt_mapped, lt_head, lt_item, ls_message, lt_message.
  ENDMETHOD.


  METHOD PORD_RELS.
    data(lt_mapped) = ip_mapped .
    data(lt_keys) = ip_keys.

    if lt_mapped is not initial.
        MODIFY ENTITIES OF i_productionordertp PRIVILEGED
        ENTITY ProductionOrder
        EXECUTE release
        FROM VALUE #( ( %pky = lt_mapped-productionorder[ 1 ]-%pky
                        %param-ordrelispmtddsptmisgparts = abap_true ) )
        REQUEST VALUE #(  )
        RESULT DATA(result)
        FAILED DATA(failed)
        REPORTED DATA(reported).

        if failed is not initial.
            free : lt_message.
            data(lo_msgs) = reported-productionorder[ 1 ]-%msg.

            if lo_msgs is bound.
                ls_message-msgid = lo_msgs->if_t100_message~t100key-msgid.
                ls_message-msgno = lo_msgs->if_t100_message~t100key-msgno.
                ls_message-msgty = lo_msgs->m_severity.
                ls_message-msgv1 = lo_msgs->if_t100_message~t100key-attr1.
                ls_message-msgv2 = lo_msgs->if_t100_message~t100key-attr2.
                ls_message-msgv3 = lo_msgs->if_t100_message~t100key-attr3.
                ls_message-msgv4 = lo_msgs->if_t100_message~t100key-attr4.

                append : ls_message to lt_message.
                 clear : ls_message.

                if lt_message is not initial.
                    ep_eror = CORRESPONDING #( lt_message ).
                endif.
            endif.
            free : lt_message.
        elseif failed is initial.
            ep_stat = 'REL'.
        endif.
    endif.
  ENDMETHOD.


  METHOD TIME_OUT.
    data:  lv_tims type timestamp,
           lv_sec1 TYPE i,
           lv_sec2 TYPE i,
           lv_diff_sec TYPE i,
           lv_diff_min TYPE i.

    GET TIME STAMP FIELD lv_tims.

    try.
        convert time stamp lv_tims
                time zone cl_abap_context_info=>get_user_time_zone( )
                into date data(lv_date)
                     time data(lv_time).

      catch cx_abap_context_info_error into data(lx_error) ##NO_HANDLER.
        DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( lx_error )->if_message~get_longtext( ).
        "handle exception
    endtry.

    if lv_date eq ip_gdate.

        lv_sec1 = ( lv_time(2) * 3600 ) + ( lv_time+2(2) * 60 ) + ( lv_time+4(2) ).

        lv_sec2 = ( ip_gtime(2) * 3600 ) + ( ip_gtime+2(2) * 60 ) + ( ip_gtime+4(2) ).

        data(lv_btime) = lv_sec1 - lv_sec2.

        lv_diff_min = lv_btime / 60 .

        if lv_diff_min lt 7.
            rt_flag = 'X'.
        endif.
    elseif lv_date lt ip_gdate.
        rt_flag = 'X'.
    elseif lv_date gt ip_gdate.
        rt_flag = space.
    endif.

    clear : lv_tims, lv_sec1, lv_sec2, lv_btime, lv_diff_min.
  ENDMETHOD.


  METHOD GETPLNDATA.
    data : ls_param type za_pord_pln_ord,
           lt_head_data type tt_bom_dt_head_table,
           ls_head_data type ty_bom_dt_head_table,
           lt_item_data type tt_bom_dt_item_table,
           ls_item_data type ty_bom_dt_item_table,
           ls_bom_inpt  type ty_bom_input,
           lv_tims type timestamp.

    if keys is not initial.

        read table keys into data(ls_keys) index 1.

        ls_param-product    = ls_keys-%param-product.
        ls_param-plant      = ls_keys-%param-plant.
        ls_param-createdon  = ls_keys-%param-createdon.
        ls_param-plnord     = ls_keys-%param-plnord.

        TRY.
            data(lv_sylang) = cl_abap_context_info=>get_user_language_abap_format( ).
        CATCH CX_ABAP_CONTEXT_INFO_ERROR into data(lx_lang).
            DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( lx_lang )->if_message~get_longtext( ).
        ENDTRY.

        if ls_param-plnord is not initial.
            select *
              from I_PlannedOrder
             where PlannedOrder eq @ls_param-plnord
              into table @data(lt_plor).

        elseif ls_param-plnord is not initial and
           ls_param-createdon is initial and
           ls_param-plant is initial and
           ls_param-product is initial.

            select *
              from I_PlannedOrder
             where PlannedOrder eq @ls_param-plnord
              into table @lt_plor.

        elseif ls_param-plnord is initial and
               ls_param-createdon is initial and
               ls_param-plant is not initial and
               ls_param-product is not initial.

                select *
                  from I_PlannedOrder
                 where Product eq @ls_param-product
                   and ProductionPlant eq @ls_param-plant
                  into table @lt_plor.

        elseif ls_param-plnord is initial and
               ls_param-createdon is initial and
               ls_param-plant is initial and
               ls_param-product is not initial.

                select *
                  from I_PlannedOrder
                 where Product eq @ls_param-product
                  into table @lt_plor.

        elseif ls_param-plnord is initial and
               ls_param-createdon is initial and
               ls_param-plant is not initial and
               ls_param-product is initial.

                select *
                  from I_PlannedOrder
                 where ProductionPlant eq @ls_param-plant
                  into table @lt_plor.

        elseif ls_param-plnord is initial and
               ls_param-createdon is not initial and
               ls_param-plant is initial and
               ls_param-product is initial.

                select *
                  from I_PlannedOrder
                 where PlndOrderPlannedStartDate eq @ls_param-createdon
                  into table @lt_plor.

        elseif ls_param-plnord is not initial and
               ls_param-createdon is not initial and
               ls_param-plant is initial and
               ls_param-product is not initial.

                select *
                  from I_PlannedOrder
                 where Product eq @ls_param-product
                   and PlndOrderPlannedStartDate eq @ls_param-createdon
                   and PlannedOrder eq @ls_param-plnord
                  into table @lt_plor.

        elseif ls_param-plnord is not initial and
               ls_param-createdon is initial and
               ls_param-plant is initial and
               ls_param-product is not initial.

                select *
                  from I_PlannedOrder
                 where Product eq @ls_param-product
                   and PlannedOrder eq @ls_param-plnord
                  into table @lt_plor.

        elseif ls_param-plnord is not initial and
               ls_param-createdon is not initial and
               ls_param-plant is not initial and
               ls_param-product is not initial.

                select *
                  from I_PlannedOrder
                 where Product eq @ls_param-product
                   and ProductionPlant eq @ls_param-plant
                   and PlndOrderPlannedStartDate eq @ls_param-createdon
                   and PlannedOrder eq @ls_param-plnord
                  into table @lt_plor.
        endif.

        if lt_plor is not initial.
            select *
              from I_Product as a "#EC CI_NO_TRANSFORM
             inner join I_ProductDescription as b
                on b~Product eq a~Product
               and b~Language eq @lv_sylang
               for all entries in @lt_plor
             where a~Product eq @lt_plor-product
              into table @data(lt_mat).

            select *
              from I_plant "#EC CI_ALL_FIELDS_NEEDED
               for all entries in @lt_plor
             where Plant = @lt_plor-ProductionPlant "#EC CI_NO_TRANSFORM
              into table @data(lt_plnt).

            select ManufacturingOrder,
                   PlannedOrder
              from I_ManufacturingOrder "#EC CI_NO_TRANSFORM
               for all entries in @lt_plor
             where PlannedOrder eq @lt_plor-PlannedOrder
              into table @data(lt_pord).

            select Product,
                   Plant,
                   ProductionInvtryManagedLoc
              from I_ProductPlantBasic "#EC CI_NO_TRANSFORM
               for all entries in @lt_plor
             where Product eq @lt_plor-Product
               and Plant eq @lt_plor-ProductionPlant
              into table @data(lt_mrp).

            loop at lt_plor into data(ls_plor).
                read table lt_mat into data(ls_mat) with key a-Product = ls_plor-Product.
                read table lt_plnt into data(ls_plnt) with key Plant = ls_plor-ProductionPlant.
                read table lt_pord into data(ls_pord) with key PlannedOrder = ls_plor-PlannedOrder.
                read table lt_mrp into data(ls_mrp) with key Product = ls_plor-Product
                                                             Plant = ls_plor-ProductionPlant.

                ls_head_data-prdor = ls_pord-ManufacturingOrder.
                ls_head_data-plnor = ls_plor-PlannedOrder.
                ls_head_data-matnr = ls_plor-Product.
                ls_head_data-maktx = ls_mat-b-ProductDescription.
                ls_head_data-werks = ls_plor-ProductionPlant.
                data(lv_mver_cnt) = zcl_pord_cret=>get_ver_count(   ip_matnr = ls_head_data-matnr ip_plant = ls_head_data-werks ).
                ls_head_data-mlver = lv_mver_cnt.
*                ls_head_data-mlcriticality = COND #( WHEN lv_mver_cnt gt 1 THEN 3
*                                                     ELSE 0 ).
                ls_head_data-strlc = COND #( WHEN ls_plor-StorageLocation is not initial THEN ls_plor-StorageLocation
                                             ELSE ls_mrp-ProductionInvtryManagedLoc ) .
                ls_head_data-pname = ls_plnt-PlantName.
                ls_head_data-prver = ls_plor-ProductionVersion.
                ls_head_data-autyp = 'SORD'.
                ls_head_data-menge = ls_plor-PlannedTotalQtyInBaseUnit.
                ls_head_data-meins = zcl_pord_cret=>get_unit(   ip_unit = ls_plor-BaseUnit ).
                ls_head_data-altbm = ls_plor-BillOfMaterialVariant.
                ls_head_data-bmusg = ls_plor-BillOfMaterialVariantUsage.
                ls_head_data-aucat = 'PLN'.

                GET TIME STAMP FIELD lv_tims.

                try.
                    convert time stamp lv_tims
                            time zone cl_abap_context_info=>get_user_time_zone( )
                            into date ls_head_data-budat
                                 time ls_head_data-ezeit.

                  catch cx_abap_context_info_error into data(lx_error).
                    exception_message = cl_message_helper=>get_latest_t100_exception( lx_error )->if_message~get_longtext( ).
                    "handle exception
                endtry.

                ls_head_data-ernam = cl_abap_context_info=>get_user_technical_name( ).

                DATA(getprd_uuid) = cl_uuid_factory=>create_system_uuid( ).

                TRY.
                  ls_head_data-sap_uuid    = getprd_uuid->create_uuid_x16( ).
                  CATCH cx_uuid_error into data(lx_uuid) .
                    exception_message = cl_message_helper=>get_latest_t100_exception( lx_uuid )->if_message~get_longtext( ).
                    ##NO_HANDLER
                ENDTRY.

                ls_bom_inpt-fgmat = ls_plor-Material.
                ls_bom_inpt-prdvr = ls_plor-ProductionVersion.
                ls_bom_inpt-plant = ls_plor-ProductionPlant.
                ls_bom_inpt-fquan = ls_plor-PlannedTotalQtyInBaseUnit.
                ls_bom_inpt-bomvr = ls_plor-BillOfMaterialVariant.

                call method zcl_pord_cret=>get_pln_bom
                  EXPORTING
                    ip_data = ls_bom_inpt
                  IMPORTING
                    ep_data = data(lt_bom_data)
                    ep_bomn = ls_head_data-bomno.

                append : ls_head_data to lt_head_data.

                if lt_bom_data is not initial.
                    loop at lt_bom_data into data(ls_bom_data).
                        TRY.
                          ls_item_data-sap_uuid = getprd_uuid->create_uuid_x16( ).
                          CATCH cx_uuid_error into lx_uuid .
                            exception_message = cl_message_helper=>get_latest_t100_exception( lx_uuid )->if_message~get_longtext( ).
                            ##NO_HANDLER
                        ENDTRY.

                        ls_item_data-plnor = ls_head_data-plnor.
                        ls_item_data-prver = ls_bom_data-ProductionVersion.
                        ls_item_data-fg_uuid = ls_head_data-sap_uuid.
                        ls_item_data-matnr = ls_head_data-matnr.
                        ls_item_data-maktx = ls_mat-b-ProductDescription.
                        ls_item_data-fquan = ls_bom_data-BOMHeaderQuantityInBaseUnit.
                        ls_item_data-funit = ls_bom_data-BOMHeaderBaseUnit.
                        ls_item_data-compo = ls_bom_data-BillOfMaterialComponent.
                        ls_item_data-cptxt = ls_bom_data-ComponentDescription.
                        ls_item_data-cmpqt = ls_bom_data-BillOfMaterialItemQuantity.
                        ls_item_data-cmput = ls_bom_data-BillOfMaterialItemUnit.
                        ls_item_data-cmclq = ls_bom_data-ComponentQuantityInBaseUoM.
                        ls_item_data-cmclu = ls_bom_data-BillOfMaterialItemUnit.
                        ls_item_data-plant = ls_bom_data-Plant.
                        ls_item_data-stloc = ls_bom_data-ProdOrderIssueLocation.
                        ls_item_data-unrst = zcl_pord_cret=>get_unrs_stk(   ip_matnr = ls_item_data-compo
                                                                            ip_werks = ls_item_data-plant
                                                                            ip_lgort = ls_item_data-stloc ).
                        ls_item_data-stuom = ls_item_data-cmclu.
                        ls_item_data-ernam = CL_ABAP_CONTEXT_INFO=>get_user_technical_name( ).
                        ls_item_data-ortyp = ls_head_data-aucat.
                        ls_item_data-upflg = space.

                        append : ls_item_data to lt_item_data.
                         clear : ls_item_data.
                    endloop.
                endif.
                clear : ls_plor, ls_mat, ls_plnt, ls_head_data, ls_pord, ls_mrp.
                free : lt_bom_data.
            endloop.

            if lt_head_data is not initial.
                delete lt_head_data where prdor is not initial.
                if lt_head_data is not initial.
                    ep_data_head = CORRESPONDING #( lt_head_data ).
                endif.
            endif.
            if lt_item_data is not initial.
                ep_data_bom = CORRESPONDING #( lt_item_data ).
            endif.

            clear : ls_head_data, getprd_uuid, ls_plnt, ls_mat, ls_param, lv_sylang, lv_tims, lv_mver_cnt.
        endif.
    endif.

    free : lt_item_data, lt_head_data, lt_bom_data, lt_plor, lt_pord, lt_mat, lt_plnt, lt_mrp.
  ENDMETHOD.


  METHOD GET_PLN_BOM.

    data : ls_bom_table type ty_bom_table,
           lt_bom_table type tt_bom_table.

        READ ENTITIES OF I_BillOfMaterialTP_2  ##EML_IN_LOOP_OK
        ENTITY BillOfMaterial
        EXECUTE ExplodeBOM
        FROM VALUE #(   (   plant                    = ip_data-plant
                            material                 = ip_data-fgmat
                            billofmaterialvariant    = ip_data-bomvr

                            %param-bomexplosionapplication = 'PP01'
                            %param-requiredquantity        = ip_data-fquan
                            %param-explodebomlevelvalue    = 0
                            %param-bomexplosionismultilevel = ' ' ) )
        RESULT DATA(lt_bom_result)
        FAILED DATA(lt_bom_failed)
        REPORTED DATA(lt_bom_reported).

        if lt_bom_result is not initial.
            loop at lt_bom_result into data(ls_bom_result).
                ls_bom_table = CORRESPONDING #( ls_bom_result-%param ).
                ep_bomn = ls_bom_table-ParentBillOfMaterial.
                append : ls_bom_table to lt_bom_table.
                 clear : ls_bom_table.
            endloop.

            if lt_bom_result is not initial.
                ep_data = CORRESPONDING #( lt_bom_table ).
            endif.
        endif.

    clear : ls_bom_table.
    free : lt_bom_table, lt_bom_result, lt_bom_failed, lt_bom_reported.
  ENDMETHOD.


  METHOD CREATE_PLN_PORD.
        data : lt_head type standard table of zdt_pord_cr_head,
               ls_head type zdt_pord_cr_head,
               lt_item type standard table of zdt_pord_cr_item,
               ls_item type zdt_pord_cr_item,
               lt_cret_pln type tt_cret_pln.

        free : lt_message, ls_message.

        ls_head = ip_head.

        MODIFY ENTITIES OF I_ProductionOrderTP PRIVILEGED  ##EML_IN_LOOP_OK
        ENTITY ProductionOrder
        CREATE FIELDS (
         productionplant
         productionordertype
         orderplannedtotalqty
         PlannedOrder
         ProductionOrderText
        )
        WITH VALUE #(
         (
            %cid = |CID-{ ls_head-plnor }|
            %data-productionplant = ls_head-werks
            %data-PlannedOrder = ls_head-plnor
            %data-productionordertype = ls_head-autyp
            %data-orderplannedtotalqty = ls_head-menge
            %data-ProductionOrderText = |Created from { ls_head-plnor }|
          )
        )
        FAILED data(lt_failed)
        REPORTED data(lt_reported)
        MAPPED data(lt_mapped)  ##NO_TEXT.

        if lt_mapped is not initial.
           ep_map = CORRESPONDING #( lt_mapped ).
        elseif lt_failed is not initial and lt_reported is not initial.
            loop at lt_reported-productionorder into data(ls_reported).
                data(lo_ceror) = ls_reported-%msg.

                if lo_ceror->m_severity eq if_abap_behv_message=>severity-error.
                    ls_message-msgid = lo_ceror->if_t100_message~t100key-msgid.
                    ls_message-msgno = lo_ceror->if_t100_message~t100key-msgno.
*                    case lo_ceror->m_severity.
*                        WHEN if_abap_behv_message=>severity-error.
*                            ls_message-msgty = 'E'.
*                        WHEN if_abap_behv_message=>severity-success.
*                            ls_message-msgty = 'S'.
*                    endcase.
                    ls_message-msgty = lo_ceror->if_t100_dyn_msg~msgty.
                    ls_message-msgv1 = lo_ceror->if_t100_dyn_msg~msgv1. "lo_ceror->if_t100_message~t100key-attr1.
                    ls_message-msgv2 = lo_ceror->if_t100_dyn_msg~msgv2. "lo_ceror->if_t100_message~t100key-attr2.
                    ls_message-msgv3 = lo_ceror->if_t100_dyn_msg~msgv3. "lo_ceror->if_t100_message~t100key-attr3.
                    ls_message-msgv4 = lo_ceror->if_t100_dyn_msg~msgv4. "lo_ceror->if_t100_message~t100key-attr4.

                    append : ls_message to lt_message.
                     clear : ls_message, ls_reported.
                endif.
            endloop.
            if lt_message is not initial.
                ep_eror = CORRESPONDING #( lt_message ).
            endif.
        endif.
        clear : ls_head.
    free : lt_failed, lt_reported, lt_mapped, lt_head, lt_item, ls_message, lt_message.
  ENDMETHOD.


  METHOD GET_VER_COUNT.
    select count( * )
      from I_ProductionVersionTP
     where Material eq @ip_matnr
       and Plant eq @ip_plant
      into @data(lv_count).

    rt_count = lv_count.

    clear : lv_count.
  ENDMETHOD.
ENDCLASS.
