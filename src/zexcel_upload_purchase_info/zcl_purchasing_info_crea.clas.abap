CLASS zcl_purchasing_info_crea DEFINITION
  PUBLIC
  INHERITING FROM zcl_excel_process
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
  PROTECTED SECTION.
    METHODS: perform REDEFINITION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_PURCHASING_INFO_CREA IMPLEMENTATION.


  METHOD perform.
    DATA : it_purchase TYPE TABLE OF zst_purchase_info_rec,
           wa_purchase TYPE zst_purchase_info_rec.


    it_purchase =  CORRESPONDING #( ct_excel_data ).


    DATA : lv_tabix TYPE sy-tabix.

    LOOP AT it_purchase INTO wa_purchase.

      lv_tabix = sy-tabix.

      MODIFY ENTITIES OF i_purchasinginforecordtp

      ENTITY purchasinginforecord
      CREATE
      FIELDS (
          supplier
          material
          materialgroup
          purchasinginforecorddesc
          purgdocorderquantityunit
          orderitemqtytobaseqtynmrtr
          orderitemqtytobaseqtydnmntr
          baseunit
          availabilitystartdate
          availabilityenddate
          isregularsupplier
          isendofpurposeblocked
      )

      WITH VALUE #( (

          %cid = |H{ lv_tabix }|

          %data = VALUE #(

              supplier                    = wa_purchase-supplier
              material                    = wa_purchase-material
              materialgroup               = ''
              purchasinginforecorddesc    = |INFO RECORD { wa_purchase-material }|
              purgdocorderquantityunit    = 'EA'
              orderitemqtytobaseqtynmrtr  = '1'
              orderitemqtytobaseqtydnmntr = '1'
              baseunit                    = 'EA'
              availabilitystartdate       = ''
              availabilityenddate         = ''
              isregularsupplier           = ''
              isendofpurposeblocked       = ''

          )
      ) )

      CREATE BY \_purginforecdorgplntdata

      FIELDS (
          purchasinginforecordcategory
          purchasingorganization
          plant
          ismarkedfordeletion
          purchasinggroup
          currency
          minimumpurchaseorderquantity
          standardpurchaseorderquantity
          materialplanneddeliverydurn
          unlimitedoverdeliveryisallowed
          material
          supplier
          materialgroup
          purgdocorderquantityunit
          materialpriceunitqty
          purchaseorderpriceunit
          pricevalidityenddate
          invoiceisgoodsreceiptbased
          taxcode
          taxcountry
      )

      WITH VALUE #( (

          %cid_ref = |H{ lv_tabix }|
          purchasinginforecord = space

          %target = VALUE #( (

              %cid = |ORG{ lv_tabix }|

              purchasinginforecordcategory   = wa_purchase-info_record_category
              purchasingorganization         = wa_purchase-purchasing_organization
              plant                          = wa_purchase-plant
              ismarkedfordeletion            = ''
              purchasinggroup                = wa_purchase-purchasing_group
              currency                       = wa_purchase-currency
              minimumpurchaseorderquantity   = '0'
              standardpurchaseorderquantity  = wa_purchase-standard_quantity
              materialplanneddeliverydurn    = wa_purchase-planned_delivery_time
              unlimitedoverdeliveryisallowed = ''

              material                       = wa_purchase-material
              supplier                       = wa_purchase-supplier
              materialgroup                  = ''

              purgdocorderquantityunit       = 'EA'
              materialpriceunitqty           = '1'
              purchaseorderpriceunit         = 'EA'

              pricevalidityenddate =
                |{ wa_purchase-validity_end_date DATE = ISO }T00:00:00|

              invoiceisgoodsreceiptbased =
                COND #(
                    WHEN wa_purchase-gr_based_iv = 'X'
                    THEN abap_true
                    ELSE abap_false
                )

              taxcode    = wa_purchase-tax_code
              taxcountry = 'IN'

          ) )
      ) )

      ENTITY purginforecdorgplantdata

      CREATE BY \_purginforecdprcgcndnvaldty

      FIELDS (
          conditionvalidityenddate
          conditionvaliditystartdate
          conditionapplication
          conditiontype
          material
          supplier
      )

      WITH VALUE #( (

          %cid_ref = |ORG{ lv_tabix }|
          purchasinginforecord = space

          %target = VALUE #( (

              %cid = |VAL{ lv_tabix }|

              conditionvalidityenddate =
                |{ wa_purchase-validity_end_date DATE = ISO }T00:00:00|

              conditionvaliditystartdate =
                |{ wa_purchase-validity_start_date DATE = ISO }T00:00:00|

              conditionapplication = 'M'
              conditiontype        = wa_purchase-condition_type

              material             = wa_purchase-material
              supplier             = wa_purchase-supplier

          ) )
      ) )

      ENTITY purginforecdprcgcndnvaldty

      CREATE BY \_purginforecdcndnrecord

      FIELDS (
          conditionquantity
          conditionquantityunit
          conditionapplication
          conditiontype
          conditionratevalue
          conditionratevalueunit
      )

      WITH VALUE #( (

          %cid_ref = |VAL{ lv_tabix }|
          purchasinginforecord = space

          %target = VALUE #( (

              %cid = |CON{ lv_tabix }|

              conditionquantity      = wa_purchase-standard_quantity
              conditionquantityunit  = 'EA'

              conditionapplication   = 'M'
              conditiontype          = wa_purchase-condition_type

              conditionratevalue     = wa_purchase-amount
              conditionratevalueunit = wa_purchase-currency

          ) )
      ) )

      MAPPED DATA(ls_mapped)
      FAILED DATA(ls_failed)
      REPORTED DATA(ls_reported).
        me->update_logs( ).
*      IF ls_failed IS INITIAL.
*
*        COMMIT ENTITIES BEGIN
*          RESPONSE OF i_purchasinginforecordtp
*          FAILED DATA(ls_save_failed)
*          REPORTED DATA(ls_save_reported).

*        DATA:
*          ls_pir_temp_key         TYPE STRUCTURE FOR KEY OF i_purchasinginforecordtp,
*          ls_pir_orgplnt_temp_key TYPE STRUCTURE FOR KEY OF i_purginforecdorgplntdatatp,
*          ls_pir_condval_temp_key TYPE STRUCTURE FOR KEY OF i_purginforecdprcgcndnvaldtytp,
*          ls_pirconrec_temp_key   TYPE STRUCTURE FOR KEY OF i_purginforecdcndnrecordtp.
*
*        " PIR Key
*        MOVE-CORRESPONDING ls_mapped-purchasinginforecord[ 1 ]
*                           TO ls_pir_temp_key.
*
*        CONVERT KEY OF i_purchasinginforecordtp
*          FROM ls_pir_temp_key
*          TO DATA(ls_pir_final_key).
*
*        " Org/Plant Key
*        MOVE-CORRESPONDING ls_mapped-purginforecdorgplantdata[ 1 ]
*                           TO ls_pir_orgplnt_temp_key.
*
*        CONVERT KEY OF i_purginforecdorgplntdatatp
*          FROM ls_pir_orgplnt_temp_key
*          TO DATA(ls_orgplnt_final_key).
*
*        " Condition Validity Key
*        MOVE-CORRESPONDING ls_mapped-purginforecdprcgcndnvaldty[ 1 ]
*                           TO ls_pir_condval_temp_key.
*
*        CONVERT KEY OF i_purginforecdprcgcndnvaldtytp
*          FROM ls_pir_condval_temp_key
*          TO DATA(ls_conval_final_key).
*
*        " Condition Record Key
*        MOVE-CORRESPONDING ls_mapped-purginforecdcndnrecord[ 1 ]
*                           TO ls_pirconrec_temp_key.
*
*        CONVERT KEY OF i_purginforecdcndnrecordtp
*          FROM ls_pirconrec_temp_key
*          TO DATA(ls_conrec_final_key).

*        COMMIT ENTITIES END.
*
*      ENDIF.

    ENDLOOP.


  ENDMETHOD.
ENDCLASS.
