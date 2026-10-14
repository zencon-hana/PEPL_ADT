CLASS zcl_clear_table DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    TYPES : ty_document TYPE c LENGTH 10.

    CLASS-DATA    : it_supp_sync TYPE TABLE OF zdt_vend_sync WITH DEFAULT KEY,
                    it_scha_sync TYPE TABLE OF zdt_scha_sync WITH DEFAULT KEY,
                    it_purc_sync TYPE TABLE OF zdt_purc_sync WITH DEFAULT KEY,
                    it_schl_sync TYPE TABLE OF zdt_schl_sync WITH DEFAULT KEY,
                    it_qlty_sync type table of zdt_quality_info with defAULT KEY,
                    it_bom_sync  TYPE TABLE OF zdt_bom_sync WITH DEFAULT KEY,
                    it_gr_sync   TYPE TABLE OF zdt_gr_sync WITH DEFAULT KEY,
                    it_mat_sync  type table of zdt_mat_sync with default key,
                    it_mdn_gate  TYPE TABLE OF zdt_mdn_gate WITH DEFAULT KEY,
                    it_man_gate_h type table of zdt_man_gate_h with default key,
                    it_man_gate_i type table of zdt_man_gate_i with default key,
                    it_out_gate  TYPE TABLE of zdt_out_gate with default key,
                    it_gr_cret    type table of zdt_gr_cret with dEFAULT KEY,
                    it_gr_bom type table of zdt_gr_bom with default key,
                    it_message    TYPE TABLE OF zdt_message WITH DEFAULT KEY.

    CLASS-METHODS : clean_supp_sync_dt RETURNING VALUE(rt_resp) TYPE string,
      clean_scha_sync_dt RETURNING VALUE(rt_resp) TYPE string,
      clean_purc_sync_dt RETURNING VALUE(rt_resp) TYPE string,
      clean_schl_sync_dt RETURNING VALUE(rt_resp) TYPE string,
      clean_qulty_sync_dt RETURNING VALUE(rt_resp) TYPE string,
      clean_gr_sync_dt   RETURNING VALUE(rt_resp) TYPE string,
      clean_bom_sync_dt RETURNING VALUE(rt_resp) TYPE string,
      clean_mat_sync_dt RETURNING VALUE(rt_resp) TYPE string,
      clean_mdn_gate_dt  RETURNING VALUE(rt_resp) TYPE string,
      clean_man_gate_h_dt  RETURNING VALUE(rt_resp) TYPE string,
      clean_man_gate_i_dt  RETURNING VALUE(rt_resp) TYPE string,
      clean_out_gate_dt  RETURNING VALUE(rt_resp) TYPE string,
      clean_gr_cret_dt   RETURNING VALUE(rt_resp) TYPE string,
      clean_gr_bom_dt   RETURNING VALUE(rt_resp) TYPE string,
      clean_message_dt IMPORTING ip_zscpn       TYPE ty_document OPTIONAL
                       RETURNING VALUE(rt_resp) TYPE string.
    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_CLEAR_TABLE IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  ENDMETHOD.


  METHOD clean_gr_sync_dt.
    FREE : it_gr_sync.

    SELECT *
      FROM zdt_gr_sync
      INTO TABLE @it_gr_sync."#EC CI_NOWHERE

    IF it_gr_sync IS NOT INITIAL.
      DELETE FROM zdt_gr_sync."#EC CI_NOWHERE
      FREE : it_gr_sync.

      SELECT *
        FROM zdt_gr_sync
        INTO TABLE @it_gr_sync."#EC CI_NOWHERE

      IF it_gr_sync IS INITIAL.
        rt_resp = 'Y'.
      ELSE.
        rt_resp   = 'N'.
      ENDIF.

      FREE : it_gr_sync.
    ELSE.
      rt_resp = 'NA'.
    ENDIF.
  ENDMETHOD.


  METHOD clean_message_dt.
    data : lv_sdate type budat,
           lv_edate type budat.

    FREE : it_message.
    clear : lv_sdate, lv_edate.

    if ip_zscpn is initial.
        lv_edate = cl_abap_context_info=>get_system_date( ).
        lv_sdate = lv_edate - 8.

        select *
          from zdt_message
         where budat eq @lv_sdate
          into table @it_message."#EC CI_NOWHERE

        IF it_message IS NOT INITIAL.
          DELETE zdt_message from table @it_message."#EC CI_NOWHERE
          FREE : it_message.

          if sy-subrc eq 0.
            rt_resp = 'Y'.
          ELSE.
            rt_resp   = 'N'.
          ENDIF.

          FREE : it_message.
        ELSE.
          rt_resp = 'NA'.
        ENDIF.
    elseif ip_zscpn is not initial.

        select *
          from zdt_message
         where mdnno eq @ip_zscpn
          into table @it_message."#EC CI_NOWHERE

        IF it_message IS NOT INITIAL.
          DELETE from zdt_message where mdnno eq @ip_zscpn."#EC CI_NOWHERE
          FREE : it_message.

          if sy-subrc eq 0.
            rt_resp = 'Y'.
          ELSE.
            rt_resp   = 'N'.
          ENDIF.

          FREE : it_message.
        ELSE.
          rt_resp = 'NA'.
        ENDIF.
    endif.

  ENDMETHOD.


  METHOD clean_purc_sync_dt.
    FREE : it_purc_sync.
    SELECT *
      FROM zdt_purc_sync
      INTO TABLE @it_purc_sync."#EC CI_NOWHERE

    IF it_purc_sync IS NOT INITIAL.
      DELETE FROM zdt_purc_sync."#EC CI_NOWHERE
      FREE : it_purc_sync.

      SELECT *
        FROM zdt_purc_sync
        INTO TABLE @it_purc_sync."#EC CI_NOWHERE

      IF it_purc_sync IS INITIAL.
        rt_resp = 'Y'.
      ELSE.
        rt_resp   = 'N'.
      ENDIF.

      FREE : it_purc_sync.
    ELSE.
      rt_resp = 'NA'.
    ENDIF.
  ENDMETHOD.


  METHOD clean_supp_sync_dt.
    FREE : it_supp_sync.

    SELECT *
      FROM zdt_vend_sync
      INTO TABLE @it_supp_sync."#EC CI_NOWHERE

    IF it_supp_sync IS NOT INITIAL.
      DELETE FROM zdt_vend_sync."#EC CI_NOWHERE
      FREE : it_supp_sync.

      SELECT *
        FROM zdt_vend_sync
        INTO TABLE @it_supp_sync."#EC CI_NOWHERE

      IF it_supp_sync IS INITIAL.
        rt_resp = 'Y'.
      ELSE.
        rt_resp   = 'N'.
      ENDIF.

      FREE : it_supp_sync.
    ELSE.
      rt_resp = 'NA'.
    ENDIF.
  ENDMETHOD.


  METHOD clean_mdn_gate_dt.
    data(lv_user) = cl_abap_context_info=>get_user_technical_name( ).

    FREE : it_mdn_gate.
    SELECT *
      FROM zdt_mdn_gate
     where created_by eq @lv_user
      INTO TABLE @it_mdn_gate."#EC CI_NOWHERE

    IF it_mdn_gate IS NOT INITIAL.
      DELETE FROM zdt_mdn_gate where created_by eq @lv_user."#EC CI_NOWHERE
      FREE : it_mdn_gate.

      SELECT *
        FROM zdt_mdn_gate
       where created_by eq @lv_user
        INTO TABLE @it_mdn_gate."#EC CI_NOWHERE

      IF it_mdn_gate IS INITIAL.
        rt_resp = 'Y'.
      ELSE.
        rt_resp   = 'N'.
      ENDIF.

      FREE : it_mdn_gate, lv_user.
    ELSE.
      rt_resp = 'NA'.
    ENDIF.
  ENDMETHOD.


  METHOD clean_scha_sync_dt.
    FREE : it_scha_sync.
    data(lv_user) = cl_abap_context_info=>get_user_technical_name( ).

    SELECT *
      FROM zdt_scha_sync

      INTO TABLE @it_scha_sync."#EC CI_NOWHERE

    IF it_scha_sync IS NOT INITIAL.
      DELETE FROM zdt_scha_sync."#EC CI_NOWHERE
      FREE : it_scha_sync.

      SELECT *
        FROM zdt_scha_sync
        INTO TABLE @it_scha_sync."#EC CI_NOWHERE

      IF it_scha_sync IS INITIAL.
        rt_resp = 'Y'.
      ELSE.
        rt_resp   = 'N'.
      ENDIF.

      FREE : it_scha_sync.
    ELSE.
      rt_resp = 'NA'.
    ENDIF.
  ENDMETHOD.


  METHOD clean_schl_sync_dt.
    FREE : it_schl_sync.
    data(lv_user) = cl_abap_context_info=>get_user_technical_name( ).
    SELECT *
      FROM zdt_schl_sync
      where userid = @lv_user
      INTO TABLE @it_schl_sync."#EC CI_NOWHERE

    IF it_schl_sync IS NOT INITIAL.
      DELETE FROM zdt_schl_sync where userid = @lv_user."#EC CI_NOWHERE
      FREE : it_schl_sync.

      SELECT *
        FROM zdt_schl_sync
        where userid = @lv_user
        INTO TABLE @it_schl_sync."#EC CI_NOWHERE

      IF it_schl_sync IS INITIAL.
        rt_resp = 'Y'.
      ELSE.
        rt_resp   = 'N'.
      ENDIF.

      FREE : it_schl_sync.
    ELSE.
      rt_resp = 'NA'.
    ENDIF.
  ENDMETHOD.


  METHOD clean_man_gate_h_dt.
    data(lv_user) = cl_abap_context_info=>get_user_technical_name( ).

    FREE : it_man_gate_h.
    SELECT *
      FROM zdt_man_gate_h
     where created_by eq @lv_user
      INTO TABLE @it_man_gate_h."#EC CI_NOWHERE

    IF it_man_gate_h IS NOT INITIAL.
      DELETE FROM zdt_man_gate_h where created_by eq @lv_user."#EC CI_NOWHERE
      FREE : it_man_gate_h.

      SELECT *
        FROM zdt_man_gate_h
       where created_by eq @lv_user
        INTO TABLE @it_man_gate_h."#EC CI_NOWHERE

      IF it_man_gate_h IS INITIAL.
        rt_resp = 'Y'.
      ELSE.
        rt_resp   = 'N'.
      ENDIF.

      FREE : it_man_gate_h, lv_user.
    ELSE.
      rt_resp = 'NA'.
    ENDIF.
  ENDMETHOD.


  METHOD clean_man_gate_i_dt.
   data(lv_user) = cl_abap_context_info=>get_user_technical_name( ).

    FREE : it_man_gate_i.
    SELECT *
      FROM zdt_man_gate_i
     where createdby eq @lv_user
      INTO TABLE @it_man_gate_i."#EC CI_NOWHERE

    IF it_man_gate_i IS NOT INITIAL.
      DELETE FROM zdt_man_gate_i where createdby eq @lv_user."#EC CI_NOWHERE
      FREE : it_man_gate_i.

      SELECT *
        FROM zdt_man_gate_i
       where createdby eq @lv_user
        INTO TABLE @it_man_gate_i."#EC CI_NOWHERE

      IF it_man_gate_i IS INITIAL.
        rt_resp = 'Y'.
      ELSE.
        rt_resp   = 'N'.
      ENDIF.

      FREE : it_man_gate_i, lv_user.
    ELSE.
      rt_resp = 'NA'.
    ENDIF.
  ENDMETHOD.


  METHOD CLEAN_GR_CRET_DT.
    data(lv_user) = cl_abap_context_info=>get_user_technical_name( ).

    FREE : it_gr_cret.
    SELECT *
      FROM zdt_gr_cret
     where created_by eq @lv_user
      INTO TABLE @it_gr_cret."#EC CI_NOWHERE

    IF it_gr_cret IS NOT INITIAL.
      DELETE FROM zdt_gr_cret where created_by eq @lv_user."#EC CI_NOWHERE
      FREE : it_gr_cret.

      SELECT *
        FROM zdt_gr_cret
       where created_by eq @lv_user
        INTO TABLE @it_gr_cret."#EC CI_NOWHERE

      IF it_gr_cret IS INITIAL.
        rt_resp = 'Y'.
      ELSE.
        rt_resp   = 'N'.
      ENDIF.

      FREE : it_gr_cret, lv_user.
    ELSE.
      rt_resp = 'NA'.
    ENDIF.
  ENDMETHOD.


  METHOD CLEAN_QULTY_SYNC_DT.
    FREE : it_qlty_sync.
    SELECT *
      FROM zdt_quality_info
      INTO TABLE @it_qlty_sync."#EC CI_NOWHERE

    IF it_qlty_sync IS NOT INITIAL.
      DELETE FROM zdt_quality_info."#EC CI_NOWHERE
      FREE : it_qlty_sync.

      SELECT *
        FROM zdt_quality_info
        INTO TABLE @it_qlty_sync."#EC CI_NOWHERE

      IF it_qlty_sync IS INITIAL.
        rt_resp = 'Y'.
      ELSE.
        rt_resp   = 'N'.
      ENDIF.

      FREE : it_qlty_sync.
    ELSE.
      rt_resp = 'NA'.
    ENDIF.
  ENDMETHOD.


  METHOD CLEAN_GR_BOM_DT.
    data(lv_user) = cl_abap_context_info=>get_user_technical_name( ).

    FREE : it_gr_bom.
    SELECT *
      FROM zdt_gr_bom
     where created_by eq @lv_user
      INTO TABLE @it_gr_bom."#EC CI_NOWHERE

    IF it_gr_bom IS NOT INITIAL.
      DELETE FROM zdt_gr_bom where created_by eq @lv_user."#EC CI_NOWHERE
      FREE : it_gr_bom.

      SELECT *
        FROM zdt_gr_bom
       where created_by eq @lv_user
        INTO TABLE @it_gr_bom."#EC CI_NOWHERE

      IF it_gr_bom IS INITIAL.
        rt_resp = 'Y'.
      ELSE.
        rt_resp   = 'N'.
      ENDIF.

      FREE : it_gr_bom, lv_user.
    ELSE.
      rt_resp = 'NA'.
    ENDIF.
  ENDMETHOD.


  METHOD CLEAN_OUT_GATE_DT.
    data(lv_user) = cl_abap_context_info=>get_user_technical_name( ).

    FREE : it_out_gate.

    SELECT *
      FROM zdt_out_gate
     where created_by eq @lv_user
      INTO TABLE @it_out_gate."#EC CI_NOWHERE

    IF it_out_gate IS NOT INITIAL.
      DELETE FROM zdt_out_gate where created_by eq @lv_user."#EC CI_NOWHERE
      FREE : it_out_gate.

      SELECT *
        FROM zdt_out_gate
       where created_by eq @lv_user
        INTO TABLE @it_out_gate."#EC CI_NOWHERE

      IF it_out_gate IS INITIAL.
        rt_resp = 'Y'.
      ELSE.
        rt_resp   = 'N'.
      ENDIF.

      FREE : it_out_gate, lv_user.
    ELSE.
      rt_resp = 'NA'.
    ENDIF.
  ENDMETHOD.


  METHOD CLEAN_BOM_SYNC_DT.
 FREE : it_bom_sync.
    SELECT *
      FROM zdt_bom_sync
      INTO TABLE @it_bom_sync."#EC CI_NOWHERE

    IF it_bom_sync IS NOT INITIAL.
      DELETE FROM zdt_bom_sync."#EC CI_NOWHERE
      FREE : it_bom_sync.

      SELECT *
        FROM zdt_bom_sync
        INTO TABLE @it_bom_sync."#EC CI_NOWHERE

      IF it_bom_sync IS INITIAL.
        rt_resp = 'Y'.
      ELSE.
        rt_resp   = 'N'.
      ENDIF.

      FREE : it_bom_sync.
    ELSE.
      rt_resp = 'NA'.
    ENDIF.
  ENDMETHOD.


  METHOD CLEAN_MAT_SYNC_DT.
    FREE : it_mat_sync.

    SELECT *
      FROM zdt_mat_sync
      INTO TABLE @it_mat_sync."#EC CI_NOWHERE

    IF it_mat_sync IS NOT INITIAL.
      DELETE FROM zdt_mat_sync."#EC CI_NOWHERE
      FREE : it_mat_sync.

      SELECT *
        FROM zdt_mat_sync
        INTO TABLE @it_mat_sync."#EC CI_NOWHERE

      IF it_mat_sync IS INITIAL.
        rt_resp = 'Y'.
      ELSE.
        rt_resp   = 'N'.
      ENDIF.

      FREE : it_mat_sync.
    ELSE.
      rt_resp = 'NA'.
    ENDIF.
  ENDMETHOD.
ENDCLASS.
