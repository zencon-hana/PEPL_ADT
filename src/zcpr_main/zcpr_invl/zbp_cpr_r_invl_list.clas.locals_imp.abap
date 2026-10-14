CLASS lhc_zcpr_r_invl_list DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.


    METHODS postdocument FOR MODIFY
      IMPORTING keys FOR ACTION zcpr_r_invl_list~postdocument RESULT result.
    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR zcpr_r_invl_list RESULT result.
    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zcpr_r_invl_list RESULT result.
    METHODS calcandshowtotal FOR MODIFY
      IMPORTING keys FOR ACTION zcpr_r_invl_list~calcandshowtotal.
*    METHODS calcandshowtotal FOR MODIFY
*      IMPORTING keys FOR ACTION zcpr_r_invl_list~calcandshowtotal RESULT result.

ENDCLASS.

CLASS lhc_zcpr_r_invl_list IMPLEMENTATION.

  METHOD get_instance_authorizations.


  ENDMETHOD.


  METHOD postdocument.

    READ ENTITIES OF zcpr_r_invl_list IN LOCAL MODE
    ENTITY zcpr_r_invl_list
    ALL FIELDS WITH CORRESPONDING #( keys )
    RESULT DATA(lt_item).

** Prepare Update structure
 LOOP AT lt_item INTO DATA(ls_item).

    GET TIME STAMP FIELD DATA(lv_timestamp).

   IF ls_item-exits = 'NE' .

    MODIFY ENTITIES OF zz1_r_cpr_xref
    ENTITY zz1_r_cpr_xref
    CREATE
    FROM VALUE #(
                  ( %cid          = |{ ls_item-vbeln }{ ls_item-posnr }{ ls_item-amdid }|
                    %key          = VALUE #( amdno = ls_item-amdno
                                             amdid = ls_item-amdid
                                             vgbel = ls_item-vbeln )
                    vgpos         = ls_item-posnr
                    fkimg         = ls_item-tlqty
                    xblnr         = ls_item-xblnr
                    fkdat         = ls_item-fkdat
                    lastchangedat = lv_timestamp
                    lastchangedby = sy-uname
                    Mwskz         = '29'
                     %control     = VALUE #( amdno         = if_abap_behv=>mk-on
                                             amdid         = if_abap_behv=>mk-on
                                             vgbel         = if_abap_behv=>mk-on
                                             vgpos         = if_abap_behv=>mk-on
                                             fkimg         = if_abap_behv=>mk-on
                                             xblnr         = if_abap_behv=>mk-on
                                             fkdat         = if_abap_behv=>mk-on
                                             Mwskz         = if_abap_behv=>mk-on
                                             lastchangedat = if_abap_behv=>mk-on
                                             lastchangedby = if_abap_behv=>mk-on   ) )  ).
   ELSE.

    MODIFY ENTITIES OF zz1_r_cpr_xref
    ENTITY zz1_r_cpr_xref
    UPDATE FIELDS ( Vgpos Fkimg xblnr fkdat Mwskz LastChangedAt LastChangedBy  )
    WITH VALUE #(
                  ( %key          = VALUE #( amdno = ls_item-amdno
                                             amdid = ls_item-amdid
                                             vgbel = ls_item-vbeln )
                    vgpos         = ls_item-posnr
                    fkimg         = ls_item-tlqty
                    xblnr         = ls_item-xblnr
                    fkdat         = ls_item-fkdat
                    lastchangedat = lv_timestamp
                    lastchangedby = sy-uname
                    Mwskz         = '29'
                     %control     = VALUE #( vgpos         = if_abap_behv=>mk-on
                                             fkimg         = if_abap_behv=>mk-on
                                             Mwskz         = if_abap_behv=>mk-on
                                             xblnr         = if_abap_behv=>mk-on
                                             fkdat         = if_abap_behv=>mk-on
                                             lastchangedat = if_abap_behv=>mk-on
                                             lastchangedby = if_abap_behv=>mk-on   ) )  ).

   ENDIF.


 ENDLOOP.

    CLEAR lt_item.


  ENDMETHOD.

  METHOD get_instance_features.

  ENDMETHOD.
*  METHOD CalcAndShowTotal.
*
*   DATA: lv_total    TYPE zcl_miro_utility=>tyv_amt,
*          lv_currency TYPE zc_miro-Currency.
*
*        READ ENTITIES OF ZCPR_R_INVL_LIST IN LOCAL MODE
*        ENTITY zcpr_r_invl_list
*        ALL FIELDS WITH CORRESPONDING #( keys )
*        RESULT DATA(lt_LIST).
*
*    LOOP AT lt_list ASSIGNING FIELD-SYMBOL(<ls_list>).
*      lv_total += <ls_list>-fkimg .
*      lv_currency = <ls_list>-Waers.
*    ENDLOOP.
**
*    APPEND VALUE #( %key = keys[ 1 ]-%key
*                           %msg = new_message(
*                                     id       = 'ZCPR_MSG'
*                                     number   = '001'           "Total amount for selected entries is &1 &2
*                                     severity = if_abap_behv_message=>severity-information
*                                     v1 = lv_total
*                                     v2 = lv_currency ) ) TO reported-zcpr_r_invl_list.
*  ENDMETHOD.

  METHOD CalcAndShowTotal.


  ENDMETHOD.

ENDCLASS.
