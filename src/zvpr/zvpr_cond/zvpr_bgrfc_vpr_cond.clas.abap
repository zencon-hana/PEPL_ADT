CLASS zvpr_bgrfc_vpr_cond DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

  INTERFACES if_bgmc_operation .
    INTERFACES if_bgmc_op_single_tx_uncontr .
    INTERFACES if_serializable_object .
    DATA : gt_vpr_item TYPE STANDARD TABLE OF zz1_r_vpr_item.
    TYPES : tt_vpr_item TYPE STANDARD TABLE OF zz1_r_vpr_item.
    METHODS constructor
        IMPORTING it_item TYPE tt_vpr_item.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZVPR_BGRFC_VPR_COND IMPLEMENTATION.


METHOD constructor.
    gt_vpr_item = it_item.
  ENDMETHOD.


  METHOD if_bgmc_op_single_tx_uncontr~execute.
     LOOP AT gt_vpr_item INTO DATA(ls_item).

     ENDLOOP.
  ENDMETHOD.
ENDCLASS.
