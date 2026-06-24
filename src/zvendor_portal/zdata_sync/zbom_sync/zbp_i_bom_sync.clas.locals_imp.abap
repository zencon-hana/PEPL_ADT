CLASS lhc_ZI_BOM_SYNC DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zi_bom_sync RESULT result.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR zi_bom_sync RESULT result.


    METHODS getbom FOR MODIFY
      IMPORTING keys FOR ACTION zi_bom_sync~getbom.

    METHODS precheck_getbom FOR PRECHECK
      IMPORTING keys FOR ACTION zi_bom_sync~getbom.

    METHODS post FOR MODIFY
      IMPORTING keys FOR ACTION zi_bom_sync~post RESULT result.


    METHODS read FOR READ
      IMPORTING keys FOR READ zi_bom_sync RESULT result.

    METHODS lock FOR LOCK
      IMPORTING keys FOR LOCK zi_bom_sync.
    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR zi_bom_sync RESULT result.
    METHODS precheck_post FOR PRECHECK
      IMPORTING keys FOR ACTION zi_bom_sync~post.


ENDCLASS.

CLASS lhc_ZI_BOM_SYNC IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.



*  METHOD create.
*  ENDMETHOD.
*
*  METHOD update.
*
*
*  ENDMETHOD.
*
*  METHOD delete.
*  ENDMETHOD.
*
*  METHOD read.
*  ENDMETHOD.
*
*  METHOD lock.
*  ENDMETHOD.

  METHOD getbom.

  if keys is not initial.
  data(lo_obj) = new zcl_bom_sync(  ).

  call method lo_obj->get_bom(
    EXPORTING
      keys     =  keys
    IMPORTING
      ep_tabl  = data(it_tabl)
    CHANGING
      mapped   = mapped
      failed   = failed
      reported = reported
  ).

        if it_tabl is not initial.
            loop at it_tabl into data(ls_tabl).
             INSERT VALUE #( stats = 'GETDAT' data = CORRESPONDING #( ls_tabl ) ) INTO TABLE lhc_buffer=>mt_buff.
             clear : ls_tabl.
            endloop.
         endif.


  endif.
  ENDMETHOD.

  METHOD precheck_getbom.

  if keys is not initial.
   read table keys into data(wa_keys) index 1.
       if wa_keys-%param-chbox = ' '.
            select *
              from I_BillOfMaterialTP_2 "#EC CI_ALL_FIELDS_NEEDED
               for all entries in @keys
             where material = @keys-%param-fgmaterial
               and Plant    = @keys-%param-fgplant
              into table @data(lt_bom).

            select PurchaseOrder,
                   PurchaseOrderItem,
                   material,
                   Plant,
                   PurchaseOrderItemCategory
              from I_PurchaseOrderItemAPI01
               for all entries in @keys
             where Material = @keys-%param-fgmaterial
               and Plant    = @keys-%param-fgplant
               and PurchaseOrderItemCategory = 3
              into table @data(it_category).

            select SchedulingAgreement,
                   SchedulingAgreementItem,
                   material,
                   Plant,
                   PurchasingDocumentItemCategory
              from I_SchedgAgrmtItmTP_2
               for all entries in @keys
             where Material = @keys-%param-fgmaterial
               and Plant    = @keys-%param-fgplant
               and PurchasingDocumentItemCategory = 3
               appending table @it_category.
       Endif.




      if wa_keys-%param-chbox = 'X'.

          select PurchaseOrder,
                 PurchaseOrderItem,
                 material,
                 Plant,
                 PurchaseOrderItemCategory
            from I_PurchaseOrderItemAPI01
           where PurchaseOrderItemCategory = 3
            into table @it_category.

           select SchedulingAgreement,
                  SchedulingAgreementItem,
                  material,
                  Plant,
                  PurchasingDocumentItemCategory
             from I_SchedgAgrmtItmTP_2
            where PurchasingDocumentItemCategory = 3
            appending table @it_category.

          if it_category is not initial.
          select *
            from I_BillOfMaterialTP_2 "#EC CI_NO_TRANSFORM
             for ALL ENTRIES IN @it_category  "#EC CI_ALL_FIELDS_NEEDED
           where material = @it_category-Material
             and Plant    = @it_category-plant
             and BillOfMaterialStatus = '01'
            into table @lt_bom.
          endif.

      ENDIF.
  endif.

*    if it_category is not initial.
       if wa_keys-%param-chbox = ''.
        loop AT keys into data(ls_keys).
          READ table it_category into data(wa_category) with key material = ls_keys-%param-fgmaterial
                                                                    plant = ls_keys-%param-fgplant.
           if wa_category is initial.
               APPEND VALUE #( %cid = keys[ 1 ]-%cid ) to failed-zi_bom_sync.

                                  APPEND VALUE #(   %cid = keys[ 1 ]-%cid
                                                    %msg = new_message(   id       = 'ZMCL_BOM_SYNC'
                                                                          number   = '003'
                                                                          severity = if_abap_behv_message=>severity-error
                                                                          v1       = ls_keys-%param-fgmaterial )
                                        ) TO reported-zi_bom_sync.

           endif.
              clear : wa_category.
         endloop.
        else.
         if it_category is initial.
               APPEND VALUE #( %cid = keys[ 1 ]-%cid ) to failed-zi_bom_sync.

                                  APPEND VALUE #(   %cid = keys[ 1 ]-%cid
                                                    %msg = new_message(   id       = 'ZMCL_BOM_SYNC'
                                                                          number   = '003'
                                                                          severity = if_abap_behv_message=>severity-error
                                                                           )
                                        ) TO reported-zi_bom_sync.

           endif.

        endif.
*    endif.

    if wa_keys-%param-chbox = ' '.
     loop AT lt_bom into data(wa_bom) .
          if wa_bom-BillOfMaterialStatus = 02.
               APPEND VALUE #( %cid = keys[ 1 ]-%cid ) to failed-zi_bom_sync.

                                  APPEND VALUE #(   %cid = keys[ 1 ]-%cid
                                                    %msg = new_message(   id       = 'ZMCL_BOM_SYNC'
                                                                          number   = '002'
                                                                          severity = if_abap_behv_message=>severity-error
                                                                          v1       = WA_BOM-material )
                                        ) TO reported-zi_bom_sync.

              endif.
              clear : wa_bom.
      endloop.
     endif.

  ENDMETHOD.

  METHOD post.
  DATA : record TYPE STANDARD TABLE OF zdt_bom_sync.

    DATA(lo_post) = NEW zcl_bom_sync(  ).

    IF keys IS NOT INITIAL.

      CALL METHOD lo_post->post
        EXPORTING
          keys     = keys
        IMPORTING
          record   = record
        CHANGING
          result   = result
          mapped   = mapped
          failed   = failed
          reported = reported.

      IF record IS NOT INITIAL.
        loop at record into data(ls_record).
          INSERT VALUE #( stats = 'UPDT' data = CORRESPONDING #( ls_record ) ) INTO TABLE lhc_buffer=>mt_buff.
          clear : ls_record.
        endloop.

      ENDIF.
    ELSE.
      APPEND VALUE #(
             %msg = new_message_with_text(
                      severity = if_abap_behv_message=>severity-error  ##NO_TEXT
                      text = 'No Record has been selected'
                    )
          ) TO reported-zi_bom_sync.
    ENDIF.
  ENDMETHOD.

  METHOD read.
    if keys is not initial.
       select *
         from zi_bom_sync
          for ALL ENTRIES IN @keys
        where Uuid = @keys-Uuid
          and Fgmat = @keys-Fgmat
          and Plant = @keys-Plant
          and Bomno = @keys-Bomno
          and Compo = @keys-Compo
         into table @data(lt_read).

       if lt_read is not initial.
          result = CORRESPONDING #( DEEP lt_read ).
       endif.
    endif.

    FREE : lt_read.

  ENDMETHOD.

  METHOD lock.
  ENDMETHOD.

  METHOD get_global_authorizations.

  ENDMETHOD.

  METHOD get_instance_features.
  ENDMETHOD.



  METHOD precheck_post.
  data : lv_bcnt type i,
         lv_kcnt type i.

  data : lt_keys type table for action import zi_bom_sync~post,
         lt_temp type table for ACTION IMPORT zi_bom_sync~post.

  if keys is not initial.

      insert lines of keys into table lt_keys.

      delete adjacent duplicates from lt_keys comparing Fgmat Plant.

      loop at lt_keys into data(ls_keys).
          free : lt_temp.
          insert lines of keys into table lt_temp.
          delete lt_temp where Fgmat ne ls_keys-Fgmat
                            or Plant ne ls_keys-Plant
                            or bomno ne ls_keys-Bomno.
          select *
          from zdt_bom_sync  "#EC CI_ALL_FIELDS_NEEDED
          where fgmat    = @ls_keys-Fgmat
            and plant    = @ls_keys-Plant
            and bomno    = @ls_keys-Bomno
            into table @data(it_bom).

        lv_kcnt = lines( lt_temp ).
        lv_bcnt = lines( it_bom ).

          if lv_bcnt ne lv_kcnt.
               APPEND VALUE #( %key = ls_keys-%key ) to failed-zi_bom_sync.
                                  APPEND VALUE #( %msg = new_message(   id       = 'ZMCL_BOM_SYNC'
                                                                        number   = '001'
                                                                        severity = if_abap_behv_message=>severity-error
                                                                        v1       = ls_keys-Fgmat
                                                                       )
                                        ) TO reported-zi_bom_sync.
          endif.
       clear : lv_kcnt , lv_bcnt.
      endloop.
  endif.




  ENDMETHOD.

ENDCLASS.

CLASS lsc_ZI_BOM_SYNC DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS finalize REDEFINITION.

    METHODS check_before_save REDEFINITION.

    METHODS save REDEFINITION.

    METHODS cleanup REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_ZI_BOM_SYNC IMPLEMENTATION.

  METHOD finalize.
  ENDMETHOD.

  METHOD check_before_save.
  ENDMETHOD.

  METHOD save.
     data : lt_tabl type STANDARD TABLE OF zdt_bom_sync,
            ls_tabl type zdt_bom_sync.

      loop at lhc_buffer=>mt_buff into data(ls_buff).
        if ls_buff-stats = 'GETDAT'.
           call method zcl_clear_table=>clean_bom_sync_dt(  ).
        endif.
      endloop.

      loop at lhc_buffer=>mt_buff into ls_buff.
        if ls_buff-stats = 'GETDAT'.
           ls_tabl = ls_buff.
           append : ls_tabl to lt_tabl.
            clear : ls_tabl,ls_buff.
        endif.
      endloop.


      loop at lhc_buffer=>mt_buff into ls_buff.
        if ls_buff-stats = 'UPDT'.
            update zdt_bom_sync
               set status   = @ls_buff-status,
                   message  = @ls_buff-message
             where sap_uuid = @ls_buff-sap_uuid
               and fgmat    = @ls_buff-fgmat
               and plant    = @ls_buff-plant
               and bomno    = @ls_buff-bomno
               and compo    = @ls_buff-compo.
        endif.
      endloop.

      if lt_tabl is not initial.
         insert zdt_bom_sync from table @lt_tabl.
      endif.

      free : lt_tabl.
  ENDMETHOD.

  METHOD cleanup.
   free : lhc_buffer=>mt_buff.
  ENDMETHOD.

  METHOD cleanup_finalize.
  ENDMETHOD.

ENDCLASS.
