CLASS lhc_zi_pord_conf DEFINITION INHERITING FROM cl_abap_behavior_handler.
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

CLASS lhc_zi_pord_conf IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD update.
    DATA : ls_head_data TYPE zdt_pord_cf_head,
           lt_head_data TYPE STANDARD TABLE OF zdt_pord_cf_head,
           ls_item_data TYPE zdt_pord_cf_item,
           lt_item_data TYPE STANDARD TABLE OF zdt_pord_cf_item,
           ls_btch_data TYPE zdt_pord_cf_btch,
           lt_btch_data TYPE STANDARD TABLE OF zdt_pord_cf_btch.

    IF entities IS NOT INITIAL.
      DATA(lv_user) = cl_abap_context_info=>get_user_technical_name( ).

      LOOP AT entities INTO DATA(ls_enty).
        SELECT
        SINGLE *
          FROM zdt_pord_cf_head
         WHERE sap_uuid EQ @ls_enty-%key-sapuuid
           AND orderid EQ @ls_enty-%key-orderid
           AND ernam EQ @lv_user
          INTO @ls_head_data.

        ls_head_data-confirmationquantity             =   COND #( WHEN ls_enty-%control-confirmationquantity           EQ '01' THEN ls_enty-confirmationquantity
                                                                  ELSE ls_head_data-confirmationquantity      ).

        ls_head_data-confirmationreworkquantity       =   COND #( WHEN ls_enty-%control-confirmationreworkquantity     EQ '01' THEN ls_enty-confirmationreworkquantity
                                                                  ELSE ls_head_data-confirmationreworkquantity      ).

        IF ls_enty-%control-confirmationquantity  EQ '01'.
          CASE ls_head_data-ordertype.
            WHEN 'DISM'.
              ls_head_data-confirmationreworkquantity = COND #( WHEN ls_enty-%control-confirmationquantity           EQ '01' THEN ls_enty-confirmationquantity
                                                              ELSE ls_head_data-confirmationquantity      ).
            WHEN OTHERS.
              ls_head_data-confirmationyieldquantity = COND #( WHEN ls_enty-%control-confirmationquantity           EQ '01' THEN ls_enty-confirmationquantity
                                                              ELSE ls_head_data-confirmationquantity      ).
          ENDCASE.

          CALL METHOD zcl_pord_conf=>updt_prop
            EXPORTING
              ip_head = ls_head_data
            IMPORTING
              ep_item = lt_item_data
              ep_btch = lt_btch_data.
        ENDIF.

        ls_head_data-postingdate                      =   COND #( WHEN ls_enty-%control-postingdate                    EQ '01' THEN ls_enty-postingdate
                                                                  ELSE ls_head_data-postingdate      ).
        ls_head_data-yy1_attended_byatnby_cfm         =   COND #( WHEN ls_enty-%control-yy1attendedbyatnbycfm          EQ '01' THEN ls_enty-yy1attendedbyatnbycfm
                                                                  ELSE ls_head_data-yy1_attended_byatnby_cfm      ).
        ls_head_data-yy1_attended_byatnpr_cfm         =   COND #( WHEN ls_enty-%control-yy1attendedbyatnprcfm          EQ '01' THEN ls_enty-yy1attendedbyatnprcfm
                                                                  ELSE ls_head_data-yy1_attended_byatnpr_cfm      ).
        ls_head_data-yy1_shift_codeshfcd_cfm          =   COND #( WHEN ls_enty-%control-yy1shiftcodeshfcdcfm           EQ '01' THEN ls_enty-yy1shiftcodeshfcdcfm
                                                                  ELSE ls_head_data-yy1_shift_codeshfcd_cfm       ).
        ls_head_data-yy1_shift_codeshftm_cfm          =   COND #( WHEN ls_enty-%control-yy1shiftcodeshftmcfm           EQ '01' THEN ls_enty-yy1shiftcodeshftmcfm
                                                                  ELSE ls_head_data-yy1_shift_codeshftm_cfm       ).
        ls_head_data-yy1_shift_codestrtm_cfm          =   COND #( WHEN ls_enty-%control-yy1shiftcodestrtmcfm           EQ '01' THEN ls_enty-yy1shiftcodestrtmcfm
                                                                  ELSE ls_head_data-yy1_shift_codestrtm_cfm       ).
        ls_head_data-yy1_shift_codeendtm_cfm          =   COND #( WHEN ls_enty-%control-yy1shiftcodeendtmcfm           EQ '01' THEN ls_enty-yy1shiftcodeendtmcfm
                                                                  ELSE ls_head_data-yy1_shift_codeendtm_cfm       ).
        ls_head_data-yy1_downtime_codedncd1_cfm       =   COND #( WHEN ls_enty-%control-yy1downtimecodedncd1cfm        EQ '01' THEN ls_enty-yy1downtimecodedncd1cfm
                                                                  ELSE ls_head_data-yy1_downtime_codedncd1_cfm    ).
        ls_head_data-yy1_downtime_codewerks_cfm       =   COND #( WHEN ls_enty-%control-yy1downtimecodewerkscfm        EQ '01' THEN ls_enty-yy1downtimecodewerkscfm
                                                                  ELSE ls_head_data-yy1_downtime_codewerks_cfm    ).
        ls_head_data-yy1_downtime_cd2dncd2_cfm        =   COND #( WHEN ls_enty-%control-yy1downtimecd2dncd2cfm         EQ '01' THEN ls_enty-yy1downtimecd2dncd2cfm
                                                                  ELSE ls_head_data-yy1_downtime_cd2dncd2_cfm     ).
        ls_head_data-yy1_downtime_cd2plnt2_cfm        =   COND #( WHEN ls_enty-%control-yy1downtimecd2plnt2cfm         EQ '01' THEN ls_enty-yy1downtimecd2plnt2cfm
                                                                  ELSE ls_head_data-yy1_downtime_cd2plnt2_cfm     ).
        ls_head_data-yy1_downtime_cd3dncd3_cfm        =   COND #( WHEN ls_enty-%control-yy1downtimecd3dncd3cfm         EQ '01' THEN ls_enty-yy1downtimecd3dncd3cfm
                                                                  ELSE ls_head_data-yy1_downtime_cd3dncd3_cfm     ).
        ls_head_data-yy1_downtime_cd3plnt3_cfm        =   COND #( WHEN ls_enty-%control-yy1downtimecd3plnt3cfm         EQ '01' THEN ls_enty-yy1downtimecd3plnt3cfm
                                                                  ELSE ls_head_data-yy1_downtime_cd3plnt3_cfm     ).
        ls_head_data-yy1_downtime_cd4dncd4_cfm        =   COND #( WHEN ls_enty-%control-yy1downtimecd4dncd4cfm         EQ '01' THEN ls_enty-yy1downtimecd4dncd4cfm
                                                                  ELSE ls_head_data-yy1_downtime_cd4dncd4_cfm     ).
        ls_head_data-yy1_downtime_cd4plnt4_cfm        =   COND #( WHEN ls_enty-%control-yy1downtimecd4plnt4cfm         EQ '01' THEN ls_enty-yy1downtimecd4plnt4cfm
                                                                  ELSE ls_head_data-yy1_downtime_cd4plnt4_cfm     ).
        ls_head_data-yy1_downtime_cd5dncd5_cfm        =   COND #( WHEN ls_enty-%control-yy1downtimecd5dncd5cfm         EQ '01' THEN ls_enty-yy1downtimecd5dncd5cfm
                                                                  ELSE ls_head_data-yy1_downtime_cd5dncd5_cfm     ).
        ls_head_data-yy1_downtime_cd5plnt5_cfm        =   COND #( WHEN ls_enty-%control-yy1downtimecd5plnt5cfm         EQ '01' THEN ls_enty-yy1downtimecd5plnt5cfm
                                                                  ELSE ls_head_data-yy1_downtime_cd5plnt5_cfm     ).
        ls_head_data-yy1_downtime1_cfm                =   COND #( WHEN ls_enty-%control-yy1downtime1cfm                EQ '01' THEN ls_enty-yy1downtime1cfm
                                                                  ELSE ls_head_data-yy1_downtime1_cfm             ).
        ls_head_data-yy1_downtime2_cfm                =   COND #( WHEN ls_enty-%control-yy1downtime2cfm                EQ '01' THEN ls_enty-yy1downtime2cfm
                                                                  ELSE ls_head_data-yy1_downtime2_cfm             ).
        ls_head_data-yy1_downtime3_cfm                =   COND #( WHEN ls_enty-%control-yy1downtime3cfm                EQ '01' THEN ls_enty-yy1downtime3cfm
                                                                  ELSE ls_head_data-yy1_downtime3_cfm             ).
        ls_head_data-yy1_downtime4_cfm                =   COND #( WHEN ls_enty-%control-yy1downtime4cfm                EQ '01' THEN ls_enty-yy1downtime4cfm
                                                                  ELSE ls_head_data-yy1_downtime4_cfm             ).
        ls_head_data-yy1_downtime5_cfm                =   COND #( WHEN ls_enty-%control-yy1downtime5cfm                EQ '01' THEN ls_enty-yy1downtime5cfm
                                                                  ELSE ls_head_data-yy1_downtime5_cfm             ).
        ls_head_data-yy1_reworkcode1reson_cfm         =   COND #( WHEN ls_enty-%control-yy1reworkcode1resoncfm         EQ '01' THEN ls_enty-yy1reworkcode1resoncfm
                                                                  ELSE ls_head_data-yy1_reworkcode1reson_cfm      ).
        ls_head_data-yy1_reworkcode1plant_cfm         =   COND #( WHEN ls_enty-%control-yy1reworkcode1plantcfm         EQ '01' THEN ls_enty-yy1reworkcode1plantcfm
                                                                  ELSE ls_head_data-yy1_reworkcode1plant_cfm      ).
        ls_head_data-yy1_reworkcode2reson_cfm         =   COND #( WHEN ls_enty-%control-yy1reworkcode2resoncfm         EQ '01' THEN ls_enty-yy1reworkcode2resoncfm
                                                                  ELSE ls_head_data-yy1_reworkcode2reson_cfm      ).
        ls_head_data-yy1_reworkcode2plant_cfm         =   COND #( WHEN ls_enty-%control-yy1reworkcode2plantcfm         EQ '01' THEN ls_enty-yy1reworkcode2plantcfm
                                                                  ELSE ls_head_data-yy1_reworkcode2plant_cfm      ).
        ls_head_data-yy1_reworkcode3reson_cfm         =   COND #( WHEN ls_enty-%control-yy1reworkcode3resoncfm         EQ '01' THEN ls_enty-yy1reworkcode3resoncfm
                                                                  ELSE ls_head_data-yy1_reworkcode3reson_cfm      ).
        ls_head_data-yy1_reworkcode3plant_cfm         =   COND #( WHEN ls_enty-%control-yy1reworkcode3plantcfm         EQ '01' THEN ls_enty-yy1reworkcode3plantcfm
                                                                  ELSE ls_head_data-yy1_reworkcode3plant_cfm      ).
        ls_head_data-yy1_reworkcode4reson_cfm         =   COND #( WHEN ls_enty-%control-yy1reworkcode4resoncfm         EQ '01' THEN ls_enty-yy1reworkcode4resoncfm
                                                                  ELSE ls_head_data-yy1_reworkcode4reson_cfm      ).
        ls_head_data-yy1_reworkcode4plant_cfm         =   COND #( WHEN ls_enty-%control-yy1reworkcode4plantcfm         EQ '01' THEN ls_enty-yy1reworkcode4plantcfm
                                                                  ELSE ls_head_data-yy1_reworkcode4plant_cfm      ).
        ls_head_data-yy1_reworkcode5reson_cfm         =   COND #( WHEN ls_enty-%control-yy1reworkcode5resoncfm         EQ '01' THEN ls_enty-yy1reworkcode5resoncfm
                                                                  ELSE ls_head_data-yy1_reworkcode5reson_cfm      ).
        ls_head_data-yy1_reworkcode5plant_cfm         =   COND #( WHEN ls_enty-%control-yy1reworkcode5plantcfm         EQ '01' THEN ls_enty-yy1reworkcode5plantcfm
                                                                  ELSE ls_head_data-yy1_reworkcode5plant_cfm      ).
        ls_head_data-yy1_reworkcode6reson_cfm         =   COND #( WHEN ls_enty-%control-yy1reworkcode6resoncfm         EQ '01' THEN ls_enty-yy1reworkcode6resoncfm
                                                                  ELSE ls_head_data-yy1_reworkcode6reson_cfm      ).
        ls_head_data-yy1_reworkcode6plant_cfm         =   COND #( WHEN ls_enty-%control-yy1reworkcode6plantcfm         EQ '01' THEN ls_enty-yy1reworkcode6plantcfm
                                                                  ELSE ls_head_data-yy1_reworkcode6plant_cfm      ).
        ls_head_data-yy1_reworkcode7reson_cfm         =   COND #( WHEN ls_enty-%control-yy1reworkcode7resoncfm         EQ '01' THEN ls_enty-yy1reworkcode7resoncfm
                                                                  ELSE ls_head_data-yy1_reworkcode7reson_cfm      ).
        ls_head_data-yy1_reworkcode7plant_cfm         =   COND #( WHEN ls_enty-%control-yy1reworkcode7plantcfm         EQ '01' THEN ls_enty-yy1reworkcode7plantcfm
                                                                  ELSE ls_head_data-yy1_reworkcode7plant_cfm      ).
        ls_head_data-yy1_rework_quanity1_cfm          =   COND #( WHEN ls_enty-%control-yy1reworkquanity1cfm           EQ '01' THEN ls_enty-yy1reworkquanity1cfm
                                                                  ELSE ls_head_data-yy1_rework_quanity1_cfm       ).
        ls_head_data-yy1_rework_quanity1_cfmu         =   COND #( WHEN ls_enty-%control-yy1reworkquanity1cfmu          EQ '01' THEN ls_enty-yy1reworkquanity1cfmu
                                                                  ELSE ls_head_data-yy1_rework_quanity1_cfmu      ).
        ls_head_data-yy1_rework_quantity2_cfm         =   COND #( WHEN ls_enty-%control-yy1reworkquantity2cfm          EQ '01' THEN ls_enty-yy1reworkquantity2cfm
                                                                  ELSE ls_head_data-yy1_rework_quantity2_cfm      ).
        ls_head_data-yy1_rework_quantity2_cfmu        =   COND #( WHEN ls_enty-%control-yy1reworkquantity2cfmu         EQ '01' THEN ls_enty-yy1reworkquantity2cfmu
                                                                  ELSE ls_head_data-yy1_rework_quantity2_cfmu     ).
        ls_head_data-yy1_rework_quantity3_cfm         =   COND #( WHEN ls_enty-%control-yy1reworkquantity3cfm          EQ '01' THEN ls_enty-yy1reworkquantity3cfm
                                                                  ELSE ls_head_data-yy1_rework_quantity3_cfm      ).
        ls_head_data-yy1_rework_quantity3_cfmu        =   COND #( WHEN ls_enty-%control-yy1reworkquantity3cfmu         EQ '01' THEN ls_enty-yy1reworkquantity3cfmu
                                                                  ELSE ls_head_data-yy1_rework_quantity3_cfmu     ).
        ls_head_data-yy1_rework_quantity4_cfm         =   COND #( WHEN ls_enty-%control-yy1reworkquantity4cfm          EQ '01' THEN ls_enty-yy1reworkquantity4cfm
                                                                  ELSE ls_head_data-yy1_rework_quantity4_cfm      ).
        ls_head_data-yy1_rework_quantity4_cfmu        =   COND #( WHEN ls_enty-%control-yy1reworkquantity4cfmu         EQ '01' THEN ls_enty-yy1reworkquantity4cfmu
                                                                  ELSE ls_head_data-yy1_rework_quantity4_cfmu     ).
        ls_head_data-yy1_rework_quantity5_cfm         =   COND #( WHEN ls_enty-%control-yy1reworkquantity5cfm          EQ '01' THEN ls_enty-yy1reworkquantity5cfm
                                                                  ELSE ls_head_data-yy1_rework_quantity5_cfm      ).
        ls_head_data-yy1_rework_quantity5_cfmu        =   COND #( WHEN ls_enty-%control-yy1reworkquantity5cfmu         EQ '01' THEN ls_enty-yy1reworkquantity5cfmu
                                                                  ELSE ls_head_data-yy1_rework_quantity5_cfmu     ).
        ls_head_data-yy1_rework_quantity6_cfm         =   COND #( WHEN ls_enty-%control-yy1reworkquantity6cfm          EQ '01' THEN ls_enty-yy1reworkquantity6cfm
                                                                  ELSE ls_head_data-yy1_rework_quantity6_cfm      ).
        ls_head_data-yy1_rework_quantity6_cfmu        =   COND #( WHEN ls_enty-%control-yy1reworkquantity6cfmu         EQ '01' THEN ls_enty-yy1reworkquantity6cfmu
                                                                  ELSE ls_head_data-yy1_rework_quantity6_cfmu     ).
        ls_head_data-yy1_rework_quantity7_cfm         =   COND #( WHEN ls_enty-%control-yy1reworkquantity7cfm          EQ '01' THEN ls_enty-yy1reworkquantity7cfm
                                                                  ELSE ls_head_data-yy1_rework_quantity7_cfm      ).
        ls_head_data-yy1_rework_quantity7_cfmu        =   COND #( WHEN ls_enty-%control-yy1reworkquantity7cfmu         EQ '01' THEN ls_enty-yy1reworkquantity7cfmu
                                                                  ELSE ls_head_data-yy1_rework_quantity7_cfmu     ).
        ls_head_data-yy1_scrapcode1scrap_cfm          =   COND #( WHEN ls_enty-%control-yy1scrapcode1scrapcfm          EQ '01' THEN ls_enty-yy1scrapcode1scrapcfm
                                                                  ELSE ls_head_data-yy1_scrapcode1scrap_cfm       ).
        ls_head_data-yy1_scrapcode1plant_cfm          =   COND #( WHEN ls_enty-%control-yy1scrapcode1plantcfm          EQ '01' THEN ls_enty-yy1scrapcode1plantcfm
                                                                  ELSE ls_head_data-yy1_scrapcode1plant_cfm       ).
        ls_head_data-yy1_scrapcode2scrap_cfm          =   COND #( WHEN ls_enty-%control-yy1scrapcode2scrapcfm          EQ '01' THEN ls_enty-yy1scrapcode2scrapcfm
                                                                  ELSE ls_head_data-yy1_scrapcode2scrap_cfm       ).
        ls_head_data-yy1_scrapcode2plant_cfm          =   COND #( WHEN ls_enty-%control-yy1scrapcode2plantcfm          EQ '01' THEN ls_enty-yy1scrapcode2plantcfm
                                                                  ELSE ls_head_data-yy1_scrapcode2plant_cfm       ).
        ls_head_data-yy1_scrapcode3scrap_cfm          =   COND #( WHEN ls_enty-%control-yy1scrapcode3scrapcfm          EQ '01' THEN ls_enty-yy1scrapcode3scrapcfm
                                                                  ELSE ls_head_data-yy1_scrapcode3scrap_cfm       ).
        ls_head_data-yy1_scrapcode3plant_cfm          =   COND #( WHEN ls_enty-%control-yy1scrapcode3plantcfm          EQ '01' THEN ls_enty-yy1scrapcode3plantcfm
                                                                  ELSE ls_head_data-yy1_scrapcode3plant_cfm       ).
        ls_head_data-yy1_scrapcode4scrap_cfm          =   COND #( WHEN ls_enty-%control-yy1scrapcode4scrapcfm          EQ '01' THEN ls_enty-yy1scrapcode4scrapcfm
                                                                  ELSE ls_head_data-yy1_scrapcode4scrap_cfm       ).
        ls_head_data-yy1_scrapcode4plant_cfm          =   COND #( WHEN ls_enty-%control-yy1scrapcode4plantcfm          EQ '01' THEN ls_enty-yy1scrapcode4plantcfm
                                                                  ELSE ls_head_data-yy1_scrapcode4plant_cfm       ).
        ls_head_data-yy1_scrapcode5scrap_cfm          =   COND #( WHEN ls_enty-%control-yy1scrapcode5scrapcfm          EQ '01' THEN ls_enty-yy1scrapcode5scrapcfm
                                                                  ELSE ls_head_data-yy1_scrapcode5scrap_cfm       ).
        ls_head_data-yy1_scrapcode5plant_cfm          =   COND #( WHEN ls_enty-%control-yy1scrapcode5plantcfm          EQ '01' THEN ls_enty-yy1scrapcode5plantcfm
                                                                  ELSE ls_head_data-yy1_scrapcode5plant_cfm       ).
        ls_head_data-yy1_scrapcode6scrap_cfm          =   COND #( WHEN ls_enty-%control-yy1scrapcode6scrapcfm          EQ '01' THEN ls_enty-yy1scrapcode6scrapcfm
                                                                  ELSE ls_head_data-yy1_scrapcode6scrap_cfm       ).
        ls_head_data-yy1_scrapcode6plant_cfm          =   COND #( WHEN ls_enty-%control-yy1scrapcode6plantcfm          EQ '01' THEN ls_enty-yy1scrapcode6plantcfm
                                                                  ELSE ls_head_data-yy1_scrapcode6plant_cfm       ).
        ls_head_data-yy1_scrapcode7scrap_cfm          =   COND #( WHEN ls_enty-%control-yy1scrapcode7scrapcfm          EQ '01' THEN ls_enty-yy1scrapcode7scrapcfm
                                                                  ELSE ls_head_data-yy1_scrapcode7scrap_cfm       ).
        ls_head_data-yy1_scrapcode7plant_cfm          =   COND #( WHEN ls_enty-%control-yy1scrapcode7plantcfm          EQ '01' THEN ls_enty-yy1scrapcode7plantcfm
                                                                  ELSE ls_head_data-yy1_scrapcode7plant_cfm       ).
        ls_head_data-yy1_scrap_qty1_cfm               =   COND #( WHEN ls_enty-%control-yy1scrapqty1cfm                EQ '01' THEN ls_enty-yy1scrapqty1cfm
                                                                  ELSE ls_head_data-yy1_scrap_qty1_cfm            ).
        ls_head_data-yy1_scrap_qty1_cfmu              =   COND #( WHEN ls_enty-%control-yy1scrapqty1cfmu               EQ '01' THEN ls_enty-yy1scrapqty1cfmu
                                                                  ELSE ls_head_data-yy1_scrap_qty1_cfmu           ).
        ls_head_data-yy1_scrap_qty2_cfm               =   COND #( WHEN ls_enty-%control-yy1scrapqty2cfm                EQ '01' THEN ls_enty-yy1scrapqty2cfm
                                                                  ELSE ls_head_data-yy1_scrap_qty2_cfm            ).
        ls_head_data-yy1_scrap_qty2_cfmu              =   COND #( WHEN ls_enty-%control-yy1scrapqty2cfmu               EQ '01' THEN ls_enty-yy1scrapqty2cfmu
                                                                  ELSE ls_head_data-yy1_scrap_qty2_cfmu           ).
        ls_head_data-yy1_scrap_qty3_cfm               =   COND #( WHEN ls_enty-%control-yy1scrapqty3cfm                EQ '01' THEN ls_enty-yy1scrapqty3cfm
                                                                  ELSE ls_head_data-yy1_scrap_qty3_cfm            ).
        ls_head_data-yy1_scrap_qty3_cfmu              =   COND #( WHEN ls_enty-%control-yy1scrapqty3cfmu               EQ '01' THEN ls_enty-yy1scrapqty3cfmu
                                                                  ELSE ls_head_data-yy1_scrap_qty3_cfmu           ).
        ls_head_data-yy1_scrap_qty4_cfm               =   COND #( WHEN ls_enty-%control-yy1scrapqty4cfm                EQ '01' THEN ls_enty-yy1scrapqty4cfm
                                                                  ELSE ls_head_data-yy1_scrap_qty4_cfm            ).
        ls_head_data-yy1_scrap_qty4_cfmu              =   COND #( WHEN ls_enty-%control-yy1scrapqty4cfmu               EQ '01' THEN ls_enty-yy1scrapqty4cfmu
                                                                  ELSE ls_head_data-yy1_scrap_qty4_cfmu           ).
        ls_head_data-yy1_scrap_qty5_cfm               =   COND #( WHEN ls_enty-%control-yy1scrapqty5cfm                EQ '01' THEN ls_enty-yy1scrapqty5cfm
                                                                  ELSE ls_head_data-yy1_scrap_qty5_cfm            ).
        ls_head_data-yy1_scrap_qty5_cfmu              =   COND #( WHEN ls_enty-%control-yy1scrapqty5cfmu               EQ '01' THEN ls_enty-yy1scrapqty5cfmu
                                                                  ELSE ls_head_data-yy1_scrap_qty5_cfmu           ).
        ls_head_data-yy1_scrap_quantity6_cfm          =   COND #( WHEN ls_enty-%control-yy1scrapquantity6cfm           EQ '01' THEN ls_enty-yy1scrapquantity6cfm
                                                                  ELSE ls_head_data-yy1_scrap_quantity6_cfm       ).
        ls_head_data-yy1_scrap_quantity6_cfmu         =   COND #( WHEN ls_enty-%control-yy1scrapquantity6cfmu          EQ '01' THEN ls_enty-yy1scrapquantity6cfmu
                                                                  ELSE ls_head_data-yy1_scrap_quantity6_cfmu      ).
        ls_head_data-yy1_scrap_quantity7_cfm          =   COND #( WHEN ls_enty-%control-yy1scrapquantity7cfm           EQ '01' THEN ls_enty-yy1scrapquantity7cfm
                                                                  ELSE ls_head_data-yy1_scrap_quantity7_cfm       ).
        ls_head_data-yy1_scrap_quantity7_cfmu         =   COND #( WHEN ls_enty-%control-yy1scrapquantity7cfmu          EQ '01' THEN ls_enty-yy1scrapquantity7cfmu
                                                                  ELSE ls_head_data-yy1_scrap_quantity7_cfmu      ).
        ls_head_data-yy1_date_cfm                     =   COND #( WHEN ls_enty-%control-yy1_date_cfm                   EQ '01' THEN ls_enty-yy1_date_cfm
                                                                  ELSE ls_head_data-yy1_date_cfm                  ).

        APPEND : ls_head_data TO lt_head_data.
        CLEAR : ls_head_data.
      ENDLOOP.

      IF lt_head_data IS NOT INITIAL.
        LOOP AT lt_head_data INTO ls_head_data.
          INSERT VALUE #( stats = 'UPDT' head = CORRESPONDING #( ls_head_data ) ) INTO TABLE lhc_buffer=>mt_buff_head.
          CLEAR : ls_head_data.
        ENDLOOP.
      ENDIF.

      IF lt_item_data IS NOT INITIAL.
        LOOP AT lt_item_data INTO ls_item_data.
          INSERT VALUE #( stats = 'UPDT' item = CORRESPONDING #( ls_item_data ) ) INTO TABLE lhc_buffer=>mt_buff_item.
          CLEAR : ls_item_data.
        ENDLOOP.
      ENDIF.

      IF lt_btch_data IS NOT INITIAL.
        LOOP AT lt_btch_data INTO ls_btch_data.
          INSERT VALUE #( stats = 'UPDT' item = CORRESPONDING #( ls_btch_data ) ) INTO TABLE lhc_buffer=>mt_buff_btch.
          CLEAR : ls_btch_data.
        ENDLOOP.
      ENDIF.
    ENDIF.

    FREE : lt_head_data, ls_head_data, lt_item_data, ls_item_data, lt_btch_data, ls_btch_data.
  ENDMETHOD.

  METHOD read.
    IF keys IS NOT INITIAL.
      DATA(lo_read) = NEW zcl_pord_conf(  ).

      CALL METHOD lo_read->read
        EXPORTING
          keys     = keys
        CHANGING
          result   = result
          failed   = failed
          reported = reported.
    ENDIF.
  ENDMETHOD.

  METHOD lock.
  ENDMETHOD.

  METHOD get_instance_features.
    IF keys IS NOT INITIAL.
      SELECT *
        FROM zi_pord_conf
         FOR ALL ENTRIES IN @keys
       WHERE sapuuid EQ @keys-sapuuid
         AND orderid EQ @keys-orderid
        INTO TABLE @DATA(lt_result).

      IF lt_result IS NOT INITIAL.
        result = VALUE #( FOR ls_result IN lt_result ( %tky-sapuuid = ls_result-sapuuid
                                                       %tky-orderid = ls_result-orderid
                                                       %update = COND #( WHEN ls_result-criticality EQ 3 THEN if_abap_behv=>fc-o-disabled
                                                                         ELSE if_abap_behv=>fc-o-enabled )
                                                       %field-yy1shiftcodeshfcdcfm = if_abap_behv=>fc-f-mandatory
                                                       %field-YY1_Date_CFM = if_abap_behv=>fc-f-mandatory
                                                       %field-confirmationreworkquantity = COND #( WHEN ls_result-ordertype EQ 'SORD' OR ls_result-ordertype EQ 'DISM' THEN if_abap_behv=>fc-f-unrestricted
                                                                                                   ELSE if_abap_behv=>fc-f-read_only )
                                                       %action-crtprdordconf = COND #( WHEN ls_result-criticality EQ 3 AND ls_result-confirmationgroup IS NOT INITIAL THEN if_abap_behv=>fc-o-disabled
                                                                                       ELSE if_abap_behv=>fc-o-enabled ) ) ).
      ENDIF.
    ENDIF.
  ENDMETHOD.

  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD crtprdordconf.
    IF keys IS NOT INITIAL.
      IF lhc_buffer=>mt_buff_proc IS INITIAL.
        DATA(lo_cret) = NEW zcl_pord_conf(  ).

        CALL METHOD lo_cret->crtprdordconf
          EXPORTING
            keys       = keys
          IMPORTING
            ep_head    = DATA(lt_head)
            ep_err_tab = DATA(lt_error)
            ep_error   = DATA(lt_err_msg)
          CHANGING
            result     = result
            mapped     = mapped
            failed     = failed
            reported   = reported.

        IF lt_error IS NOT INITIAL.
          LOOP AT lt_error INTO DATA(ls_error).
            APPEND VALUE #( %tky = keys[ 1 ]-%tky ) TO failed-zi_pord_conf.

            APPEND VALUE #( %msg = new_message( id       = ls_error-msgid
                                                number   = ls_error-msgno
                                                severity = if_abap_behv_message=>severity-error
                                                v1       = ls_error-msgv1
                                                v2       = ls_error-msgv2
                                                v3       = ls_error-msgv3
                                                v4       = ls_error-msgv4 ) ) TO reported-zi_pord_conf.
            CLEAR : ls_error.
          ENDLOOP.
        ELSEIF lt_err_msg IS NOT INITIAL.
          APPEND VALUE #( %tky = keys[ 1 ]-%tky ) TO failed-zi_pord_conf.

          LOOP AT lt_err_msg INTO DATA(ls_err_msg).
*                    APPEND VALUE #( %tky = keys[ 1 ]-%tky
*                                    %msg = new_message_with_text(   severity = if_abap_behv_message=>severity-error
*                                                                    text     = ls_err_msg   ) )  to reported-zi_pord_conf.
            APPEND VALUE #( %tky = keys[ 1 ]-%tky ) TO failed-zi_pord_conf.

            APPEND VALUE #( %msg = new_message_with_text(   severity = if_abap_behv_message=>severity-error
                                                            text     = |{ ls_err_msg }| ) ) TO reported-zi_pord_conf.
            CLEAR : ls_err_msg.
          ENDLOOP.
        ELSE.
          IF lt_head IS NOT INITIAL.
            LOOP AT lt_head INTO DATA(ls_head).
              IF ls_head-confirmationgroup IS NOT INITIAL.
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
              ENDIF.

              INSERT VALUE #( stats = 'CRT' head = CORRESPONDING #( ls_head ) ) INTO TABLE lhc_buffer=>mt_buff_head.
              CLEAR : ls_head.
            ENDLOOP.
          ENDIF.
        ENDIF.
      ELSE.
        APPEND VALUE #( %tky = keys[ 1 ]-%tky ) TO failed-zi_pord_conf.

        APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CONF'
                                            number   = '018'
                                            severity = if_abap_behv_message=>severity-information
                                            v1       = keys[ 1 ]-orderid ) ) TO reported-zi_pord_conf.
      ENDIF.
    ELSE.
      APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CONF'
                                          number   = '001'
                                          severity = if_abap_behv_message=>severity-error )   ) TO reported-zi_pord_conf.
    ENDIF.

    FREE : lt_head.
  ENDMETHOD.

  METHOD precheck_crtprdordconf.

    IF keys IS NOT INITIAL.
      SELECT *
        FROM zdt_pord_cf_head
         FOR ALL ENTRIES IN @keys
       WHERE sap_uuid EQ @keys-sapuuid
         AND orderid EQ @keys-orderid
        INTO TABLE @DATA(lt_head).

      IF lt_head IS NOT INITIAL.

        SELECT *
          FROM zdt_pord_cf_item                    "#EC CI_NO_TRANSFORM
           FOR ALL ENTRIES IN @lt_head
         WHERE fg_uuid EQ @lt_head-sap_uuid
           AND orderid EQ @lt_head-orderid
          INTO TABLE @DATA(lt_item).

        LOOP AT lt_head INTO DATA(ls_head).
          IF ls_head-yy1_shift_codeshfcd_cfm IS INITIAL.
*                        APPEND VALUE #( %tky = keys[ 1 ]-%tky ) to failed-zi_pord_conf.
*
*                        APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CONF'
*                                                            number   = '010'
*                                                            severity = if_abap_behv_message=>severity-error ) ) to reported-zi_pord_conf.
          ENDIF.
          CLEAR : ls_head.
        ENDLOOP.

        IF lt_item IS NOT INITIAL.
          LOOP AT lt_item INTO DATA(ls_item).
            IF ls_item-storagelocation IS INITIAL.
              APPEND VALUE #( %tky = keys[ 1 ]-%tky ) TO failed-zi_pord_conf.

              APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CONF'
                                                  number   = '009'
                                                  severity = if_abap_behv_message=>severity-error
                                                  v1       = ls_item-material ) ) TO reported-zi_pord_conf.
            ENDIF.

*                    if ls_item-batch is initial and ls_item-goodsmovementtype ne '101'.
*                        APPEND VALUE #( %tky = keys[ 1 ]-%tky ) to failed-zi_pord_conf.
*
*                        APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CONF'
*                                                            number   = '017'
*                                                            severity = if_abap_behv_message=>severity-error
*                                                            v1       = ls_item-material ) ) to reported-zi_pord_conf.
*                    endif.
          ENDLOOP.

          LOOP AT lt_item INTO ls_item.
            IF ls_item-goodsmovementtype NE '101' AND ls_item-goodsmovementtype NE '531'.
              IF ls_item-quantityinentryunit LT 0.
                IF ls_item-availableqty EQ 0.
                  APPEND VALUE #( %tky = keys[ 1 ]-%tky ) TO failed-zi_pord_conf.

                  APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CONF'
                                                      number   = '008'
                                                      severity = if_abap_behv_message=>severity-error
                                                      v1       = ls_item-orderid
                                                      v2       = ls_item-material ) ) TO reported-zi_pord_conf.

                  APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CONF'
                                                      number   = '007'
                                                      severity = if_abap_behv_message=>severity-error
                                                      v1       = ls_item-quantityinentryunit
                                                      v2       = COND #( WHEN ls_item-availableqty GT 0 OR ls_item-availableqty IS NOT INITIAL
                                                                         THEN ls_item-availableqty
                                                                         ELSE |0| ) ) ) TO reported-zi_pord_conf.

                ELSEIF ( ls_item-quantityinentryunit * -1 ) GT ls_item-availableqty.

                  APPEND VALUE #( %tky = keys[ 1 ]-%tky ) TO failed-zi_pord_conf.

                  APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CONF'
                                                      number   = '008'
                                                      severity = if_abap_behv_message=>severity-error
                                                      v1       = ls_item-orderid
                                                      v2       = ls_item-material ) ) TO reported-zi_pord_conf.

                  APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CONF'
                                                      number   = '007'
                                                      severity = if_abap_behv_message=>severity-error
                                                      v1       = ls_item-quantityinentryunit
                                                      v2       = COND #( WHEN ls_item-availableqty GT 0 OR ls_item-availableqty IS NOT INITIAL
                                                                         THEN ls_item-availableqty
                                                                         ELSE |0| ) ) ) TO reported-zi_pord_conf.
                ENDIF.
              ELSE.
                IF ls_item-quantityinentryunit GT ls_item-availableqty.
                  APPEND VALUE #( %tky = keys[ 1 ]-%tky ) TO failed-zi_pord_conf.

                  APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CONF'
                                                      number   = '008'
                                                      severity = if_abap_behv_message=>severity-error
                                                      v1       = ls_item-orderid
                                                      v2       = ls_item-material ) ) TO reported-zi_pord_conf.

                  APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CONF'
                                                      number   = '007'
                                                      severity = if_abap_behv_message=>severity-error
                                                      v1       = ls_item-quantityinentryunit
                                                      v2       = COND #( WHEN ls_item-availableqty GT 0 OR ls_item-availableqty IS NOT INITIAL
                                                                         THEN ls_item-availableqty
                                                                         ELSE |0| ) ) ) TO reported-zi_pord_conf.
                ENDIF.
              ENDIF.
            ENDIF.
          ENDLOOP.

        ENDIF.
      ENDIF.
    ENDIF.
    FREE : lt_item.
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
      TRY.
          DATA(lv_sylang) = cl_abap_context_info=>get_user_language_abap_format( iv_buser = CONV #( lv_cuser ) ).
        CATCH cx_abap_context_info_error INTO DATA(lx_inf).
          "handle exception
      ENDTRY.

      SELECT *
        FROM i_mfgorderconfirmation
         FOR ALL ENTRIES IN @keys
       WHERE manufacturingorder EQ @keys-%param-prodorder
         AND isfinalconfirmation EQ 'X'
         AND isreversed EQ ''
         AND isreversal EQ ''
        INTO TABLE @DATA(lt_conf).

      SELECT manufacturingorder,
             manufacturingordertype
        FROM i_manufacturingorder
         FOR ALL ENTRIES IN @keys
       WHERE manufacturingorder EQ @keys-%param-prodorder
        INTO TABLE @DATA(lt_otyp).

      SELECT *
        FROM i_manufacturingorderstatus AS a
       INNER JOIN i_manufacturingorderstatustext AS b
          ON b~manufacturingorder EQ a~manufacturingorder
         AND b~statuscode EQ a~statuscode
         FOR ALL ENTRIES IN @keys
       WHERE a~manufacturingorder EQ @keys-%param-prodorder
         AND b~statusshortname EQ 'TECO'
         AND a~statusisactive EQ 'X'
         AND b~language EQ @lv_sylang
        INTO TABLE @DATA(lt_ostat).

      IF lt_conf IS INITIAL.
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

        READ TABLE lt_otyp INTO DATA(ls_otyp) WITH KEY manufacturingorder = keys[ 1 ]-%param-prodorder.

        IF ls_otyp-manufacturingordertype NE 'SCRP'.
          DATA(lt_comp) = zcl_pord_conf=>chck_comp( ip_aufnr = keys[ 1 ]-%param-prodorder ).

          IF lt_comp IS NOT INITIAL.
            LOOP AT lt_comp INTO DATA(ls_comp).
              IF ls_comp-stats EQ 'X'.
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

              ENDIF.
            ENDLOOP.
          ENDIF.
        ENDIF.
        CLEAR : ls_otyp.

        IF lt_ostat IS NOT INITIAL.
          LOOP AT lt_ostat INTO DATA(ls_ostat).
            IF ls_ostat-b-statusshortname EQ 'TECO'.
              APPEND VALUE #( %cid = keys[ 1 ]-%cid
                              orderid = keys[ 1 ]-%param-prodorder ) TO failed-zi_pord_conf.

              APPEND VALUE #( %cid = keys[ 1 ]-%cid
                              orderid = keys[ 1 ]-%param-prodorder
                              %msg = new_message( id       = 'ZMCL_PORD_CONF'
                                                  number   = '019'
                                                  severity = if_abap_behv_message=>severity-error
                                                  v1       = ls_ostat-a-manufacturingorder )  ) TO reported-zi_pord_conf.
            ENDIF.
          ENDLOOP.
        ENDIF.
      ELSE.
        READ TABLE lt_conf INTO DATA(ls_conf) INDEX 1.  "#EC CI_NOORDER
        APPEND VALUE #( %cid = keys[ 1 ]-%cid
                        orderid = keys[ 1 ]-%param-prodorder ) TO failed-zi_pord_conf.

        APPEND VALUE #( %cid = keys[ 1 ]-%cid
                        orderid = keys[ 1 ]-%param-prodorder
                        %msg = new_message( id       = 'ZMCL_PORD_CONF'
                                            number   = '015'
                                            severity = if_abap_behv_message=>severity-error
                                            v1       = ls_conf-mfgorderconfirmationgroup
                                            v2       = ls_conf-manufacturingorder )  ) TO reported-zi_pord_conf.

      ENDIF.
    ENDIF.
    FREE : lt_conf, lt_head, lt_otyp, lt_ostat. "lt_comp, lt_conf, lt_head.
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
    DATA : ls_head_data TYPE zdt_pord_cf_head,
           lt_head_data TYPE STANDARD TABLE OF zdt_pord_cf_head,
           ls_item_data TYPE zdt_pord_cf_item,
           lt_item_data TYPE STANDARD TABLE OF zdt_pord_cf_item,
           lv_edate     TYPE d,
           lv_sdate     TYPE d.

    IF entities IS NOT INITIAL.
      LOOP AT entities INTO DATA(ls_enty).
        SELECT
        SINGLE *
          FROM zdt_pord_cf_head               "#EC CI_ALL_FIELDS_NEEDED
         WHERE sap_uuid EQ @ls_enty-%key-sapuuid
           AND orderid EQ @ls_enty-%key-orderid
          INTO @ls_head_data.

        IF ls_enty-%control-confirmationquantity EQ '01'.
          IF ls_enty-confirmationquantity IS INITIAL OR ls_enty-confirmationquantity LE 0.
            APPEND VALUE #( %tky = ls_enty-%tky ) TO failed-zi_pord_conf.

            APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CONF'
                                                number   = '006'
                                                severity = if_abap_behv_message=>severity-error
                                                ) ) TO reported-zi_pord_conf.
          ENDIF.

          IF ls_enty-confirmationquantity GT ls_head_data-orderplannedtotalqty.
            APPEND VALUE #( %tky = ls_enty-%tky ) TO failed-zi_pord_conf.

            APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CONF'
                                                number   = '012'
                                                severity = if_abap_behv_message=>severity-error
                                                ) ) TO reported-zi_pord_conf.
          ENDIF.
        ENDIF.

        IF ls_enty-%control-postingdate EQ '01'.
          lv_edate = cl_abap_context_info=>get_system_date( ).
          lv_sdate = lv_edate - 2.

          IF ls_enty-postingdate LT lv_sdate OR ls_enty-postingdate GT lv_edate.
            APPEND VALUE #( %tky = ls_enty-%tky ) TO failed-zi_pord_conf.

            APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CONF'
                                                number   = '011'
                                                severity = if_abap_behv_message=>severity-error
                                                v1 = lv_sdate
                                                v2 = lv_edate
                                                ) ) TO reported-zi_pord_conf.
          ENDIF.
        ENDIF.

        CLEAR: lv_edate, lv_sdate, ls_head_data, ls_enty.
      ENDLOOP.
    ENDIF.
  ENDMETHOD.

  METHOD rba_item.
  ENDMETHOD.

ENDCLASS.

CLASS lhc_zi_pord_conf_item DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.

    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR zi_pord_conf_item RESULT result.

    METHODS update FOR MODIFY
      IMPORTING entities FOR UPDATE zi_pord_conf_item.

    METHODS read FOR READ
      IMPORTING keys FOR READ zi_pord_conf_item RESULT result.

    METHODS rba_head FOR READ
      IMPORTING keys_rba FOR READ zi_pord_conf_item\_head FULL result_requested RESULT result LINK association_links.

    METHODS precheck_update FOR PRECHECK
      IMPORTING entities FOR UPDATE zi_pord_conf_item.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zi_pord_conf_item RESULT result.

    METHODS updtquan FOR MODIFY
      IMPORTING keys FOR ACTION zi_pord_conf_item~updtquan.

ENDCLASS.

CLASS lhc_zi_pord_conf_item IMPLEMENTATION.

  METHOD get_instance_features.
    IF keys IS NOT INITIAL.
*        select *
*          from zi_pord_conf
*           for all entries in @keys
*         where SapUuid eq @keys-SapUuid
*           and Orderid eq @keys-Orderid
*          into table @data(lt_result).

      READ ENTITIES OF zi_pord_conf IN LOCAL MODE
      ENTITY zi_pord_conf_item
      ALL FIELDS WITH CORRESPONDING #( keys )
      RESULT DATA(lt_result).

      IF lt_result IS NOT INITIAL.
        result = VALUE #( FOR ls_result IN lt_result
          (
            %tky = ls_result-%tky

*              %update = if_abap_behv=>fc-o-enabled

            %field-storagelocation = COND #(  WHEN ( ls_result-ordertype = 'DISM' OR ls_result-ordertype = 'SCRP' ) AND ls_result-goodsmovementtype EQ '531' THEN if_abap_behv=>fc-f-unrestricted
                                              ELSE if_abap_behv=>fc-f-read_only   )
          )
        ).
      ENDIF.
    ENDIF.
  ENDMETHOD.

  METHOD update.
    DATA : lt_item_data TYPE STANDARD TABLE OF zdt_pord_cf_item,
           ls_item_data TYPE zdt_pord_cf_item.

    DATA : lv_matnr TYPE matnr.

    IF entities IS NOT INITIAL.
      DATA(lv_user) = cl_abap_context_info=>get_user_technical_name( ).

      SELECT *
        FROM zdt_pord_cf_item
         FOR ALL ENTRIES IN @entities
       WHERE sap_uuid  EQ @entities-sapuuid
         AND sr_no     EQ @entities-srno
         AND orderid   EQ @entities-orderid
         AND orderitem EQ @entities-orderitem
         AND material  EQ @entities-material
        INTO TABLE @DATA(lt_main).

      SELECT material,
             plant,
             storagelocation,
             matlwrhsstkqtyinmatlbaseunit
        FROM i_materialstock_2
         FOR ALL ENTRIES IN @entities
       WHERE material EQ @entities-material
         AND plant EQ @entities-plant
         AND storagelocation EQ @entities-storagelocation
         AND supplier EQ ''
         AND inventorystocktype EQ '01'
         AND inventoryspecialstocktype EQ ''
        INTO TABLE @DATA(lt_mblb).

      IF lt_main IS NOT INITIAL.
        SELECT *
          FROM zdt_pord_cf_item
           FOR ALL ENTRIES IN @lt_main             "#EC CI_NO_TRANSFORM
         WHERE orderid   EQ @lt_main-orderid
           AND userid EQ @lv_user
          INTO TABLE @lt_item_data.
      ENDIF.

      LOOP AT entities INTO DATA(ls_enty).
        LOOP AT lt_item_data INTO ls_item_data   WHERE sap_uuid  EQ ls_enty-sapuuid
                                                   AND sr_no     EQ ls_enty-srno
                                                   AND orderid   EQ ls_enty-orderid
                                                   AND orderitem EQ ls_enty-orderitem
                                                   AND material  EQ ls_enty-material.

          READ TABLE lt_mblb INTO DATA(ls_mblb) WITH KEY material = ls_item_data-material
                                                         plant = ls_item_data-plant
                                                         storagelocation = ls_item_data-storagelocation.

*                select
*                single *
*                  from zdt_pord_cf_item "#EC CI_NOORDER
*                 where sap_uuid eq @ls_enty-%key-SapUuid
*                   and sr_no eq @ls_enty-%key-SrNo
*                   and orderid eq @ls_enty-%key-Orderid
*                   and orderitem eq @ls_enty-%key-Orderitem
*                   and material eq @ls_enty-Material
*                  into @ls_item_data.

          IF ls_enty-%control-storagelocation EQ '01'.
            ls_item_data-storagelocation = ls_enty-storagelocation.

*                    if ls_item_data is not initial.
*
*                    endif.

*                    if ls_mblb is not initial.
*                        ls_item_data-availableqty = ls_mblb-MatlWrhsStkQtyInMatlBaseUnit.
*                    endif.
*                    append : ls_item_data to lt_item_data.
            MODIFY : lt_item_data FROM ls_item_data.
          ENDIF.

*                if ls_enty-%control-Quantityinentryunit eq '01'.
*                    ls_item_data-quantityinentryunit = ls_enty-Quantityinentryunit.
*                    append : ls_item_data to lt_item_data.
*                endif.

          CLEAR : ls_item_data,ls_mblb.
        ENDLOOP.
        CLEAR : ls_enty.
      ENDLOOP.

      IF lt_item_data IS NOT INITIAL.
        IF lhc_buffer=>mt_buff_item IS NOT INITIAL.
          LOOP AT lhc_buffer=>mt_buff_item INTO DATA(ls_buff_item).
            LOOP AT lt_item_data INTO ls_item_data  WHERE sap_uuid EQ ls_buff_item-sap_uuid
                                                      AND sr_no EQ ls_buff_item-sr_no
                                                      AND userid EQ ls_buff_item-userid
                                                      AND orderid EQ ls_buff_item-orderid
                                                      AND orderitem EQ ls_buff_item-orderitem
                                                      AND material EQ ls_buff_item-material.
              IF ls_buff_item-stats EQ 'UPDT' AND
                 ls_buff_item-ordertype EQ 'DISM' AND
                 ls_buff_item-goodsmovementtype EQ '531'.
                ls_buff_item-storagelocation = ls_item_data-storagelocation.
                ls_buff_item-availableqty = 0. "ls_item_data-availableqty.
              ENDIF.

              MODIFY : lhc_buffer=>mt_buff_item FROM ls_buff_item.
              CLEAR : ls_item_data.
            ENDLOOP.
            CLEAR : ls_buff_item.
          ENDLOOP.
        ELSE.
          LOOP AT lt_item_data INTO ls_item_data.
            INSERT VALUE #( stats = 'UPDT' item = CORRESPONDING #( ls_item_data ) ) INTO TABLE lhc_buffer=>mt_buff_item.
            CLEAR : ls_item_data.
          ENDLOOP.
        ENDIF.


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
      ENDIF.
    ENDIF.
    FREE : lt_item_data, ls_item_data.
  ENDMETHOD.

  METHOD read.
    IF keys IS NOT INITIAL.
      SELECT *
        FROM zi_pord_conf_item
         FOR ALL ENTRIES IN @keys
       WHERE sapuuid = @keys-sapuuid
         AND srno = @keys-srno
         AND orderid = @keys-orderid
         AND orderitem = @keys-orderitem
         AND material = @keys-material
        INTO TABLE @DATA(lt_item).

      IF lt_item IS NOT INITIAL.
        result = CORRESPONDING #( lt_item ).
      ENDIF.
    ENDIF.
  ENDMETHOD.

  METHOD rba_head.
  ENDMETHOD.

  METHOD precheck_update.
    DATA : lt_item_data TYPE STANDARD TABLE OF zdt_pord_cf_item,
           ls_item_data TYPE zdt_pord_cf_item.

    IF entities IS NOT INITIAL.
      LOOP AT entities INTO DATA(ls_enty).
        SELECT
        SINGLE *
          FROM zdt_pord_cf_item                         "#EC CI_NOORDER
         WHERE sap_uuid EQ @ls_enty-%key-sapuuid
           AND sr_no EQ @ls_enty-%key-srno
           AND orderid EQ @ls_enty-%key-orderid
           AND orderitem EQ @ls_enty-%key-orderitem
           AND material EQ @ls_enty-material
          INTO @ls_item_data.

        IF ls_item_data IS NOT INITIAL.
          IF ls_enty-%control-storagelocation EQ '01'.
            IF ls_item_data-ordertype EQ 'DISM' OR ls_item_data-ordertype EQ 'SCRP'.
              DATA(lt_strloc) = VALUE string_table( ( |2601| )
                                                    ( |2602| )
                                                    ( |2603| )
                                                    ( |2604| )
                                                    ( |2605| )
                                                    ( |3601| )
                                                    ( |3602| )
                                                    ( |3603| )
                                                    ( |4601| )
                                                    ( |4602| )
                                                    ( |4603| )
                                                    ( |2701| )
                                                    ( |2702| )
                                                    ( |3701| )
                                                    ( |4701| ) ).

              IF NOT line_exists( lt_strloc[ table_line = ls_enty-storagelocation ]  ).
                APPEND VALUE #( %tky = ls_enty-%tky ) TO failed-zi_pord_conf_item.

                APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CONF'
                                                    number   = '016'
                                                    severity = if_abap_behv_message=>severity-error
                                                    v1       = ls_enty-storagelocation
                                                    ) ) TO reported-zi_pord_conf_item.
              ELSE.
*                            select
*                            single *
*                              from I_StockQuantityCurrentValue_2( P_DISPLAYCURRENCY = 'INR' )
*                             where Product eq @ls_item_data-material
*                               and Plant eq @ls_item_data-plant
*                               and StorageLocation eq @ls_enty-Storagelocation
*                               and Supplier eq ''
*                               and InventoryStockType eq '01'
*                               and ValuationAreaType eq '1'
*                              into @data(ls_mblb).
*
*                            if ls_mblb-MatlWrhsStkQtyInMatlBaseUnit le 0.
*                                if ls_item_data-goodsmovementtype eq '261'.
*                                    APPEND VALUE #( %tky = ls_enty-%tky ) to failed-zi_pord_conf_item.
*
*                                    APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CONF'
*                                                                        number   = '005'
*                                                                        severity = if_abap_behv_message=>severity-error
*                                                                        v1       = ls_enty-Storagelocation
*                                                                        v2       = ls_item_data-material
*                                                                        ) ) to reported-zi_pord_conf_item.
*                                endif.
*                            elseif ls_mblb is initial and ls_item_data-goodsmovementtype ne '531'.
*                                APPEND VALUE #( %tky = ls_enty-%tky ) to failed-zi_pord_conf_item.
*
*                                APPEND VALUE #( %msg = new_message( id       = 'ZMCL_PORD_CONF'
*                                                                    number   = '005'
*                                                                    severity = if_abap_behv_message=>severity-error
*                                                                    v1       = ls_enty-Storagelocation
*                                                                    v2       = ls_item_data-material
*                                                                    ) ) to reported-zi_pord_conf_item.
*                            endif.
              ENDIF.
            ENDIF.
          ENDIF.
        ENDIF.
        CLEAR : ls_enty, ls_item_data. "ls_mblb.
      ENDLOOP.
    ENDIF.
    FREE : lt_item_data, ls_item_data.
  ENDMETHOD.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD updtquan.
    IF keys IS NOT INITIAL.
      IF lhc_buffer=>mt_buff_item IS NOT INITIAL.
        LOOP AT keys INTO DATA(ls_keys).
          LOOP AT lhc_buffer=>mt_buff_item INTO DATA(ls_item) WHERE sap_uuid = ls_keys-sapuuid
                                                                AND sr_no = ls_keys-srno
                                                                AND orderid = ls_keys-orderid
                                                                AND orderitem = ls_keys-orderitem
                                                                AND material = ls_keys-material.
            SELECT
            SINGLE *
              FROM i_stockquantitycurrentvalue_2( p_displaycurrency = 'INR' )
             WHERE product EQ @ls_item-material
               AND plant EQ @ls_item-plant
               AND storagelocation EQ @ls_item-storagelocation
               AND supplier EQ ''
               AND inventorystocktype EQ '01'
               AND valuationareatype EQ '1'
              INTO @DATA(ls_mblb).

            IF ls_mblb IS NOT INITIAL.
              ls_item-availableqty = ls_mblb-matlwrhsstkqtyinmatlbaseunit.
              MODIFY : lhc_buffer=>mt_buff_item FROM ls_item.
              CLEAR : ls_item, ls_mblb.
            ENDIF.
          ENDLOOP.
        ENDLOOP.
      ENDIF.
    ENDIF.
  ENDMETHOD.

ENDCLASS.

CLASS lsc_zi_pord_conf DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS finalize REDEFINITION.

    METHODS check_before_save REDEFINITION.

    METHODS save REDEFINITION.

    METHODS cleanup REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_zi_pord_conf IMPLEMENTATION.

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
                   yy1_scrap_quantity7_cfmu      =  @ls_head-yy1_scrap_quantity7_cfmu,
                   yy1_date_cfm                  =  @ls_head-yy1_date_cfm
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
        IF ls_istat-stats EQ 'GET' OR ls_istat-stats EQ 'UPDT'.
          CALL METHOD zcl_table_clear=>clean_pord_conf_item_dt( ).
        ENDIF.
        CLEAR : ls_istat.
      ENDLOOP.

      LOOP AT lhc_buffer=>mt_buff_item INTO DATA(ls_item).
        IF ls_item-stats EQ 'GET'.

          ls_item_data = CORRESPONDING #( ls_item ).
          IF ls_item_data-userid IS INITIAL.
            ls_item_data-userid = cl_abap_context_info=>get_user_technical_name( ).
          ENDIF.

          APPEND : ls_item_data TO lt_item_data.
          CLEAR : ls_item_data.
        ENDIF.

        IF ls_item-stats EQ 'UPDT'.
          ls_item_data = CORRESPONDING #( ls_item ).
          IF ls_item_data-userid IS INITIAL.
            ls_item_data-userid = cl_abap_context_info=>get_user_technical_name( ).
          ENDIF.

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


        ENDIF.
        CLEAR : ls_item.
      ENDLOOP.

      IF lt_item_data IS NOT INITIAL.
        INSERT zdt_pord_cf_item FROM TABLE @lt_item_data.
      ENDIF.
    ENDIF.


    IF lhc_buffer=>mt_buff_btch IS NOT INITIAL.
      LOOP AT lhc_buffer=>mt_buff_btch INTO DATA(ls_istat_btch).
        IF ls_istat_btch-stats EQ 'GET' OR ls_istat_btch-stats EQ 'UPDT'.
          CALL METHOD zcl_table_clear=>clean_pord_conf_btch_dt( ).
        ENDIF.
        CLEAR : ls_istat_btch.
      ENDLOOP.

      LOOP AT lhc_buffer=>mt_buff_btch INTO DATA(ls_item_btch).
        IF ls_item_btch-stats EQ 'GET'.

          ls_btch_data = CORRESPONDING #( ls_item_btch ).
          IF ls_btch_data-userid IS INITIAL.
            ls_btch_data-userid = cl_abap_context_info=>get_user_technical_name( ).
          ENDIF.

          APPEND : ls_btch_data TO lt_btch_data.
          CLEAR : ls_btch_data.
        ENDIF.

        IF ls_item_btch-stats EQ 'UPDT'.
          ls_btch_data = CORRESPONDING #( ls_item_btch ).
          IF ls_btch_data-userid IS INITIAL.
            ls_btch_data-userid = cl_abap_context_info=>get_user_technical_name( ).
          ENDIF.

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


        ENDIF.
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
