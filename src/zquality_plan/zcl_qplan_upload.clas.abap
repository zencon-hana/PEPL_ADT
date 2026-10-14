CLASS zcl_qplan_upload DEFINITION
  PUBLIC
  INHERITING FROM zcl_excel_process

  FINAL CREATE PUBLIC.

  PUBLIC SECTION.

  PROTECTED SECTION.

  METHODS: perform REDEFINITION.

  PRIVATE SECTION.

ENDCLASS.



CLASS ZCL_QPLAN_UPLOAD IMPLEMENTATION.


METHOD perform.
DATA lt_quality TYPE TABLE OF zst_quality_plan .

lt_quality = CORRESPONDING #( ct_excel_data ).

  LOOP AT lt_quality INTO DATA(ls_quality)
       GROUP BY (
         group_id      = ls_quality-group_id
         group_counter = ls_quality-group_counter
         plant         = ls_quality-plant ).

    MODIFY ENTITIES OF i_inspectionplantp_2
      ENTITY InspectionPlan
      CREATE
      FROM VALUE #(
        (
          %cid = |INP{ sy-tabix }|
          InspectionPlanGroup = ls_quality-group_id

          %control-InspectionPlan      = if_abap_behv=>mk-on
          %control-InspectionPlanGroup = if_abap_behv=>mk-on
        )
      )

      CREATE BY \_inspplanversion
      FROM VALUE #(
        (
          %cid_ref = |INP{ sy-tabix }|
          %target = VALUE #(
            (
              %cid = |INPV{ sy-tabix }|

              billofoperationsstatus = ls_quality-overall_status
              billofoperationsusage  = ls_quality-usage1
              billofoperationsdesc   = ls_quality-description
              plant                  = ls_quality-plant
              MinimumLotSizeQuantity = ls_quality-lot_size_from
              MaximumLotSizeQuantity = ls_quality-lot_size_to
              billofoperationsunit   = ls_quality-uom

              %control-billofoperationsstatus = if_abap_behv=>mk-on
              %control-billofoperationsusage  = if_abap_behv=>mk-on
              %control-billofoperationsdesc   = if_abap_behv=>mk-on
              %control-plant                  = if_abap_behv=>mk-on
              %control-MinimumLotSizeQuantity = if_abap_behv=>mk-on
              %control-MaximumLotSizeQuantity = if_abap_behv=>mk-on
              %control-billofoperationsunit   = if_abap_behv=>mk-on
            )
          )
        )
      )
      FAILED   DATA(lt_failed)
      REPORTED DATA(lt_reported)
      MAPPED   DATA(lt_mapped).

  ENDLOOP.

ENDMETHOD.
ENDCLASS.
