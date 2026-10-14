FUNCTION zfm_spay_xml.
*"----------------------------------------------------------------------
*"*"Local Interface:
*"  EXPORTING
*"     VALUE(EP_MSGID) TYPE  STRING
*"     VALUE(EP_PMTID) TYPE  STRING
*"----------------------------------------------------------------------
   TYPES : ty_num TYPE c LENGTH 10.

   DATA : gv_num  TYPE n LENGTH 10,
          ge_num  TYPE cl_numberrange_runtime=>nr_number.

   TRY.
        cl_numberrange_runtime=>number_get(
          EXPORTING
*         ignore_buffer     =
          nr_range_nr       = '01'
          object            = 'ZSUP_XML'
      IMPORTING
        number            = ge_num
        returncode        = DATA(ret_code)
      ).

      ep_msgid = ge_num+10(10).

      CATCH cx_number_ranges INTO DATA(cx_num).
        DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( cx_num )->if_message~get_longtext( ).
        "handle exception
        "RAISE SHORTDUMP cx_num.
   ENDTRY.

   clear : ge_num.

   TRY.
        cl_numberrange_runtime=>number_get(
          EXPORTING
*         ignore_buffer     =
          nr_range_nr       = '02'
          object            = 'ZSUP_XML'
      IMPORTING
        number            = ge_num
        returncode        = ret_code
      ).

      ep_pmtid = ge_num+10(10).

      CATCH cx_number_ranges INTO cx_num.
        exception_message = cl_message_helper=>get_latest_t100_exception( cx_num )->if_message~get_longtext( ).
        "handle exception
        "RAISE SHORTDUMP cx_num.
    ENDTRY.

ENDFUNCTION.
