CLASS lhc_header DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS augment_create FOR MODIFY
      IMPORTING entities FOR CREATE header.

ENDCLASS.

CLASS lhc_header IMPLEMENTATION.

  METHOD augment_create.
DATA: excel_create TYPE TABLE FOR CREATE zi_excel_header.

    excel_create = CORRESPONDING #( entities ).
    LOOP AT excel_create ASSIGNING FIELD-SYMBOL(<excel>).
      <excel>-status = 'N'.
      <excel>-StatusCriticality = '5'.
      <excel>-StatusText = 'New'.
      <excel>-%control-status = if_abap_behv=>mk-on.
      <excel>-%control-StatusCriticality = if_abap_behv=>mk-on.
      <excel>-%control-StatusText = if_abap_behv=>mk-on.
    ENDLOOP.

    MODIFY AUGMENTING ENTITIES OF zi_excel_header ENTITY Header CREATE FROM excel_create.
  ENDMETHOD.

ENDCLASS.
