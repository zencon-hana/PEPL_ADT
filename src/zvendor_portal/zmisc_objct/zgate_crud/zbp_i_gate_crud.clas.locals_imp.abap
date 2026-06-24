CLASS lhc_ZI_GATE_CRUD DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zi_gate_crud RESULT result.

    METHODS AdditionalSave FOR MODIFY
      IMPORTING keys FOR ACTION zi_gate_crud~AdditionalSave.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR ZI_GATE_CRUD RESULT result.

ENDCLASS.

CLASS lhc_ZI_GATE_CRUD IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD AdditionalSave.
  ENDMETHOD.

  METHOD get_global_authorizations.
  ENDMETHOD.

ENDCLASS.

CLASS lsc_ZI_GATE_CRUD DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.
    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_ZI_GATE_CRUD IMPLEMENTATION.

  METHOD cleanup_finalize.
  ENDMETHOD.

ENDCLASS.
