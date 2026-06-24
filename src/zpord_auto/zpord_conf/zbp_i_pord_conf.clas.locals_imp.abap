CLASS lhc_ZI_PORD_CONF DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zi_pord_conf RESULT result.

    METHODS update FOR MODIFY
      IMPORTING entities FOR UPDATE zi_pord_conf.

    METHODS read FOR READ
      IMPORTING keys FOR READ zi_pord_conf RESULT result.

    METHODS lock FOR LOCK
      IMPORTING keys FOR LOCK zi_pord_conf.

    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR zi_pord_conf RESULT result.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR zi_pord_conf RESULT result.

    METHODS crtprdordconf FOR MODIFY
      IMPORTING keys FOR ACTION zi_pord_conf~crtprdordconf RESULT result.

    METHODS precheck_crtprdordconf FOR PRECHECK
      IMPORTING keys FOR ACTION zi_pord_conf~crtprdordconf.

    METHODS getprddata FOR MODIFY
      IMPORTING keys FOR ACTION zi_pord_conf~getprddata.

    METHODS precheck_getprddata FOR PRECHECK
      IMPORTING keys FOR ACTION zi_pord_conf~getprddata.

    METHODS getf4data FOR MODIFY
      IMPORTING keys FOR ACTION zi_pord_conf~getf4data.

    METHODS precheck_update FOR PRECHECK
      IMPORTING entities FOR UPDATE zi_pord_conf.

    METHODS rba_item FOR READ
      IMPORTING keys_rba FOR READ zi_pord_conf\_item FULL result_requested RESULT result LINK association_links.

ENDCLASS.

CLASS lhc_ZI_PORD_CONF IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD update.
     data : ls_head_data type zdt_pord_cf_head,
            lt_head_data type standard table of zdt_pord_cf_head,
            ls_item_data type zdt_pord_cf_item,
            lt_item_data type standard table of zdt_pord_cf_item,
            ls_btch_data type zdt_pord_cf_btch,
            lt_btch_data type standard table of zdt_pord_cf_btch.

     if entities is not initial.
        loop at entities into data(ls_enty).
          select
          single *
            from zdt_pord_cf_head
           where sap_uuid eq @ls_enty-%key-SapUuid
             and orderid eq @ls_enty-%key-Orderid
            into @ls_head_data.

          ls_head_data-confirmationquantity             =   COND #( WHEN ls_enty-%control-Confirmationquantity           eq '01' THEN ls_enty-Confirmationquantity
                                                                    ELSE ls_head_data-confirmationquantity      ).

          ls_head_data-confirmationreworkquantity       =   COND #( WHEN ls_enty-%control-Confirmationreworkquantity     eq '01' THEN ls_enty-Confirmationreworkquantity
                                                                    ELSE ls_head_data-confirmationreworkquantity      ).

          if ls_enty-%control-Confirmationquantity  eq '01'.
            case ls_head_data-ordertype.
                WHEN 'DISM'.
                    ls_head_data-confirmationreworkquantity = COND #( WHEN ls_enty-%control-Confirmationquantity           eq '01' THEN ls_enty-Confirmationquantity
                                                                    ELSE ls_head_data-confirmationquantity      ).
                WHEN others.
                    ls_head_data-confirmationyieldquantity = COND #( WHEN ls_enty-%control-Confirmationquantity           eq '01' THEN ls_enty-Confirmationquantity
                                                                    ELSE ls_head_data-confirmationquantity      ).
            endcase.

            call method zcl_pord_conf=>updt_prop
              EXPORTING
                ip_head = ls_head_data
              IMPORTING
                ep_item = lt_item_data
                ep_btch = lt_btch_data.
          endif.

          ls_head_data-postingdate                      =   COND #( WHEN ls_enty-%control-Postingdate                    eq '01' THEN ls_enty-Postingdate
                                                                    ELSE ls_head_data-postingdate      ).
          ls_head_data-yy1_attended_byatnby_cfm         =   COND #( WHEN ls_enty-%control-Yy1AttendedByatnbyCfm          eq '01' THEN ls_enty-Yy1AttendedByatnbyCfm
                                                                    ELSE ls_head_data-yy1_attended_byatnby_cfm      ).
          ls_head_data-yy1_attended_byatnpr_cfm         =   COND #( WHEN ls_enty-%control-Yy1AttendedByatnprCfm          eq '01' THEN ls_enty-Yy1AttendedByatnprCfm
                                                                    ELSE ls_head_data-yy1_attended_byatnpr_cfm      ).
          ls_head_data-yy1_shift_codeshfcd_cfm          =   COND #( WHEN ls_enty-%control-Yy1ShiftCodeshfcdCfm           eq '01' THEN ls_enty-Yy1ShiftCodeshfcdCfm
                                                                    ELSE ls_head_data-yy1_shift_codeshfcd_cfm       ).
          ls_head_data-yy1_shift_codeshftm_cfm          =   COND #( WHEN ls_enty-%control-Yy1ShiftCodeshftmCfm           eq '01' THEN ls_enty-Yy1ShiftCodeshftmCfm
                                                                    ELSE ls_head_data-yy1_shift_codeshftm_cfm       ).
          ls_head_data-yy1_shift_codestrtm_cfm          =   COND #( WHEN ls_enty-%control-Yy1ShiftCodestrtmCfm           eq '01' THEN ls_enty-Yy1ShiftCodestrtmCfm
                                                                    ELSE ls_head_data-yy1_shift_codestrtm_cfm       ).
          ls_head_data-yy1_shift_codeendtm_cfm          =   COND #( WHEN ls_enty-%control-Yy1ShiftCodeendtmCfm           eq '01' THEN ls_enty-Yy1ShiftCodeendtmCfm
                                                                    ELSE ls_head_data-yy1_shift_codeendtm_cfm       ).
          ls_head_data-yy1_downtime_codedncd1_cfm       =   COND #( WHEN ls_enty-%control-Yy1DowntimeCodedncd1Cfm        eq '01' THEN ls_enty-Yy1DowntimeCodedncd1Cfm
                                                                    ELSE ls_head_data-yy1_downtime_codedncd1_cfm    ).
          ls_head_data-yy1_downtime_codewerks_cfm       =   COND #( WHEN ls_enty-%control-Yy1DowntimeCodewerksCfm        eq '01' THEN ls_enty-Yy1DowntimeCodewerksCfm
                                                                    ELSE ls_head_data-yy1_downtime_codewerks_cfm    ).
          ls_head_data-yy1_downtime_cd2dncd2_cfm        =   COND #( WHEN ls_enty-%control-Yy1DowntimeCd2dncd2Cfm         eq '01' THEN ls_enty-Yy1DowntimeCd2dncd2Cfm
                                                                    ELSE ls_head_data-yy1_downtime_cd2dncd2_cfm     ).
          ls_head_data-yy1_downtime_cd2plnt2_cfm        =   COND #( WHEN ls_enty-%control-Yy1DowntimeCd2plnt2Cfm         eq '01' THEN ls_enty-Yy1DowntimeCd2plnt2Cfm
                                                                    ELSE ls_head_data-yy1_downtime_cd2plnt2_cfm     ).
          ls_head_data-yy1_downtime_cd3dncd3_cfm        =   COND #( WHEN ls_enty-%control-Yy1DowntimeCd3dncd3Cfm         eq '01' THEN ls_enty-Yy1DowntimeCd3dncd3Cfm
                                                                    ELSE ls_head_data-yy1_downtime_cd3dncd3_cfm     ).
          ls_head_data-yy1_downtime_cd3plnt3_cfm        =   COND #( WHEN ls_enty-%control-Yy1DowntimeCd3plnt3Cfm         eq '01' THEN ls_enty-Yy1DowntimeCd3plnt3Cfm
                                                                    ELSE ls_head_data-yy1_downtime_cd3plnt3_cfm     ).
          ls_head_data-yy1_downtime_cd4dncd4_cfm        =   COND #( WHEN ls_enty-%control-Yy1DowntimeCd4dncd4Cfm         eq '01' THEN ls_enty-Yy1DowntimeCd4dncd4Cfm
                                                                    ELSE ls_head_data-yy1_downtime_cd4dncd4_cfm     ).
          ls_head_data-yy1_downtime_cd4plnt4_cfm        =   COND #( WHEN ls_enty-%control-Yy1DowntimeCd4plnt4Cfm         eq '01' THEN ls_enty-Yy1DowntimeCd4plnt4Cfm
                                                                    ELSE ls_head_data-yy1_downtime_cd4plnt4_cfm     ).
          ls_head_data-yy1_downtime_cd5dncd5_cfm        =   COND #( WHEN ls_enty-%control-Yy1DowntimeCd5dncd5Cfm         eq '01' THEN ls_enty-Yy1DowntimeCd5dncd5Cfm
                                                                    ELSE ls_head_data-yy1_downtime_cd5dncd5_cfm     ).
          ls_head_data-yy1_downtime_cd5plnt5_cfm        =   COND #( WHEN ls_enty-%control-Yy1DowntimeCd5plnt5Cfm         eq '01' THEN ls_enty-Yy1DowntimeCd5plnt5Cfm
                                                                    ELSE ls_head_data-yy1_downtime_cd5plnt5_cfm     ).
          ls_head_data-yy1_downtime1_cfm                =   COND #( WHEN ls_enty-%control-Yy1Downtime1Cfm                eq '01' THEN ls_enty-Yy1Downtime1Cfm
                                                                    ELSE ls_head_data-yy1_downtime1_cfm             ).
          ls_head_data-yy1_downtime2_cfm                =   COND #( WHEN ls_enty-%control-Yy1Downtime2Cfm                eq '01' THEN ls_enty-Yy1Downtime2Cfm
                                                                    ELSE ls_head_data-yy1_downtime2_cfm             ).
          ls_head_data-yy1_downtime3_cfm                =   COND #( WHEN ls_enty-%control-Yy1Downtime3Cfm                eq '01' THEN ls_enty-Yy1Downtime3Cfm
                                                                    ELSE ls_head_data-yy1_downtime3_cfm             ).
          ls_head_data-yy1_downtime4_cfm                =   COND #( WHEN ls_enty-%control-Yy1Downtime4Cfm                eq '01' THEN ls_enty-Yy1Downtime4Cfm
                                                                    ELSE ls_head_data-yy1_downtime4_cfm             ).
          ls_head_data-yy1_downtime5_cfm                =   COND #( WHEN ls_enty-%control-Yy1Downtime5Cfm                eq '01' THEN ls_enty-Yy1Downtime5Cfm
                                                                    ELSE ls_head_data-yy1_downtime5_cfm             ).
          ls_head_data-yy1_reworkcode1reson_cfm         =   COND #( WHEN ls_enty-%control-Yy1Reworkcode1resonCfm         eq '01' THEN ls_enty-Yy1Reworkcode1resonCfm
                                                                    ELSE ls_head_data-yy1_reworkcode1reson_cfm      ).
          ls_head_data-yy1_reworkcode1plant_cfm         =   COND #( WHEN ls_enty-%control-Yy1Reworkcode1plantCfm         eq '01' THEN ls_enty-Yy1Reworkcode1plantCfm
                                                                    ELSE ls_head_data-yy1_reworkcode1plant_cfm      ).
          ls_head_data-yy1_reworkcode2reson_cfm         =   COND #( WHEN ls_enty-%control-Yy1Reworkcode2resonCfm         eq '01' THEN ls_enty-Yy1Reworkcode2resonCfm
                                                                    ELSE ls_head_data-yy1_reworkcode2reson_cfm      ).
          ls_head_data-yy1_reworkcode2plant_cfm         =   COND #( WHEN ls_enty-%control-Yy1Reworkcode2plantCfm         eq '01' THEN ls_enty-Yy1Reworkcode2plantCfm
                                                                    ELSE ls_head_data-yy1_reworkcode2plant_cfm      ).
          ls_head_data-yy1_reworkcode3reson_cfm         =   COND #( WHEN ls_enty-%control-Yy1Reworkcode3resonCfm         eq '01' THEN ls_enty-Yy1Reworkcode3resonCfm
                                                                    ELSE ls_head_data-yy1_reworkcode3reson_cfm      ).
          ls_head_data-yy1_reworkcode3plant_cfm         =   COND #( WHEN ls_enty-%control-Yy1Reworkcode3plantCfm         eq '01' THEN ls_enty-Yy1Reworkcode3plantCfm
                                                                    ELSE ls_head_data-yy1_reworkcode3plant_cfm      ).
          ls_head_data-yy1_reworkcode4reson_cfm         =   COND #( WHEN ls_enty-%control-Yy1Reworkcode4resonCfm         eq '01' THEN ls_enty-Yy1Reworkcode4resonCfm
                                                                    ELSE ls_head_data-yy1_reworkcode4reson_cfm      ).
          ls_head_data-yy1_reworkcode4plant_cfm         =   COND #( WHEN ls_enty-%control-Yy1Reworkcode4plantCfm         eq '01' THEN ls_enty-Yy1Reworkcode4plantCfm
                                                                    ELSE ls_head_data-yy1_reworkcode4plant_cfm      ).
          ls_head_data-yy1_reworkcode5reson_cfm         =   COND #( WHEN ls_enty-%control-Yy1Reworkcode5resonCfm         eq '01' THEN ls_enty-Yy1Reworkcode5resonCfm
                                                                    ELSE ls_head_data-yy1_reworkcode5reson_cfm      ).
          ls_head_data-yy1_reworkcode5plant_cfm         =   COND #( WHEN ls_enty-%control-Yy1Reworkcode5plantCfm         eq '01' THEN ls_enty-Yy1Reworkcode5plantCfm
                                                                    ELSE ls_head_data-yy1_reworkcode5plant_cfm      ).
          ls_head_data-yy1_reworkcode6reson_cfm         =   COND #( WHEN ls_enty-%control-Yy1Reworkcode6resonCfm         eq '01' THEN ls_enty-Yy1Reworkcode6resonCfm
                                                                    ELSE ls_head_data-yy1_reworkcode6reson_cfm      ).
          ls_head_data-yy1_reworkcode6plant_cfm         =   COND #( WHEN ls_enty-%control-Yy1Reworkcode6plantCfm         eq '01' THEN ls_enty-Yy1Reworkcode6plantCfm
                                                                    ELSE ls_head_data-yy1_reworkcode6plant_cfm      ).
          ls_head_data-yy1_reworkcode7reson_cfm         =   COND #( WHEN ls_enty-%control-Yy1Reworkcode7resonCfm         eq '01' THEN ls_enty-Yy1Reworkcode7resonCfm
                                                                    ELSE ls_head_data-yy1_reworkcode7reson_cfm      ).
          ls_head_data-yy1_reworkcode7plant_cfm         =   COND #( WHEN ls_enty-%control-Yy1Reworkcode7plantCfm         eq '01' THEN ls_enty-Yy1Reworkcode7plantCfm
                                                                    ELSE ls_head_data-yy1_reworkcode7plant_cfm      ).
          ls_head_data-yy1_rework_quanity1_cfm          =   COND #( WHEN ls_enty-%control-Yy1ReworkQuanity1Cfm           eq '01' THEN ls_enty-Yy1ReworkQuanity1Cfm
                                                                    ELSE ls_head_data-yy1_rework_quanity1_cfm       ).
          ls_head_data-yy1_rework_quanity1_cfmu         =   COND #( WHEN ls_enty-%control-Yy1ReworkQuanity1Cfmu          eq '01' THEN ls_enty-Yy1ReworkQuanity1Cfmu
                                                                    ELSE ls_head_data-yy1_rework_quanity1_cfmu      ).
          ls_head_data-yy1_rework_quantity2_cfm         =   COND #( WHEN ls_enty-%control-Yy1ReworkQuantity2Cfm          eq '01' THEN ls_enty-Yy1ReworkQuantity2Cfm
                                                                    ELSE ls_head_data-yy1_rework_quantity2_cfm      ).
          ls_head_data-yy1_rework_quantity2_cfmu        =   COND #( WHEN ls_enty-%control-Yy1ReworkQuantity2Cfmu         eq '01' THEN ls_enty-Yy1ReworkQuantity2Cfmu
                                                                    ELSE ls_head_data-yy1_rework_quantity2_cfmu     ).
          ls_head_data-yy1_rework_quantity3_cfm         =   COND #( WHEN ls_enty-%control-Yy1ReworkQuantity3Cfm          eq '01' THEN ls_enty-Yy1ReworkQuantity3Cfm
                                                                    ELSE ls_head_data-yy1_rework_quantity3_cfm      ).
          ls_head_data-yy1_rework_quantity3_cfmu        =   COND #( WHEN ls_enty-%control-Yy1ReworkQuantity3Cfmu         eq '01' THEN ls_enty-Yy1ReworkQuantity3Cfmu
                                                                    ELSE ls_head_data-yy1_rework_quantity3_cfmu     ).
          ls_head_data-yy1_rework_quantity4_cfm         =   COND #( WHEN ls_enty-%control-Yy1ReworkQuantity4Cfm          eq '01' THEN ls_enty-Yy1ReworkQuantity4Cfm
                                                                    ELSE ls_head_data-yy1_rework_quantity4_cfm      ).
          ls_head_data-yy1_rework_quantity4_cfmu        =   COND #( WHEN ls_enty-%control-Yy1ReworkQuantity4Cfmu         eq '01' THEN ls_enty-Yy1ReworkQuantity4Cfmu
                                                                    ELSE ls_head_data-yy1_rework_quantity4_cfmu     ).
          ls_head_data-yy1_rework_quantity5_cfm         =   COND #( WHEN ls_enty-%control-Yy1ReworkQuantity5Cfm          eq '01' THEN ls_enty-Yy1ReworkQuantity5Cfm
                                                                    ELSE ls_head_data-yy1_rework_quantity5_cfm      ).
          ls_head_data-yy1_rework_quantity5_cfmu        =   COND #( WHEN ls_enty-%control-Yy1ReworkQuantity5Cfmu         eq '01' THEN ls_enty-Yy1ReworkQuantity5Cfmu
                                                                    ELSE ls_head_data-yy1_rework_quantity5_cfmu     ).
          ls_head_data-yy1_rework_quantity6_cfm         =   COND #( WHEN ls_enty-%control-Yy1ReworkQuantity6Cfm          eq '01' THEN ls_enty-Yy1ReworkQuantity6Cfm
                                                                    ELSE ls_head_data-yy1_rework_quantity6_cfm      ).
          ls_head_data-yy1_rework_quantity6_cfmu        =   COND #( WHEN ls_enty-%control-Yy1ReworkQuantity6Cfmu         eq '01' THEN ls_enty-Yy1ReworkQuantity6Cfmu
                                                                    ELSE ls_head_data-yy1_rework_quantity6_cfmu     ).
          ls_head_data-yy1_rework_quantity7_cfm         =   COND #( WHEN ls_enty-%control-Yy1ReworkQuantity7Cfm          eq '01' THEN ls_enty-Yy1ReworkQuantity7Cfm
                                                                    ELSE ls_head_data-yy1_rework_quantity7_cfm      ).
          ls_head_data-yy1_rework_quantity7_cfmu        =   COND #( WHEN ls_enty-%control-Yy1ReworkQuantity7Cfmu         eq '01' THEN ls_enty-Yy1ReworkQuantity7Cfmu
                                                                    ELSE ls_head_data-yy1_rework_quantity7_cfmu     ).
          ls_head_data-yy1_scrapcode1scrap_cfm          =   COND #( WHEN ls_enty-%control-Yy1Scrapcode1scrapCfm          eq '01' THEN ls_enty-Yy1Scrapcode1scrapCfm
                                                                    ELSE ls_head_data-yy1_scrapcode1scrap_cfm       ).
          ls_head_data-yy1_scrapcode1plant_cfm          =   COND #( WHEN ls_enty-%control-Yy1Scrapcode1plantCfm          eq '01' THEN ls_enty-Yy1Scrapcode1plantCfm
                                                                    ELSE ls_head_data-yy1_scrapcode1plant_cfm       ).
          ls_head_data-yy1_scrapcode2scrap_cfm          =   COND #( WHEN ls_enty-%control-Yy1Scrapcode2scrapCfm          eq '01' THEN ls_enty-Yy1Scrapcode2scrapCfm
                                                                    ELSE ls_head_data-yy1_scrapcode2scrap_cfm       ).
          ls_head_data-yy1_scrapcode2plant_cfm          =   COND #( WHEN ls_enty-%control-Yy1Scrapcode2plantCfm          eq '01' THEN ls_enty-Yy1Scrapcode2plantCfm
                                                                    ELSE ls_head_data-yy1_scrapcode2plant_cfm       ).
          ls_head_data-yy1_scrapcode3scrap_cfm          =   COND #( WHEN ls_enty-%control-Yy1Scrapcode3scrapCfm          eq '01' THEN ls_enty-Yy1Scrapcode3scrapCfm
                                                                    ELSE ls_head_data-yy1_scrapcode3scrap_cfm       ).
          ls_head_data-yy1_scrapcode3plant_cfm          =   COND #( WHEN ls_enty-%control-Yy1Scrapcode3plantCfm          eq '01' THEN ls_enty-Yy1Scrapcode3plantCfm
                                                                    ELSE ls_head_data-yy1_scrapcode3plant_cfm       ).
          ls_head_data-yy1_scrapcode4scrap_cfm          =   COND #( WHEN ls_enty-%control-Yy1Scrapcode4scrapCfm          eq '01' THEN ls_enty-Yy1Scrapcode4scrapCfm
                                                                    ELSE ls_head_data-yy1_scrapcode4scrap_cfm       ).
          ls_head_data-yy1_scrapcode4plant_cfm          =   COND #( WHEN ls_enty-%control-Yy1Scrapcode4plantCfm          eq '01' THEN ls_enty-Yy1Scrapcode4plantCfm
                                                                    ELSE ls_head_data-yy1_scrapcode4plant_cfm       ).
          ls_head_data-yy1_scrapcode5scrap_cfm          =   COND #( WHEN ls_enty-%control-Yy1Scrapcode5scrapCfm          eq '01' THEN ls_enty-Yy1Scrapcode5scrapCfm
                                                                    ELSE ls_head_data-yy1_scrapcode5scrap_cfm       ).
          ls_head_data-yy1_scrapcode5plant_cfm          =   COND #( WHEN ls_enty-%control-Yy1Scrapcode5plantCfm          eq '01' THEN ls_enty-Yy1Scrapcode5plantCfm
                                                                    ELSE ls_head_data-yy1_scrapcode5plant_cfm       ).
          ls_head_data-yy1_scrapcode6scrap_cfm          =   COND #( WHEN ls_enty-%control-Yy1Scrapcode6scrapCfm          eq '01' THEN ls_enty-Yy1Scrapcode6scrapCfm
                                                                    ELSE ls_head_data-yy1_scrapcode6scrap_cfm       ).
          ls_head_data-yy1_scrapcode6plant_cfm          =   COND #( WHEN ls_enty-%control-Yy1Scrapcode6plantCfm          eq '01' THEN ls_enty-Yy1Scrapcode6plantCfm
                                                                    ELSE ls_head_data-yy1_scrapcode6plant_cfm       ).
          ls_head_data-yy1_scrapcode7scrap_cfm          =   COND #( WHEN ls_enty-%control-Yy1Scrapcode7scrapCfm          eq '01' THEN ls_enty-Yy1Scrapcode7scrapCfm
                                                                    ELSE ls_head_data-yy1_scrapcode7scrap_cfm       ).
          ls_head_data-yy1_scrapcode7plant_cfm          =   COND #( WHEN ls_enty-%control-Yy1Scrapcode7plantCfm          eq '01' THEN ls_enty-Yy1Scrapcode7plantCfm
                                                                    ELSE ls_head_data-yy1_scrapcode7plant_cfm       ).
          ls_head_data-yy1_scrap_qty1_cfm               =   COND #( WHEN ls_enty-%control-Yy1ScrapQty1Cfm                eq '01' THEN ls_enty-Yy1ScrapQty1Cfm
                                                                    ELSE ls_head_data-yy1_scrap_qty1_cfm            ).
          ls_head_data-yy1_scrap_qty1_cfmu              =   COND #( WHEN ls_enty-%control-Yy1ScrapQty1Cfmu               eq '01' THEN ls_enty-Yy1ScrapQty1Cfmu
                                                                    ELSE ls_head_data-yy1_scrap_qty1_cfmu           ).
          ls_head_data-yy1_scrap_qty2_cfm               =   COND #( WHEN ls_enty-%control-Yy1ScrapQty2Cfm                eq '01' THEN ls_enty-Yy1ScrapQty2Cfm
                                                                    ELSE ls_head_data-yy1_scrap_qty2_cfm            ).
          ls_head_data-yy1_scrap_qty2_cfmu              =   COND #( WHEN ls_enty-%control-Yy1ScrapQty2Cfmu               eq '01' THEN ls_enty-Yy1ScrapQty2Cfmu
                                                                    ELSE ls_head_data-yy1_scrap_qty2_cfmu           ).
          ls_head_data-yy1_scrap_qty3_cfm               =   COND #( WHEN ls_enty-%control-Yy1ScrapQty3Cfm                eq '01' THEN ls_enty-Yy1ScrapQty3Cfm
                                                                    ELSE ls_head_data-yy1_scrap_qty3_cfm            ).
          ls_head_data-yy1_scrap_qty3_cfmu              =   COND #( WHEN ls_enty-%control-Yy1ScrapQty3Cfmu               eq '01' THEN ls_enty-Yy1ScrapQty3Cfmu
                                                                    ELSE ls_head_data-yy1_scrap_qty3_cfmu           ).
          ls_head_data-yy1_scrap_qty4_cfm               =   COND #( WHEN ls_enty-%control-Yy1ScrapQty4Cfm                eq '01' THEN ls_enty-Yy1ScrapQty4Cfm
                                                                    ELSE ls_head_data-yy1_scrap_qty4_cfm            ).
          ls_head_data-yy1_scrap_qty4_cfmu              =   COND #( WHEN ls_enty-%control-Yy1ScrapQty4Cfmu               eq '01' THEN ls_enty-Yy1ScrapQty4Cfmu
                                                                    ELSE ls_head_data-yy1_scrap_qty4_cfmu           ).
          ls_head_data-yy1_scrap_qty5_cfm               =   COND #( WHEN ls_enty-%control-Yy1ScrapQty5Cfm                eq '01' THEN ls_enty-Yy1ScrapQty5Cfm
                                                                    ELSE ls_head_data-yy1_scrap_qty5_cfm            ).
          ls_head_data-yy1_scrap_qty5_cfmu              =   COND #( WHEN ls_enty-%control-Yy1ScrapQty5Cfmu               eq '01' THEN ls_enty-Yy1ScrapQty5Cfmu
                                                                    ELSE ls_head_data-yy1_scrap_qty5_cfmu           ).
          ls_head_data-yy1_scrap_quantity6_cfm          =   COND #( WHEN ls_enty-%control-Yy1ScrapQuantity6Cfm           eq '01' THEN ls_enty-Yy1ScrapQuantity6Cfm
                                                                    ELSE ls_head_data-yy1_scrap_quantity6_cfm       ).
          ls_head_data-yy1_scrap_quantity6_cfmu         =   COND #( WHEN ls_enty-%control-Yy1ScrapQuantity6Cfmu          eq '01' THEN ls_enty-Yy1ScrapQuantity6Cfmu
                                                                    ELSE ls_head_data-yy1_scrap_quantity6_cfmu      ).
          ls_head_data-yy1_scrap_quantity7_cfm          =   COND #( WHEN ls_enty-%control-Yy1ScrapQuantity7Cfm           eq '01' THEN ls_enty-Yy1ScrapQuantity7Cfm
                                                                    ELSE ls_head_data-yy1_scrap_quantity7_cfm       ).
          ls_head_data-yy1_scrap_quantity7_cfmu         =   COND #( WHEN ls_enty-%control-Yy1ScrapQuantity7Cfmu          eq '01' THEN ls_enty-Yy1ScrapQuantity7Cfmu
                                                                    ELSE ls_head_data-yy1_scrap_quantity7_cfmu      ).

          append : ls_head_data to lt_head_data.
           clear : ls_head_data.
        endloop.

        if lt_head_data is not initial.
            loop at lt_head_data into ls_head_data.
                INSERT VALUE #( stats = 'UPDT' head = CORRESPONDING #( ls_head_data ) ) INTO TABLE lhc_buffer=>mt_buff_head.
                clear : ls_head_data.
            endloop.
        endif.

        if lt_item_data is not initial.
            loop at lt_item_data into ls_item_data.
                INSERT VALUE #( stats = 'UPDT' item = CORRESPONDING #( ls_item_data ) ) INTO TABLE lhc_buffer=>mt_buff_item.
                clear : ls_item_data.
            endloop.
        endif.

        if lt_btch_data is not initial.
            loop at lt_btch_data into ls_btch_data.
                INSERT VALUE #( stats = 'UPDT' item = CORRESPONDING #( ls_btch_data ) ) INTO TABLE lhc_buffer=>mt_buff_btch.
                clear : ls_btch_data.
            endloop.
        endif.
     endif.

     free : lt_head_data, ls_head_data, lt_item_data, ls_item_data, lt_btch_data, ls_btch_data.
  ENDMETHOD.

  METHOD read.
    if keys is not initial.
        data(lo_read) = new zcl_pord_conf(  ).

        call method lo_read->read
          EXPORTING
            keys     = keys
          CHANGING
            result   = result
            failed   = failed
            reported = reported.
    endif.
  ENDMETHOD.

  METHOD lock.
  ENDMETHOD.

  METHOD get_instance_features.
    IF keys IS NOT INITIAL.
      SELECT *
        FROM zi_pord_conf
         FOR ALL ENTRIES IN @keys
       WHERE SapUuid EQ @keys-SapUuid
         AND Orderid EQ @keys-Orderid
        INTO TABLE @DATA(lt_result).

      IF lt_result IS NOT INITIAL.
        result = VALUE #( FOR ls_result IN lt_result ( %tky-SapUuid = ls_result-SapUuid
                                                       %tky-Orderid = ls_result-Orderid
                                                       %update = COND #( WHEN ls_result-criticality EQ 3 THEN if_abap_behv=>fc-o-disabled
                                                                         ELSE if_abap_behv=>fc-o-enabled )
                                                       %field-Yy1ShiftCodeshfcdCfm = if_abap_behv=>fc-f-mandatory
                                                       %field-Confirmationreworkquantity = COND #( WHEN ls_result-Ordertype eq 'SORD' or ls_result-Ordertype eq 'DISM' THEN if_abap_behv=>fc-f-unrestricted
                                                                                                   ELSE if_abap_behv=>fc-f-read_only )
                                                       %action-crtprdordconf = COND #( WHEN ls_result-criticality EQ 3 AND ls_result-Confirmationgroup is not initial THEN if_abap_behv=>fc-o-disabled
                                                                                       ELSE if_abap_behv=>fc-o-enabled ) ) ).
      ENDIF.
    ENDIF.
  ENDMETHOD.

  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD crtprdordconf.
    if keys is not initial.
        if lhc_buffer=>mt_buff_proc is initial.
            data(lo_cret) = new zcl_pord_conf(  ).

            call method lo_cret->crtprdordconf
              EXPORTING
                keys       = keys
              IMPORTING
                ep_head    = data(lt_head)
                ep_err_tab = data(lt_error)
                ep_error   = data(lt_err_msg)
              CHANGING
                result     = result
                mapped     = mapped
                failed     = failed
                reported   = reported.

            if lt_error is not initial.
                loop at lt_error into data(ls_error).
                    APPEND VALUE #( %tky = keys[ 1 ]-%tky ) to failed-zi_pord_conf.

                    APPEND VALUE #( %msg = new_message( id       = ls_error-msgid
                                                        number   = ls_error-msgno
                                                        severity = if_abap_behv_message=>severity-error
                                                        v1       = ls_error-msgv1
                                                        v2       = ls_error-msgv2
                                                        v3       = ls_error-msgv3
                                                        v4       = ls_error-msgv4 ) ) to reported-zi_pord_conf.
                    clear : ls_error.
                endloop.
            elseif lt_err_msg is not initial.
                 APPEND VALUE #( %tky = keys[ 1 ]-%tky ) to failed-zi_pord_conf.

                 loop at lt_err_msg into data(ls_err_msg).
*                    APPEND VALUE #( %tky = keys[ 1 ]-%tky
*                                    %msg = new_message_with_text(   severity = if_abap_behv_message=>severity-error
*                                                                    text     = ls_err_msg   ) )  to reported-zi_pord_conf.
                    APPEND VALUE #( %tky = keys[ 1 ]-%tky ) to failed-zi_pord_conf.

                    APPEND VALUE #( %msg = new_message_with_text(   severity = if_abap_behv_message=>severity-error
                                                                    text     = |{ ls_err_msg }| ) ) to reported-zi_pord_conf.
                    clear : ls_err_msg.
                 endloop.
            else.
                if lt_head is not initial.
                    loop at lt_head into data(ls_head).
                        if ls_head-confirmationgroup is not initial.
                            APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CONF'
                                                                number   = '003'
                                                                severity = if_abap_behv_message=>severity-success
                                                                v1       = ls_head-confirmationgroup
                                                   ) ) TO reported-zi_pord_conf.

                            APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CONF'
                                                                number   = '004'
                                                                severity = if_abap_behv_message=>severity-success
                                                                v1       = ls_head-orderid
                                                   ) ) TO reported-zi_pord_conf.
                        endif.

                        INSERT VALUE #( stats = 'CRT' head = CORRESPONDING #( ls_head ) ) INTO TABLE lhc_buffer=>mt_buff_head.
                        clear : ls_head.
                    endloop.
                endif.
            endif.
        else.
            APPEND VALUE #( %tky = keys[ 1 ]-%tky ) to failed-zi_pord_conf.

            APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CONF'
                                                number   = '018'
                                                severity = if_abap_behv_message=>severity-information
                                                v1       = keys[ 1 ]-Orderid ) ) to reported-zi_pord_conf.
        endif.
    ELSE.
      APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CONF'
                                          number   = '001'
                                          severity = if_abap_behv_message=>severity-error )   ) TO reported-zi_pord_conf.
    endif.

    free : lt_head.
  ENDMETHOD.

  METHOD precheck_crtprdordconf.

    if keys is not initial.
        select *
          from zdt_pord_cf_head
           for all entries in @keys
         where sap_uuid eq @keys-SapUuid
           and orderid eq @keys-Orderid
          into table @data(lt_head).

        if lt_head is not initial.

            select *
              from zdt_pord_cf_item"#EC CI_NO_TRANSFORM
               for all entries in @lt_head
             where fg_uuid eq @lt_head-sap_uuid
               and orderid eq @lt_head-orderid
              into table @data(lt_item).

            loop at lt_head into data(ls_head).
                if ls_head-yy1_shift_codeshfcd_cfm is initial.
*                        APPEND VALUE #( %tky = keys[ 1 ]-%tky ) to failed-zi_pord_conf.
*
*                        APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CONF'
*                                                            number   = '010'
*                                                            severity = if_abap_behv_message=>severity-error ) ) to reported-zi_pord_conf.
                endif.
                clear : ls_head.
            endloop.

            if lt_item is not initial.
                loop at lt_item into data(ls_item).
                    if ls_item-storagelocation is initial.
                        APPEND VALUE #( %tky = keys[ 1 ]-%tky ) to failed-zi_pord_conf.

                        APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CONF'
                                                            number   = '009'
                                                            severity = if_abap_behv_message=>severity-error
                                                            v1       = ls_item-material ) ) to reported-zi_pord_conf.
                    endif.

*                    if ls_item-batch is initial and ls_item-goodsmovementtype ne '101'.
*                        APPEND VALUE #( %tky = keys[ 1 ]-%tky ) to failed-zi_pord_conf.
*
*                        APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CONF'
*                                                            number   = '017'
*                                                            severity = if_abap_behv_message=>severity-error
*                                                            v1       = ls_item-material ) ) to reported-zi_pord_conf.
*                    endif.
                endloop.

                loop at lt_item into ls_item.
                   if ls_item-goodsmovementtype ne '101' and ls_item-goodsmovementtype ne '531'.
                        if ls_item-quantityinentryunit lt 0.
                            if ls_item-availableqty eq 0.
                                APPEND VALUE #( %tky = keys[ 1 ]-%tky ) to failed-zi_pord_conf.

                                APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CONF'
                                                                    number   = '008'
                                                                    severity = if_abap_behv_message=>severity-error
                                                                    v1       = ls_item-orderid
                                                                    v2       = ls_item-material ) ) to reported-zi_pord_conf.

                                APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CONF'
                                                                    number   = '007'
                                                                    severity = if_abap_behv_message=>severity-error
                                                                    v1       = ls_item-quantityinentryunit
                                                                    v2       = COND #( WHEN ls_item-availableqty gt 0 or ls_item-availableqty is not initial
                                                                                       THEN ls_item-availableqty
                                                                                       ELSE |0| ) ) ) to reported-zi_pord_conf.

                            elseif ( ls_item-quantityinentryunit * -1 ) gt ls_item-availableqty.

                                APPEND VALUE #( %tky = keys[ 1 ]-%tky ) to failed-zi_pord_conf.

                                APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CONF'
                                                                    number   = '008'
                                                                    severity = if_abap_behv_message=>severity-error
                                                                    v1       = ls_item-orderid
                                                                    v2       = ls_item-material ) ) to reported-zi_pord_conf.

                                APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CONF'
                                                                    number   = '007'
                                                                    severity = if_abap_behv_message=>severity-error
                                                                    v1       = ls_item-quantityinentryunit
                                                                    v2       = COND #( WHEN ls_item-availableqty gt 0 or ls_item-availableqty is not initial
                                                                                       THEN ls_item-availableqty
                                                                                       ELSE |0| ) ) ) to reported-zi_pord_conf.
                            endif.
                        else.
                            if ls_item-quantityinentryunit gt ls_item-availableqty.
                                APPEND VALUE #( %tky = keys[ 1 ]-%tky ) to failed-zi_pord_conf.

                                APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CONF'
                                                                    number   = '008'
                                                                    severity = if_abap_behv_message=>severity-error
                                                                    v1       = ls_item-orderid
                                                                    v2       = ls_item-material ) ) to reported-zi_pord_conf.

                                APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CONF'
                                                                    number   = '007'
                                                                    severity = if_abap_behv_message=>severity-error
                                                                    v1       = ls_item-quantityinentryunit
                                                                    v2       = COND #( WHEN ls_item-availableqty gt 0 or ls_item-availableqty is not initial
                                                                                       THEN ls_item-availableqty
                                                                                       ELSE |0| ) ) ) to reported-zi_pord_conf.
                            endif.
                        endif.
                    endif.
                endloop.

            endif.
        endif.
    endif.
    free : lt_item.
  ENDMETHOD.

  METHOD getprddata.
    IF keys IS NOT INITIAL.
      DATA(lo_gdat) = NEW zcl_pord_conf(  ).

      CALL METHOD lo_gdat->getprddata
        EXPORTING
          keys     = keys
        IMPORTING
          ep_head  = DATA(lt_head)
          ep_item  = DATA(lt_item)
          ep_btch  = DATA(lt_btch)
        CHANGING
          mapped   = mapped
          failed   = failed
          reported = reported.

      IF lt_head IS NOT INITIAL.
        LOOP AT lt_head INTO DATA(ls_head).
          INSERT VALUE #( stats = 'GET' head = CORRESPONDING #( ls_head ) ) INTO TABLE lhc_buffer=>mt_buff_head.
          CLEAR : ls_head.
        ENDLOOP.
      ENDIF.

      IF lt_item IS NOT INITIAL.
        LOOP AT lt_item INTO DATA(ls_item).
          INSERT VALUE #( stats = 'GET' item = CORRESPONDING #( ls_item ) ) INTO TABLE lhc_buffer=>mt_buff_item.
          CLEAR : ls_item.
        ENDLOOP.
      ENDIF.

      IF lt_btch IS NOT INITIAL.
        LOOP AT lt_btch INTO DATA(ls_btch).
          INSERT VALUE #( stats = 'GET' item = CORRESPONDING #( ls_btch ) ) INTO TABLE lhc_buffer=>mt_buff_btch.
          CLEAR : ls_btch.
        ENDLOOP.
      ENDIF.
    ELSE.
      APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CONF'
                                          number   = '001'
                                          severity = if_abap_behv_message=>severity-error )   ) TO reported-zi_pord_conf.
    ENDIF.
  ENDMETHOD.

  METHOD precheck_getprddata.
    IF keys IS NOT INITIAL.
      DATA(lv_cuser) = cl_abap_context_info=>get_user_technical_name( ).

      select *
        from I_MfgOrderConfirmation
         for all entries in @keys
       where ManufacturingOrder eq @keys-%param-prodorder
         and IsFinalConfirmation eq 'X'
         and IsReversed eq ''
         and IsReversal eq ''
        into table @data(lt_conf).

      if lt_conf is initial.
          SELECT *
            FROM zdt_pord_cf_head
             FOR ALL ENTRIES IN @keys
           WHERE orderid EQ @keys-%param-prodorder
            INTO TABLE @DATA(lt_head).

          IF lt_head IS NOT INITIAL.
            LOOP AT lt_head INTO DATA(ls_head).
              READ TABLE keys INTO DATA(ls_keys) WITH KEY %param-prodorder = ls_head-orderid.
              IF ls_head-ernam NE lv_cuser.
                DATA(lv_flag) = zcl_pord_conf=>time_out( ip_gdate = ls_head-postingdate ip_gtime = ls_head-ezeit ).

                IF lv_flag EQ 'X'.
                  APPEND VALUE #( %cid = ls_keys-%cid
                                  orderid = ls_keys-%param-prodorder ) TO failed-zi_pord_conf.
                  TRY.
                      APPEND VALUE #( %cid = ls_keys-%cid
                                      orderid = ls_keys-%param-prodorder
                                      %msg = new_message( id       = 'ZMCL_PORD_CONF'
                                                          number   = '002'
                                                          severity = if_abap_behv_message=>severity-error
                                                          v1       = cl_abap_context_info=>get_user_formatted_name( iv_buser = ls_head-ernam )
                                                          v2       = ls_head-orderid )  ) TO reported-zi_pord_conf.
                    CATCH cx_abap_context_info_error INTO DATA(lx_context).
                        DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( lx_context )->if_message~get_longtext( ).
                      "handle exception
                  ENDTRY.
                ENDIF.
              ENDIF.
              CLEAR : ls_keys.
            ENDLOOP.
          ENDIF.

          data(lt_comp) = zcl_pord_conf=>chck_comp( ip_aufnr = keys[ 1 ]-%param-prodorder ).

          if lt_comp is not initial.
            loop at lt_comp into data(ls_comp).
              if ls_comp-stats eq 'X'.
                  APPEND VALUE #( %cid = keys[ 1 ]-%cid
                                  orderid = keys[ 1 ]-%param-prodorder ) TO failed-zi_pord_conf.

                  APPEND VALUE #( %cid = keys[ 1 ]-%cid
                                  orderid = keys[ 1 ]-%param-prodorder
                                  %msg = new_message( id       = 'ZMCL_PORD_CONF'
                                                      number   = '014'
                                                      severity = if_abap_behv_message=>severity-error
                                                      v1       = ls_comp-compo
                                                      v2       = keys[ 1 ]-%param-prodorder )  ) TO reported-zi_pord_conf.

                  APPEND VALUE #( %cid = keys[ 1 ]-%cid
                                  orderid = keys[ 1 ]-%param-prodorder
                                  %msg = new_message( id       = 'ZMCL_PORD_CONF'
                                                      number   = '013'
                                                      severity = if_abap_behv_message=>severity-error )  ) TO reported-zi_pord_conf.

              endif.
            endloop.
          endif.
      else.
        read table lt_conf into data(ls_conf) index 1."#EC CI_NOORDER
        APPEND VALUE #( %cid = keys[ 1 ]-%cid
                        orderid = keys[ 1 ]-%param-prodorder ) TO failed-zi_pord_conf.

        APPEND VALUE #( %cid = keys[ 1 ]-%cid
                        orderid = keys[ 1 ]-%param-prodorder
                        %msg = new_message( id       = 'ZMCL_PORD_CONF'
                                            number   = '015'
                                            severity = if_abap_behv_message=>severity-error
                                            v1       = ls_conf-MfgOrderConfirmationGroup
                                            v2       = ls_conf-ManufacturingOrder )  ) TO reported-zi_pord_conf.

      endif.
    ENDIF.
    free : lt_conf, lt_head. "lt_comp, lt_conf, lt_head.
  ENDMETHOD.

  METHOD getf4data.
    DATA(lt_attn) =  zcl_pord_conf_f4=>add_attnby_code( frontend = abap_true ).
    IF lt_attn IS NOT INITIAL.
      lhc_buffer=>mt_buff_attnby = CORRESPONDING #( lt_attn ).
    ENDIF.
    DATA(lt_down) =  zcl_pord_conf_f4=>add_downtime_code( frontend = abap_true ).
    IF lt_down IS NOT INITIAL.
      lhc_buffer=>mt_buff_downtime = CORRESPONDING #( lt_down ).
    ENDIF.
    DATA(lt_rewk) =  zcl_pord_conf_f4=>add_rework_code( frontend = abap_true ).
    IF lt_rewk IS NOT INITIAL.
      lhc_buffer=>mt_buff_rework = CORRESPONDING #( lt_rewk ).
    ENDIF.
    DATA(lt_scrp) =  zcl_pord_conf_f4=>add_scrap_code( frontend = abap_true ).
    IF lt_scrp IS NOT INITIAL.
      lhc_buffer=>mt_buff_scrap = CORRESPONDING #( lt_scrp ).
    ENDIF.
    DATA(lt_shft) =  zcl_pord_conf_f4=>add_shift_code( frontend = abap_true ).
    IF lt_shft IS NOT INITIAL.
      lhc_buffer=>mt_buff_shift = CORRESPONDING #( lt_shft ).
    ENDIF.
  ENDMETHOD.

  METHOD precheck_update.
   data : ls_head_data type zdt_pord_cf_head,
            lt_head_data type standard table of zdt_pord_cf_head,
            ls_item_data type zdt_pord_cf_item,
            lt_item_data type standard table of zdt_pord_cf_item,
            lv_edate type d,
            lv_sdate type d.

     if entities is not initial.
        loop at entities into data(ls_enty).
          select
          single *
            from zdt_pord_cf_head"#EC CI_ALL_FIELDS_NEEDED
           where sap_uuid eq @ls_enty-%key-SapUuid
             and orderid eq @ls_enty-%key-Orderid
            into @ls_head_data.

          if ls_enty-%control-Confirmationquantity eq '01'.
            if ls_enty-Confirmationquantity is initial or ls_enty-Confirmationquantity le 0.
                APPEND VALUE #( %tky = ls_enty-%tky ) to failed-zi_pord_conf.

                APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CONF'
                                                    number   = '006'
                                                    severity = if_abap_behv_message=>severity-error
                                                    ) ) to reported-zi_pord_conf.
            endif.

            if ls_enty-Confirmationquantity gt ls_head_data-orderplannedtotalqty.
                APPEND VALUE #( %tky = ls_enty-%tky ) to failed-zi_pord_conf.

                APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CONF'
                                                    number   = '012'
                                                    severity = if_abap_behv_message=>severity-error
                                                    ) ) to reported-zi_pord_conf.
            endif.
          endif.

          if ls_enty-%control-Postingdate eq '01'.
            lv_edate = cl_abap_context_info=>get_system_date( ).
            lv_sdate = lv_edate - 2.

            if ls_enty-Postingdate lt lv_sdate or ls_enty-Postingdate gt lv_edate.
                APPEND VALUE #( %tky = ls_enty-%tky ) to failed-zi_pord_conf.

                APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CONF'
                                                    number   = '011'
                                                    severity = if_abap_behv_message=>severity-error
                                                    v1 = lv_sdate
                                                    v2 = lv_edate
                                                    ) ) to reported-zi_pord_conf.
            endif.
          endif.

          clear: lv_edate, lv_sdate, ls_head_data, ls_enty.
        endloop.
     endif.
  ENDMETHOD.

  METHOD rba_Item.
  ENDMETHOD.

ENDCLASS.

CLASS lhc_zi_pord_conf_item DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.

    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR ZI_PORD_CONF_ITEM RESULT result.

    METHODS update FOR MODIFY
      IMPORTING entities FOR UPDATE ZI_PORD_CONF_ITEM.

    METHODS read FOR READ
      IMPORTING keys FOR READ ZI_PORD_CONF_ITEM RESULT result.

    METHODS rba_Head FOR READ
      IMPORTING keys_rba FOR READ ZI_PORD_CONF_ITEM\_Head FULL result_requested RESULT result LINK association_links.

    METHODS precheck_update FOR PRECHECK
      IMPORTING entities FOR UPDATE ZI_PORD_CONF_ITEM.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR ZI_PORD_CONF_ITEM RESULT result.

    METHODS updtquan FOR MODIFY
      IMPORTING keys FOR ACTION ZI_PORD_CONF_ITEM~updtquan.

ENDCLASS.

CLASS lhc_zi_pord_conf_item IMPLEMENTATION.

  METHOD get_instance_features.
    if keys is not initial.
        select *
          from zi_pord_conf
           for all entries in @keys
         where SapUuid eq @keys-SapUuid
           and Orderid eq @keys-Orderid
          into table @data(lt_result).

        if lt_result is not initial.
            result = VALUE #( for ls_result in lt_result ( %tky-SapUuid = ls_result-SapUuid
                                                           %tky-Orderid = ls_result-Orderid
                                                           %update = COND #( WHEN ls_result-criticality eq 3 THEN if_abap_behv=>fc-o-disabled
                                                                             ELSE if_abap_behv=>fc-o-enabled )
*                                                           %field-Storagelocation = COND #( WHEN ls_result-criticality eq 3 THEN if_abap_behv=>fc-f-read_only
*                                                                                            ELSE if_abap_behv=>fc-f-unrestricted )
                                                            ) ).
        endif.
    endif.
  ENDMETHOD.

  METHOD update.
   data : lt_item_data type standard table of zdt_pord_cf_item,
           ls_item_data type zdt_pord_cf_item.

    if entities is not initial.
        loop at entities into data(ls_enty).

            select
            single *
              from zdt_pord_cf_item "#EC CI_NOORDER
             where sap_uuid eq @ls_enty-%key-SapUuid
               and sr_no eq @ls_enty-%key-SrNo
               and orderid eq @ls_enty-%key-Orderid
               and orderitem eq @ls_enty-%key-Orderitem
               and material eq @ls_enty-Material
              into @ls_item_data.

            if ls_enty-%control-Storagelocation eq '01'.
                ls_item_data-storagelocation = ls_enty-Storagelocation.

                if ls_item_data is not initial.
                    select
                    single *
                      from I_StockQuantityCurrentValue_2( P_DISPLAYCURRENCY = 'INR' )
                     where Product eq @ls_item_data-material
                       and Plant eq @ls_item_data-plant
                       and StorageLocation eq @ls_enty-Storagelocation
                       and Batch    eq @ls_item_data-batch
                       and Supplier eq ''
                       and InventoryStockType eq '01'
                       and ValuationAreaType eq '1'
                      into @data(ls_mblb).
                endif.

                if ls_mblb is not initial.
                    ls_item_data-availableqty = ls_mblb-MatlWrhsStkQtyInMatlBaseUnit.
                endif.
                append : ls_item_data to lt_item_data.
            endif.

*            if ls_enty-%control-Quantityinentryunit eq '01'.
*                ls_item_data-quantityinentryunit = ls_enty-Quantityinentryunit.
*                append : ls_item_data to lt_item_data.
*            endif.

            clear : ls_item_data, ls_enty, ls_mblb.
        endloop.

*        if lt_item_data is not initial.
*            if lhc_buffer=>mt_buff_item is not initial.
*                loop at lt_item_data into ls_item_data.
**                    MODIFY ENTITIES OF ZI_PORD_CONF IN LOCAL MODE ##EML_IN_LOOP_OK
**                    ENTITY zi_pord_conf_item
**                    EXECUTE updtquan
**                    FROM VALUE #( ( %key-SapUuid = ls_item_data-sap_uuid
**                                    %key-SrNo = ls_item_data-sr_no
**                                    %key-Orderid = ls_item_data-orderid
**                                    %key-Orderitem = ls_item_data-orderitem
**                                    %key-Material = ls_item_data-material ) ).
*
**    *                if lhc_buffer=>mt_buff_item is initial.
**                        INSERT VALUE #( stats = 'UPDT' item = CORRESPONDING #( ls_item_data ) ) INTO TABLE lhc_buffer=>mt_buff_item.
**    *                endif.
*
*                        loop at lhc_buffer=>mt_buff_item into data(ls_buff) where sap_uuid = ls_item_data-sap_uuid
*                                                                              and sr_no = ls_item_data-sr_no
*                                                                              and orderid = ls_item_data-orderid
*                                                                              and orderitem = ls_item_data-orderitem
*                                                                              and material = ls_item_data-material.
*                            if ls_buff is not initial.
*                                ls_buff-storagelocation = ls_item_data-storagelocation. "ls_enty-Storagelocation.
*                                ls_buff-availableqty = ls_item_data-availableqty. "ls_mblb-MatlWrhsStkQtyInMatlBaseUnit.
*                                modify : lhc_buffer=>mt_buff_item from ls_buff.
*                                 clear : ls_buff.
*                            endif.
*                        endloop.
*
*                    clear : ls_item_data.
*                endloop.
*            elseif lhc_buffer=>mt_buff_item is initial.
*                loop at lt_item_data into ls_item_data.
*                    INSERT VALUE #( stats = 'UPDT' item = CORRESPONDING #( ls_item_data ) ) INTO TABLE lhc_buffer=>mt_buff_item.
*                    clear : ls_item_data.
*                endloop.
*            endif.
*        endif.
    endif.
    free : lt_item_data, ls_item_data.
  ENDMETHOD.

  METHOD read.
    if keys is not initial.
        select *
          from zi_pord_conf_item
           for all ENTRIES IN @keys
         where SapUuid = @keys-SapUuid
           and SrNo = @keys-SrNo
           and Orderid = @keys-Orderid
           and Orderitem = @keys-Orderitem
           and Material = @keys-Material
          into table @data(lt_item).

        if lt_item is not initial.
            result = CORRESPONDING #( lt_item ).
        endif.
    endif.
  ENDMETHOD.

  METHOD rba_Head.
  ENDMETHOD.

  METHOD precheck_update.
    data : lt_item_data type standard table of zdt_pord_cf_item,
           ls_item_data type zdt_pord_cf_item.

    if entities is not initial.
        loop at entities into data(ls_enty).
            select
            single *
              from zdt_pord_cf_item "#EC CI_NOORDER
             where sap_uuid eq @ls_enty-%key-SapUuid
               and sr_no eq @ls_enty-%key-SrNo
               and orderid eq @ls_enty-%key-Orderid
               and orderitem eq @ls_enty-%key-Orderitem
               and material eq @ls_enty-Material
              into @ls_item_data.

            if ls_item_data is not initial.
                if ls_enty-%control-Storagelocation eq '01'.
                   if ls_enty-Storagelocation eq '5001' or ls_enty-Storagelocation eq '7001'.
                        APPEND VALUE #( %tky = ls_enty-%tky ) to failed-zi_pord_conf_item.

                        APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CONF'
                                                            number   = '016'
                                                            severity = if_abap_behv_message=>severity-error
                                                            v1       = ls_enty-Storagelocation
                                                            ) ) to reported-zi_pord_conf_item.
                   else.
                        select
                        single *
                          from I_StockQuantityCurrentValue_2( P_DISPLAYCURRENCY = 'INR' )
                         where Product eq @ls_item_data-material
                           and Plant eq @ls_item_data-plant
                           and StorageLocation eq @ls_enty-Storagelocation
                           and Supplier eq ''
                           and InventoryStockType eq '01'
                           and ValuationAreaType eq '1'
                          into @data(ls_mblb).

                        if ls_mblb-MatlWrhsStkQtyInMatlBaseUnit le 0.
                            if ls_item_data-goodsmovementtype eq '261'.
                                APPEND VALUE #( %tky = ls_enty-%tky ) to failed-zi_pord_conf_item.

                                APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CONF'
                                                                    number   = '005'
                                                                    severity = if_abap_behv_message=>severity-error
                                                                    v1       = ls_enty-Storagelocation
                                                                    v2       = ls_item_data-material
                                                                    ) ) to reported-zi_pord_conf_item.
                            endif.
                        elseif ls_mblb is initial and ls_item_data-goodsmovementtype ne '531'.
                            APPEND VALUE #( %tky = ls_enty-%tky ) to failed-zi_pord_conf_item.

                            APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CONF'
                                                                number   = '005'
                                                                severity = if_abap_behv_message=>severity-error
                                                                v1       = ls_enty-Storagelocation
                                                                v2       = ls_item_data-material
                                                                ) ) to reported-zi_pord_conf_item.
                        endif.
                    endif.
                endif.
            endif.
            clear : ls_mblb, ls_enty, ls_item_data.
        endloop.
    endif.
    free : lt_item_data, ls_item_data.
  ENDMETHOD.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD updtquan.
    if keys is not initial.
        if lhc_buffer=>mt_buff_item is not initial.
            loop at keys into data(ls_keys).
                loop at lhc_buffer=>mt_buff_item into data(ls_item) where sap_uuid = ls_keys-SapUuid
                                                                      and sr_no = ls_keys-SrNo
                                                                      and orderid = ls_keys-Orderid
                                                                      and orderitem = ls_keys-Orderitem
                                                                      and material = ls_keys-Material.
                    select
                    single *
                      from I_StockQuantityCurrentValue_2( P_DISPLAYCURRENCY = 'INR' )
                     where Product eq @ls_item-material
                       and Plant eq @ls_item-plant
                       and StorageLocation eq @ls_item-storagelocation
                       and Supplier eq ''
                       and InventoryStockType eq '01'
                       and ValuationAreaType eq '1'
                      into @data(ls_mblb).

                    if ls_mblb is not initial.
                        ls_item-availableqty = ls_mblb-MatlWrhsStkQtyInMatlBaseUnit.
                        modify : lhc_buffer=>mt_buff_item from ls_item.
                         clear : ls_item, ls_mblb.
                    endif.
                endloop.
            endloop.
        endif.
    endif.
  ENDMETHOD.

ENDCLASS.

CLASS lsc_ZI_PORD_CONF DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS finalize REDEFINITION.

    METHODS check_before_save REDEFINITION.

    METHODS save REDEFINITION.

    METHODS cleanup REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_ZI_PORD_CONF IMPLEMENTATION.

  METHOD finalize.
  ENDMETHOD.

  METHOD check_before_save.
  ENDMETHOD.

  METHOD save.
    TYPES : ty_bom_dt_item_table TYPE zdt_pord_cf_item,
            tt_bom_dt_item_table TYPE STANDARD TABLE OF zdt_pord_cf_item,
            ty_bom_dt_btch_table TYPE zdt_pord_cf_btch,
            tt_bom_dt_btch_table TYPE STANDARD TABLE OF zdt_pord_cf_btch,
            ty_bom_dt_head_table TYPE zdt_pord_cf_head,
            tt_bom_dt_head_table TYPE STANDARD TABLE OF zdt_pord_cf_head.

    DATA : lt_head_data TYPE tt_bom_dt_head_table,
           ls_head_data TYPE ty_bom_dt_head_table,
           lt_item_data TYPE tt_bom_dt_item_table,
           ls_item_data TYPE ty_bom_dt_item_table,
           lt_btch_data TYPE tt_bom_dt_btch_table,
           ls_btch_data TYPE ty_bom_dt_btch_table,
           ls_data      TYPE zi_pord_conf,
           lt_data      TYPE STANDARD TABLE OF zi_pord_conf.

    IF lhc_buffer=>mt_buff_head IS NOT INITIAL.
      LOOP AT lhc_buffer=>mt_buff_head INTO DATA(ls_hstat).
        IF ls_hstat-stats EQ 'GET'.
          CALL METHOD zcl_table_clear=>clean_pord_conf_head_dt( ).
        ENDIF.
        CLEAR : ls_hstat.
      ENDLOOP.
      LOOP AT lhc_buffer=>mt_buff_head INTO DATA(ls_head).
        IF ls_head-stats EQ 'GET'.
          ls_head_data = CORRESPONDING #( ls_head ).
          APPEND : ls_head_data TO lt_head_data.
          CLEAR : ls_head_data.
        ENDIF.
        IF ls_head-stats EQ 'CRT'.
          UPDATE zdt_pord_cf_head
             SET confirmationgroup = @ls_head-confirmationgroup
           WHERE sap_uuid EQ @ls_head-sap_uuid
             AND orderid EQ @ls_head-orderid
             AND material EQ @ls_head-material.
        ENDIF.
        IF ls_head-stats EQ 'UPDT'.
          UPDATE zdt_pord_cf_head
             SET   postingdate                   =  @ls_head-postingdate,
                   confirmationquantity          =  @ls_head-confirmationquantity,
                   confirmationyieldquantity     =  @ls_head-confirmationyieldquantity,
                   confirmationreworkquantity    =  @ls_head-confirmationreworkquantity,
                   yy1_attended_byatnby_cfm      =  @ls_head-yy1_attended_byatnby_cfm,
                   yy1_attended_byatnpr_cfm      =  @ls_head-yy1_attended_byatnpr_cfm,
                   yy1_shift_codeshfcd_cfm       =  @ls_head-yy1_shift_codeshfcd_cfm,
                   yy1_shift_codeshftm_cfm       =  @ls_head-yy1_shift_codeshftm_cfm,
                   yy1_shift_codestrtm_cfm       =  @ls_head-yy1_shift_codestrtm_cfm,
                   yy1_shift_codeendtm_cfm       =  @ls_head-yy1_shift_codeendtm_cfm,
                   yy1_downtime_codedncd1_cfm    =  @ls_head-yy1_downtime_codedncd1_cfm,
                   yy1_downtime_codewerks_cfm    =  @ls_head-yy1_downtime_codewerks_cfm,
                   yy1_downtime_cd2dncd2_cfm     =  @ls_head-yy1_downtime_cd2dncd2_cfm,
                   yy1_downtime_cd2plnt2_cfm     =  @ls_head-yy1_downtime_cd2plnt2_cfm,
                   yy1_downtime_cd3dncd3_cfm     =  @ls_head-yy1_downtime_cd3dncd3_cfm,
                   yy1_downtime_cd3plnt3_cfm     =  @ls_head-yy1_downtime_cd3plnt3_cfm,
                   yy1_downtime_cd4dncd4_cfm     =  @ls_head-yy1_downtime_cd4dncd4_cfm,
                   yy1_downtime_cd4plnt4_cfm     =  @ls_head-yy1_downtime_cd4plnt4_cfm,
                   yy1_downtime_cd5dncd5_cfm     =  @ls_head-yy1_downtime_cd5dncd5_cfm,
                   yy1_downtime_cd5plnt5_cfm     =  @ls_head-yy1_downtime_cd5plnt5_cfm,
                   yy1_downtime1_cfm             =  @ls_head-yy1_downtime1_cfm,
                   yy1_downtime2_cfm             =  @ls_head-yy1_downtime2_cfm,
                   yy1_downtime3_cfm             =  @ls_head-yy1_downtime3_cfm,
                   yy1_downtime4_cfm             =  @ls_head-yy1_downtime4_cfm,
                   yy1_downtime5_cfm             =  @ls_head-yy1_downtime5_cfm,
                   yy1_reworkcode1reson_cfm      =  @ls_head-yy1_reworkcode1reson_cfm,
                   yy1_reworkcode1plant_cfm      =  @ls_head-yy1_reworkcode1plant_cfm,
                   yy1_reworkcode2reson_cfm      =  @ls_head-yy1_reworkcode2reson_cfm,
                   yy1_reworkcode2plant_cfm      =  @ls_head-yy1_reworkcode2plant_cfm,
                   yy1_reworkcode3reson_cfm      =  @ls_head-yy1_reworkcode3reson_cfm,
                   yy1_reworkcode3plant_cfm      =  @ls_head-yy1_reworkcode3plant_cfm,
                   yy1_reworkcode4reson_cfm      =  @ls_head-yy1_reworkcode4reson_cfm,
                   yy1_reworkcode4plant_cfm      =  @ls_head-yy1_reworkcode4plant_cfm,
                   yy1_reworkcode5reson_cfm      =  @ls_head-yy1_reworkcode5reson_cfm,
                   yy1_reworkcode5plant_cfm      =  @ls_head-yy1_reworkcode5plant_cfm,
                   yy1_reworkcode6reson_cfm      =  @ls_head-yy1_reworkcode6reson_cfm,
                   yy1_reworkcode6plant_cfm      =  @ls_head-yy1_reworkcode6plant_cfm,
                   yy1_reworkcode7reson_cfm      =  @ls_head-yy1_reworkcode7reson_cfm,
                   yy1_reworkcode7plant_cfm      =  @ls_head-yy1_reworkcode7plant_cfm,
                   yy1_rework_quanity1_cfm       =  @ls_head-yy1_rework_quanity1_cfm,
                   yy1_rework_quanity1_cfmu      =  @ls_head-yy1_rework_quanity1_cfmu,
                   yy1_rework_quantity2_cfm      =  @ls_head-yy1_rework_quantity2_cfm,
                   yy1_rework_quantity2_cfmu     =  @ls_head-yy1_rework_quantity2_cfmu,
                   yy1_rework_quantity3_cfm      =  @ls_head-yy1_rework_quantity3_cfm,
                   yy1_rework_quantity3_cfmu     =  @ls_head-yy1_rework_quantity3_cfmu,
                   yy1_rework_quantity4_cfm      =  @ls_head-yy1_rework_quantity4_cfm,
                   yy1_rework_quantity4_cfmu     =  @ls_head-yy1_rework_quantity4_cfmu,
                   yy1_rework_quantity5_cfm      =  @ls_head-yy1_rework_quantity5_cfm,
                   yy1_rework_quantity5_cfmu     =  @ls_head-yy1_rework_quantity5_cfmu,
                   yy1_rework_quantity6_cfm      =  @ls_head-yy1_rework_quantity6_cfm,
                   yy1_rework_quantity6_cfmu     =  @ls_head-yy1_rework_quantity6_cfmu,
                   yy1_rework_quantity7_cfm      =  @ls_head-yy1_rework_quantity7_cfm,
                   yy1_rework_quantity7_cfmu     =  @ls_head-yy1_rework_quantity7_cfmu,
                   yy1_scrapcode1scrap_cfm       =  @ls_head-yy1_scrapcode1scrap_cfm,
                   yy1_scrapcode1plant_cfm       =  @ls_head-yy1_scrapcode1plant_cfm,
                   yy1_scrapcode2scrap_cfm       =  @ls_head-yy1_scrapcode2scrap_cfm,
                   yy1_scrapcode2plant_cfm       =  @ls_head-yy1_scrapcode2plant_cfm,
                   yy1_scrapcode3scrap_cfm       =  @ls_head-yy1_scrapcode3scrap_cfm,
                   yy1_scrapcode3plant_cfm       =  @ls_head-yy1_scrapcode3plant_cfm,
                   yy1_scrapcode4scrap_cfm       =  @ls_head-yy1_scrapcode4scrap_cfm,
                   yy1_scrapcode4plant_cfm       =  @ls_head-yy1_scrapcode4plant_cfm,
                   yy1_scrapcode5scrap_cfm       =  @ls_head-yy1_scrapcode5scrap_cfm,
                   yy1_scrapcode5plant_cfm       =  @ls_head-yy1_scrapcode5plant_cfm,
                   yy1_scrapcode6scrap_cfm       =  @ls_head-yy1_scrapcode6scrap_cfm,
                   yy1_scrapcode6plant_cfm       =  @ls_head-yy1_scrapcode6plant_cfm,
                   yy1_scrapcode7scrap_cfm       =  @ls_head-yy1_scrapcode7scrap_cfm,
                   yy1_scrapcode7plant_cfm       =  @ls_head-yy1_scrapcode7plant_cfm,
                   yy1_scrap_qty1_cfm            =  @ls_head-yy1_scrap_qty1_cfm,
                   yy1_scrap_qty1_cfmu           =  @ls_head-yy1_scrap_qty1_cfmu,
                   yy1_scrap_qty2_cfm            =  @ls_head-yy1_scrap_qty2_cfm,
                   yy1_scrap_qty2_cfmu           =  @ls_head-yy1_scrap_qty2_cfmu,
                   yy1_scrap_qty3_cfm            =  @ls_head-yy1_scrap_qty3_cfm,
                   yy1_scrap_qty3_cfmu           =  @ls_head-yy1_scrap_qty3_cfmu,
                   yy1_scrap_qty4_cfm            =  @ls_head-yy1_scrap_qty4_cfm,
                   yy1_scrap_qty4_cfmu           =  @ls_head-yy1_scrap_qty4_cfmu,
                   yy1_scrap_qty5_cfm            =  @ls_head-yy1_scrap_qty5_cfm,
                   yy1_scrap_qty5_cfmu           =  @ls_head-yy1_scrap_qty5_cfmu,
                   yy1_scrap_quantity6_cfm       =  @ls_head-yy1_scrap_quantity6_cfm,
                   yy1_scrap_quantity6_cfmu      =  @ls_head-yy1_scrap_quantity6_cfmu,
                   yy1_scrap_quantity7_cfm       =  @ls_head-yy1_scrap_quantity7_cfm,
                   yy1_scrap_quantity7_cfmu      =  @ls_head-yy1_scrap_quantity7_cfmu
           WHERE sap_uuid EQ @ls_head-sap_uuid
             AND orderid EQ @ls_head-orderid
             AND material EQ @ls_head-material.
        ENDIF.
        CLEAR : ls_head.
      ENDLOOP.

      IF lt_head_data IS NOT INITIAL.
        INSERT zdt_pord_cf_head FROM TABLE @lt_head_data.
      ENDIF.
    ENDIF.

    IF lhc_buffer=>mt_buff_item IS NOT INITIAL.
      LOOP AT lhc_buffer=>mt_buff_item INTO DATA(ls_istat).
        IF ls_istat-stats EQ 'GET' or ls_istat-stats eq 'UPDT'.
          CALL METHOD zcl_table_clear=>clean_pord_conf_item_dt( ).
        ENDIF.
        CLEAR : ls_istat.
      ENDLOOP.

      LOOP AT lhc_buffer=>mt_buff_item INTO DATA(ls_item).
        IF ls_item-stats EQ 'GET'.

          ls_item_data = CORRESPONDING #( ls_item ).
          if ls_item_data-userid is initial.
             ls_item_data-userid = cl_abap_context_info=>get_user_technical_name( ).
          endif.

          APPEND : ls_item_data TO lt_item_data.
          CLEAR : ls_item_data.
        ENDIF.

        if ls_item-stats eq 'UPDT'.
            ls_item_data = CORRESPONDING #( ls_item ).
            if ls_item_data-userid is initial.
               ls_item_data-userid = cl_abap_context_info=>get_user_technical_name( ).
            endif.

            APPEND : ls_item_data TO lt_item_data.
            CLEAR : ls_item_data.

*            UPDATE zdt_pord_cf_item
*               set quantityinentryunit = @ls_item-quantityinentryunit,
*                   storagelocation = @ls_item-storagelocation,
*                   availableqty = @ls_item-availableqty
*             where sap_uuid eq @ls_item-sap_uuid
*               and sr_no eq @ls_item-sr_no
*               and orderid eq @ls_item-orderid
*               and orderitem eq @ls_item-orderitem
*               and material eq @ls_item-material.

*            READ ENTITIES OF ZI_PORD_CONF IN LOCAL MODE ##EML_IN_LOOP_OK
*            ENTITY zi_pord_conf_item
*            ALL FIELDS WITH VALUE #( ( %key-SapUuid = ls_item-sap_uuid
*                                       %key-SrNo = ls_item-sr_no
*                                       %key-Orderid = ls_item-orderid
*                                       %key-Orderitem = ls_item-orderitem
*                                       %key-Material = ls_item-material ) )
*            RESULT DATA(lt_result).


        endif.
        CLEAR : ls_item.
      ENDLOOP.

      IF lt_item_data IS NOT INITIAL.
        INSERT zdt_pord_cf_item FROM TABLE @lt_item_data.
      ENDIF.
    ENDIF.


    IF lhc_buffer=>mt_buff_btch IS NOT INITIAL.
      LOOP AT lhc_buffer=>mt_buff_btch INTO DATA(ls_istat_btch).
        IF ls_istat_btch-stats EQ 'GET' or ls_istat_btch-stats eq 'UPDT'.
          CALL METHOD zcl_table_clear=>clean_pord_conf_btch_dt(  ).
        ENDIF.
        CLEAR : ls_istat_btch.
      ENDLOOP.

      LOOP AT lhc_buffer=>mt_buff_btch INTO DATA(ls_item_btch).
        IF ls_item_btch-stats EQ 'GET'.

          ls_btch_data = CORRESPONDING #( ls_item_btch ).
          if ls_btch_data-userid is initial.
             ls_btch_data-userid = cl_abap_context_info=>get_user_technical_name( ).
          endif.

          APPEND : ls_btch_data TO lt_btch_data.
          CLEAR : ls_btch_data.
        ENDIF.

        if ls_item_btch-stats eq 'UPDT'.
            ls_btch_data = CORRESPONDING #( ls_item_btch ).
            if ls_btch_data-userid is initial.
               ls_btch_data-userid = cl_abap_context_info=>get_user_technical_name( ).
            endif.

            APPEND : ls_btch_data TO lt_btch_data.
            CLEAR : ls_btch_data.

*            UPDATE zdt_pord_cf_item
*               set quantityinentryunit = @ls_item-quantityinentryunit,
*                   storagelocation = @ls_item-storagelocation,
*                   availableqty = @ls_item-availableqty
*             where sap_uuid eq @ls_item-sap_uuid
*               and sr_no eq @ls_item-sr_no
*               and orderid eq @ls_item-orderid
*               and orderitem eq @ls_item-orderitem
*               and material eq @ls_item-material.

*            READ ENTITIES OF ZI_PORD_CONF IN LOCAL MODE ##EML_IN_LOOP_OK
*            ENTITY zi_pord_conf_item
*            ALL FIELDS WITH VALUE #( ( %key-SapUuid = ls_item-sap_uuid
*                                       %key-SrNo = ls_item-sr_no
*                                       %key-Orderid = ls_item-orderid
*                                       %key-Orderitem = ls_item-orderitem
*                                       %key-Material = ls_item-material ) )
*            RESULT DATA(lt_result).


        endif.
        CLEAR : ls_item_btch.
      ENDLOOP.

      IF lt_btch_data IS NOT INITIAL.
        INSERT zdt_pord_cf_btch FROM TABLE @lt_btch_data.
      ENDIF.
    ENDIF.

    IF lhc_buffer=>mt_buff_attnby IS NOT INITIAL.
      CALL METHOD zcl_table_clear=>clear_attend_dt( ).
      INSERT zdt_attend FROM TABLE @lhc_buffer=>mt_buff_attnby.
    ENDIF.

    IF lhc_buffer=>mt_buff_downtime IS NOT INITIAL.
      CALL METHOD zcl_table_clear=>clear_downtime_dt( ).
      INSERT zdt_downtime FROM TABLE @lhc_buffer=>mt_buff_downtime.
    ENDIF.

    IF lhc_buffer=>mt_buff_rework IS NOT INITIAL.
      CALL METHOD zcl_table_clear=>clear_rework_dt( ).
      INSERT zdt_rework FROM TABLE @lhc_buffer=>mt_buff_rework.
    ENDIF.

    IF lhc_buffer=>mt_buff_scrap IS NOT INITIAL.
      CALL METHOD zcl_table_clear=>clear_scrap_dt( ).
      INSERT zdt_scrap FROM TABLE @lhc_buffer=>mt_buff_scrap.
    ENDIF.

    IF lhc_buffer=>mt_buff_shift IS NOT INITIAL.
      CALL METHOD zcl_table_clear=>clear_shift_dt( ).
      INSERT zdt_shift_code FROM TABLE @lhc_buffer=>mt_buff_shift.
    ENDIF.

    FREE : lt_head_data, lt_item_data, lt_data.
  ENDMETHOD.

  METHOD cleanup.
    FREE : lhc_buffer=>mt_buff_head,
           lhc_buffer=>mt_buff_item,
           lhc_buffer=>mt_buff_btch,
           lhc_buffer=>mt_buff_attnby,
           lhc_buffer=>mt_buff_downtime,
           lhc_buffer=>mt_buff_rework,
           lhc_buffer=>mt_buff_scrap,
           lhc_buffer=>mt_buff_shift,
           lhc_buffer=>mt_buff_proc.
  ENDMETHOD.

  METHOD cleanup_finalize.

  ENDMETHOD.

ENDCLASS.
