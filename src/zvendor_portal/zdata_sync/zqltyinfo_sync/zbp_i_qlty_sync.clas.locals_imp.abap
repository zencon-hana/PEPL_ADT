CLASS lhc_buffer DEFINITION.
  PUBLIC SECTION.

    TYPES: ty_buff TYPE zdt_quality_info.

    TYPES tt_buff TYPE TABLE OF ty_buff WITH DEFAULT KEY.

    CLASS-DATA mt_buff TYPE tt_buff.
ENDCLASS.
CLASS lhc_Zi_QLTY_SYNC DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR Zi_QLTY_SYNC RESULT result.

    METHODS read FOR READ
      IMPORTING keys FOR READ Zi_QLTY_SYNC RESULT result.

    METHODS lock FOR LOCK
      IMPORTING keys FOR LOCK Zi_QLTY_SYNC.

    METHODS post FOR MODIFY
      IMPORTING keys FOR ACTION Zi_QLTY_SYNC~post RESULT result.

    METHODS precheck_post FOR PRECHECK
      IMPORTING keys FOR ACTION ZI_QLTY_SYNC~post.

ENDCLASS.

CLASS lhc_Zi_QLTY_SYNC IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD read.
    DATA(lo_read) = NEW zcl_qlty_sync(  ).

    CALL METHOD lo_read->data_read
      EXPORTING
        keys     = keys
      CHANGING
        result   = result
        failed   = failed
        reported = reported.
  ENDMETHOD.

  METHOD lock.
  ENDMETHOD.

  METHOD post.
    DATA : record TYPE STANDARD TABLE OF zdt_quality_info. "#EC CI_NOWHERE

    DATA(lo_post) = NEW zcl_qlty_sync(  ).

    FREE : record.

    IF keys IS NOT INITIAL.
      CALL METHOD lo_post->data_post
        EXPORTING
          keys     = keys
        IMPORTING
          record   = record                             "#EC CI_NOWHERE
        CHANGING
          result   = result
          mapped   = mapped
          failed   = failed
          reported = reported.

      IF record IS NOT INITIAL.
        lhc_buffer=>mt_buff = CORRESPONDING #( record ).
        APPEND VALUE #(
       %msg = new_message_with_text(
                severity = if_abap_behv_message=>severity-information  ##NO_TEXT
                text     = 'Record synced'
              )
    ) TO reported-zi_qlty_sync.
      ENDIF.
    ELSE.
      APPEND VALUE #(
             %msg = new_message_with_text(
                      severity = if_abap_behv_message=>severity-error  ##NO_TEXT
                      text     = 'No Record has been selected'
                    )
          ) TO reported-zi_qlty_sync.
    ENDIF.
  ENDMETHOD.

  METHOD precheck_post.
    types : begin of ty_tabl,
                material type matnr,
                qltyid type n length 6,
                Supplier type lifnr,
                revlvl type c length 2,
                vldfm type d,
                vldto type d,
            end of ty_tabl,
            tt_tabl type standard table of ty_tabl with default key.

    data : ls_tabl type ty_tabl,
           lt_tabl type tt_tabl,
           ls_prev type ty_tabl.


    if keys is not initial.
        select *
          from zi_qlty_sync
           for all entries in @keys
         where Material eq @keys-Material
           and Qltyinprocmtintid eq @keys-Qltyinprocmtintid
           and Supplier eq @keys-Supplier
          into table @data(lt_enty).

        data(lv_kcnt) = lines( lt_enty ).

        if lt_enty is not initial.
            if lv_kcnt gt 1.
                loop at lt_enty into data(ls_enty).
                    if ls_enty-Materialrevisionlevel is initial.
                          APPEND VALUE #( %tky-Material = ls_enty-Material
                                          %tky-Qltyinprocmtintid = ls_enty-Qltyinprocmtintid
                                          %tky-Supplier = ls_enty-Supplier  ) to failed-zi_qlty_sync.

                          APPEND VALUE #(   %msg = new_message( id       = 'ZMCL_QLTY_SYNC'
                                                                number   = '003'
                                                                severity = if_abap_behv_message=>severity-error
                                                                v1       = ls_enty-material )    ) TO reported-zi_qlty_sync.
                    else.
                        select
                        single *
                          from  I_ChgMstrObMgReMaterialTP_2
                         where Material = @ls_enty-Material
                           and ObjMgmtRecdObjRevisionLevel = @ls_enty-Materialrevisionlevel
                          into @data(ls_mat).

                        if ls_mat is not initial.
                            READ ENTITIES OF I_CHANGEMASTERTP_2 FORWARDING PRIVILEGED
                            ENTITY ChangeMaster
                            ALL FIELDS WITH VALUE #( ( ChangeNumber = ls_mat-ChangeNumber ) )
                            RESULT DATA(lt_result_mat)
                            FAILED DATA(lt_failed_mat)
                            REPORTED DATA(lt_reported_mat) ##EML_IN_LOOP_OK.
                        endif.

                        read table lt_result_mat into data(ls_result_mat) index 1.

                        ls_tabl-material = ls_enty-Material.
                        ls_tabl-qltyid = ls_enty-Qltyinprocmtintid.
                        ls_tabl-supplier = ls_enty-Supplier.
                        ls_tabl-revlvl = ls_enty-Materialrevisionlevel.
                        ls_tabl-vldfm = ls_result_mat-ChangeNumberValidFromDate.
                        ls_tabl-vldto = ls_enty-Qltyinprocmtreleasevalidto.

                        append : ls_tabl to lt_tabl.
                         clear : ls_tabl.

                        clear : ls_result_mat, ls_mat.

                        free : lt_result_mat, lt_failed_mat, lt_reported_mat.
                    endif.
                endloop.
            elseif lv_kcnt eq 1.
                read table lt_enty into ls_enty index 1 . "#EC CI_NOORDER

                if ls_enty-Materialrevisionlevel is initial.
                      APPEND VALUE #( %tky-Material = ls_enty-Material
                                      %tky-Qltyinprocmtintid = ls_enty-Qltyinprocmtintid
                                      %tky-Supplier = ls_enty-Supplier  ) to failed-zi_qlty_sync.

                      APPEND VALUE #(   %msg = new_message( id       = 'ZMCL_QLTY_SYNC'
                                                            number   = '003'
                                                            severity = if_abap_behv_message=>severity-error
                                                            v1       = ls_enty-material )    ) TO reported-zi_qlty_sync.
                else.
                    select *
                      from zi_qlty_sync
                       for all entries in @lt_enty
                     where Material eq @lt_enty-Material
                       and MaterialRevisionLevel is not initial
                      into table @data(lt_cdat).

                    data(lv_ccnt) = lines( lt_cdat ).

                    if lv_ccnt gt 1.
                        sort lt_cdat by Material ASCENDING QltyInProcmtIntID DESCENDING Supplier ASCENDING.

                        if lv_ccnt gt 2.
                            delete lt_cdat from 3.
                        endif.

                        loop at lt_cdat into data(ls_cdat).
                            select
                            single *
                              from  I_ChgMstrObMgReMaterialTP_2
                             where Material = @ls_cdat-Material
                               and ObjMgmtRecdObjRevisionLevel = @ls_cdat-Materialrevisionlevel
                              into @ls_mat.

                            if ls_mat is not initial.
                                READ ENTITIES OF I_CHANGEMASTERTP_2 FORWARDING PRIVILEGED
                                ENTITY ChangeMaster
                                ALL FIELDS WITH VALUE #( ( ChangeNumber = ls_mat-ChangeNumber ) )
                                RESULT lt_result_mat
                                FAILED lt_failed_mat
                                REPORTED lt_reported_mat ##EML_IN_LOOP_OK.
                            endif.

                            read table lt_result_mat into ls_result_mat index 1.

                            ls_tabl-material = ls_cdat-Material.
                            ls_tabl-qltyid = ls_cdat-Qltyinprocmtintid.
                            ls_tabl-supplier = ls_cdat-Supplier.
                            ls_tabl-revlvl = ls_cdat-Materialrevisionlevel.
                            ls_tabl-vldfm = ls_result_mat-ChangeNumberValidFromDate.
                            ls_tabl-vldto = ls_cdat-Qltyinprocmtreleasevalidto.

                            append : ls_tabl to lt_tabl.
                             clear : ls_tabl.

                            clear : ls_result_mat, ls_mat.

                            free : lt_result_mat, lt_failed_mat, lt_reported_mat.
                        endloop.
                    endif.
                endif.
            endif.

            if lt_tabl is not initial.
                sort lt_tabl by material supplier vldfm.

                loop at lt_tabl into data(ls_curr).
                    if ls_prev-material eq ls_curr-material and ls_prev-revlvl ne ls_curr-revlvl.
                        if ls_curr-vldfm <= ls_prev-vldto.
                                  APPEND VALUE #( %tky-Material = ls_curr-Material
                                                  %tky-Qltyinprocmtintid = ls_curr-qltyid
                                                  %tky-Supplier = ls_curr-supplier  ) to failed-zi_qlty_sync.

                                  APPEND VALUE #(   %msg = new_message( id       = 'ZMCL_QLTY_SYNC'
                                                                        number   = '001'
                                                                        severity = if_abap_behv_message=>severity-error
                                                                        v1       = ls_curr-material )    ) TO reported-zi_qlty_sync.

                                  APPEND VALUE #(   %msg = new_message( id       = 'ZMCL_QLTY_SYNC'
                                                                        number   = '001'
                                                                        severity = if_abap_behv_message=>severity-error
                                                                        v1       = |{ ls_curr-vldfm+6(2) } . { ls_curr-vldfm+4(2) } . { ls_curr-vldfm(4) }|
                                                                        v2       = ls_curr-revlvl
                                                                        v3       = |{ ls_prev-vldfm+6(2) } . { ls_prev-vldfm+4(2) } . { ls_prev-vldfm(4) }|
                                                                        v4       = ls_prev-revlvl ) ) TO reported-zi_qlty_sync.

                        endif.
                    endif.
                    if ls_curr-vldfm gt ls_curr-vldto.
                          APPEND VALUE #( %tky-Material = ls_curr-Material
                                          %tky-Qltyinprocmtintid = ls_curr-qltyid
                                          %tky-Supplier = ls_curr-supplier  ) to failed-zi_qlty_sync.

                          APPEND VALUE #(   %msg = new_message( id       = 'ZMCL_QLTY_SYNC'
                                                                number   = '004'
                                                                severity = if_abap_behv_message=>severity-error
                                                                v1       = |{ ls_curr-vldfm+6(2) } . { ls_curr-vldfm+4(2) } . { ls_curr-vldfm(4) }|
                                                                v2       = |{ ls_curr-vldto+6(2) } . { ls_curr-vldto+4(2) } . { ls_curr-vldto(4) }|
                                                                v3       = ls_curr-material
                                                                v4       = ls_prev-revlvl ) ) TO reported-zi_qlty_sync.
                    endif.
                    ls_prev = ls_curr.
                    clear : ls_curr.
                endloop.
            endif.
        endif.
    endif.

    free : lt_tabl, ls_prev, lt_enty.
  ENDMETHOD.

ENDCLASS.

CLASS lsc_ZI_QLTY_SYNC DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS finalize REDEFINITION.

    METHODS check_before_save REDEFINITION.

    METHODS save REDEFINITION.

    METHODS cleanup REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_ZI_QLTY_SYNC IMPLEMENTATION.

  METHOD finalize.
  ENDMETHOD.

  METHOD check_before_save.
  ENDMETHOD.

  METHOD save.
   DATA : it_tabl TYPE STANDARD TABLE OF  zdt_quality_info,
           wa_tabl TYPE  zdt_quality_info,
           exc     TYPE REF TO cx_uuid_error.

    FREE : it_tabl.

    DATA(getvn_uuid) = cl_uuid_factory=>create_system_uuid( ).

    IF lhc_buffer=>mt_buff IS NOT INITIAL.
      CALL METHOD zcl_clear_table=>CLEAN_QULTY_SYNC_DT( ).

      LOOP AT lhc_buffer=>mt_buff INTO DATA(wa_buff).
        TRY.
            DATA(uuid_vn)    = getvn_uuid->create_uuid_x16( ).
          CATCH cx_uuid_error INTO exc .
            DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( exc )->if_message~get_longtext( ).
            ##NO_HANDLER
        ENDTRY.
        wa_tabl = CORRESPONDING #( wa_buff ).
*        wa_tabl-sap_uuid = uuid_vn.
         wa_tabl-userid = cl_abap_context_info=>get_user_technical_name(  ).
        APPEND : wa_tabl TO it_tabl.
        CLEAR : wa_buff, wa_tabl, uuid_vn.
      ENDLOOP.

      IF it_tabl IS NOT INITIAL.
        INSERT zdt_quality_info FROM TABLE @it_tabl.
      ENDIF.
    ENDIF.
  ENDMETHOD.

  METHOD cleanup.
    FREE : lhc_buffer=>mt_buff.
  ENDMETHOD.

  METHOD cleanup_finalize.
    FREE : lhc_buffer=>mt_buff.
  ENDMETHOD.

ENDCLASS.
