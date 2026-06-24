CLASS lhc_buffer DEFINITION.
  PUBLIC SECTION.

    TYPES : BEGIN OF ty_buff.
              INCLUDE TYPE zdt_gr_bom AS data.
    TYPES :   stats TYPE c LENGTH 6,
            END OF ty_buff.

    TYPES : tt_buff TYPE TABLE OF ty_buff WITH DEFAULT KEY.

    CLASS-DATA :  mt_buff TYPE tt_buff.

ENDCLASS.

CLASS lhc_ZI_MDOC_BOM DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zi_mdoc_bom RESULT result.

    METHODS read FOR READ
      IMPORTING keys FOR READ zi_mdoc_bom RESULT result.

    METHODS lock FOR LOCK
      IMPORTING keys FOR LOCK zi_mdoc_bom.

    METHODS recalculateBom FOR MODIFY
      IMPORTING keys FOR ACTION zi_mdoc_bom~recalculateBom.

ENDCLASS.

CLASS lhc_ZI_MDOC_BOM IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD read.
    if keys is not initial.
        select *
          from zi_mdoc_bom
           for all entries in @keys
         where SapUuid eq @keys-SapUuid
           and Material eq @keys-Material
           and FgUuid eq @keys-FgUuid
           and Fgmaterial eq @keys-Fgmaterial
          into table @data(lt_enty).

        if lt_enty is not initial.
            result = CORRESPONDING #( lt_enty ).
        endif.
    endif.
    free : lt_enty.
  ENDMETHOD.

  METHOD lock.
  ENDMETHOD.

  METHOD recalculateBom.
    data(lo_rbom) = new zcl_mdoc_bom(  ).

    call method lo_rbom->recalculatebom
      EXPORTING
        keys     = keys
      IMPORTING
        ep_tabl  = data(lt_tabl)
      CHANGING
        mapped   = mapped
        failed   = failed
        reported = reported.


     if lt_tabl is not initial.
        loop at lt_tabl into data(ls_tabl).
            INSERT VALUE #( stats = 'UPDT' data = CORRESPONDING #( ls_tabl ) ) INTO TABLE lhc_buffer=>mt_buff.
             clear : ls_tabl.
        endloop.
     endif.


  ENDMETHOD.

ENDCLASS.

CLASS lsc_ZI_MDOC_BOM DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS finalize REDEFINITION.

    METHODS check_before_save REDEFINITION.

    METHODS save REDEFINITION.

    METHODS cleanup REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_ZI_MDOC_BOM IMPLEMENTATION.

  METHOD finalize.
  ENDMETHOD.

  METHOD check_before_save.
  ENDMETHOD.

  METHOD save.
      types : ty_gr_bom type zdt_gr_bom,
              tt_gr_bom type standard table of zdt_gr_bom with default key.

      data : ls_bom_tabl type ty_gr_bom,
             lt_bom_tabl type tt_gr_bom.

    if lhc_buffer=>mt_buff is not initial.
        loop at lhc_buffer=>mt_buff into data(ls_clean).
            if ls_clean-stats = 'UPDT'.
              call method zcl_clear_table=>clean_gr_bom_dt(  ).
            endif.
            clear : ls_clean.
        endloop.

        loop at lhc_buffer=>mt_buff into data(ls_buff).
            if ls_buff-stats = 'UPDT'.
               ls_bom_tabl = ls_buff.
               append : ls_bom_tabl to lt_bom_tabl.
                clear : ls_bom_tabl,ls_buff.
            endif.
        endloop.

       if lt_bom_tabl is not initial.
           insert zdt_gr_bom from table @lt_bom_tabl.
       endif.
    endif.
  ENDMETHOD.

  METHOD cleanup.
  ENDMETHOD.

  METHOD cleanup_finalize.
  ENDMETHOD.

ENDCLASS.
