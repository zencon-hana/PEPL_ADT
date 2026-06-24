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

    DATA lt_so TYPE TABLE OF zst_sale_order.
    DATA lt_item_create  TYPE TABLE FOR CREATE  i_salesordertp.

    lt_so = CORRESPONDING #( ct_excel_data ).
    DELETE lt_so WHERE sold_to_party IS INITIAL.
    SORT lt_so BY sr_no.

    LOOP AT lt_so INTO DATA(ls_so)
        GROUP BY ( sr_no = ls_so-sr_no ).


**********************************************************************
      MODIFY ENTITIES OF i_salesordertp
        ENTITY salesorder
          CREATE
              FIELDS ( salesordertype
                       salesorganization
                       distributionchannel
                       organizationdivision
                       soldtoparty )
            WITH VALUE #( ( %cid      = 'H001'
                            %data     = VALUE #( salesordertype        = ls_so-sales_doc_type
                                                 salesorganization     = ls_so-sales_organization
                                                 distributionchannel   = ls_so-distribution_channel
                                                 organizationdivision  = ls_so-division
                                                 soldtoparty           = ls_so-sold_to_party ) ) )

          CREATE BY \_partner
            FIELDS ( personnel
                     partnerfunctionforedit )
            WITH VALUE #( ( %cid_ref   = 'H001'
                            salesorder = space
                            %target    = VALUE #( ( %cid                       = 'P001'
                                                    personnel                  = '50000004'
                                                    partnerfunctionforedit     = 'ZM' ) ) ) )


          CREATE BY \_item
            FIELDS ( product
                     requestedquantity )
            WITH VALUE #( ( %cid_ref   = 'H001'
                            salesorder = space
                            %target    = VALUE #( ( %cid                       = 'I001'
                                                    product                    = ls_so-material
                                                    requestedquantity          = '10' ) ) ) )
        ENTITY salesorderitem
          CREATE BY \_itempartner
            FIELDS ( partnerfunctionforedit
                     customer )
            WITH VALUE #( ( %cid_ref       = 'I001'
                            salesorder     = space
                            salesorderitem = space
                            %target        = VALUE #( ( %cid                       = 'IP001'
                                                        partnerfunctionforedit     = 'WE'
                                                        customer                   = ls_so-ship_to_party ) ) ) )
          MAPPED   DATA(ls_mapped)
          FAILED   DATA(ls_failed)
          REPORTED DATA(ls_reported).

*      DATA: ls_so_temp_key           TYPE STRUCTURE FOR KEY OF i_salesordertp,
*            ls_so_text_temp_key      TYPE STRUCTURE FOR KEY OF I_SalesOrderItemTextTP,
*            ls_so_item_temp_key      TYPE STRUCTURE FOR KEY OF i_salesorderitemtp,
*            ls_so_item_text_temp_key TYPE STRUCTURE FOR KEY OF i_salesorderitemtexttp.

      COMMIT ENTITIES BEGIN
        RESPONSE OF i_salesordertp
          FAILED   DATA(ls_save_failed)
          REPORTED DATA(ls_save_reported).

      COMMIT ENTITIES END.


    ENDLOOP.


  ENDMETHOD.
ENDCLASS.
