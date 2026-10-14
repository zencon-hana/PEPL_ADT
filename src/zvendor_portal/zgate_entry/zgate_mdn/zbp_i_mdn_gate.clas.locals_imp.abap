CLASS lhc_buffer DEFINITION.
  PUBLIC SECTION.

    TYPES : BEGIN OF ty_buff.
              INCLUDE TYPE zdt_mdn_gate AS data.
    TYPES :   stats TYPE c LENGTH 6,
            END OF ty_buff.

    TYPES tt_buff TYPE TABLE OF ty_buff WITH DEFAULT KEY.

    CLASS-DATA : mt_buff TYPE tt_buff.

ENDCLASS.

CLASS lhc_ZI_MDN_GATE DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR zi_mdn_gate RESULT result.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zi_mdn_gate RESULT result.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR zi_mdn_gate RESULT result.

    METHODS update FOR MODIFY
      IMPORTING entities FOR UPDATE zi_mdn_gate.

    METHODS precheck_update FOR PRECHECK
      IMPORTING entities FOR UPDATE zi_mdn_gate.

    METHODS read FOR READ
      IMPORTING keys FOR READ zi_mdn_gate RESULT result.

    METHODS lock FOR LOCK
      IMPORTING keys FOR LOCK zi_mdn_gate.

    METHODS addinv FOR MODIFY
      IMPORTING keys FOR ACTION zi_mdn_gate~addinv RESULT result.

    METHODS cretgate FOR MODIFY
      IMPORTING keys FOR ACTION zi_mdn_gate~cretgate RESULT result.

    METHODS precheck_cretgate FOR PRECHECK
      IMPORTING keys FOR ACTION zi_mdn_gate~cretgate.

    METHODS getmdn FOR MODIFY
      IMPORTING keys FOR ACTION zi_mdn_gate~getmdn.

    METHODS precheck_getmdn FOR PRECHECK
      IMPORTING keys FOR ACTION zi_mdn_gate~getmdn.

ENDCLASS.

CLASS lhc_ZI_MDN_GATE IMPLEMENTATION.

  METHOD get_instance_features.
  ENDMETHOD.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD update.
    if entities is not initial.
        data(lv_user) = cl_abap_context_info=>get_user_technical_name( ).

        select *
          from zdt_mdn_gate
           for all entries in @entities
         where purord_no eq @entities-PurordNo
           and purord_item eq @entities-PurordItem
           and created_by eq @lv_user
          into table @data(lt_tabl)."#EC CI_ALL_FIELDS_NEEDED

        loop at entities into data(ls_enty).
            loop at lt_tabl into data(ls_tabl) where purord_no eq ls_enty-PurordNo
                                                 and purord_item eq ls_enty-PurordItem.

                ls_tabl-vend_inv_dt = COND #( WHEN ls_enty-%control-VendInvDt eq '01' THEN ls_enty-VendInvDt
                                            ELSE ls_tabl-vend_inv_dt ).


                modify : lt_tabl from ls_tabl.
                 clear : ls_tabl.
            endloop.
        endloop.

        loop at lt_tabl into ls_tabl.
            INSERT VALUE #( stats = 'UPDT' data = CORRESPONDING #( ls_tabl ) ) INTO TABLE lhc_buffer=>mt_buff.
            clear : ls_tabl.
        endloop.
    endif.
  ENDMETHOD.

  METHOD precheck_update.
    data : lv_fchar type string,
           lv_lchar type string,
           lv_xblnr type string,
           lv_zxdat type budat,
           lv_strln type i,
           lv_budat type budat.

    data(lv_user) = cl_abap_context_info=>get_user_technical_name( ).

    if entities is not initial.
        select *
          from zi_mdn_gate
           for all entries in @entities
         where PurordNo eq @entities-PurordNo
           and PurordItem eq @entities-PurordItem
           and CreatedBy eq @lv_user
          into table @data(it_tabl)."#EC CI_ALL_FIELDS_NEEDED

        loop at entities into data(wa_enty).
          loop at it_tabl into data(wa_tabl) where PurordNo eq wa_enty-PurordNo
                                               and PurordItem eq wa_enty-PurordItem.
                lv_xblnr = COND #( WHEN wa_enty-%control-VendInvNo eq '01' THEN wa_enty-VendInvNo
                                   ELSE wa_tabl-VendInvNo ).

                lv_zxdat = COND #( WHEN wa_enty-%control-VendInvDt eq '01' THEN wa_enty-VendInvDt
                                   ELSE wa_tabl-VendInvDt ).

                if lv_xblnr is not initial.
                    lv_strln = strlen( lv_xblnr ).
                    lv_fchar = lv_xblnr(1).
                    lv_strln = lv_strln - 1.
                    lv_lchar = lv_xblnr+lv_strln(1).

                    if lv_fchar ca ',./;:|!@#$%^&*_+=~|\[{]}()"'.
*                      APPEND VALUE #( %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
*                                                                    text     = 'Spl Char : ,./;:|!@#$%^&*_+=~|\[{]}()"' )
*                                    ) TO reported-zi_mdn_gate.
*                      APPEND VALUE #( %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
*                                                                    text     = 'Spl Char Not Allowed before Inv.' )
*                                    ) TO reported-zi_mdn_gate.
                       APPEND VALUE #( %key-sapuuid = wa_enty-SapUuid
                                       %key-mdnno = wa_enty-MdnNo ) to failed-zi_mdn_gate.

                       APPEND VALUE #( %msg = new_message(  id       = 'ZMCL_MDN_GATE'
                                                            number   = '005'
                                                            severity = if_abap_behv_message=>severity-error
                                              ) ) to reported-zi_mdn_gate.
                    endif.
                    if lv_lchar ca ',./;:|!@#$%^&*_+=~|\[{]}()'.
*                      APPEND VALUE #( %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
*                                                                    text     = 'Spl Char : ,./;:|!@#$%^&*_+=~|\[{]}()"' )
*                                    ) TO reported-zi_mdn_gate.
*                      APPEND VALUE #( %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
*                                                                    text     = 'Spl Char Not Allowed After Inv.' )
*                                    ) TO reported-zi_mdn_gate.
                       APPEND VALUE #( %key-sapuuid = wa_enty-SapUuid
                                       %key-mdnno = wa_enty-MdnNo ) to failed-zi_mdn_gate.

                       APPEND VALUE #( %msg = new_message(  id       = 'ZMCL_MDN_GATE'
                                                            number   = '005'
                                                            severity = if_abap_behv_message=>severity-error
                                              ) ) to reported-zi_mdn_gate.
                    endif.



                else.
*                  APPEND VALUE #( %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
*                                                                text     = 'Please Enter Invoice No.' )
*                                ) TO reported-zi_mdn_gate.
                       APPEND VALUE #( %key-sapuuid = wa_enty-SapUuid
                                       %key-mdnno = wa_enty-MdnNo ) to failed-zi_mdn_gate.

                       APPEND VALUE #( %msg = new_message(  id       = 'ZMCL_MDN_GATE'
                                                            number   = '006'
                                                            severity = if_abap_behv_message=>severity-error
                                              ) ) to reported-zi_mdn_gate.
                endif.

                if lv_zxdat is not initial.
                    lv_budat = cl_abap_context_info=>get_system_date( ).

                    if lv_zxdat gt lv_budat.
*                      APPEND VALUE #( %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
*                                                                    text     = 'Inv Date cannot be in Future.' )
*                                    ) TO reported-zi_mdn_gate.
                       concatenate lv_zxdat+6(2) '.'
                                   lv_zxdat+4(2) '.'
                                   lv_zxdat(4)
                              into data(lv_date).

                       APPEND VALUE #( %key-sapuuid = wa_enty-SapUuid
                                       %key-mdnno = wa_enty-MdnNo ) to failed-zi_mdn_gate.

                       APPEND VALUE #( %msg = new_message(  id       = 'ZMCL_MDN_GATE'
                                                            number   = '007'
                                                            severity = if_abap_behv_message=>severity-error
                                                            v1       = lv_date
                                              ) ) to reported-zi_mdn_gate.
                       clear : lv_date.
                    endif.
                else.
*                  APPEND VALUE #( %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
*                                                                text     = 'Please Enter the Date' )
*                                ) TO reported-zi_mdn_gate.

                       APPEND VALUE #( %key-sapuuid = wa_enty-SapUuid
                                       %key-mdnno = wa_enty-MdnNo ) to failed-zi_mdn_gate.

                       APPEND VALUE #( %msg = new_message(  id       = 'ZMCL_MDN_GATE'
                                                            number   = '008'
                                                            severity = if_abap_behv_message=>severity-error
                                              ) ) to reported-zi_mdn_gate.
                endif.
            clear : lv_xblnr, lv_strln, lv_fchar, lv_lchar, lv_budat, wa_tabl.
          endloop.
          clear : wa_enty.
        endloop.
    endif.
    clear : lv_user.
  ENDMETHOD.

  METHOD read.
    if keys is not initial.
        select *
          from zi_mdn_gate
           for all entries in @keys
         where SapUuid eq @keys-SapUuid
           and MdnNo eq @keys-MdnNo
          into table @data(lt_enty).

        if lt_enty is not initial.
            result = CORRESPONDING #( DEEP lt_enty ).
        endif.
    endif.
  ENDMETHOD.

  METHOD lock.
  ENDMETHOD.

  METHOD addinv.
      if keys is not initial.
         DATA(lo_ainv) = NEW zcl_mdn_gate(  ).

         lo_ainv->addinv(   EXPORTING
                                keys     = keys
                            IMPORTING
                                record   = data(lt_record)
                            CHANGING
                                result   = result
                                mapped   = mapped
                                failed   = failed
                                reported = reported ).

         if lt_record is not initial.
            loop at lt_record into data(ls_record).
                INSERT VALUE #( stats = 'ADDINV' data = CORRESPONDING #( ls_record ) ) INTO TABLE lhc_buffer=>mt_buff.
                clear : ls_record.
            endloop.
         endif.

      else.
          APPEND VALUE #( %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error ##NO_TEXT
                                                        text     = 'Please select at least one row' )
                        ) TO reported-zi_mdn_gate.
      endif.
  ENDMETHOD.

  METHOD cretgate.
    DATA : record   TYPE STANDARD TABLE OF zdt_mdn_gate WITH DEFAULT KEY,
           lv_keys  TYPE string,
           it_data  TYPE TABLE OF zdt_gate_entry,
           it_read  TYPE TABLE OF zdt_gate_entry.

    TYPES : BEGIN OF ty_keys,
              mdnno TYPE c LENGTH 10,
            END OF ty_keys.

    DATA : wa_keys TYPE ty_keys,
           it_keys TYPE STANDARD TABLE OF ty_keys.

    DATA(lo_cgat) = NEW zcl_mdn_gate(  ).

    if keys is not initial.
        LOOP AT keys INTO DATA(wa_key).
          lv_keys = wa_key-MdnNo.
          CONDENSE lv_keys NO-GAPS.

          wa_keys-mdnno = lv_keys.
          APPEND : wa_keys TO it_keys.
          CLEAR : wa_keys, lv_keys.
        ENDLOOP.

        CALL METHOD lo_cgat->cretgate
          EXPORTING
            keys     = keys
          importing
            record   = record
            exist    = data(lt_exist)
          CHANGING
            result   = result
            mapped   = mapped
            failed   = failed
            reported = reported.

        if lt_exist is not initial.
            loop at lt_exist into data(ls_exist).
                 APPEND VALUE #( %msg = new_message(    id       = 'ZMCL_MDN_GATE'
                                                        number   = '010'
                                                        severity = if_abap_behv_message=>severity-error
                                                        v1       = ls_exist-gate_no
                                                        v2       = ls_exist-supplier
                                                        v3       = ls_exist-inv_no
                                                    ) ) TO reported-zi_mdn_gate.
                 clear : ls_exist.
            endloop.
        elseif record is not initial.
          LOOP AT record INTO DATA(wa_rec).
              INSERT VALUE #( stats = 'CRTGAT' data = CORRESPONDING #( wa_rec ) ) INTO TABLE lhc_buffer=>mt_buff.
              clear : wa_rec.
          ENDLOOP.
        endif.
    endif.

    free : lt_exist, record, it_keys.
  ENDMETHOD.

  METHOD precheck_cretgate.

    types : begin of ty_qinf.
                INCLUDE type I_QualityInProcurement.
    types :     index type i,
                serno type i,
                vldfm type I_QualityInProcurement-QltyInProcmtReleaseValidTo,
            end of ty_qinf,
            tt_qinf type standard table of ty_qinf with default key.

    data : lv_fchar type string,
           lv_lchar type string,
           lv_xblnr type string,
           lv_strln type i,
           lv_budat type budat,
           ls_qinf type ty_qinf,
           lt_qinf type tt_qinf,
           lv_prev_mat TYPE I_QualityInProcurement-Material,
           lv_qcnt type i,
           lv_index type i value 0,
           lv_serno type i value 0,
           lv_kcnt type i,
           lv_tcnt type i,
           lv_mat_otol type p length 3 decimals 1,
           lv_mat_utol type p length 3 decimals 1,
           lv_mat_mgrp type matkl.

    data : rg_budat type range of budat.

    data(lv_user) = cl_abap_context_info=>get_user_technical_name( ).

     if keys is not initial.
        lv_kcnt = lines( keys ).

        select *
          from zi_mdn_gate
           for all entries in @keys
         where MdnNo eq @keys-MdnNo
*           and SapUuid eq @keys-SapUuid
           and CreatedBy eq @lv_user
          into table @data(it_tabl)."#EC CI_ALL_FIELDS_NEEDED

        lv_tcnt = lines( it_tabl ).


        if lv_kcnt eq lv_tcnt.
        	loop at keys into data(wa_keys).
              if it_tabl is not initial.

                  select *
                    from I_QualityInProcurement "#EC CI_NO_TRANSFORM
                     for all entries in @it_tabl
                   where Material eq @it_tabl-Material
                     and Supplier eq @it_tabl-VendNo
                    into table @data(lt_qtmp).

                  select a~PurchaseOrder,
                         a~PurchaseOrderItem,
                         a~MaterialGroup,
                         b~ExternalProductGroup,
                         a~OverdelivTolrtdLmtRatioInPct,
                         a~UnderdelivTolrtdLmtRatioInPct
                    from I_PURCHASEORDERITEMAPI01 as a
                   inner join i_product as b
                      on b~Product eq a~Material "#EC CI_NO_TRANSFORM
                     for all entries in @it_tabl
                   where a~PurchaseOrder eq @it_tabl-PurordNo
                     and a~PurchaseOrderItem eq @it_tabl-PurordItem
                    into table @data(lt_pord_tol).

                  if lt_pord_tol is initial.
                        select  a~SchedulingAgreement,
                                a~SchedulingAgreementItem,
                                a~MaterialGroup,
                                b~ExternalProductGroup,
                                a~UnderdelivTolrtdLmtRatioInPct,
                                a~OverdelivTolrtdLmtRatioInPct
                          from I_SCHEDGAGRMTITMAPI01 as a
                         inner join I_Product as b
                            on b~Product eq a~Material "#EC CI_NO_TRANSFORM
                           for all entries in @it_tabl
                         where a~SchedulingAgreement eq @it_tabl-PurordNo
                           and a~SchedulingAgreementItem eq @it_tabl-PurordItem
                          into table @data(lt_schd_tol).
                  endif.

                  if lt_qtmp is not initial.
                    sort lt_qtmp by Material ASCENDING QltyInProcmtIntID ASCENDING.

                    lv_index = 0.
                    lv_serno = 0.

                    loop at lt_qtmp into data(ls_qtmp).
                        ls_qinf = CORRESPONDING #( ls_qtmp ).
                        if lv_prev_mat is initial or lv_prev_mat ne ls_qtmp-Material.
                            lv_index = lv_index + 1.
                            lv_serno = 0.
                            lv_serno = lv_serno + 1.
                            clear : lv_prev_mat.
                        elseif lv_prev_mat eq ls_qtmp-Material.
                            lv_serno = lv_serno + 1.
                        endif.
                        ls_qinf-index = lv_index.
                        ls_qinf-serno = lv_serno.
                        lv_prev_mat = ls_qtmp-Material.
                        append : ls_qinf to lt_qinf.
                         clear : ls_qtmp.
                    endloop.

                    if lt_qinf is not initial.
                        loop at lt_qinf into ls_qinf.
                            if ls_qinf-serno eq 1.
                                ls_qinf-vldfm = ls_qinf-CreationDate.
                            else.
                                read table lt_qinf into data(ls_qltif) with key serno = ( ls_qinf-serno - 1 ).
                                ls_qinf-vldfm = ( ls_qltif-QltyInProcmtReleaseValidTo + 1 ).
                            endif.

                            modify : lt_qinf from ls_qinf.
                             clear : ls_qinf, ls_qltif.
                        endloop.
                    endif.
                  endif.

                  loop at it_tabl into data(wa_tabl) where SapUuid eq wa_keys-SapUuid
                                                       and MdnNo eq wa_keys-MdnNo.
                    if wa_tabl-VendInvNo is not initial.
                        lv_xblnr = wa_tabl-VendInvNo.
                        lv_strln = strlen( lv_xblnr ).
                        lv_fchar = lv_xblnr(1).
                        lv_strln = lv_strln - 1.
                        lv_lchar = lv_xblnr+lv_strln(1).

                        if lv_fchar ca ',./;:|!@#$%^&*_+=~|\[{]}()"'.
                           APPEND VALUE #( %key-sapuuid = wa_tabl-sapuuid
                                           %key-mdnno = wa_tabl-mdnno ) to failed-zi_mdn_gate.

                           APPEND VALUE #( %msg = new_message(  id       = 'ZMCL_MDN_GATE'
                                                                number   = '006'
                                                                severity = if_abap_behv_message=>severity-error
                                                  ) ) to reported-zi_mdn_gate.
                        endif.
                        if lv_lchar ca ',./;:|!@#$%^&*_+=~|\[{]}()'.
                           APPEND VALUE #( %key-sapuuid = wa_tabl-sapuuid
                                           %key-mdnno = wa_tabl-mdnno ) to failed-zi_mdn_gate.

                           APPEND VALUE #( %msg = new_message(  id       = 'ZMCL_MDN_GATE'
                                                                number   = '006'
                                                                severity = if_abap_behv_message=>severity-error
                                                  ) ) to reported-zi_mdn_gate.
                        endif.
                    else.

                       APPEND VALUE #( %key-sapuuid = wa_tabl-sapuuid
                                       %key-mdnno = wa_tabl-mdnno ) to failed-zi_mdn_gate.

                       APPEND VALUE #( %msg = new_message(  id       = 'ZMCL_MDN_GATE'
                                                            number   = '007'
                                                            severity = if_abap_behv_message=>severity-error
                                              ) ) to reported-zi_mdn_gate.
                    endif.

                    if wa_tabl-VendInvDt is not initial.
                        lv_budat = cl_abap_context_info=>get_system_date( ).

                        if wa_tabl-VendInvDt gt lv_budat.
                           concatenate wa_tabl-VendInvDt+6(2) '.'
                                       wa_tabl-VendInvDt+4(2) '.'
                                       wa_tabl-VendInvDt(4)
                                  into data(lv_date).

                           APPEND VALUE #( %key-sapuuid = wa_tabl-sapuuid
                                           %key-mdnno = wa_tabl-mdnno ) to failed-zi_mdn_gate.

                           APPEND VALUE #( %msg = new_message(  id       = 'ZMCL_MDN_GATE'
                                                                number   = '008'
                                                                severity = if_abap_behv_message=>severity-error
                                                                v1       = lv_date
                                                  ) ) to reported-zi_mdn_gate.
                           clear : lv_date.
                        endif.
                    else.
                       APPEND VALUE #( %key-sapuuid = wa_tabl-sapuuid
                                       %key-mdnno = wa_tabl-mdnno ) to failed-zi_mdn_gate.

                       APPEND VALUE #( %msg = new_message(  id       = 'ZMCL_MDN_GATE'
                                                            number   = '009'
                                                            severity = if_abap_behv_message=>severity-error
                                              ) ) to reported-zi_mdn_gate.
                    endif.

                    read table lt_pord_tol into data(ls_pord_tol) with key PurchaseOrder = wa_tabl-PurordNo
                                                                           PurchaseOrderItem = wa_tabl-PurordItem.

                    if ls_pord_tol is initial.
                        read table lt_schd_tol into data(ls_schd_tol) with key SchedulingAgreement = wa_tabl-PurordNo
                                                                               SchedulingAgreementItem = wa_tabl-PurordItem.
                        lv_mat_otol = ls_schd_tol-OverdelivTolrtdLmtRatioInPct.
                        lv_mat_utol = ls_schd_tol-UnderdelivTolrtdLmtRatioInPct.
                        lv_mat_mgrp = ls_schd_tol-ExternalProductGroup.
                    elseif ls_pord_tol is not initial.
                        lv_mat_otol = ls_pord_tol-OverdelivTolrtdLmtRatioInPct.
                        lv_mat_utol = ls_pord_tol-UnderdelivTolrtdLmtRatioInPct.
                        lv_mat_mgrp = ls_pord_tol-ExternalProductGroup.
                    endif.

                    if wa_tabl-SchOpenQty is not initial.
                        if lv_mat_mgrp ne '55002' and lv_mat_mgrp ne '55003'.
                            if wa_tabl-DelNoteQty gt wa_tabl-SchOpenQty.
                               APPEND VALUE #( %key-sapuuid = wa_tabl-sapuuid
                                               %key-mdnno = wa_tabl-mdnno ) to failed-zi_mdn_gate.

                               APPEND VALUE #( %msg = new_message(  id       = 'ZMCL_MDN_GATE'
                                                                    number   = '012'
                                                                    severity = if_abap_behv_message=>severity-error
                                                                    v1       = wa_tabl-DelNoteQty
                                                                    v2       = wa_tabl-SchOpenQty
                                                      ) ) to reported-zi_mdn_gate.
                            endif.
                        endif.
                    elseif wa_tabl-SchOpenQty is initial.
                       APPEND VALUE #( %key-sapuuid = wa_tabl-sapuuid
                                       %key-mdnno = wa_tabl-mdnno ) to failed-zi_mdn_gate.

                       APPEND VALUE #( %msg = new_message(  id       = 'ZMCL_MDN_GATE'
                                                            number   = '012'
                                                            severity = if_abap_behv_message=>severity-error
                                                            v1       = wa_tabl-DelNoteQty
                                                            v2       = 0
                                              ) ) to reported-zi_mdn_gate.
                    endif.

                    data(lt_dupl) = zcl_mdn_gate=>check_dupl(   ip_ven_no = wa_tabl-VendNo
                                                                ip_inv_no = wa_tabl-VendInvNo
                                                                ip_inv_dt = wa_tabl-VendInvDt ).

                    if lt_dupl is not initial.
                        loop at lt_dupl into data(ls_dupl).
                           APPEND VALUE #( %key-sapuuid = wa_tabl-sapuuid
                                           %key-mdnno = wa_tabl-mdnno ) to failed-zi_mdn_gate.

                           APPEND VALUE #( %msg = new_message(  id       = 'ZMCL_MDN_GATE'
                                                                number   = '010'
                                                                severity = if_abap_behv_message=>severity-error
                                                                v1       = ls_dupl-gate_no
                                                                v2       = ls_dupl-vend_no
                                                                v3       = ls_dupl-vend_inv_no
                                                  ) ) to reported-zi_mdn_gate.

                          clear : ls_dupl.
                        endloop.
                    endif.

                    if wa_tabl-MatDrwNo is not initial.
                        loop at lt_qinf into ls_qinf where Material = wa_tabl-Material
                                                       and Supplier = wa_tabl-VendNo
                                                       and vldfm le wa_tabl-VendInvDt
                                                       and QltyInProcmtReleaseValidTo ge wa_tabl-VendInvDt.
                             if ls_qinf-MaterialRevisionLevel ne wa_tabl-MatDrwNo.
                                   APPEND VALUE #( %key-sapuuid = wa_tabl-sapuuid
                                                   %key-mdnno = wa_tabl-mdnno ) to failed-zi_mdn_gate.

                                   APPEND VALUE #( %msg = new_message(  id       = 'ZMCL_MDN_GATE'
                                                                        number   = '013'
                                                                        severity = if_abap_behv_message=>severity-error
                                                                        v1       = ls_qinf-MaterialRevisionLevel
                                                                        v2       = ls_qinf-vldfm
                                                                        v3       = ls_qinf-QltyInProcmtReleaseValidTo
                                                                        v4       = wa_tabl-MatDrwNo
                                                          ) ) to reported-zi_mdn_gate.
                             endif.
                             clear : ls_qinf.
                        endloop.
                    endif.

                    clear : lv_xblnr, lv_strln, lv_fchar, lv_lchar, lv_budat, wa_tabl, ls_pord_tol, ls_schd_tol,
                            lv_mat_otol, lv_mat_utol.
                     free : lt_dupl, lt_qinf, lt_pord_tol, lt_schd_tol.
                  endloop.
                  clear : wa_keys.
              endif.
            endloop.
        else.
           APPEND VALUE #( %key-sapuuid = wa_keys-sapuuid
                           %key-mdnno = wa_keys-mdnno ) to failed-zi_mdn_gate.

           APPEND VALUE #( %msg = new_message(  id       = 'ZMCL_MDN_GATE'
                                                number   = '014'
                                                severity = if_abap_behv_message=>severity-error
                                  ) ) to reported-zi_mdn_gate.
        endif.
     endif.
     clear : lv_user.
  ENDMETHOD.

  METHOD getmdn.
    DATA : record   TYPE STANDARD TABLE OF zdt_mdn_gate WITH DEFAULT KEY,
           lv_keys  TYPE string,
           lv_exist TYPE c,
           lv_entry TYPE string.

    TYPES : BEGIN OF ty_keys,
              mdnno TYPE c LENGTH 10,
            END OF ty_keys.

    DATA : wa_keys TYPE ty_keys,
           it_keys TYPE STANDARD TABLE OF ty_keys.

    DATA(lo_gmdn) = NEW zcl_mdn_gate(  ).
    data(lv_user) = cl_abap_context_info=>get_user_technical_name( ).

    if keys is not initial.
      LOOP AT keys INTO DATA(wa_key).
        lv_keys = wa_key-%param.
        CONDENSE lv_keys NO-GAPS.

        wa_keys-mdnno = lv_keys.
        APPEND : wa_keys TO it_keys.
        CLEAR : wa_keys, lv_keys.
      ENDLOOP.

      SELECT *
        FROM zdt_mdn_gate
         FOR ALL ENTRIES IN @it_keys
       WHERE mdn_no EQ @it_keys-mdnno
         and created_by eq @lv_user
        INTO TABLE @DATA(it_temp)."#EC CI_NOWHERE

      if it_temp is initial.
        lo_gmdn->getmdn(    EXPORTING
                                keys     = keys
                            IMPORTING
                                record   = record
                            CHANGING
                                mapped   = mapped
                                failed   = failed
                                reported = reported ).

        IF record IS NOT INITIAL.
          LOOP AT record INTO DATA(wa_rec).
            INSERT VALUE #( stats = 'GETMDN' data = CORRESPONDING #( wa_rec ) ) INTO TABLE lhc_buffer=>mt_buff.
          ENDLOOP.
        ENDIF.
      endif.
    endif.

    free : record, it_temp, it_keys.
  ENDMETHOD.

  METHOD precheck_getmdn.
    TYPES : BEGIN OF ty_mdn,
              mdnno TYPE c LENGTH 10,
            END OF ty_mdn.

    DATA : lv_temp TYPE string,
           wa_mdno TYPE ty_mdn,
           it_mdno TYPE TABLE OF ty_mdn WITH DEFAULT KEY.

    IF keys IS NOT INITIAL.

      LOOP AT keys INTO DATA(key).
        lv_temp = key-%param-mdnno.
        CONDENSE lv_temp NO-GAPS.
        wa_mdno-mdnno = lv_temp.
        APPEND : wa_mdno TO it_mdno.
        CLEAR : wa_mdno, lv_temp.
      ENDLOOP.

      SELECT *
        FROM zdt_mdn_gate
         FOR ALL ENTRIES IN @it_mdno
       WHERE mdn_no EQ @it_mdno-mdnno
        INTO TABLE @data(it_gate)."#EC CI_NOWHERE

      if it_gate is not initial.
        loop at it_gate into data(ls_gate).
            if ls_gate-gate_no is initial.
                if ls_gate-display_by ne ls_gate-created_by.
                    APPEND VALUE #( %tky-MdnNo = ls_gate-mdn_no ) to failed-zi_mdn_gate.
                    APPEND VALUE #( %msg = new_message( id       = 'ZMCL_MDN_GATE'
                                                        number   = '002'
                                                        severity = if_abap_behv_message=>severity-error
                                                        v1       = ls_gate-mdn_no
                                                        v2       = ls_gate-created_by ) ) to reported-zi_mdn_gate.
                endif.
                if ls_gate-display_by eq ls_gate-created_by.
                    APPEND VALUE #( %tky-MdnNo = ls_gate-mdn_no ) to failed-zi_mdn_gate.
                    APPEND VALUE #( %msg = new_message( id       = 'ZMCL_MDN_GATE'
                                                        number   = '003'
                                                        severity = if_abap_behv_message=>severity-error
                                                        v1       = ls_gate-mdn_no ) ) to reported-zi_mdn_gate.
                endif.
            elseif ls_gate-gate_no is not initial.
                    APPEND VALUE #( %tky-MdnNo = ls_gate-mdn_no ) to failed-zi_mdn_gate.
                    APPEND VALUE #( %msg = new_message( id       = 'ZMCL_MDN_GATE'
                                                        number   = '004'
                                                        severity = if_abap_behv_message=>severity-error
                                                        v1       = ls_gate-gate_no
                                                        v2       = ls_gate-mdn_no ) ) to reported-zi_mdn_gate.
            endif.
            clear : ls_gate.
        endloop.
      else.
          SELECT *
            FROM zdt_gate_entry
             FOR ALL ENTRIES IN @it_mdno
           WHERE mdn_no EQ @it_mdno-mdnno
            INTO TABLE @data(lt_dupl)."#EC CI_NOWHERE

          if lt_dupl is not initial.
                loop at lt_dupl into data(ls_dupl).
                    APPEND VALUE #( %tky-MdnNo = ls_dupl-mdn_no ) to failed-zi_mdn_gate.
                    APPEND VALUE #( %msg = new_message( id       = 'ZMCL_MDN_GATE'
                                                        number   = '004'
                                                        severity = if_abap_behv_message=>severity-error
                                                        v1       = ls_dupl-gate_no
                                                        v2       = ls_dupl-mdn_no ) ) to reported-zi_mdn_gate.

                   clear : ls_dupl.
                endloop.
          endif.
      endif.
    endif.

    free : it_mdno, it_gate.
  ENDMETHOD.

ENDCLASS.

CLASS lsc_ZI_MDN_GATE DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS finalize REDEFINITION.

    METHODS check_before_save REDEFINITION.

    METHODS save REDEFINITION.

    METHODS cleanup REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_ZI_MDN_GATE IMPLEMENTATION.

  METHOD finalize.
  ENDMETHOD.

  METHOD check_before_save.
  ENDMETHOD.

  METHOD save.
    TYPES : BEGIN OF ty_save.
              INCLUDE TYPE zdt_mdn_gate AS data.
    TYPES :   stats TYPE c LENGTH 6,
            END OF ty_save.

    data : ls_get_data type zdt_mdn_gate,
           ls_data type zdt_gate_entry,
           lt_data type standard table of zdt_gate_entry,
           ls_save type ty_save,
           lt_save type standard table of ty_save,
           lv_gate_no type zdt_gate_entry-gate_no,
           lv_mdn_no type zdt_gate_entry-mdn_no.

    if lhc_buffer=>mt_buff is not initial.
*------------This is to clear Place Holder Table when Get MDN method is called.------------*
        loop at lhc_buffer=>mt_buff into data(ls_gmdn).
            if ls_gmdn-stats eq 'GETMDN'.
                CALL METHOD zcl_clear_table=>clean_mdn_gate_dt( ).
            endif.
        endloop.
*------------------------------------------------------------------------------------------*
        lt_save = CORRESPONDING #( lhc_buffer=>mt_buff ).
        delete lt_save where stats ne 'CRTGAT'.

        if lt_save is initial.
            loop at lhc_buffer=>mt_buff into data(ls_buff).
                if ls_buff-stats eq 'ADDINV'.
                    GET TIME STAMP FIELD data(ls_tmstp).

                    update zdt_gate_entry
                       set inv_recvd = @ls_buff-inv_recvd,
                           last_changed_at = @ls_tmstp,
                           last_changed_by = @ls_buff-display_by
                     where sap_uuid = @ls_buff-sap_uuid
                       and gate_no = @ls_buff-gate_no
                       and mdn_no = @ls_buff-mdn_no.

                    if sy-subrc eq 0.
                        APPEND VALUE #( %msg = new_message( id       = 'ZMCL_MDN_GATE'
                                                            number   = '001'
                                                            severity = if_abap_behv_message=>severity-success
                                                            v1       = ls_buff-gate_no ) ) to reported-zi_mdn_gate.
                    else.
                        APPEND VALUE #( %msg = new_message_with_text(   severity = if_abap_behv_message=>severity-error ##NO_TEXT
                                                                        text     = |{ ls_buff-gate_no } not updated for Invoice Receipt|
                                               ) ) to reported-zi_mdn_gate.
                    endif.

                    clear : ls_tmstp.
                endif.

                if ls_buff-stats eq 'GETMDN'.
                    ls_get_data = CORRESPONDING #( DEEP ls_buff-data ).

                    if ls_get_data is not initial.
                        insert zdt_mdn_gate from @ls_get_data."#EC CI_NOWHERE

*                        if sy-subrc eq 0.
*                            APPEND VALUE #( %msg = new_message( id       = 'ZMCL_MDN_GATE'
*                                                                number   = '005'
*                                                                severity = if_abap_behv_message=>severity-success
*                                                                v1       = ls_buff-mdn_no ) ) to reported-zi_mdn_gate.
*                        endif.
                    endif.

                    clear : ls_get_data.
                endif.

                if ls_buff-stats eq 'UPDT'.
                    update zdt_mdn_gate
                       set vend_inv_dt = @ls_buff-data-vend_inv_dt
                     where sap_uuid = @ls_buff-data-sap_uuid
                       and mdn_no = @ls_buff-data-mdn_no.
                endif.
                clear : ls_buff.
            endloop.
        endif.

        if lt_save is not initial.
            loop at lt_save into ls_save.
                if ls_save-stats eq 'CRTGAT'.
                    if lv_gate_no is initial.
                        lv_gate_no = zcl_num_range=>get_ge_in_num_next( ).
                        lv_mdn_no = ls_save-data-mdn_no.
                    endif.

                    ls_data = CORRESPONDING #( DEEP ls_save-data ).
                    ls_data-gate_no = lv_gate_no.
                    if ls_data is not initial.
                        insert zdt_gate_entry from @ls_data.
                    endif.

                    update zdt_mdn_gate
                       set gate_no = @ls_data-gate_no
                     where sap_uuid = @ls_data-sap_uuid
                       and mdn_no = @ls_data-mdn_no.



                    clear : ls_data.
                endif.
            endloop.

            APPEND VALUE #( %msg = new_message( id       = 'ZMCL_MDN_GATE'
                                                number   = '011'
                                                severity = if_abap_behv_message=>severity-success
                                                v1       = lv_gate_no
                                                v2       = lv_mdn_no ) ) to reported-zi_mdn_gate.
            clear : lv_gate_no.
        endif.
    endif.
  ENDMETHOD.

  METHOD cleanup.
    free : lhc_buffer=>mt_buff.
  ENDMETHOD.

  METHOD cleanup_finalize.
    free : lhc_buffer=>mt_buff.
  ENDMETHOD.

ENDCLASS.
