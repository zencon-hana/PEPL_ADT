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

LOOP AT lt_quality INTO DATA(ls_quality)
      GROUP BY (
        plant  = ls_quality-plant
      ).

      MODIFY ENTITIES OF I_InspectionPlanTP_2
ENTITY InspectionPlan
CREATE
  FROM VALUE #(
                (
                  %cid = 'INP1'
                  %control-InspectionPlan = if_abap_behv=>mk-on
                  %control-InspectionPlanGroup = if_abap_behv=>mk-on
                )
              )
CREATE BY \_inspplanversion
  FROM VALUE #(
                (
                  %cid_ref = 'INP1'
                  %target = VALUE #(
                  (
                   %cid = 'INPV1'
                   billofoperationsstatus = '4'
                   billofoperationsusage = '5'
                   billofoperationsdesc = 'Demo Inspection Plan'
                   plant = '0001'
                   minimumlotsizequantity = 0
                   maximumlotsizequantity = 999
                   billofoperationsunit = 'EA'
                   %control-billofoperationsstatus = if_abap_behv=>mk-on
                   %control-billofoperationsusage = if_abap_behv=>mk-on
                   %control-billofoperationsdesc = if_abap_behv=>mk-on
                   %control-plant = if_abap_behv=>mk-on
                   %control-minimumlotsizequantity = if_abap_behv=>mk-on
                   %control-maximumlotsizequantity = if_abap_behv=>mk-on
                   %control-billofoperationsunit = if_abap_behv=>mk-on
                  )
                 )
                )
              ) REPORTED DATA(reported)
                FAILED DATA(failed)
                MAPPED DATA(mapped).
ENDLOOP.

ENDMETHOD.
ENDCLASS.
