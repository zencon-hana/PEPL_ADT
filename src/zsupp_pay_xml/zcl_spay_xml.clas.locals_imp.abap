*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations

CLASS lcl_nr_task DEFINITION.
  PUBLIC SECTION.
    " This interface allows the instance to be dispatched across tasks safely
    INTERFACES if_serializable_object.
    INTERFACES if_abap_parallel.

    DATA: mv_msgid TYPE string,
          mv_pmtid TYPE string.
ENDCLASS.

CLASS lcl_nr_task IMPLEMENTATION.
  METHOD if_abap_parallel~do.
    " Your RFM is executed safely here inside the parallel execution worker thread
    CALL FUNCTION 'ZFM_SPAY_XML'
      IMPORTING
        ep_msgid = me->mv_msgid
        ep_pmtid = me->mv_pmtid.
  ENDMETHOD.
ENDCLASS.
