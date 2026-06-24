CLASS zcl_mat_creation DEFINITION
  PUBLIC
   INHERITING FROM zcl_excel_process
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
  PROTECTED SECTION.
   METHODS perform REDEFINITION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_MAT_CREATION IMPLEMENTATION.


 METHOD perform.
     DATA: lt_mat TYPE TABLE OF zst_mat_mast1,
          lv_cid TYPE string.

    lt_mat = CORRESPONDING #( ct_excel_data ).

    DELETE lt_mat WHERE material_code IS INITIAL.

    LOOP AT lt_mat INTO DATA(ls_mat).

    lv_cid = |MAT_{ sy-tabix }|.

      MODIFY ENTITIES OF i_producttp_2

       ENTITY Product
        CREATE
        SET FIELDS WITH VALUE #(

          (

                   %cid                 = lv_cid
                          Product = ls_mat-material_code
                          %control-Product = if_abap_behv=>mk-on
                          ProductType = ls_mat-material_type
                          %control-ProductType = if_abap_behv=>mk-on
                          BaseUnit = ls_mat-base_unit_of_measure
                          %control-BaseUnit = if_abap_behv=>mk-on
                          IndustrySector = ls_mat-industry_sector
                          %control-IndustrySector = if_abap_behv=>mk-on
                           ProductGroup         = ls_mat-material_group
                          ManufacturerNumber   = '1234'
                          ProductManufacturerNumber  = '123'
                          ManufacturerPartProfile    = '0001'
                          OwnInventoryManagedProduct = '1111'


          )

        )



*--------------------------------------------------------------------*
* PRODUCT DESCRIPTION
*--------------------------------------------------------------------*
        CREATE BY \_ProductDescription
        AUTO FILL CID
        SET FIELDS WITH VALUE #(

          (

            %cid_ref = lv_cid
            Product  = ls_mat-material_code

            %target = VALUE #(

              (

                Language           = 'E'
                ProductDescription = ls_mat-material_description

              )

            )

          )

        )

*--------------------------------------------------------------------*
* RESPONSE
*--------------------------------------------------------------------*
        MAPPED   DATA(ls_mapped)
        FAILED   DATA(ls_failed)
        REPORTED DATA(ls_reported).
  IF ls_failed IS INITIAL.

  COMMIT ENTITIES BEGIN
    RESPONSE OF i_producttp_2
    FAILED   DATA(ls_save_failed)
    REPORTED DATA(ls_save_reported).
  COMMIT ENTITIES END.

  IF ls_save_failed IS INITIAL.

    LOOP AT ls_save_reported-product INTO DATA(ls_rm_mat).

      add_message(
        iv_type    = 'S'
        iv_rows    = CONV #( ls_mat-material_code )
        iv_message = ls_rm_mat-%msg->if_message~get_text( )
      ).

    ENDLOOP.

  ELSE.

    LOOP AT ls_save_reported-product INTO DATA(ls_rs_mat).

      add_message(
        iv_type    = 'E'
        iv_rows    = CONV #( ls_mat-material_code )
        iv_message = ls_rs_mat-%msg->if_message~get_text( )
      ).

    ENDLOOP.

  ENDIF.

ELSE.

  LOOP AT ls_reported-product INTO DATA(ls_r_mat).

    add_message(
      iv_type    = 'E'
      iv_rows    = CONV #( ls_mat-material_code )
      iv_message = ls_r_mat-%msg->if_message~get_text( )
    ).

  ENDLOOP.

ENDIF.
ENDLOOP.

 ENDMETHOD.
ENDCLASS.
