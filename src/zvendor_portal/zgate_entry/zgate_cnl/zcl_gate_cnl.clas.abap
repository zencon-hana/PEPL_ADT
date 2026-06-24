CLASS zcl_gate_cnl DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    TYPES : tt_map_early type response for mapped early zi_gate_cnl,
            tt_fail_early type response for failed early zi_gate_cnl,
            tt_rept_early type response for reported early zi_gate_cnl.

    TYPES : tt_keys_cgnt type table for action import zi_gate_cnl~cancelgateentry,
            tt_rslt_cgnt type table for action result zi_gate_cnl~cancelgateentry,
            tt_keys_irvd type table for action import zi_gate_cnl~invcrecvd,
            tt_rslt_irvd type table for action result zi_gate_cnl~invcrecvd.

    types : ty_gate_entry type zdt_gate_entry,
            tt_gate_entry type standard table of zdt_gate_entry with default key.

    TYPES : tt_range_date TYPE RANGE OF budat,
            ty_lifnr type n length 10.

    data : ls_gate_entry type ty_gate_entry,
           lt_gate_entry type tt_gate_entry.

    METHODS :   cancelgateentry importing   keys        type    tt_keys_cgnt
                                exporting   ep_tabl     type    tt_gate_entry
                                changing    result      type    tt_rslt_cgnt
                                            mapped      type    tt_map_early
                                            failed      type    tt_fail_early
                                            reported    type    tt_rept_early,

                invcrecvd   importing   keys    type   tt_keys_irvd
                            exporting   ep_tabl type   tt_gate_entry
                            changing    result  type   tt_rslt_irvd
                                        mapped  type   tt_map_early
                                        failed  type   tt_fail_early
                                        reported    type tt_rept_early.

    CLASS-METHODS : get_fiscal_dates   IMPORTING ip_zxdat TYPE budat
                                       RETURNING VALUE(rt_date) type tt_range_date,

                    check_dupl importing ip_ven_no type ty_lifnr
                                         ip_inv_no type xblnr
                                         ip_inv_dt type tt_range_date
                               returning value(rt_dupl) type tt_gate_entry,

                    check_mcnl importing ip_mblnr type mblnr
                                         ip_mjahr type mjahr
                               returning value(rt_flag) type string.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_GATE_CNL IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
  ENDMETHOD.


  METHOD cancelgateentry.
    if keys is not initial.
        select *
          from zi_gate_cnl
           for all entries in @keys
         where SapUuid eq @keys-SapUuid
           and GateNo eq @keys-GateNo
          into table @data(lt_enty).

        if lt_enty is not initial.

            select *
              from zdt_gate_entry "#EC CI_NO_TRANSFORM
               for all entries in @lt_enty
             where sap_uuid eq @lt_enty-SapUuid
               and gate_no eq @lt_enty-GateNo
              into table @data(lt_tabl).

            if lt_tabl is not initial.
                loop at lt_tabl into data(ls_tabl).
                    if ls_tabl-stat_ind is initial.
                        ls_gate_entry = CORRESPONDING #( ls_tabl ).
                        ls_gate_entry-stat_ind = 'X'.
                        ls_gate_entry-reason_code = keys[ 1 ]-%param-reason.
                        ls_gate_entry-last_changed_by = cl_abap_context_info=>get_user_technical_name(  ).
                        GET TIME STAMP FIELD ls_gate_entry-last_changed_at.
                        GET TIME STAMP FIELD ls_gate_entry-local_last_changed_at.

                        append : ls_gate_entry to lt_gate_entry.
                         clear : ls_gate_entry, ls_tabl.
                    endif.
                endloop.
            endif.

            if lt_gate_entry is not initial.
                ep_tabl = CORRESPONDING #( lt_gate_entry ).
            endif.
        endif.

        READ ENTITIES OF ZI_GATE_CNL
        ENTITY zi_gate_cnl
        ALL FIELDS WITH CORRESPONDING #( keys )
        RESULT DATA(lt_result)
        FAILED DATA(lt_failed)
        REPORTED DATA(lt_reported).

        result = VALUE #( for ls_result in lt_result ( %key-SapUuid = ls_result-SapUuid
                                                       %key-GateNo = ls_result-GateNo
                                                       %param = CORRESPONDING #( DEEP ls_result ) ) ).
    endif.

    free : lt_result, lt_failed, lt_reported, lt_gate_entry, lt_enty, lt_tabl.
  ENDMETHOD.


  METHOD invcrecvd.
    if keys is not initial.
        select *
          from zi_gate_cnl
           for all entries in @keys
         where SapUuid eq @keys-SapUuid
           and GateNo eq @keys-GateNo
          into table @data(lt_enty).

        if lt_enty is not initial.
            select *
              from zdt_gate_entry "#EC CI_NO_TRANSFORM
               for all entries in @lt_enty
             where sap_uuid eq @lt_enty-SapUuid
               and gate_no eq @lt_enty-GateNo
              into table @data(lt_tabl).

            if lt_tabl is not initial.
                loop at lt_tabl into data(ls_tabl).
                    if ls_tabl-stat_ind is initial.
                        ls_gate_entry = CORRESPONDING #( ls_tabl ).
                        ls_gate_entry-inv_recvd = 'X'.
                        ls_gate_entry-last_changed_by = cl_abap_context_info=>get_user_technical_name(  ).
                        GET TIME STAMP FIELD ls_gate_entry-last_changed_at.
                        GET TIME STAMP FIELD ls_gate_entry-local_last_changed_at.

                        append : ls_gate_entry to lt_gate_entry.
                         clear : ls_gate_entry, ls_tabl.
                    endif.
                endloop.
            endif.

            if lt_gate_entry is not initial.
                ep_tabl = CORRESPONDING #( lt_gate_entry ).
            endif.
        endif.

        READ ENTITIES OF ZI_GATE_CNL
        ENTITY zi_gate_cnl
        ALL FIELDS WITH CORRESPONDING #( keys )
        RESULT DATA(lt_result)
        FAILED DATA(lt_failed)
        REPORTED DATA(lt_reported).

        result = VALUE #( for ls_result in lt_result ( %key-SapUuid = ls_result-SapUuid
                                                       %key-GateNo = ls_result-GateNo
                                                       %param = CORRESPONDING #( DEEP ls_result ) ) ).
    endif.

    free : lt_result, lt_failed, lt_reported, lt_gate_entry, lt_enty, lt_tabl.
  ENDMETHOD.


  METHOD get_fiscal_dates.
    DATA : lv_budat    TYPE budat,
           lv_fyear    TYPE n LENGTH 4,
           lv_pfyear   TYPE n LENGTH 4,
           lv_nfyear   TYPE n LENGTH 4,
           lv_chk_fdat TYPE budat,
           lv_chk_ldat TYPE budat,
           lv_fdate type budat,
           lv_ldate type budat.

    IF ip_zxdat IS NOT INITIAL.
      lv_budat = ip_zxdat.
      lv_fyear = lv_budat(4).

      IF lv_budat IS NOT INITIAL.
        CONCATENATE lv_fyear '0101' INTO lv_chk_fdat.
        CONCATENATE lv_fyear '0331' INTO lv_chk_ldat.

        IF lv_budat GE lv_chk_fdat AND lv_budat LE lv_chk_ldat.
          lv_pfyear = lv_fyear - 1.
          CONCATENATE lv_pfyear '0401' INTO lv_fdate.
          CONCATENATE lv_fyear '0331' INTO lv_ldate.
        ELSE.
          IF lv_budat GT lv_chk_ldat.
            lv_nfyear = lv_fyear + 1.
            CONCATENATE lv_fyear '0401' INTO lv_fdate.
            CONCATENATE lv_nfyear '0331' INTO lv_ldate.
          ENDIF.
        ENDIF.
      ENDIF.
    ENDIF.

    rt_date = VALUE #( ( sign = 'I' option = 'BT'   low = lv_fdate  high = lv_ldate ) ).

    CLEAR : lv_budat, lv_fyear, lv_pfyear, lv_nfyear, lv_chk_fdat, lv_chk_ldat,
            lv_fdate, lv_ldate.
  ENDMETHOD.


  METHOD check_dupl.
    select *
      from zdt_gate_entry
     where vend_no eq @ip_ven_no
       and vend_inv_no eq @ip_inv_no
       and vend_inv_dt in @ip_inv_dt
       and stat_ind eq ''
      into table @data(lt_entry).

    if lt_entry is not initial.
        rt_dupl = CORRESPONDING #( lt_entry ).
    endif.

    free : lt_entry.
  ENDMETHOD.


  METHOD check_mcnl.
    SELECT a~materialdocument,
           a~materialdocumentyear,
           b~materialdocumentitem,
           a~postingdate,
           a~referencedocument,
           a~documentdate,
           a~inventorytransactiontype,
           a~materialdocumentheadertext,
           b~supplier,
           b~ReversedMaterialDocument,
           b~ReversedMaterialDocumentYear,
           b~ReversedMaterialDocumentItem
      FROM i_materialdocumentheader_2 AS a
     INNER JOIN i_materialdocumentitem_2 AS b
        ON b~materialdocument EQ a~materialdocument
       AND b~materialdocumentyear EQ a~materialdocumentyear
     WHERE b~ReversedMaterialDocument eq @ip_mblnr
       AND b~ReversedMaterialDocumentYear eq @ip_mjahr
       and b~GoodsMovementType eq '102'
      INTO TABLE @DATA(it_mcnl).

    if it_mcnl is not initial.
        rt_flag = 'X'.
    endif.

    free :it_mcnl.
  ENDMETHOD.
ENDCLASS.
