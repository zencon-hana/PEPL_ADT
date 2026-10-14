CLASS zcl_mat_creation DEFINITION
  PUBLIC
  INHERITING FROM zcl_excel_process
  FINAL
  CREATE PUBLIC.
  PUBLIC SECTION.
  PROTECTED SECTION.
    METHODS perform REDEFINITION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_MAT_CREATION IMPLEMENTATION.


  METHOD perform.

    "============================================================
    " Excel data
    "============================================================

    DATA lt_mat TYPE TABLE OF zst_mat_mast.
    lt_mat = CORRESPONDING #( ct_excel_data ).
    "Remove blank material rows
    DELETE lt_mat WHERE material_code IS INITIAL.

    "============================================================
    " Work area
    "============================================================
    DATA ls_mat TYPE zst_mat_mast.

    "============================================================
    " Local structure for tax data
    "============================================================
    TYPES:
      BEGIN OF ty_tax,
        cid            TYPE string,
        category       LIKE ls_mat-tax_cat1,
        classification LIKE ls_mat-tax_classification1,
      END OF ty_tax.
    DATA lt_tax TYPE STANDARD TABLE OF ty_tax.

    "============================================================
    " Process Excel records
    "============================================================

    LOOP AT lt_mat INTO ls_mat.

      "==========================================================
      " Material Code validation
      "==========================================================

      IF ls_mat-material_code IS INITIAL.
        add_message(
          iv_type    = 'E'
          iv_rows    = 'Excel'
          iv_message = 'Material Code is mandatory'
        ).
        CONTINUE.
      ENDIF.

      "==========================================================
      " Material Type validation
      "==========================================================

      IF ls_mat-material_type IS INITIAL.
        add_message(
          iv_type    = 'E'
          iv_rows    = CONV #( ls_mat-material_code )
          iv_message = 'Material Type is mandatory'
        ).
        CONTINUE.
      ENDIF.

      "==========================================================
      " Base Unit validation
      "==========================================================

      IF ls_mat-base_unit_of_measure IS INITIAL.
        add_message(
          iv_type    = 'E'
          iv_rows    = CONV #( ls_mat-material_code )
          iv_message = 'Base Unit of Measure is mandatory'
        ).
        CONTINUE.
      ENDIF.

      "==========================================================
      " Sales Organization validation
      "==========================================================

      IF ls_mat-sales_org IS INITIAL.
        add_message(
          iv_type    = 'E'
          iv_rows    = CONV #( ls_mat-material_code )
          iv_message = 'Sales Organization is mandatory'
        ).
        CONTINUE.
      ENDIF.

      "==========================================================
      " Distribution Channel validation
      "==========================================================

      IF ls_mat-distribution_channel IS INITIAL.
        add_message(
          iv_type    = 'E'
          iv_rows    = CONV #( ls_mat-material_code )
          iv_message = 'Distribution Channel is mandatory'
        ).
        CONTINUE.
      ENDIF.

      "==========================================================
      " Plant validation
      "==========================================================

      IF ls_mat-plant IS INITIAL.
        add_message(
          iv_type    = 'E'
          iv_rows    = CONV #( ls_mat-material_code )
          iv_message = 'Plant is mandatory'
        ).
        CONTINUE.
      ENDIF.

      "==========================================================
      " Tax Classification validation
      "
      " IMPORTANT:
      "
      " ProductSalesTaxCategory is a KEY field.
      "
      " Therefore:
      "
      " Category blank
      "     -> do not create tax record
      "
      " Category filled + Classification blank
      "     -> error
      "
      " Category filled + Classification filled
      "     -> create tax record
      "==========================================================

      CLEAR lt_tax.

      "==========================================================
      " TAX CATEGORY 1
      "==========================================================

      IF ls_mat-tax_cat1 IS NOT INITIAL.
        IF ls_mat-tax_classification1 IS INITIAL.
          add_message(
            iv_type    = 'E'
            iv_rows    = CONV #( ls_mat-material_code )
            iv_message =
              |Tax Classification 1 is missing for Tax Category { ls_mat-tax_cat1 }|
          ).
          CONTINUE.
        ENDIF.

        APPEND VALUE #(
          cid = 'MAT_TAX_1'
          category = ls_mat-tax_cat1
          classification = ls_mat-tax_classification1
        ) TO lt_tax.
      ENDIF.

      "==========================================================
      " TAX CATEGORY 2
      "==========================================================

      IF ls_mat-tax_cat2 IS NOT INITIAL.
        IF ls_mat-tax_classification2 IS INITIAL.
          add_message(
            iv_type    = 'E'
            iv_rows    = CONV #( ls_mat-material_code )
            iv_message =
              |Tax Classification 2 is missing for Tax Category { ls_mat-tax_cat2 }|
          ).
          CONTINUE.
        ENDIF.

        "Prevent duplicate tax category
        IF ls_mat-tax_cat2 = ls_mat-tax_cat1.
          add_message(
            iv_type    = 'E'
            iv_rows    = CONV #( ls_mat-material_code )
            iv_message =
              |Duplicate Tax Category { ls_mat-tax_cat2 } maintained|
          ).
          CONTINUE.
        ENDIF.

        APPEND VALUE #(
          cid = 'MAT_TAX_2'
          category = ls_mat-tax_cat2
          classification = ls_mat-tax_classification2
        ) TO lt_tax.
      ENDIF.

      "==========================================================
      " CREATE PRODUCT AND DEPENDENT ENTITIES
      "==========================================================

      MODIFY ENTITIES OF i_producttp_2
        "========================================================
        " PRODUCT
        "========================================================
        ENTITY product
        CREATE FIELDS (
          product
          industrysector
          producttype
          baseunit
          productgroup
          grossweight
          netweight
          weightunit
          productoldid
          itemcategorygroup
        )
        WITH VALUE #(
          (
            %cid = 'MAT_HDR'
            product = ls_mat-material_code
            industrysector = ls_mat-industry_sector
            producttype = ls_mat-material_type
            baseunit = ls_mat-base_unit_of_measure
            productgroup = ls_mat-material_group
            grossweight = ls_mat-gross_weight
            netweight = ls_mat-net_weight
            weightunit = ls_mat-weight_unit
            productoldid = ls_mat-old_material_number
            itemcategorygroup = ls_mat-item_category_group
          )
        )

        "========================================================
        " PRODUCT DESCRIPTION
        "========================================================

        CREATE BY \_productdescription
        FIELDS (
          language
          productdescription
        )
        WITH VALUE #(
          (
            %cid_ref = 'MAT_HDR'
            product = ls_mat-material_code
            %target = VALUE #(
              (
                %cid = 'MAT_DESC'
                product = ls_mat-material_code
                language = 'E'
                productdescription = ls_mat-material_description
              )
            )
          )
        )

        "========================================================
        " PRODUCT SALES DELIVERY
        "========================================================

        CREATE BY \_productsalesdelivery
        FIELDS (
          productsalesorg
          productdistributionchnl
          itemcategorygroup
        )
        WITH VALUE #(
          (
            %cid_ref = 'MAT_HDR'
            product = ls_mat-material_code
            %target = VALUE #(
              (
                %cid = 'MAT_SALES'
                product = ls_mat-material_code
                productsalesorg = ls_mat-sales_org
                productdistributionchnl = ls_mat-distribution_channel
                itemcategorygroup = ls_mat-item_category_group
              )
            )
          )
        )

        "========================================================
        " PRODUCT PLANT
        "========================================================

        CREATE BY \_productplant
        FIELDS (
          plant
          profitcenter
          serialnumberprofile
        )
        WITH VALUE #(
          (
            %cid_ref = 'MAT_HDR'
            product = ls_mat-material_code
            %target = VALUE #(
              (
                %cid = 'MAT_PLANT'
                product = ls_mat-material_code
                plant = ls_mat-plant
                profitcenter = ls_mat-profit_center
              )
            )
          )
        )

        "========================================================
        " PRODUCT VALUATION
        "========================================================

        CREATE BY \_productvaluation
        FIELDS (
          valuationarea
          valuationtype
          valuationclass
          movingaverageprice
          standardprice
        )
        WITH VALUE #(
          (
            %cid_ref = 'MAT_HDR'
            product = ls_mat-material_code
            %target = VALUE #(
              (
                %cid = 'MAT_VAL'
                product = ls_mat-material_code
                valuationarea = ls_mat-plant
                valuationtype = ''
                valuationclass = ls_mat-valuation_class
                movingaverageprice = ls_mat-moving_avg_price
                standardprice = ls_mat-standard_price
              )
            )
          )
        )

        ENTITY productsalesdelivery
        CREATE BY \_prodsalesdeliverysalestax
        FROM VALUE #(
          (
            %cid_ref = 'MAT_SALES'
            product = ls_mat-material_code
            productsalesorg = ls_mat-sales_org
            productdistributionchnl = ls_mat-distribution_channel
            %target = VALUE #(
              FOR ls_tax IN lt_tax
              (
                %cid = ls_tax-cid
                product = ls_mat-material_code
                productsalesorg = ls_mat-sales_org
                productdistributionchnl = ls_mat-distribution_channel
                country = 'IN'
                productsalestaxcategory = ls_tax-category
                producttaxclassification = ls_tax-classification
              )
            )
          )
        )

        MAPPED DATA(ls_mapped)
        FAILED DATA(ls_failed)
        REPORTED DATA(ls_reported).

      "==========================================================
      " FAILED - PRODUCT
      "==========================================================

      LOOP AT ls_failed-product INTO DATA(ls_failed_product).
        add_message(
          iv_type    = 'E'
          iv_rows    = CONV #( ls_mat-material_code )
          iv_message = 'Product creation failed'
        ).

      ENDLOOP.

      "==========================================================
      " REPORTED - PRODUCT
      "==========================================================

      LOOP AT ls_reported-product INTO DATA(ls_reported_product).

        IF ls_reported_product-%msg IS BOUND.
          add_message(
            iv_type    = 'E'
            iv_rows    = CONV #( ls_mat-material_code )
            iv_message =
              ls_reported_product-%msg->if_message~get_text( )
          ).
        ENDIF.
      ENDLOOP.

      "==========================================================
      " REPORTED - PRODUCT DESCRIPTION
      "==========================================================

      LOOP AT ls_reported-productdescription INTO DATA(ls_reported_description).

        IF ls_reported_description-%msg IS BOUND.
          add_message(
            iv_type    = 'E'
            iv_rows    = CONV #( ls_mat-material_code )
            iv_message =
              ls_reported_description-%msg->if_message~get_text( )
          ).
        ENDIF.
      ENDLOOP.

      "==========================================================
      " REPORTED - SALES DELIVERY
      "==========================================================

      LOOP AT ls_reported-productsalesdelivery INTO DATA(ls_reported_sales).

        IF ls_reported_sales-%msg IS BOUND.
          add_message(
            iv_type    = 'E'
            iv_rows    = CONV #( ls_mat-material_code )
            iv_message =
              ls_reported_sales-%msg->if_message~get_text( )
          ).
        ENDIF.
      ENDLOOP.

      "==========================================================
      " REPORTED - SALES TAX
      "==========================================================

      LOOP AT ls_reported-productsalesdeliverysalestax INTO DATA(ls_reported_tax).

        IF ls_reported_tax-%msg IS BOUND.
          add_message(
            iv_type    = 'E'
            iv_rows    = CONV #( ls_mat-material_code )
            iv_message =
              ls_reported_tax-%msg->if_message~get_text( )
          ).
        ENDIF.
      ENDLOOP.

      "==========================================================
      " REPORTED - PRODUCT PLANT
      "==========================================================

      LOOP AT ls_reported-productplant INTO DATA(ls_reported_plant).
        IF ls_reported_plant-%msg IS BOUND.
          add_message(
            iv_type    = 'E'
            iv_rows    = CONV #( ls_mat-material_code )
            iv_message =
              ls_reported_plant-%msg->if_message~get_text( )
          ).
        ENDIF.
      ENDLOOP.

      "==========================================================
      " REPORTED - PRODUCT VALUATION
      "==========================================================

      LOOP AT ls_reported-productvaluation INTO DATA(ls_reported_valuation).

        IF ls_reported_valuation-%msg IS BOUND.
          add_message(
            iv_type    = 'E'
            iv_rows    = CONV #( ls_mat-material_code )
            iv_message =
              ls_reported_valuation-%msg->if_message~get_text( )
          ).
        ENDIF.
      ENDLOOP.

      "==========================================================
      " COMMIT
      "==========================================================

      COMMIT ENTITIES BEGIN
        RESPONSE OF i_producttp_2
        FAILED DATA(ls_save_failed)
        REPORTED DATA(ls_save_reported).
      COMMIT ENTITIES END.

      "==========================================================
      " COMMIT - REPORTED PRODUCT
      "==========================================================

      LOOP AT ls_save_reported-product INTO DATA(ls_save_product).

        IF ls_save_product-%msg IS BOUND.
          add_message(
            iv_type    = 'E'
            iv_rows    = CONV #( ls_mat-material_code )
            iv_message =
              ls_save_product-%msg->if_message~get_text( )
          ).
        ENDIF.
      ENDLOOP.

      "==========================================================
      " COMMIT - ALL REPORTED MESSAGES
      "==========================================================

      LOOP AT ls_save_reported-productsalesdeliverysalestax INTO DATA(ls_save_tax).

        IF ls_save_tax-%msg IS BOUND.
          add_message(
            iv_type    = 'W'
            iv_rows    = CONV #( ls_mat-material_code )
            iv_message = 'Material created successfully'
          ).
        ENDIF.

        IF ls_save_tax-%msg IS BOUND.
          add_message(
            iv_type    = 'E'
            iv_rows    = CONV #( ls_mat-material_code )
            iv_message = ls_save_tax-%msg->if_message~get_text( )
          ).
        ENDIF.
      ENDLOOP.

      LOOP AT ls_save_reported-productsalesdelivery INTO DATA(ls_save_sales).

        IF ls_save_sales-%msg IS BOUND.
          add_message(
            iv_type    = 'E'
            iv_rows    = CONV #( ls_mat-material_code )
            iv_message =
              ls_save_sales-%msg->if_message~get_text( )
          ).
        ENDIF.
      ENDLOOP.

      LOOP AT ls_save_reported-productplant INTO DATA(ls_save_plant).

        IF ls_save_plant-%msg IS BOUND.
          add_message(
            iv_type    = 'E'
            iv_rows    = CONV #( ls_mat-material_code )
            iv_message =
              ls_save_plant-%msg->if_message~get_text( )
          ).
        ENDIF.
      ENDLOOP.

      LOOP AT ls_save_reported-productvaluation INTO DATA(ls_save_valuation).

        IF ls_save_valuation-%msg IS BOUND.
          add_message(
            iv_type    = 'E'
            iv_rows    = CONV #( ls_mat-material_code )
            iv_message = ls_save_valuation-%msg->if_message~get_text( )
          ).
        ENDIF.
      ENDLOOP.

      "==========================================================
      " SUCCESS
      "==========================================================

      IF ls_failed-product IS INITIAL AND ls_save_failed-product IS INITIAL.
        add_message(
          iv_type    = 'S'
          iv_rows    = CONV #( ls_mat-material_code )
          iv_message = 'Material created successfully'
        ).
      ENDIF.
    ENDLOOP.

    update_logs( ).

  ENDMETHOD.
ENDCLASS.
