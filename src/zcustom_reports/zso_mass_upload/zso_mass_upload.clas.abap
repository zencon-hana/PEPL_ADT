CLASS zso_mass_upload DEFINITION
 PUBLIC
  INHERITING FROM zcl_excel_process
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

** Redefine Start Process
*    meTHODS start_process REDEFINITION.
  PROTECTED SECTION.
** Start Process
    METHODS: perform REDEFINITION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZSO_MASS_UPLOAD IMPLEMENTATION.


METHOD perform.

  DATA : lt_so TYPE TABLE OF zst_so_mass_creation.

*--------------------------------------------------------------------*
* Excel Data
*--------------------------------------------------------------------*
  lt_so = CORRESPONDING #( ct_excel_data ).

  DELETE lt_so WHERE customer IS INITIAL.

*--------------------------------------------------------------------*
* Group By Header
*--------------------------------------------------------------------*
  LOOP AT lt_so INTO DATA(ls_group)
       GROUP BY (

          customer            = ls_group-customer
          salesorganization   = ls_group-salesorganization
          distributionchannel = ls_group-distributionchannel
          division            = ls_group-division
          purchase_order_no   = ls_group-purchase_order_no

       ).

*--------------------------------------------------------------------*
* Create Sales Order
*--------------------------------------------------------------------*
    MODIFY ENTITIES OF i_salesordertp

      ENTITY salesorder

*--------------------------------------------------------------------*
* Header
*--------------------------------------------------------------------*
      CREATE
      FIELDS (

          salesordertype
          salesorganization
          distributionchannel
          organizationdivision
          soldtoparty
          purchaseorderbycustomer

      )

      WITH VALUE #( (

          %cid = |H{ sy-tabix }|

          %data = VALUE #(

              salesordertype          = 'TA'
              salesorganization       = ls_group-salesorganization
              distributionchannel     = ls_group-distributionchannel
              organizationdivision    = ls_group-division
              soldtoparty             = ls_group-customer
              purchaseorderbycustomer = ls_group-purchase_order_no

          )

      ) )

*--------------------------------------------------------------------*
* Item
*--------------------------------------------------------------------*
      CREATE BY \_item

      FIELDS (

          product
          requestedquantity

      )

      WITH VALUE #( (

          %cid_ref  = |H{ sy-tabix }|
          salesorder = space

          %target = VALUE #(

*----------------------------------------------------------------*
* Multiple Items
*----------------------------------------------------------------*
            FOR ls_item IN GROUP ls_group

            (

              %cid = |I{ sy-tabix }|

              product           = ls_item-material
              requestedquantity = CONV kwmeng( ls_item-quantity )

            )

          )

      ) )

*--------------------------------------------------------------------*
* Response
*--------------------------------------------------------------------*
      MAPPED   DATA(ls_mapped)
      FAILED   DATA(ls_failed)
      REPORTED DATA(ls_reported).

*--------------------------------------------------------------------*
* Error
*--------------------------------------------------------------------*
    IF ls_failed IS NOT INITIAL.

      LOOP AT ls_reported-salesorder INTO DATA(ls_error).

        add_message(

            iv_type    = 'E'
           iv_rows = CONV char5( ls_group-customer )
            iv_message = ls_error-%msg->if_message~get_text( )

        ).

      ENDLOOP.

      CONTINUE.

    ENDIF.

*--------------------------------------------------------------------*
* Commit
*--------------------------------------------------------------------*
    COMMIT ENTITIES BEGIN

      RESPONSE OF i_salesordertp

      FAILED   DATA(ls_commit_failed)
      REPORTED DATA(ls_commit_reported).

*--------------------------------------------------------------------*
* Get SO Number
*--------------------------------------------------------------------*
      DATA ls_temp_key TYPE STRUCTURE FOR KEY OF i_salesordertp.

      MOVE-CORRESPONDING ls_mapped-salesorder[ 1 ]
      TO ls_temp_key.

      CONVERT KEY OF i_salesordertp
      FROM ls_temp_key
      TO DATA(ls_final_key).

    COMMIT ENTITIES END.

*--------------------------------------------------------------------*
* Success
*--------------------------------------------------------------------*
    IF ls_commit_failed IS INITIAL.

      add_message(

          iv_type    = 'S'
          iv_rows = CONV char5( ls_group-customer )
          iv_message = |Sales Order Created : { ls_final_key-salesorder }|

      ).

*--------------------------------------------------------------------*
* Commit Error
*--------------------------------------------------------------------*
    ELSE.

      LOOP AT ls_commit_reported-salesorder INTO DATA(ls_commit_error).

        add_message(

            iv_type    = 'E'
          iv_rows = CONV char5( ls_group-customer )
            iv_message = ls_commit_error-%msg->if_message~get_text( )

        ).

      ENDLOOP.

    ENDIF.

*--------------------------------------------------------------------*
* Clear
*--------------------------------------------------------------------*
    CLEAR :

      ls_mapped,
      ls_failed,
      ls_reported,
      ls_commit_failed,
      ls_commit_reported.

  ENDLOOP.

ENDMETHOD.
ENDCLASS.
