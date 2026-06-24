CLASS zcl_table_clear DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
  CLASS-DATA    :   it_pord_head TYPE TABLE OF zdt_pord_cr_head WITH DEFAULT KEY,
                    it_pord_item TYPE TABLE OF zdt_pord_cr_item WITH DEFAULT KEY,
                    it_pord_conf_head TYPE TABLE OF zdt_pord_cf_head WITH DEFAULT KEY,
                    it_pord_conf_item TYPE TABLE OF zdt_pord_cf_item WITH DEFAULT KEY,
                    it_pord_conf_btch type table of zdt_pord_cf_btch with default key,
                    it_pord_attnby type table of zdt_attend with default key,
                    it_pord_shift type table of zdt_shift_code with default key,
                    it_pord_downtime type table of zdt_downtime with default key,
                    it_pord_rework type table of zdt_rework with default key,
                    it_pord_scrap type table of zdt_scrap with default key.

    CLASS-METHODS : clean_pord_head_dt RETURNING VALUE(rt_resp) TYPE string,
                    clean_pord_item_dt RETURNING VALUE(rt_resp) TYPE string,
                    clean_pord_conf_head_dt RETURNING VALUE(rt_resp) TYPE string,
                    clean_pord_conf_item_dt RETURNING VALUE(rt_resp) TYPE string,
                    clean_pord_conf_btch_dt RETURNING VALUE(rt_resp) TYPE string,
                    clear_attend_dt RETURNING VALUE(rt_resp) TYPE string,
                    clear_shift_dt RETURNING VALUE(rt_resp) TYPE string,
                    clear_downtime_dt RETURNING VALUE(rt_resp) TYPE string,
                    clear_rework_dt RETURNING VALUE(rt_resp) TYPE string,
                    clear_scrap_dt RETURNING VALUE(rt_resp) TYPE string.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_TABLE_CLEAR IMPLEMENTATION.


METHOD if_oo_adt_classrun~main.
    call method zcl_table_clear=>clean_pord_head_dt( ).
    call method zcl_table_clear=>clean_pord_item_dt( ).
    call method zcl_table_clear=>clean_pord_conf_head_dt( ).
    call method zcl_table_clear=>clean_pord_conf_item_dt( ).
    call method zcl_table_clear=>clear_attend_dt( ).
    call method zcl_table_clear=>clear_shift_dt( ).
    call method zcl_table_clear=>clear_downtime_dt( ).
    call method zcl_table_clear=>clear_rework_dt( ).
    call method zcl_table_clear=>clear_scrap_dt( ).
  ENDMETHOD.


  METHOD clean_pord_head_dt.
    data(lv_user) = cl_abap_context_info=>get_user_technical_name( ).

    FREE : it_pord_head.
    SELECT *
      FROM zdt_pord_cr_head
     where ernam eq @lv_user
      INTO TABLE @it_pord_head."#EC CI_NOWHERE

    IF it_pord_head IS NOT INITIAL.
      DELETE FROM zdt_pord_cr_head where ernam eq @lv_user."#EC CI_NOWHERE
      FREE : it_pord_head.

      SELECT *
        FROM zdt_pord_cr_head
       where ernam eq @lv_user
        INTO TABLE @it_pord_head."#EC CI_NOWHERE

      IF it_pord_head IS INITIAL.
        rt_resp = 'Y'.
      ELSE.
        rt_resp   = 'N'.
      ENDIF.

      FREE : it_pord_head, lv_user.
    ELSE.
      rt_resp = 'NA'.
    ENDIF.

  ENDMETHOD.


  METHOD clean_pord_item_dt.

    data(lv_user) = cl_abap_context_info=>get_user_technical_name( ).

    FREE : it_pord_item.
    SELECT *
      FROM zdt_pord_cr_item
     where ernam eq @lv_user
      INTO TABLE @it_pord_item."#EC CI_NOWHERE

    IF it_pord_item IS NOT INITIAL.
      DELETE FROM zdt_pord_cr_item where ernam eq @lv_user."#EC CI_NOWHERE
      FREE : it_pord_item.

      SELECT *
        FROM zdt_pord_cr_item
       where ernam eq @lv_user
        INTO TABLE @it_pord_item."#EC CI_NOWHERE

      IF it_pord_item IS INITIAL.
        rt_resp = 'Y'.
      ELSE.
        rt_resp   = 'N'.
      ENDIF.

      FREE : it_pord_item, lv_user.
    ELSE.
      rt_resp = 'NA'.
    ENDIF.

  ENDMETHOD.


  METHOD CLEAN_PORD_CONF_HEAD_DT.
    data(lv_user) = cl_abap_context_info=>get_user_technical_name( ).

    FREE : it_pord_head.
    SELECT *
      FROM zdt_pord_cf_head
     where ernam eq @lv_user
      INTO TABLE @it_pord_conf_head."#EC CI_NOWHERE

    IF it_pord_conf_head IS NOT INITIAL.
      DELETE FROM zdt_pord_cf_head where ernam eq @lv_user."#EC CI_NOWHERE
      FREE : it_pord_conf_head.

      SELECT *
        FROM zdt_pord_cf_head
       where ernam eq @lv_user
        INTO TABLE @it_pord_conf_head."#EC CI_NOWHERE

      IF it_pord_conf_head IS INITIAL.
        rt_resp = 'Y'.
      ELSE.
        rt_resp   = 'N'.
      ENDIF.

      FREE : it_pord_conf_head, lv_user.
    ELSE.
      rt_resp = 'NA'.
    ENDIF.
  ENDMETHOD.


  METHOD CLEAN_PORD_CONF_ITEM_DT.
    data(lv_user) = cl_abap_context_info=>get_user_technical_name( ).

    FREE : it_pord_conf_item.
    SELECT *
      FROM zdt_pord_cf_item
     where userid eq @lv_user
      INTO TABLE @it_pord_conf_item."#EC CI_NOWHERE

    IF it_pord_conf_item IS NOT INITIAL.
      DELETE FROM zdt_pord_cf_item where userid eq @lv_user."#EC CI_NOWHERE
      FREE : it_pord_conf_item.

      SELECT *
        FROM zdt_pord_cf_item
       where userid eq @lv_user
        INTO TABLE @it_pord_conf_item."#EC CI_NOWHERE

      IF it_pord_conf_item IS INITIAL.
        rt_resp = 'Y'.
      ELSE.
        rt_resp   = 'N'.
      ENDIF.

      FREE : it_pord_conf_item, lv_user.
    ELSE.
      rt_resp = 'NA'.
    ENDIF.
  ENDMETHOD.


  METHOD CLEAR_ATTEND_DT.
    FREE : it_pord_attnby.
    SELECT *
      FROM zdt_attend
      INTO TABLE @it_pord_attnby."#EC CI_NOWHERE

    IF it_pord_attnby IS NOT INITIAL.
      DELETE FROM zdt_attend."#EC CI_NOWHERE
      FREE : it_pord_attnby.

      SELECT *
        FROM zdt_attend
        INTO TABLE @it_pord_attnby."#EC CI_NOWHERE

      IF it_pord_attnby IS INITIAL.
        rt_resp = 'Y'.
      ELSE.
        rt_resp   = 'N'.
      ENDIF.

      FREE : it_pord_attnby.
    ELSE.
      rt_resp = 'NA'.
    ENDIF.
  ENDMETHOD.


  METHOD CLEAR_DOWNTIME_DT.
    FREE : it_pord_downtime.
    SELECT *
      FROM zdt_downtime
      INTO TABLE @it_pord_downtime."#EC CI_NOWHERE

    IF it_pord_downtime IS NOT INITIAL.
      DELETE FROM zdt_downtime."#EC CI_NOWHERE
      FREE : it_pord_downtime.

      SELECT *
        FROM zdt_downtime
        INTO TABLE @it_pord_downtime."#EC CI_NOWHERE

      IF it_pord_downtime IS INITIAL.
        rt_resp = 'Y'.
      ELSE.
        rt_resp   = 'N'.
      ENDIF.

      FREE : it_pord_downtime.
    ELSE.
      rt_resp = 'NA'.
    ENDIF.
  ENDMETHOD.


  METHOD CLEAR_REWORK_DT.
    FREE : it_pord_rework.
    SELECT *
      FROM zdt_rework
      INTO TABLE @it_pord_rework."#EC CI_NOWHERE

    IF it_pord_rework IS NOT INITIAL.
      DELETE FROM zdt_rework."#EC CI_NOWHERE
      FREE : it_pord_rework.

      SELECT *
        FROM zdt_rework
        INTO TABLE @it_pord_rework."#EC CI_NOWHERE

      IF it_pord_rework IS INITIAL.
        rt_resp = 'Y'.
      ELSE.
        rt_resp   = 'N'.
      ENDIF.

      FREE : it_pord_rework.
    ELSE.
      rt_resp = 'NA'.
    ENDIF.
  ENDMETHOD.


  METHOD CLEAR_SCRAP_DT.
    FREE : it_pord_scrap.
    SELECT *
      FROM zdt_scrap
      INTO TABLE @it_pord_scrap."#EC CI_NOWHERE

    IF it_pord_scrap IS NOT INITIAL.
      DELETE FROM zdt_scrap."#EC CI_NOWHERE
      FREE : it_pord_scrap.

      SELECT *
        FROM zdt_scrap
        INTO TABLE @it_pord_scrap."#EC CI_NOWHERE

      IF it_pord_scrap IS INITIAL.
        rt_resp = 'Y'.
      ELSE.
        rt_resp   = 'N'.
      ENDIF.

      FREE : it_pord_scrap.
    ELSE.
      rt_resp = 'NA'.
    ENDIF.
  ENDMETHOD.


  METHOD CLEAR_SHIFT_DT.
    FREE : it_pord_shift.
    SELECT *
      FROM zdt_shift_code
      INTO TABLE @it_pord_shift."#EC CI_NOWHERE

    IF it_pord_shift IS NOT INITIAL.
      DELETE FROM zdt_shift_code."#EC CI_NOWHERE
      FREE : it_pord_shift.

      SELECT *
        FROM zdt_shift_code
        INTO TABLE @it_pord_shift."#EC CI_NOWHERE

      IF it_pord_shift IS INITIAL.
        rt_resp = 'Y'.
      ELSE.
        rt_resp   = 'N'.
      ENDIF.

      FREE : it_pord_shift.
    ELSE.
      rt_resp = 'NA'.
    ENDIF.
  ENDMETHOD.

  METHOD CLEAN_PORD_CONF_BTCH_DT.
    data(lv_user) = cl_abap_context_info=>get_user_technical_name( ).

    FREE : it_pord_conf_btch.
    SELECT *
      FROM zdt_pord_cf_btch
     where userid eq @lv_user
      INTO TABLE @it_pord_conf_btch."#EC CI_NOWHERE

    IF it_pord_conf_btch IS NOT INITIAL.
      DELETE FROM zdt_pord_cf_btch where userid eq @lv_user."#EC CI_NOWHERE
      FREE : it_pord_conf_btch.

      SELECT *
        FROM zdt_pord_cf_btch
       where userid eq @lv_user
        INTO TABLE @it_pord_conf_btch."#EC CI_NOWHERE

      IF it_pord_conf_btch IS INITIAL.
        rt_resp = 'Y'.
      ELSE.
        rt_resp   = 'N'.
      ENDIF.

      FREE : it_pord_conf_btch, lv_user.
    ELSE.
      rt_resp = 'NA'.
    ENDIF.
  ENDMETHOD.

ENDCLASS.
