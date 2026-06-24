CLASS zmm_cl_creditnotegr DEFINITION
  PUBLIC

  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    CLASS-DATA:mt_postcrkeys         TYPE TABLE FOR ACTION IMPORT zmm_materialdocumentitem~postcr,
               mt_returndeliverykeys TYPE TABLE FOR ACTION IMPORT zmm_materialdocumentitem~ReturnDelivery,
               ms_ewaybill           TYPE zzewaybill,
               mt_return             TYPE zcl_eway_integration_util=>tty_return.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZMM_CL_CREDITNOTEGR IMPLEMENTATION.
ENDCLASS.
