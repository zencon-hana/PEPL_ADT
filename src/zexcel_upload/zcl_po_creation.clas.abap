CLASS zcl_po_creation DEFINITION
  PUBLIC
  INHERITING FROM zcl_excel_process
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
*   INTERFACES if_oo_adt_classrun.
  PROTECTED SECTION.
    METHODS: perform REDEFINITION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_PO_CREATION IMPLEMENTATION.


  METHOD perform.

** Data Declaration
    DATA lt_po TYPE TABLE OF zst_po_creation.
    DATA lt_item_create  TYPE TABLE FOR CREATE  i_purchaseordertp_2\_purchaseorderitem.

** Get the Transformed data into this table
    lt_po = CORRESPONDING #( ct_excel_data ).

** Delete entries where Document Number is initial
    DELETE lt_po WHERE supplier IS INITIAL.

    " Pad supplier to 10 chars with leading zeros
    LOOP AT lt_po ASSIGNING FIELD-SYMBOL(<ls_po>).
      <ls_po>-supplier = |{ <ls_po>-supplier ALPHA = IN }|.
      <ls_po>-purchasing_group = |{ <ls_po>-purchasing_group ALPHA = IN }|.
    ENDLOOP.

** Start preparing the structure from internal table
** Group the BOM line items based on the Material
    LOOP AT lt_po INTO DATA(lg_group) GROUP BY ( supplier       = lg_group-supplier
           company_code   = lg_group-company_code
           purchasing_org = lg_group-purchasing_org ).

   DATA(lv_cid) = |PO_HDR_{ lg_group-supplier }_{ lg_group-company_code }|.

*** Call EML to Create BOM
      MODIFY ENTITIES OF i_purchaseordertp_2

        ENTITY purchaseorder

        CREATE
        SET FIELDS WITH VALUE
        #(
          (
            %cid = 'PO_HDR'

            supplier          = lg_group-supplier
            companycode       = lg_group-company_code
            purchasingorganization = lg_group-purchasing_org
            purchasinggroup   = lg_group-purchasing_group
            purchaseordertype = lg_group-document_type
*            purchaseorderdate = lv_doc_date

            %control = VALUE #(
            supplier               = cl_abap_behv=>flag_changed
            companycode            = cl_abap_behv=>flag_changed
            purchasingorganization = cl_abap_behv=>flag_changed
            purchasinggroup        = cl_abap_behv=>flag_changed
            purchaseordertype      = cl_abap_behv=>flag_changed
            )
          )
        )

        CREATE BY \_purchaseorderitem
        AUTO FILL CID
        SET FIELDS WITH VALUE
        #(
          (
            %cid_ref = 'PO_HDR' "lv_cid

            %target = VALUE #(
              FOR ls_item IN lt_po
              WHERE (
                supplier = lg_group-supplier
                 AND company_code = lg_group-company_code
              AND purchasing_org = lg_group-purchasing_org
              )

              (

                material              = ls_item-material
                plant                 = ls_item-plant
                storagelocation       = ls_item-storage_location
                orderquantity         = ls_item-order_qty
                purchaseorderquantityunit = ls_item-order_unit
                netpriceamount        = ls_item-net_price
                documentcurrency      = ls_item-currency
                accountassignmentcategory = ls_item-account_assignment_cat
                purchaseorderitem             = ls_item-item_number

                %control = VALUE #(
                material                      = cl_abap_behv=>flag_changed
                plant                         = cl_abap_behv=>flag_changed
                storagelocation               = cl_abap_behv=>flag_changed
                orderquantity                 = cl_abap_behv=>flag_changed
                purchaseorderquantityunit     = cl_abap_behv=>flag_changed
                netpriceamount                = cl_abap_behv=>flag_changed
                documentcurrency              = cl_abap_behv=>flag_changed
                accountassignmentcategory     = cl_abap_behv=>flag_changed
                purchaseorderitem             = cl_abap_behv=>flag_changed
                )
              )
            )
          )
        )

      MAPPED DATA(ls_mapped)
      FAILED DATA(ls_failed)
      REPORTED DATA(ls_reported).

*      IF ls_mapped-purchaseorder IS INITIAL.
*
*        add_message(
*          iv_type = 'E'
*          iv_rows = 'DEBUG'
*          iv_message = 'No PO created'
*        ).
*
*      ENDIF.



** IF Fail then Report
      IF ls_failed IS INITIAL.
        COMMIT ENTITIES BEGIN
          RESPONSE OF i_purchaseordertp_2
          FAILED DATA(ls_save_failed)
          REPORTED DATA(ls_save_reported).

        COMMIT ENTITIES END.
        IF ls_save_failed IS INITIAL.
** Get the Create BOM
** Bom Header Success
          LOOP AT ls_mapped-purchaseorder INTO DATA(ls_rm_po).
            add_message( iv_type = 'S' iv_rows = CONV #( lg_group-supplier ) iv_message = |Purchase Order Created Successfully : { ls_rm_po-purchaseorder }| ).
          ENDLOOP.
        ELSE.
** Bom Header Error During Commit
          LOOP AT ls_save_reported-purchaseorder INTO DATA(ls_rs_po).
            add_message( iv_type = 'E' iv_rows = CONV #( lg_group-supplier ) iv_message = ls_rs_po-%msg->if_message~get_text(  ) ).
          ENDLOOP.

** BOM Item Error During Commit
          LOOP AT ls_save_reported-purchaseorderitem INTO DATA(ls_is_po).
            add_message( iv_type = 'E' iv_rows = CONV #( lg_group-supplier ) iv_message = ls_is_po-%msg->if_message~get_text(  ) ).
          ENDLOOP.
        ENDIF.

      ELSE.
** Bom Header
        LOOP AT ls_reported-purchaseorder INTO DATA(ls_r_po).
          add_message( iv_type = 'E' iv_rows = CONV #( lg_group-supplier ) iv_message = ls_r_po-%msg->if_message~get_text(  ) ).
        ENDLOOP.

** BOM Item
        LOOP AT ls_reported-purchaseorderitem INTO DATA(ls_i_po).
          add_message( iv_type = 'E' iv_rows = CONV #( lg_group-supplier ) iv_message = ls_i_po-%msg->if_message~get_text(  ) ).
        ENDLOOP.
      ENDIF.

      CLEAR:
        ls_mapped,
        ls_failed,
        ls_reported,
        ls_save_failed,
        ls_save_reported.
    ENDLOOP.

    "Update application logs/status
    me->update_logs( ).

  ENDMETHOD.
ENDCLASS.
