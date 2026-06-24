CLASS zcl_vpr_logic_derivation DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

** Types Declaration
    TYPES tt_records TYPE STANDARD TABLE OF zz1_c_vpr_approve WITH  KEY zprid ebeln ebelp kschl newfr.

** Method Definitions.
    METHODS fetch_sdate
      CHANGING ct_records TYPE tt_records.
    CLASS-METHODS get_instance
      RETURNING VALUE(ro_oject) TYPE REF TO zcl_vpr_logic_derivation.

** Interfaces
    INTERFACES if_sadl_exit_calc_element_read .


  PROTECTED SECTION.
  PRIVATE SECTION.

** Singleton Object
    CLASS-DATA go_vpr TYPE REF TO  zcl_vpr_logic_derivation.

ENDCLASS.



CLASS ZCL_VPR_LOGIC_DERIVATION IMPLEMENTATION.


METHOD fetch_sdate.
** Fetch all related data

    SELECT _rec~*,
           _purprc~*,
           _newcd~*
           FROM @ct_records AS _rec
           LEFT OUTER JOIN i_schedgagrmtitmcndnvaldtytp_2 AS _newcd  ON _newcd~schedulingagreement     = _rec~ebeln
                                                                     AND _newcd~schedulingagreementitem = _rec~ebelp
                                                                     AND _newcd~ConditionValidityEndDate = '99991231'
                                                                     AND _newcd~ConditionValidityStartDate = _rec~Newfr
           LEFT OUTER JOIN i_purgprcgconditionrecord      AS _purprc ON _newcd~ConditionRecord  = _purprc~conditionrecord
           INTO TABLE @DATA(lt_fin_rec).

    LOOP AT lt_fin_rec ASSIGNING FIELD-SYMBOL(<ls_fin_rec>) WHERE _rec-Newcd = abap_true  .

** If Validity End date is less than Creation Date
      IF <ls_fin_rec>-_newcd-conditionvalidityenddate <= <ls_fin_rec>-_purprc-creationdate.

        <ls_fin_rec>-_rec-sdate = <ls_fin_rec>-_newcd-conditionvalidityenddate.
        <ls_fin_rec>-_rec-newto = <ls_fin_rec>-_newcd-conditionvalidityenddate.

** If Validity End date is greater than Creation Date
      ELSE.
        <ls_fin_rec>-_rec-sdate = <ls_fin_rec>-_purprc-creationdate.
        <ls_fin_rec>-_rec-newto = <ls_fin_rec>-_newcd-ConditionValidityEndDate.
      ENDIF.
** Modify the table
      MODIFY ENTITIES OF zz1_r_vpr_item
      ENTITY vpr_item
      UPDATE FIELDS ( sdate newto newcd )
      WITH VALUE #( ( %key  = VALUE #( zprid = <ls_fin_rec>-_rec-zprid
                                       ebeln = <ls_fin_rec>-_rec-ebeln
                                       ebelp = <ls_fin_rec>-_rec-ebelp
                                       kschl = <ls_fin_rec>-_rec-kschl
                                       newfr = <ls_fin_rec>-_rec-newfr )
                      sdate = <ls_fin_rec>-_rec-sdate
                      newto = <ls_fin_rec>-_rec-newto
                      newcd = <ls_fin_rec>-_newcd-ConditionRecord
                      %control = VALUE #( sdate = if_abap_behv=>mk-on
                                          newcd = if_abap_behv=>mk-on
                                          newto = if_abap_behv=>mk-on ) ) ).

      COMMIT ENTITIES.

** Now check the Previous Condition Records and Update Sdate and Newto

      SELECT SINGLE
             _rec~*,
             _oldpurprc~*,
             _oldcd~*
             FROM zvpr_item_new AS _rec
             LEFT OUTER JOIN i_schedgagrmtitmcndnvaldtytp_2 AS _oldcd  ON _oldcd~schedulingagreement     = _rec~ebeln
                                                                       AND _oldcd~schedulingagreementitem = _rec~ebelp
                                                                       AND _oldcd~ConditionRecord = _rec~newcd

             LEFT OUTER JOIN i_purgprcgconditionrecord      AS _oldpurprc ON _oldcd~ConditionRecord                     = _oldpurprc~conditionrecord
             WHERE _rec~ebeln = @<ls_fin_rec>-_rec-Ebeln
             AND   _rec~ebelp = @<ls_fin_rec>-_rec-Ebelp
             AND   _rec~kschl = @<ls_fin_rec>-_rec-Kschl
             AND   _rec~newcd <> @abap_true
             AND   _rec~newto = '99991231'
             INTO  @DATA(ls_fin_rec).

      IF sy-subrc = 0 .

** If Validity End date is less than Creation Date
        IF ls_fin_rec-_oldcd-conditionvalidityenddate <= ls_fin_rec-_oldpurprc-creationdate.

          ls_fin_rec-_rec-sdate = ls_fin_rec-_oldcd-conditionvalidityenddate.
          ls_fin_rec-_rec-newto = ls_fin_rec-_oldcd-conditionvalidityenddate.

** If Validity End date is greater than Creation Date
        ELSE.
          ls_fin_rec-_rec-sdate = ls_fin_rec-_oldpurprc-creationdate.
          ls_fin_rec-_rec-newto = ls_fin_rec-_oldcd-ConditionValidityEndDate.
        ENDIF.
** Modify the table
        MODIFY ENTITIES OF zz1_r_vpr_item
        ENTITY vpr_item
        UPDATE FIELDS ( sdate newto )
        WITH VALUE #( ( %key  = VALUE #( zprid = ls_fin_rec-_rec-zprid
                                         ebeln = ls_fin_rec-_rec-ebeln
                                         ebelp = ls_fin_rec-_rec-ebelp
                                         kschl = ls_fin_rec-_rec-kschl
                                         newfr = ls_fin_rec-_rec-newfr )
                        sdate = ls_fin_rec-_rec-sdate
                        newto = ls_fin_rec-_rec-newto
                        %control = VALUE #( sdate = if_abap_behv=>mk-on
                                            newcd = if_abap_behv=>mk-on ) ) ).

        COMMIT ENTITIES.

      ENDIF.


    ENDLOOP.

  ENDMETHOD.


  METHOD get_instance.
** Check Instance is already Created
    IF go_vpr IS NOT BOUND.

** Initialize the Object
      go_vpr = NEW #(  ).

    ENDIF.

** Return the Object
    ro_oject = go_vpr.

  ENDMETHOD.


  METHOD if_sadl_exit_calc_element_read~calculate.
** Data Declaration
    DATA lt_records TYPE STANDARD TABLE OF zz1_c_vpr_cond_rec WITH KEY zprid ebeln ebelp kschl newfr.

** Assign the records
    lt_records = CORRESPONDING #( it_original_data ).

** fetch all the corresponding data
    fetch_sdate( CHANGING ct_records = lt_records  ).

** Return the Changed Records
    ct_calculated_data = CORRESPONDING #( lt_records ).

  ENDMETHOD.


  METHOD if_sadl_exit_calc_element_read~get_calculation_info.
    " Implementation Is Required .
  ENDMETHOD.
ENDCLASS.
