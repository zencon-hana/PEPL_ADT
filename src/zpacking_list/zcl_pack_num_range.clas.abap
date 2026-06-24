CLASS zcl_pack_num_range DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
  TYPES : ty_num TYPE c LENGTH 10.
    CLASS-DATA : gv_num  TYPE n LENGTH 10,
                 ge_num  TYPE cl_numberrange_runtime=>nr_number.

    class-METHODS : get_pack_list RETURNING VALUE(rt_num) TYPE ty_num.

  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_PACK_NUM_RANGE IMPLEMENTATION.


  METHOD get_pack_list.
 TRY.
        cl_numberrange_runtime=>number_get(
          EXPORTING
*         ignore_buffer     =
          nr_range_nr       = '01'
          object            = 'ZNM_PACKLT'
      IMPORTING
        number            = ge_num
        returncode        = DATA(ret_code)
      ).

      rt_num = ge_num+10(10).

      CATCH cx_number_ranges INTO DATA(cx_num).
        "handle exception
        RAISE SHORTDUMP cx_num.
    ENDTRY.
  ENDMETHOD.
ENDCLASS.
