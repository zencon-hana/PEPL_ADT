CLASS lsc_zz1_r_vpr_item DEFINITION INHERITING FROM cl_abap_behavior_saver.

  PROTECTED SECTION.

    METHODS adjust_numbers REDEFINITION.
    METHODS save_modified REDEFINITION.

ENDCLASS.

CLASS lsc_zz1_r_vpr_item IMPLEMENTATION.

  METHOD adjust_numbers.
** Generate the PR-ID
    LOOP AT mapped-vpr_item REFERENCE INTO DATA(lr_vpr_item) WHERE  zprid IS INITIAL.

** Get the Next Number Range
      TRY.

          cl_numberrange_runtime=>number_get( EXPORTING nr_range_nr   = '01'
                                                        object        = 'ZPRID'
                                              IMPORTING number        = DATA(lv_prid) ).

** Assign the Number retrieved from the object ZPRID to the VRP->ZPRID
          lr_vpr_item->zprid = |{ lv_prid ALPHA = OUT }|.

** Mapping From the Screen Value
          lr_vpr_item->ebeln = lr_vpr_item->%tmp-ebeln.
          lr_vpr_item->ebelp = lr_vpr_item->%tmp-ebelp.
          lr_vpr_item->kschl = lr_vpr_item->%tmp-kschl.
          lr_vpr_item->newfr = lr_vpr_item->%tmp-newfr.

        CATCH cx_number_ranges INTO DATA(lx_number_ranges).
** Error Message from Exception is mapped to the reported structure Transaction Behavior
          reported-vpr_item = VALUE #( (  %key = lr_vpr_item->%key %msg = lx_number_ranges )  ).

      ENDTRY.
    ENDLOOP.
  ENDMETHOD.

  METHOD save_modified.


** loop at the mapped structure
   check   zz1_bp_r_vpr_item=>lt_created is not initial.
    LOOP AT zz1_bp_r_vpr_item=>lt_created ASSIGNING FIELD-SYMBOL(<ls_created>).
      <ls_created>-newcd = abap_true.

    ENDLOOP.
*  clear : <ls_created>.
** Modify Table

    MODIFY zvpr_item_new FROM TABLE @( CORRESPONDING #( zz1_bp_r_vpr_item=>lt_created MAPPING FROM ENTITY ) ).

     clear zz1_bp_r_vpr_item=>lt_created .
* Trigger Bgrfc
*      DATA(lv_operation_name) = |Cond :{ cl_abap_context_info=>get_system_date(  ) }{ cl_abap_context_info=>get_system_time(  ) }|.
*      TRY.
*          DATA(lo_process) = cl_bgmc_process_factory=>get_default(  )->create(  ).
*
*          lo_process->set_name( CONV #( lv_operation_name ) )->set_operation_tx_uncontrolled(
*                      NEW zvpr_bgrfc_vpr_cond( zz1_bp_r_vpr_item=>lt_created  ) ) .
*
*        CATCH cx_bgmc.
*      ENDTRY.


  ENDMETHOD.


ENDCLASS.

CLASS lhc_vpr_item DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR vpr_item RESULT result.
    METHODS check_records FOR VALIDATE ON SAVE
      IMPORTING keys FOR vpr_item~check_records.
    METHODS approve FOR MODIFY
      IMPORTING keys FOR ACTION vpr_item~approve RESULT result.
    METHODS createconditionrecord FOR MODIFY
      IMPORTING keys FOR ACTION vpr_item~createconditionrecord RESULT result.
    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR vpr_item RESULT result.
    METHODS updsdate FOR MODIFY
      IMPORTING keys FOR ACTION vpr_item~updsdate RESULT result.
    METHODS get_zprid FOR DETERMINE ON SAVE
      IMPORTING keys FOR vpr_item~get_zprid.
    METHODS precheck_createconditionrecord FOR PRECHECK
      IMPORTING keys FOR ACTION vpr_item~createconditionrecord.

ENDCLASS.

CLASS lhc_vpr_item IMPLEMENTATION.

  METHOD get_global_authorizations.



  ENDMETHOD.

  METHOD check_records.

** Read Data to validate
    READ ENTITIES OF zz1_r_vpr_item IN LOCAL MODE
    ENTITY vpr_item
    ALL FIELDS WITH CORRESPONDING #( keys )
    RESULT DATA(lt_validate).

** Delete all the records where PrID is already generated
    DELETE lt_validate WHERE zprid IS NOT INITIAL.

** Do not Check if records as PrID Already generated.
    CHECK lt_validate IS NOT INITIAL.

** Read the corresponding data from the Download Fiori Screen ( Step 1 )
    SELECT
      FROM @lt_validate AS _upload
      LEFT OUTER JOIN zz1_c_purchaseordervpr AS _download
      ON  _download~ebeln = _upload~ebeln
      AND _download~ebelp = _upload~ebelp
      LEFT OUTER JOIN zz1_c_vpr_item AS _table
      ON  _table~ebeln = _upload~ebeln
      AND _table~ebelp = _upload~ebelp
      AND _table~kschl = _upload~kschl
      AND _table~newfr = _upload~newfr
      FIELDS : CASE WHEN _table~zprid IS NOT INITIAL
                         THEN 'Already Exits Same Combination'

                    WHEN _download~ebeln IS  NULL
                         THEN 'Record Does Not Matches From Downloaded File'

*                    WHEN _upload~Oldcd IS initial
*                         THEN 'Old condition record missing'

                    WHEN _upload~newfr < _download~conditionvaliditystartdate
                         THEN 'New From date can not be Less than Old From date'

                    END AS error_message
      INTO TABLE @DATA(lt_validated).

    LOOP AT lt_validated INTO DATA(ls_validated) WHERE error_message IS NOT INITIAL.
** Report all the error message
      reported-vpr_item = VALUE #( ( %tky = keys[ 1 ]-%tky
                                     %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
                                                                   text     = ls_validated-error_message )  ) ).
** Fail the transaction

      failed-vpr_item = VALUE #( ( %tky = keys[ 1 ]-%tky ) ).
    ENDLOOP.

  ENDMETHOD.

  METHOD approve.
** Data Declaration
    DATA lt_app_rec TYPE STANDARD TABLE OF zz1_c_vpr_approve WITH KEY zprid ebeln ebelp kschl newfr.

** Read DATA from the Screen
    READ ENTITIES OF zz1_c_vpr_approve
    ENTITY approve_record
    ALL FIELDS WITH CORRESPONDING #( keys )
    RESULT DATA(lt_result).

*** Populate Local table
*    lt_app_rec = CORRESPONDING #( lt_result ).
*
*** Get the New-To and S-Date
*    zcl_vpr_logic_derivation=>get_instance(  )->fetch_sdate( CHANGING ct_records = lt_app_rec ).

** Update the VPR Item Table
    MODIFY ENTITIES OF zz1_r_vpr_item IN LOCAL MODE
    ENTITY vpr_item
    UPDATE FIELDS ( aprcd aprdt schdt newto sdate CreatedAt )
    WITH VALUE #( FOR ls_app_rec IN lt_result ( %key  = VALUE #( zprid = ls_app_rec-zprid
                                                                  ebeln = ls_app_rec-ebeln
                                                                  ebelp = ls_app_rec-ebelp
                                                                  kschl = ls_app_rec-kschl
                                                                  newfr = ls_app_rec-newfr )
                                                 aprcd = 'A'
                                                 aprdt = cl_abap_context_info=>get_system_date(  )
                                                 createdat = cl_abap_context_info=>get_system_date(  )
                                                 schdt = ls_app_rec-schdt
                                                 newto = ls_app_rec-newto
                                                 %control = VALUE #( aprcd = if_abap_behv=>mk-on
                                                                     aprdt = if_abap_behv=>mk-on
                                                                     createdat = if_abap_behv=>mk-on
                                                                     schdt = if_abap_behv=>mk-on
                                                                     newto = if_abap_behv=>mk-on ) ) ).


** Read again , but to get the Update Entries this Time
    READ ENTITIES OF zz1_r_vpr_item IN LOCAL MODE
    ENTITY  vpr_item
    ALL FIELDS WITH CORRESPONDING #( keys )
    RESULT DATA(lt_final_refresh).

** Refresh the Screen
    result = VALUE #( FOR ls_final_refresh IN lt_final_refresh ( %tky   = ls_final_refresh-%tky
                                                                 %param = CORRESPONDING #( ls_final_refresh ) ) ).

  ENDMETHOD.

  METHOD createconditionrecord.
** Read DATA from the Screen
    READ ENTITIES OF zz1_r_vpr_item IN LOCAL MODE
    ENTITY vpr_item
    ALL FIELDS WITH CORRESPONDING #( keys )
    RESULT DATA(lt_crt_cond).

** Create New Condition Records
    LOOP AT lt_crt_cond INTO DATA(ls_crt_cond).

** Fetch Condition Quantity and Condition Quantity Unit
** Since fetch only single records hence writing in Loop
*      SELECT SINGLE *
*       FROM i_purgprcgconditionrecord WITH PRIVILEGED ACCESS
*       WHERE conditionrecord = @ls_crt_cond-oldcd
*       INTO @DATA(ls_cond_rec).

     SELECT SINGLE conditionquantity,
                   conditionquantityunit,
                   conditionratevalueunit,
                   conditioncalculationtype,
                   conditiontype
       FROM i_purgprcgconditionrecord WITH PRIVILEGED ACCESS
       WHERE conditionrecord = @ls_crt_cond-oldcd
       INTO @DATA(ls_cond_rec).

** Fetch Condition Quantity and Condition Quantity Unit
** Since fetch only single records hence writing in Loop
      SELECT SINGLE newcd
       FROM zz1_c_vpr_cond_rec WITH PRIVILEGED ACCESS
       WHERE ebeln = @ls_crt_cond-ebeln
       AND   ebelp = @ls_crt_cond-ebelp
       AND   kschl = @ls_cond_rec-conditiontype
       AND   newfr = @ls_crt_cond-newfr
       INTO @DATA(lv_newcd).

** Create New Condition Records if not created already , otherwise just update the new condition records to VPR Item Table
      IF lv_newcd IS INITIAL.

** Call EML of BDEF i_schedgagrmthdrtp_2
        MODIFY ENTITIES OF i_schedgagrmthdrtp_2 FORWARDING PRIVILEGED
        ENTITY purchaseschedulingagreementitm
        CREATE BY \_schedgagrmtitmcndnvaldty
                   FROM VALUE #( (  %key-schedulingagreement     = ls_crt_cond-ebeln
                                    %key-schedulingagreementitem = ls_crt_cond-ebelp
                                    %target   = VALUE #( ( %cid                       = 'COND_VAL_1'
                                                            schedulingagreement        = ls_crt_cond-ebeln
                                                            schedulingagreementitem    = ls_crt_cond-ebelp
                                                            conditiontype              = ls_crt_cond-kschl
                                                            conditionvaliditystartdate = ls_crt_cond-newfr
                                                            conditionvalidityenddate   = '99991231'
                                                             %control = VALUE #( conditiontype              = if_abap_behv=>mk-on
                                                                                 conditionvaliditystartdate = if_abap_behv=>mk-on
                                                                                 conditionvalidityenddate   = if_abap_behv=>mk-on ) ) ) ) )
        ENTITY   purgschedgagrmtitmcndnvaldty
        CREATE BY \_schedgagrmtitmcndnamount
                   FROM VALUE #( (  %cid_ref                      = 'COND_VAL_1'
                                    %key-schedulingagreement      = ls_crt_cond-ebeln
                                    %key-schedulingagreementitem  = ls_crt_cond-ebelp
                                    %key-conditionrecord          = space
                                    %key-conditionvalidityenddate = '99991231'
                                    %target  = VALUE #( ( %cid                     = 'COND_AMT_1'
                                                          schedulingagreement       = ls_crt_cond-ebeln
                                                          schedulingagreementitem    = ls_crt_cond-ebelp
                                                          conditionrecord            = space
                                                          conditionvalidityenddate  = '99991231'
                                                          conditionquantity          = ls_cond_rec-conditionquantity
                                                          conditionquantityunit      = ls_cond_rec-conditionquantityunit
                                                          conditiontype              = ls_crt_cond-kschl
                                                          conditionvaliditystartdate = ls_crt_cond-newfr
                                                          conditionratevalue         = ls_crt_cond-newpr
                                                          conditionratevalueunit     = ls_cond_rec-conditionratevalueunit
                                                          conditioncalculationtype   = ls_cond_rec-conditioncalculationtype
                                                          conditionsequentialnumber  = '01'
                                                          %control = VALUE #( conditionquantity          = if_abap_behv=>mk-on
                                                                              conditionquantityunit      = if_abap_behv=>mk-on
                                                                              conditiontype              = if_abap_behv=>mk-on
                                                                              conditionvaliditystartdate = if_abap_behv=>mk-on
                                                                              conditionratevalue         = if_abap_behv=>mk-on
                                                                              conditionratevalueunit     = if_abap_behv=>mk-on
                                                                              conditioncalculationtype   = if_abap_behv=>mk-on
                                                                              conditionsequentialnumber  = if_abap_behv=>mk-on ) ) ) ) )
        FAILED   DATA(ls_failed)
        REPORTED DATA(ls_reported)
        MAPPED   DATA(ls_mapped).

** Assign the value static variable
        IF ls_failed IS  INITIAL.
          APPEND CORRESPONDING #( ls_crt_cond ) TO zz1_bp_r_vpr_item=>lt_created .
        ENDIF.

** Mapped the Message
        reported-vpr_item = CORRESPONDING #( ls_reported-purchaseschedulingagreement ).

      ELSE.
** Update the VPR Item Table with New Condition Records
        MODIFY ENTITIES OF zz1_r_vpr_item IN LOCAL MODE
        ENTITY vpr_item
        UPDATE FIELDS ( newcd )
        WITH VALUE #(  ( %key  = VALUE #( zprid = ls_crt_cond-zprid
                                          ebeln = ls_crt_cond-ebeln
                                          ebelp = ls_crt_cond-ebelp
                                          kschl = ls_crt_cond-kschl
                                          newfr = ls_crt_cond-newfr )
                                          newcd = lv_newcd
                                          %control = VALUE #( newcd = if_abap_behv=>mk-on ) ) )
        FAILED   DATA(ls_failed_item)
        REPORTED DATA(ls_reported_item)
        MAPPED   DATA(ls_mapped_item).

** Mapped the Message
        reported-vpr_item = CORRESPONDING #( ls_reported_item-vpr_item ).

      ENDIF.

    ENDLOOP.

** Read again , but to get the Update Entries this Time
    READ ENTITIES OF zz1_r_vpr_item IN LOCAL MODE
    ENTITY  vpr_item
    ALL FIELDS WITH CORRESPONDING #( keys )
    RESULT DATA(lt_final_refresh).

** Refresh the Screen
    result = VALUE #( FOR ls_final_refresh IN lt_final_refresh ( %tky   = ls_final_refresh-%tky
                                                                 %param = CORRESPONDING #( ls_final_refresh ) ) ).

  ENDMETHOD.

  METHOD get_instance_features.
** Read VRP Item Data
    READ ENTITIES OF zz1_r_vpr_item IN LOCAL MODE
    ENTITY  vpr_item
    FIELDS ( approvecriticality newcdcriticality ) WITH CORRESPONDING #( keys )
    RESULT DATA(lt_features).

** Disable "Approve" Button if record is already Approved
** Disable "Update Condition" Button if Condition Record is already Updated

    result = VALUE #( FOR ls_feature IN lt_features ( %tky = ls_feature-%tky
                                                      %features-%action-approve = COND #( WHEN ls_feature-approvecriticality = '3'
                                                                                          THEN if_abap_behv=>fc-o-disabled
                                                                                          ELSE if_abap_behv=>fc-o-enabled )
                                                      %features-%action-createconditionrecord = COND #( WHEN ls_feature-newcdcriticality = '3'
                                                                                                        OR sy-datum < ls_feature-approve_schdt
                                                                                                        THEN if_abap_behv=>fc-o-disabled
                                                                                                        ELSE if_abap_behv=>fc-o-enabled ) ) ).

  ENDMETHOD.

  METHOD updsdate.

** Modify the Table with provided SDate
    MODIFY ENTITIES OF zz1_r_vpr_item IN LOCAL MODE
    ENTITY vpr_item
    UPDATE FIELDS ( schdt )
    WITH VALUE #( FOR ls_key IN keys ( %key  = ls_key-%key
                                       schdt = ls_key-%param-schdate
                                      %control = VALUE #( schdt = if_abap_behv=>mk-on ) ) ).

** Read again , but to get the Update Entries this Time
    READ ENTITIES OF zz1_r_vpr_item IN LOCAL MODE
    ENTITY  vpr_item
    ALL FIELDS WITH CORRESPONDING #( keys )
    RESULT DATA(lt_final_refresh).

** Refresh the Screen
    result = VALUE #( FOR ls_final_refresh IN lt_final_refresh ( %tky   = ls_final_refresh-%tky
                                                                 %param = CORRESPONDING #( ls_final_refresh ) ) ).

  ENDMETHOD.

  METHOD get_zprid.
** Read the entry from the transaction phase
    READ ENTITIES OF zz1_r_vpr_item IN LOCAL MODE
    ENTITY  vpr_item
    ALL FIELDS WITH CORRESPONDING #( keys )
    RESULT DATA(lt_determine).

** Check whether an already entry exists for PLANT and VENDOR combination
    SELECT SINGLE _item~zprid
           FROM zvpr_item_new AS _item
           INNER JOIN @lt_determine AS _determine
           ON  _item~lifnr = _determine~lifnr
           AND _item~plant = _determine~plant
           INTO @zz1_bp_r_vpr_item=>lv_zprid.

**

  ENDMETHOD.

  METHOD precheck_CreateConditionRecord.

  data : lv_schdt type string.
  if keys is not initial.

    LOOP at keys into data(ls_keys).
    select
    single zprid,
           schdt
    from ZZ1_R_VPR_ITEM
    where zprid  = @ls_keys-zprid
      and ebeln  = @ls_keys-ebeln
      and ebelp  = @ls_keys-ebelp
      and kschl  = @ls_keys-kschl
      and newfr  = @ls_keys-Newfr
      into @data(ls_schdt).

    if ls_schdt-schdt ne sy-datum.
     concatenate ls_schdt-schdt+06(02)
                 ls_schdt-schdt+04(02)
                 ls_schdt-schdt+00(04)
             into lv_schdt SEPARATED BY '/'.

      APPEND VALUE #( %key = ls_keys-%key ) to failed-vpr_item.
                      APPEND VALUE #( %msg = new_message(   id       = 'ZVPR'
                                                            number   = '001'
                                                            severity = if_abap_behv_message=>severity-error
                                                            v1       = lv_schdt )
                            ) TO reported-vpr_item.



    endif.

    endloop.

  endif.

  ENDMETHOD.

ENDCLASS.
