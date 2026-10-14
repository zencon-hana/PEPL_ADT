CLASS zcl_so_creation DEFINITION
  PUBLIC
    INHERITING FROM zcl_excel_process
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

  PROTECTED SECTION.

    METHODS: perform REDEFINITION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_SO_CREATION IMPLEMENTATION.


  METHOD perform.

   DATA: lt_so TYPE TABLE OF zst_sale_order.

*--------------------------------------------------------------------*
* Excel Data
*--------------------------------------------------------------------*
    lt_so = CORRESPONDING #( ct_excel_data ).

    DELETE lt_so WHERE sold_to_party IS INITIAL.

    SORT lt_so BY sr_no.

*--------------------------------------------------------------------*
* Create SO Header Per SR_NO
*--------------------------------------------------------------------*
    LOOP AT lt_so INTO DATA(ls_header)
         GROUP BY ( sr_no = ls_header-sr_no )
         ASSIGNING FIELD-SYMBOL(<lt_group>).
      DATA(lv_hdr_cid) = |H_{ ls_header-sr_no }_{ sy-tabix }|.

*--------------------------------------------------------------------*
* Build Item Table
*--------------------------------------------------------------------*
      DATA:
        lt_item_target TYPE TABLE FOR CREATE i_salesordertp.

      DATA lv_item_no TYPE i.

      CLEAR lv_item_no.

*

*--------------------------------------------------------------------*
* Create Sales Order
*--------------------------------------------------------------------*
      MODIFY ENTITIES OF i_salesordertp

      ENTITY salesorder

      CREATE
      FIELDS (
        salesordertype
        salesorganization
        distributionchannel
        organizationdivision
        soldtoparty
        purchaseorderbycustomer
      )

      WITH VALUE #(

        (
          %cid = lv_hdr_cid

          salesordertype          = ls_header-sales_doc_type
          salesorganization       = ls_header-sales_organization
          distributionchannel     = ls_header-distribution_channel
          organizationdivision    = ls_header-division
          soldtoparty             = ls_header-sold_to_party
          purchaseorderbycustomer = ls_header-po_number
        )

      )

        CREATE BY \_item
      FIELDS ( product
               requestedquantity )
      WITH VALUE #( ( %cid_ref   = 'H001'
                      salesorder = space
                      %target    = VALUE #( ( %cid                       = 'I001'
                                              product                    = Ls_header-MATERIAL
                                              requestedquantity          = Ls_header-target_quantity ) ) ) )

*--------------------------------------------------------------------*
* Create Items
 ENTITY salesorderitem
     CREATE BY \_itemtext
       FIELDS ( languageforedit
                longtextidforedit
                longtext )
       WITH VALUE #( ( %cid_ref       = 'I001'
                       salesorder     = space
                       salesorderitem = space
                       %target        = VALUE #( ( %cid              = 'IT001'
                                                   languageforedit   = 'E'
                                                   longtextidforedit = 'TX03'
                                                   longtext          = Ls_header-material_sales_text ) ) ) )

*--------------------------------------------------------------------*
* Ship To Partner
*--------------------------------------------------------------------*


      MAPPED   DATA(ls_mapped)
      FAILED   DATA(ls_failed)
      REPORTED DATA(ls_reported).



DATA: ls_so_temp_key              TYPE STRUCTURE FOR KEY OF i_salesordertp,

      ls_so_item_temp_key         TYPE STRUCTURE FOR KEY OF i_salesorderitemtp,
      ls_so_item_text_temp_key    TYPE STRUCTURE FOR KEY OF i_salesorderitemtexttp.

COMMIT ENTITIES BEGIN
  RESPONSE OF i_salesordertp
    FAILED   DATA(ls_save_failed)
    REPORTED DATA(ls_save_reported).

CONVERT KEY OF i_salesordertp FROM ls_so_temp_key TO DATA(ls_so_final_key).


MOVE-CORRESPONDING ls_mapped-salesorderitem[ 1 ] to ls_so_item_temp_key.
CONVERT KEY OF i_salesorderitemtp FROM ls_so_item_temp_key TO DATA(ls_so_item_final_key).

MOVE-CORRESPONDING ls_mapped-salesorderitemtext[ 1 ] to ls_so_item_text_temp_key.
CONVERT KEY OF i_salesorderitemtexttp FROM ls_so_item_text_temp_key TO DATA(ls_so_item_text_final_key).

COMMIT ENTITIES END.
*--------------------------------------------------------------------*
* EML Errors
*--------------------------------------------------------------------*



      IF ls_failed IS NOT INITIAL.

        LOOP AT ls_reported-salesorder INTO DATA(ls_error).

          add_message(
            iv_type    = 'E'
            iv_rows    = CONV #( ls_header-sr_no )
            iv_message = ls_error-%msg->if_message~get_text( )
          ).

        ENDLOOP.

        CONTINUE.

      ENDIF.

*--------------------------------------------------------------------*
* Commit
*--------------------------------------------------------------------*


*--------------------------------------------------------------------*
* Success
*--------------------------------------------------------------------*
      IF ls_save_failed IS INITIAL.

        READ TABLE ls_mapped-salesorder
             INTO DATA(ls_created_so)
             INDEX 1.

        IF sy-subrc = 0.

          add_message(
            iv_type    = 'S'
            iv_rows    = CONV #( ls_header-sr_no )
            iv_message = |Sales Order { ls_created_so-salesorder } Created Successfully|
          ).

        ENDIF.

      ELSE.

        LOOP AT ls_save_reported-salesorder
             INTO DATA(ls_commit_error).

          add_message(
            iv_type    = 'E'
            iv_rows    = CONV #( ls_header-sr_no )
            iv_message = ls_commit_error-%msg->if_message~get_text( )
          ).

        ENDLOOP.

      ENDIF.

    endloop.
    endmethod.
ENDCLASS.
