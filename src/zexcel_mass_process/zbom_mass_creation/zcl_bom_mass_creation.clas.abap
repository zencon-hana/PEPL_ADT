CLASS zcl_bom_mass_creation DEFINITION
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



CLASS ZCL_BOM_MASS_CREATION IMPLEMENTATION.


  METHOD perform.
** Data Declaration
    DATA lt_bom TYPE TABLE OF zst_bom_mass_creation.
    DATA lt_item_create  TYPE TABLE FOR CREATE  i_billofmaterialtp_2\_billofmaterialitem.

** Get the Transformed data into this table
    lt_bom = CORRESPONDING #( ct_excel_data ).

** Delete entries where Document Number is initial
    DELETE lt_bom WHERE material IS INITIAL.

** Start preparing the structure from internal table
** Group the BOM line items based on the Material
    LOOP AT lt_bom INTO DATA(lg_group) GROUP BY ( material = lg_group-material ).
**Convert Date
      CONCATENATE lg_group-valid_from+4(4) lg_group-valid_from+2(2) lg_group-valid_from(2) INTO DATA(lv_new_date).


*** Call EML to Create BOM
      MODIFY ENTITIES OF i_billofmaterialtp_2
          ENTITY billofmaterial
            CREATE
              SET FIELDS WITH VALUE
                #( ( %cid       = 'TEST_HDR'
                     material   =  lg_group-material
                     BOMHeaderQuantityInBaseUnit = lg_group-base_quantity
                     billofmaterialvariantusage = '1'
                     plant = lg_group-plant
                     headervaliditystartdate = lv_new_date
                     headervalidityenddate   = '99991231'
                 ) )
             CREATE BY \_billofmaterialitem
                AUTO FILL CID
                  SET FIELDS WITH VALUE
                    #( (  %cid_ref  = 'TEST_HDR'
                          billofmaterialcategory    = 'M'
                          billofmaterialvariant     = '01'
                          material                  = lg_group-material
                          plant                     = lg_group-plant
                          %target = VALUE #( FOR ls_item IN lt_bom WHERE ( material = lg_group-material )
                                            (  billofmaterialitemcategory = ls_item-item_category
                                               billofmaterialitemquantity = ls_item-component_base_qty
                                               billofmaterialcomponent    = ls_item-bom_component
                                               isproductionrelevant       = abap_true
                                               BOMItemIsCostingRelevant   = ls_item-indicator_for_costing
                                               validitystartdate          = lv_new_date
                                                 )  ) ) )

              MAPPED DATA(ls_mapped)
              FAILED DATA(ls_failed)
              REPORTED DATA(ls_reported).


** IF Fail then Report
      IF ls_failed IS INITIAL.
        COMMIT ENTITIES BEGIN
          RESPONSE OF i_billofmaterialtp_2
            FAILED   DATA(ls_save_failed)
            REPORTED DATA(ls_save_reported).

        COMMIT ENTITIES END.
        IF ls_save_failed IS INITIAL.
** Get the Create BOM
** Bom Header Success
          LOOP AT ls_save_reported-billofmaterial INTO DATA(ls_rm_bom).
            add_message( iv_type = 'S' iv_rows = CONV #( lg_group-material ) iv_message = ls_rm_bom-%msg->if_message~get_text(  ) ).
          ENDLOOP.
        ELSE.
** Bom Header Error During Commit
          LOOP AT ls_save_reported-billofmaterial INTO DATA(ls_rs_bom).
            add_message( iv_type = 'E' iv_rows = CONV #( lg_group-material ) iv_message = ls_rs_bom-%msg->if_message~get_text(  ) ).
          ENDLOOP.

** BOM Item Error During Commit
          LOOP AT ls_save_reported-billofmaterialitem INTO DATA(ls_is_bom).
            add_message( iv_type = 'E' iv_rows = CONV #( lg_group-material ) iv_message = ls_is_bom-%msg->if_message~get_text(  ) ).
          ENDLOOP.
        ENDIF.

      ELSE.
** Bom Header
        LOOP AT ls_reported-billofmaterial INTO DATA(ls_r_bom).
          add_message( iv_type = 'E' iv_rows = CONV #( lg_group-material ) iv_message = ls_r_bom-%msg->if_message~get_text(  ) ).
        ENDLOOP.

** BOM Item
        LOOP AT ls_reported-billofmaterialitem INTO DATA(ls_i_bom).
          add_message( iv_type = 'E' iv_rows = CONV #( lg_group-material ) iv_message = ls_i_bom-%msg->if_message~get_text(  ) ).
        ENDLOOP.
      ENDIF.

** Clear the object
      CLEAR : ls_mapped, ls_failed,ls_reported, ls_save_failed,ls_save_reported.
    ENDLOOP.



  ENDMETHOD.
ENDCLASS.
