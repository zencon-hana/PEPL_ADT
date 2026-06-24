CLASS lhc_ZI_PORD_USER DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zi_pord_user RESULT result.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR zi_pord_user RESULT result.

    METHODS AdditionalSave FOR MODIFY
      IMPORTING keys FOR ACTION zi_pord_user~AdditionalSave.

ENDCLASS.

CLASS lhc_ZI_PORD_USER IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD AdditionalSave.
  ENDMETHOD.

ENDCLASS.
