CLASS zcl_man_gate DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    TYPES : tt_keys_gdat TYPE TABLE FOR ACTION IMPORT zi_man_gate~getdata,
            tt_keys_cret TYPE TABLE FOR ACTION IMPORT zi_man_gate~crtgateentry,
            tt_rslt_cret TYPE TABLE FOR ACTION RESULT zi_man_gate~crtgateentry.

    TYPES : tt_map_early  TYPE RESPONSE FOR MAPPED EARLY zi_man_gate,
            tt_fail_early TYPE RESPONSE FOR FAILED EARLY zi_man_gate,
            tt_rept_early TYPE RESPONSE FOR REPORTED EARLY zi_man_gate.

    TYPES : ty_gate_h TYPE zdt_man_gate_h,
            tt_gate_h TYPE STANDARD TABLE OF zdt_man_gate_h with default key,
            ty_gate_i TYPE zdt_man_gate_i,
            tt_gate_i TYPE STANDARD TABLE OF zdt_man_gate_i with default key,
            ty_gate type zdt_gate_entry,
            tt_gate type standard table of zdt_gate_entry with default key.

    TYPES : tt_range_month TYPE RANGE OF budat,
            ty_lifnr type n length 10.

    DATA : ls_gate_h TYPE ty_gate_h,
           lt_gate_h TYPE tt_gate_h,
           ls_gate_i TYPE ty_gate_i,
           lt_gate_i TYPE tt_gate_i,
           ls_gate   type ty_gate,
           lt_gate   type tt_gate.


    METHODS :   getdata   IMPORTING keys     TYPE tt_keys_gdat
                          EXPORTING ep_head  type tt_gate_h
                                    ep_item  type tt_gate_i
                          CHANGING  mapped   TYPE tt_map_early
                                    failed   TYPE tt_fail_early
                                    reported TYPE tt_rept_early,
      crtgateentry    IMPORTING keys     TYPE tt_keys_cret
                      exporting ep_head  type tt_gate_h
                                ep_gate  type tt_gate
                      CHANGING  result   TYPE tt_rslt_cret
                                mapped   TYPE tt_map_early
                                failed   TYPE tt_fail_early
                                reported TYPE tt_rept_early.

    CLASS-METHODS : check_dupl importing ip_ven_no type ty_lifnr
                                         ip_inv_no type xblnr
                                         ip_inv_dt type budat
                               returning value(rt_dupl) type tt_gate,
                    get_fiscal_dates   IMPORTING ip_zxdat TYPE budat
                                       EXPORTING ep_fdate TYPE budat
                                                 ep_ldate TYPE budat.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
    CLASS-METHODS:  get_uuid RETURNING VALUE(rt_uuid) TYPE sysuuid_x16,
      get_oqty IMPORTING ip_ebeln       TYPE ebeln
                         ip_ebelp       TYPE ebelp
                         ip_zxdat       TYPE d OPTIONAL
               RETURNING VALUE(rt_oqty) TYPE menge_d,
      get_unit IMPORTING ip_unit        TYPE meins OPTIONAL
               RETURNING VALUE(rt_unit) TYPE meins,
      get_month_dates IMPORTING ip_sydate      TYPE d
                      RETURNING VALUE(rt_date) TYPE tt_range_month.
ENDCLASS.



CLASS ZCL_MAN_GATE IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
  ENDMETHOD.


  METHOD getdata.
    types : ty_keys_chld type za_man_gate_item,
            tt_keys_chld type standard table of za_man_gate_item with empty key.

    data : lt_keys_chld type tt_keys_chld,
           ls_keys_chld type ty_keys_chld.

    data : lv_lifnr type ty_lifnr.

    IF keys IS NOT INITIAL.

        free : lt_keys_chld.

*        lt_keys_chld = VALUE #( FOR ls_key IN keys ( LINES OF CORRESPONDING tt_keys_chld( ls_key-%param-_itemabs ) ) ).

*          lv_lifnr = keys[ 1 ]-%param-ven_no.

*          SELECT *
*            FROM I_Supplier
*           WHERE Supplier EQ @lv_lifnr
*            INTO TABLE @DATA(lt_vend).

          SELECT *
            FROM I_PurchaseOrderAPI01"#EC CI_NO_TRANSFORM
             FOR ALL ENTRIES IN @keys "lt_keys_chld
           WHERE PurchaseOrder EQ @keys-%param-purc_doc_no "lt_keys_chld-purc_doc_no
            INTO TABLE @DATA(lt_pord_head)."#EC CI_ALL_FIELDS_NEEDED

          IF lt_pord_head IS NOT INITIAL.

           SELECT *
             FROM I_Supplier
              for all ENTRIES IN @lt_pord_head
            WHERE Supplier EQ @lt_pord_head-Supplier
             INTO TABLE @DATA(lt_vend).

            SELECT *
              FROM I_PurchaseOrderItemAPI01"#EC CI_NO_TRANSFORM
               FOR ALL ENTRIES IN @lt_pord_head
             WHERE PurchaseOrder EQ @lt_pord_head-PurchaseOrder
               and PurchasingDocumentDeletionCode eq ''
               and Material is not initial
              INTO TABLE @DATA(lt_pord_item)."#EC CI_ALL_FIELDS_NEEDED

            SELECT *
              FROM I_Plant
               FOR ALL ENTRIES IN @lt_pord_head"#EC CI_NO_TRANSFORM
             WHERE Plant EQ @lt_pord_head-SupplyingPlant
              INTO TABLE @DATA(lt_splnt)."#EC CI_ALL_FIELDS_NEEDED
          ENDIF.

          SELECT *
            FROM i_schedgagrmthdrapi01
             FOR ALL ENTRIES IN @keys "lt_keys_chld
           WHERE SchedulingAgreement EQ @keys-%param-purc_doc_no"lt_keys_chld-purc_doc_no
            INTO TABLE @DATA(lt_schd_head).

          IF lt_schd_head IS NOT INITIAL.
            SELECT *
              FROM i_schedgagrmtitmapi01
               FOR ALL ENTRIES IN @lt_schd_head "lt_keys_chld"
             WHERE SchedulingAgreement EQ @lt_schd_head-SchedulingAgreement
               and Material is not initial
               and PurchasingDocumentDeletionCode eq ''
              INTO TABLE @DATA(lt_schd_item).

            SELECT *
              FROM i_schedgagrmtitmcndnapi01
               FOR ALL ENTRIES IN @lt_schd_head
             WHERE SchedulingAgreement = @lt_schd_head-SchedulingAgreement
               AND ConditionRecord IS NOT INITIAL
              INTO TABLE @DATA(lt_schd_cond).

            SORT lt_schd_cond BY SCHEDULINGAGREEMENT ASCENDING
                                 SCHEDULINGAGREEMENTITEM ASCENDING
                                 ConditionRecord   DESCENDING.

            DELETE ADJACENT DUPLICATES FROM lt_schd_cond COMPARING SCHEDULINGAGREEMENT SCHEDULINGAGREEMENTITEM.

           SELECT *
             FROM I_Supplier
              for all ENTRIES IN @lt_schd_head
            WHERE Supplier EQ @lt_schd_head-Supplier
             INTO TABLE @lt_vend.
          ENDIF.

          DATA(head_uuid) = zcl_man_gate=>get_uuid( ).

          if lt_pord_head is not initial.
              read table lt_pord_head into data(ls_pord_head) index 1. "#EC CI_NOORDER

              if ls_pord_head-Supplier is not initial.
                READ TABLE lt_vend INTO DATA(ls_vend) with key Supplier = ls_pord_head-Supplier . "WITH KEY Supplier = lv_lifnr. "keys[ 1 ]-%param-ven_no.
              else.
                READ TABLE lt_splnt INTO DATA(ls_splnt) with key Plant = ls_pord_head-SupplyingPlant .
              endif.
          endif.

          if lt_schd_head is not initial.
              read table lt_schd_head into data(ls_schd_head) index 1. "#EC CI_NOORDER

              READ TABLE lt_vend INTO ls_vend with key Supplier = ls_schd_head-Supplier . "WITH KEY Supplier = lv_lifnr. "keys[ 1 ]-%param-ven_no.
          endif.

          ls_gate_h-sap_uuid = head_uuid.
          ls_gate_h-ven_no = COND #( WHEN ls_vend is not initial THEN ls_vend-Supplier
                                     ELSE COND #( WHEN ls_splnt is not initial THEN CONV #( ls_splnt-Plant ) ) ).
          ls_gate_h-ven_name = COND #( WHEN ls_vend is not initial THEN ls_vend-SupplierName
                                       ELSE COND #( WHEN ls_splnt is not initial THEN ls_splnt-PlantName ) ).
          ls_gate_h-purord_no = COND #( WHEN ls_schd_head is not initial THEN ls_schd_head-SchedulingAgreement
                                        ELSE COND #( WHEN ls_pord_head is not initial THEN ls_pord_head-PurchaseOrder ) ).
          ls_gate_h-veninv_no = keys[ 1 ]-%param-ven_inv_no.
          ls_gate_h-veninv_dt = keys[ 1 ]-%param-ven_inv_dt.
          ls_gate_h-dir_ind = '1'.
          ls_gate_h-vehicle_no = keys[ 1 ]-%param-vehicle_no.
          ls_gate_h-created_by = cl_abap_context_info=>get_user_technical_name( ).
          GET TIME STAMP FIELD ls_gate_h-created_at.

          APPEND : ls_gate_h TO lt_gate_h.
          CLEAR : ls_gate_h, ls_vend.

          IF lt_pord_item IS NOT INITIAL.
            LOOP AT lt_pord_item INTO DATA(ls_pord_item).
              READ TABLE lt_pord_head INTO ls_pord_head WITH KEY PurchaseOrder = ls_pord_item-PurchaseOrder.
              READ TABLE lt_vend INTO ls_vend WITH KEY Supplier = ls_pord_head-Supplier.
              READ TABLE lt_splnt INTO ls_splnt WITH KEY Plant = ls_pord_head-SupplyingPlant.

              ls_gate_i-sap_uuid = zcl_man_gate=>get_uuid( ).
              ls_gate_i-vend_no = COND #( WHEN ls_vend IS INITIAL THEN CONV #( ls_splnt-Plant )
                                          ELSE ls_vend-Supplier ).
              ls_gate_i-purord_no = ls_pord_item-PurchaseOrder.
              ls_gate_i-purord_item = ls_pord_item-PurchaseOrderItem.
              ls_gate_i-head_uuid = head_uuid.
              if ls_pord_item-OrderPriceUnit eq ls_pord_item-PurchaseOrderQuantityUnit.
                    ls_gate_i-del_note_unit = zcl_man_gate=>get_unit( ip_unit = ls_pord_item-OrderPriceUnit ).
              elseif ls_pord_item-OrderPriceUnit ne ls_pord_item-PurchaseOrderQuantityUnit.
                    ls_gate_i-del_note_unit = zcl_man_gate=>get_unit( ip_unit = ls_pord_item-PurchaseOrderQuantityUnit ).
              endif.
              ls_gate_i-sch_open_qty = zcl_man_gate=>get_oqty( ip_ebeln = ls_gate_i-purord_no ip_ebelp = ls_gate_i-purord_item ).
              if ls_pord_item-OrderPriceUnit eq ls_pord_item-PurchaseOrderQuantityUnit.
                ls_gate_i-sch_oqty_unit = zcl_man_gate=>get_unit( ip_unit = ls_pord_item-OrderPriceUnit ).
              elseif ls_pord_item-OrderPriceUnit ne ls_pord_item-PurchaseOrderQuantityUnit.
                ls_gate_i-sch_oqty_unit = zcl_man_gate=>get_unit( ip_unit = ls_pord_item-PurchaseOrderQuantityUnit ).
              endif.
              ls_gate_i-net_amount = ls_pord_item-NetPriceAmount.
              if ls_pord_item-NetPriceQuantity = 0.
                 ls_gate_i-qty_per = 1.
              else.
                 ls_gate_i-qty_per = ls_pord_item-NetPriceQuantity.
              endif.
              ls_gate_i-total_amount = ( ( ls_gate_i-net_amount * ls_gate_i-del_note_qty ) /  ls_gate_i-qty_per ).
              ls_gate_i-material = ls_pord_item-Material.
              ls_gate_i-mat_text = ls_pord_item-PurchaseOrderItemText.
              ls_gate_i-comp_code = ls_pord_item-CompanyCode.
              ls_gate_i-plant = ls_pord_item-Plant.
              ls_gate_i-str_loc = ls_pord_item-StorageLocation.
              ls_gate_i-ven_name = COND #( WHEN ls_vend IS INITIAL and ls_splnt is not initial THEN ls_splnt-PlantName
                                           ELSE ls_vend-SupplierName ).
              ls_gate_i-gate_cat = COND #( WHEN ls_vend IS INITIAL and ls_splnt is not initial THEN 'STO'
                                           ELSE 'MAN' ).
              ls_gate_i-createdby = cl_abap_context_info=>get_user_technical_name( ).
              GET TIME STAMP FIELD ls_gate_i-createdat.

              APPEND : ls_gate_i TO lt_gate_i.
              CLEAR : ls_gate_i, ls_vend, ls_splnt.
            ENDLOOP.
          ENDIF.

          if lt_schd_item is not initial.
            LOOP AT lt_schd_item INTO DATA(ls_schd_item).
              READ TABLE lt_schd_head INTO ls_schd_head WITH KEY SchedulingAgreement = ls_schd_item-SchedulingAgreement.
              READ TABLE lt_schd_cond INTO DATA(ls_schd_cond) WITH KEY SchedulingAgreement = ls_schd_item-SchedulingAgreement
                                                                       SCHEDULINGAGREEMENTITEM  = ls_schd_item-SchedulingAgreementItem.
              READ TABLE lt_vend INTO ls_vend WITH KEY Supplier = ls_schd_head-Supplier.

              ls_gate_i-sap_uuid = zcl_man_gate=>get_uuid( ).
              ls_gate_i-vend_no = ls_vend-Supplier.
              ls_gate_i-purord_no = ls_schd_item-SchedulingAgreement.
              ls_gate_i-purord_item = ls_schd_item-SchedulingAgreementItem.
              ls_gate_i-head_uuid = head_uuid.
              if ls_schd_item-OrderPriceUnit eq ls_schd_item-OrderQuantityUnit.
                ls_gate_i-del_note_unit = zcl_man_gate=>get_unit( ip_unit = ls_schd_item-OrderPriceUnit ).
              elseif ls_schd_item-OrderPriceUnit ne ls_schd_item-OrderQuantityUnit.
                ls_gate_i-del_note_unit = zcl_man_gate=>get_unit( ip_unit = ls_schd_item-OrderQuantityUnit ).
              endif.
              ls_gate_i-sch_open_qty = zcl_man_gate=>get_oqty( ip_ebeln = ls_gate_i-purord_no ip_ebelp = ls_gate_i-purord_item ).
              if ls_schd_item-OrderPriceUnit eq ls_schd_item-OrderQuantityUnit.
                ls_gate_i-sch_oqty_unit = zcl_man_gate=>get_unit( ip_unit = ls_schd_item-OrderPriceUnit ).
              elseif ls_schd_item-OrderPriceUnit ne ls_schd_item-OrderQuantityUnit.
                ls_gate_i-sch_oqty_unit = zcl_man_gate=>get_unit( ip_unit = ls_schd_item-OrderQuantityUnit ).
              endif.
              ls_gate_i-net_amount = ls_schd_cond-ConditionRateAmount.
*              ls_gate_i-net_amount = ls_schd_item-NetPriceAmount.
              ls_gate_i-qty_per = ls_schd_cond-ConditionQuantity.
*              ls_gate_i-qty_per = ls_schd_item-NetPriceQuantity.
              ls_gate_i-total_amount = ( ( ls_gate_i-net_amount * ls_gate_i-del_note_qty ) /  ls_gate_i-qty_per ).
              ls_gate_i-material = ls_schd_item-Material.
              ls_gate_i-mat_text = ls_schd_item-PurchasingDocumentItemText.
              ls_gate_i-comp_code = ls_schd_item-CompanyCode.
              ls_gate_i-plant = ls_schd_item-Plant.
              ls_gate_i-str_loc = ls_schd_item-StorageLocation.
              ls_gate_i-ven_name = COND #( WHEN ls_vend IS INITIAL and ls_splnt is not initial THEN ls_splnt-PlantName
                                           ELSE ls_vend-SupplierName ).
              ls_gate_i-gate_cat = COND #( WHEN ls_vend IS INITIAL and ls_splnt is not initial THEN 'STO'
                                           ELSE 'MAN' ).
              ls_gate_i-createdby = cl_abap_context_info=>get_user_technical_name( ).
              GET TIME STAMP FIELD ls_gate_i-createdat.
              APPEND : ls_gate_i TO lt_gate_i.
              CLEAR : ls_gate_i, ls_vend, ls_splnt.
            ENDLOOP.
          endif.

          if lt_gate_h is not initial.
            ep_head = CORRESPONDING #( DEEP lt_gate_h ).
          endif.

          if lt_gate_i is not initial.
            ep_item = CORRESPONDING #( DEEP lt_gate_i ).
          endif.
        ENDIF.

        free : lt_gate_h, lt_gate_i, lt_vend, lt_splnt, lt_schd_item,
               lt_schd_head, lt_pord_item, lt_pord_head.
  ENDMETHOD.


  METHOD crtgateentry.
    if keys is not initial.
        select *
          from zc_man_gate
           for all entries in @keys
         where SapUuid eq @keys-SapUuid
           and PurordNo eq @keys-PurordNo
          into table @data(lt_head_enty).

        if lt_head_enty is not initial.
            select *
              from zdt_man_gate_h  "#EC CI_NO_TRANSFORM
               for all entries in @lt_head_enty
             where sap_uuid eq @lt_head_enty-SapUuid
               and purord_no eq @lt_head_enty-PurordNo
              into table @data(lt_head).

            if lt_head is not initial.
                select *
                  from zdt_man_gate_i  "#EC CI_NO_TRANSFORM
                   for all entries in @lt_head
                 where head_uuid eq @lt_head-sap_uuid
                   and purord_no eq @lt_head-purord_no
                  into table @data(lt_item).

                if lt_item is not initial.
                    loop at lt_item into data(ls_item).
                        read table lt_head into data(ls_head) with key sap_uuid = ls_item-head_uuid
                                                                       purord_no = ls_item-purord_no.
                        if ls_item-del_note_qty gt 0.
                            ls_gate-sap_uuid = zcl_man_gate=>get_uuid( ).
                            ls_gate-gate_no  = ''. "gate_no.
                            ls_gate-gate_cat = ls_item-gate_cat.
                            ls_gate-dir_ind  = ls_head-dir_ind.
                            ls_gate-vend_inv_no = ls_head-veninv_no.
                            ls_gate-vend_inv_dt = ls_head-veninv_dt.
                            ls_gate-vend_no = ls_item-vend_no.
                            ls_gate-vend_name = ls_item-ven_name.
                            ls_gate-purord_no = ls_item-purord_no.
                            ls_gate-purord_item = ls_item-purord_item.
                            ls_gate-comp_code = ls_item-comp_code.
                            ls_gate-plant = ls_item-plant.
                            ls_gate-str_loc = ls_item-str_loc.
                            ls_gate-material = ls_item-material.
                            ls_gate-mat_text = ls_item-mat_text.
                            ls_gate-del_note_qty = ls_item-del_note_qty.
                            ls_gate-del_note_unit = ls_item-del_note_unit.
                            ls_gate-vehicle_no = ls_head-vehicle_no.
                            ls_gate-created_by = ls_head-created_by.
                            GET TIME STAMP FIELD ls_gate-created_at.

                            append : ls_gate to lt_gate.
                             clear : ls_gate, ls_head.
                        endif.
                    endloop.

                    if lt_gate is not initial.
                        ep_gate = CORRESPONDING #( DEEP lt_gate ).
                        ep_head = CORRESPONDING #( DEEP lt_head ).
                    endif.
                endif.
            endif.
        endif.

        READ ENTITIES OF ZI_MAN_GATE
        ENTITY zi_man_gate
        ALL FIELDS WITH CORRESPONDING #( DEEP keys )
        RESULT DATA(lt_result).

        result = VALUE #( for ls_result in lt_result ( %key = ls_result-%key
                                                       %param = CORRESPONDING #( DEEP ls_result ) ) ).
    endif.

    free : lt_head, lt_gate, lt_item, lt_head_enty.
  ENDMETHOD.


  METHOD get_uuid.
    DATA: exc TYPE REF TO cx_uuid_error.
    DATA(get_uuid) = cl_uuid_factory=>create_system_uuid( ).

    TRY.
        DATA(uuid_po)    = get_uuid->create_uuid_x16( ).

        rt_uuid = uuid_po.
        CLEAR : uuid_po.
      CATCH cx_uuid_error INTO exc.
        DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( exc )->if_message~get_longtext( ).
        "handle exception
    ENDTRY.
  ENDMETHOD.


  METHOD get_oqty.
*    if ip_zxdat is not initial.
*        data(lt_date) = zcl_gate_head=>get_month_dates( ip_sydate = ip_zxdat ).
*    elseif ip_zxdat is initial.
    DATA(lt_date) = zcl_man_gate=>get_month_dates( ip_sydate = cl_abap_context_info=>get_system_date( ) ).
*    endif.

    SELECT *
      FROM I_PurOrdScheduleLineAPI01
     WHERE PurchaseOrder EQ @ip_ebeln
       AND PurchaseOrderItem EQ @ip_ebelp
*       and ScheduleLineDeliveryDate in @lt_date
      INTO TABLE @DATA(it_p_schl).            "#EC CI_ALL_FIELDS_NEEDED

    IF it_p_schl IS INITIAL.
      SELECT *
         FROM I_SchedglineApi01
        WHERE SchedulingAgreement EQ @ip_ebeln
          AND SchedulingAgreementItem EQ @ip_ebelp
          AND ScheduleLineDeliveryDate IN @lt_date
         INTO TABLE @DATA(it_s_schl).         "#EC CI_ALL_FIELDS_NEEDED

      IF it_s_schl IS NOT INITIAL.
*          sort it_s_schl by SchedulingAgreement ASCENDING
*                            SchedulingAgreementItem ASCENDING
*                            ScheduleLine DESCENDING.
*
*          DELETE ADJACENT DUPLICATES FROM it_s_schl COMPARING SchedulingAgreement SchedulingAgreementItem.
      ENDIF.

    ELSE.
*       sort it_p_schl by PurchaseOrder ASCENDING
*                         PurchaseOrderItem ASCENDING
*                         PurchaseOrderScheduleLine DESCENDING.
*
*       delete ADJACENT DUPLICATES FROM it_p_schl comparing PurchaseOrder PurchaseOrderItem.
    ENDIF.

    IF it_p_schl IS NOT INITIAL.
      LOOP AT it_p_schl INTO DATA(wa_p_schl) WHERE PurchaseOrder = ip_ebeln
                                               AND PurchaseOrderItem = ip_ebelp.
        CASE wa_p_schl-DelivDateCategory.
          WHEN '1'.
            IF wa_p_Schl-ScheduleLineOrderQuantity GT wa_p_schl-RoughGoodsReceiptQty.
              rt_oqty = rt_oqty + ( wa_p_Schl-ScheduleLineOrderQuantity - wa_p_schl-RoughGoodsReceiptQty ).
            ENDIF.
          WHEN OTHERS.
            IF wa_p_Schl-ScheduleLineOrderQuantity GT wa_p_schl-RoughGoodsReceiptQty.
              IF rt_oqty GT 0.
                rt_oqty = rt_oqty + ( wa_p_Schl-ScheduleLineOrderQuantity - wa_p_schl-RoughGoodsReceiptQty ).
              ELSE.
                rt_oqty = wa_p_Schl-ScheduleLineOrderQuantity - wa_p_schl-RoughGoodsReceiptQty.
              ENDIF.
            ENDIF.
        ENDCASE.
        CLEAR : wa_p_schl.
      ENDLOOP.
    ENDIF.



    IF it_s_schl IS NOT INITIAL.

      LOOP AT it_s_schl INTO DATA(wa_s_schl) WHERE SchedulingAgreement = ip_ebeln
                                               AND SchedulingAgreementItem = ip_ebelp.
        CASE wa_s_schl-DelivDateCategory.
          WHEN '1'.
            IF wa_s_Schl-ScheduleLineOrderQuantity GT wa_s_schl-RoughGoodsReceiptQty.
              rt_oqty = rt_oqty + ( wa_s_Schl-ScheduleLineOrderQuantity - wa_s_schl-RoughGoodsReceiptQty ).
            ENDIF.
          WHEN OTHERS.
            IF wa_s_Schl-ScheduleLineOrderQuantity GT wa_s_schl-RoughGoodsReceiptQty.
              IF rt_oqty GT 0.
                rt_oqty = rt_oqty + ( wa_s_Schl-ScheduleLineOrderQuantity - wa_s_schl-RoughGoodsReceiptQty ).
              ELSE.
                rt_oqty = wa_s_Schl-ScheduleLineOrderQuantity - wa_s_schl-RoughGoodsReceiptQty.
              ENDIF.
            ENDIF.
        ENDCASE.
        CLEAR : wa_s_schl.
      ENDLOOP.

    ENDIF.
    CLEAR: wa_s_schl, wa_p_schl.
    FREE : it_s_schl, it_p_schl.
  ENDMETHOD.


  METHOD get_month_dates.
    DATA : lv_first_day TYPE d,
           lv_last_day  TYPE d.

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


  METHOD get_unit.
    IF ip_unit IS NOT INITIAL.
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
    ENDIF.
  ENDMETHOD.


  METHOD CHECK_DUPL.
    data : rg_budat type range of budat.

    call method zcl_man_gate=>get_fiscal_dates
      EXPORTING
        ip_zxdat = ip_inv_dt
      IMPORTING
        ep_fdate = data(lv_fdate)
        ep_ldate = data(lv_ldate).

    rg_budat = VALUE #( ( sign = 'I' option = 'BT' low = lv_fdate high = lv_ldate ) ).

    select *
      from zdt_gate_entry
     where vend_no eq @ip_ven_no
       and vend_inv_no eq @ip_inv_no
       and vend_inv_dt in @rg_budat
       and stat_ind eq ''
      into table @data(lt_entry).

    if lt_entry is not initial.
        rt_dupl = CORRESPONDING #( lt_entry ).
    endif.

    free : rg_budat.
  ENDMETHOD.


  METHOD GET_FISCAL_DATES.
    DATA : lv_budat    TYPE budat,
           lv_fyear    TYPE n LENGTH 4,
           lv_pfyear   TYPE n LENGTH 4,
           lv_nfyear   TYPE n LENGTH 4,
           lv_chk_fdat TYPE budat,
           lv_chk_ldat TYPE budat.

    IF ip_zxdat IS NOT INITIAL.
      lv_budat = ip_zxdat.
      lv_fyear = lv_budat(4).

      IF lv_budat IS NOT INITIAL.
        CONCATENATE lv_fyear '0101' INTO lv_chk_fdat.
        CONCATENATE lv_fyear '0331' INTO lv_chk_ldat.

        IF lv_budat GE lv_chk_fdat AND lv_budat LE lv_chk_ldat.
          lv_pfyear = lv_fyear - 1.
          CONCATENATE lv_pfyear '0401' INTO ep_fdate.
          CONCATENATE lv_fyear '0331' INTO ep_ldate.
        ELSE.
          IF lv_budat GT lv_chk_ldat.
            lv_nfyear = lv_fyear + 1.
            CONCATENATE lv_fyear '0401' INTO ep_fdate.
            CONCATENATE lv_nfyear '0331' INTO ep_ldate.
          ENDIF.
        ENDIF.
      ENDIF.
    ENDIF.
    CLEAR : lv_budat, lv_fyear, lv_pfyear, lv_nfyear, lv_chk_fdat, lv_chk_ldat.
  ENDMETHOD.
ENDCLASS.
