CLASS zcl_vpr_update_conition DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

*  DATA : application_log_object_name   TYPE if_bali_object_handler=>ty_object VALUE 'ZVPR',
*         application_log_sub_obj1_name TYPE if_bali_object_handler=>ty_object VALUE 'ZVPR_UPD_COND'.
  INTERFACES if_apj_rt_exec_object .
    INTERFACES if_apj_dt_exec_object.
    INTERFACES if_oo_adt_classrun.
    METHODS constructor.

  PROTECTED SECTION.
  PRIVATE SECTION.

  METHODS add_text_to_app_log_or_console
      IMPORTING
        i_text TYPE cl_bali_free_text_setter=>ty_text
      RAISING
        cx_bali_runtime.

    METHODS create_condition
      IMPORTING is_cond TYPE zvpr_item_new.
    METHODS update_condition_records_table
      IMPORTING is_cond TYPE zvpr_item_new.
    METHODS update_sdate_newto
      IMPORTING is_cond TYPE zvpr_item_new.

    DATA application_log TYPE REF TO if_bali_log.

ENDCLASS.



CLASS ZCL_VPR_UPDATE_CONITION IMPLEMENTATION.


METHOD add_text_to_app_log_or_console.

    DATA(application_log_free_text) = cl_bali_free_text_setter=>create(
                          severity = if_bali_constants=>c_severity_status
                          text = i_text ).
    application_log_free_text->set_detail_level( detail_level = '1' ).
    application_log->add_item( item = application_log_free_text ).
    cl_bali_log_db=>get_instance( )->save_log(
                                             log = application_log
                                             assign_to_current_appl_job = abap_true
                                             ).

  ENDMETHOD.


  METHOD constructor.

    TRY.
        application_log = cl_bali_log=>create_with_header(
                               header = cl_bali_header_setter=>create( object      = 'ZVPR'
                                                                       subobject   = 'ZVPR_UPD_COND'
                                                                       external_id = 'VPR COND' ) ).##NO_TEXT.
      CATCH cx_bali_runtime INTO DATA(lx_bali).

    DATA(lv_text) = lx_bali->get_text( ).

        "handle exception
    ENDTRY.

  ENDMETHOD.


  METHOD create_condition.
** Create Condition Records
    MODIFY ENTITIES OF zz1_r_vpr_item
    ENTITY VPR_Item
    EXECUTE CreateConditionRecord
    FROM VALUE #(  ( %key = VALUE #( Zprid = is_cond-zprid
                                     ebeln = is_cond-ebeln
                                     ebelp = is_cond-ebelp
                                     Kschl = is_cond-kschl
                                     Newfr = is_cond-newfr )  ) )
     RESULT DATA(lt_result)
     MAPPED DATA(ls_mapped).

     COMMIT ENTITIES .

     WAIT UP TO 5 SECONDS.

  ENDMETHOD.


  METHOD if_apj_dt_exec_object~get_parameters.
** Does not requires any parameter
  ENDMETHOD.


  METHOD if_apj_rt_exec_object~execute.
** Data Declaration
    DATA lt_records TYPE STANDARD TABLE OF zz1_c_vpr_approve WITH KEY zprid ebeln ebelp kschl newfr.

    TRY.
        add_text_to_app_log_or_console( 'start job' ).
** Get All the data
        SELECT *
         FROM zvpr_item_new
         WHERE aprcd = 'A'
         AND   schdt = @sy-datum
         AND   newcd IS INITIAL
         INTO TABLE @DATA(lt_cond).

        IF lt_cond IS NOT INITIAL.

          LOOP AT lt_cond INTO DATA(ls_cond).


         add_text_to_app_log_or_console( |{ ls_cond-zprid }-{ ls_cond-ebeln }-{ ls_cond-ebelp }-{ ls_cond-newfr }| ).

* Create Condition record
            create_condition( ls_cond ).
* Update Sdate and Newto of new and Old condition records in VPR
            update_condition_records_table( ls_cond ).

          ENDLOOP.

    ELSE.

        add_text_to_app_log_or_console( |NO records Found| ).

        ENDIF.

        add_text_to_app_log_or_console( |job finished| ).

      CATCH cx_bali_runtime cx_root INTO DATA(application_log_exception).

        DATA(bali_log_exception) = application_log_exception->get_text(  ).

        RAISE EXCEPTION TYPE cx_apj_rt_content
          EXPORTING
            previous = application_log_exception.

    ENDTRY.



  ENDMETHOD.


  METHOD if_oo_adt_classrun~main.
** Get All the data
        SELECT *
         FROM zvpr_item_new
         WHERE aprcd = 'A'
         AND   schdt = @sy-datum
         AND   newcd IS INITIAL
         INTO TABLE @DATA(lt_cond).

        IF lt_cond IS NOT INITIAL.

          LOOP AT lt_cond INTO DATA(ls_cond).


         TRY.
             add_text_to_app_log_or_console( |{ ls_cond-zprid }-{ ls_cond-ebeln }-{ ls_cond-ebelp }-{ ls_cond-newfr }| ).
           CATCH cx_bali_runtime INTO DATA(lx_bali).

    DATA(lv_text) = lx_bali->get_text( ).

             "handle exception
         ENDTRY.

* Create Condition record
            create_condition( ls_cond ).
* Update Sdate and Newto of new and Old condition records in VPR
            update_condition_records_table( ls_cond ).

          ENDLOOP.
        endif.

  ENDMETHOD.


  METHOD update_condition_records_table.
** Get data
    SELECT SINGLE _purprc~*, _newcd~*
           FROM i_schedgagrmtitmcndnvaldtytp_2 AS _newcd LEFT OUTER JOIN i_purgprcgconditionrecord      AS _purprc ON _newcd~ConditionRecord  = _purprc~conditionrecord
           WHERE _newcd~schedulingagreement     = @is_cond-ebeln
           AND   _newcd~schedulingagreementitem = @is_cond-ebelp
           AND   _newcd~ConditionValidityEndDate = '99991231'
           AND   _newcd~ConditionValidityStartDate = @is_cond-newfr
           INTO  @DATA(ls_cond_item).

    IF sy-subrc = 0 .
** Derive sdate and newto
      IF ls_cond_item-_newcd-conditionvalidityenddate <= ls_cond_item-_purprc-creationdate.

        DATA(lv_sdate) = ls_cond_item-_newcd-conditionvalidityenddate.
        DATA(lv_newto) = ls_cond_item-_newcd-conditionvalidityenddate.

** If Validity End date is greater than Creation Date
      ELSE.
        lv_sdate = ls_cond_item-_purprc-creationdate.
        lv_newto = ls_cond_item-_newcd-ConditionValidityEndDate.
      ENDIF.
** Modify the table
      MODIFY ENTITIES OF zz1_r_vpr_item
      ENTITY vpr_item
      UPDATE FIELDS ( sdate newto newcd )
      WITH VALUE #( ( %key  = VALUE #( zprid = is_cond-zprid
                                       ebeln = is_cond-ebeln
                                       ebelp = is_cond-ebelp
                                       kschl = is_cond-kschl
                                       newfr = is_cond-newfr )
                      sdate = lv_sdate
                      newto = lv_newto
                      newcd = ls_cond_item-_newcd-ConditionRecord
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
             LEFT OUTER JOIN i_schedgagrmtitmcndnvaldtytp_2 AS _oldcd  ON _oldcd~schedulingagreement      = _rec~ebeln
                                                                       AND _oldcd~schedulingagreementitem = _rec~ebelp
                                                                       AND _oldcd~ConditionRecord         = _rec~newcd

             LEFT OUTER JOIN i_purgprcgconditionrecord      AS _oldpurprc ON _oldcd~ConditionRecord       = _oldpurprc~conditionrecord
             WHERE _rec~ebeln = @is_cond-Ebeln
             AND   _rec~ebelp = @is_cond-Ebelp
             AND   _rec~kschl = @is_cond-Kschl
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

    ENDIF.
  ENDMETHOD.


  METHOD update_sdate_newto.

  ENDMETHOD.
ENDCLASS.
