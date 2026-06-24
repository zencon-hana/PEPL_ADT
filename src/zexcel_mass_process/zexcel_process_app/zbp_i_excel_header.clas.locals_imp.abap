CLASS lsc_zi_excel_header DEFINITION INHERITING FROM cl_abap_behavior_saver.


  PUBLIC SECTION.
  PROTECTED SECTION.

    METHODS save_modified REDEFINITION.



ENDCLASS.

CLASS lsc_zi_excel_header IMPLEMENTATION.

  METHOD save_modified.
    DATA: lt_job_parameters TYPE cl_apj_rt_api=>tt_job_parameter_value,
          ls_start_info     TYPE cl_apj_rt_api=>ty_start_info. " New structure

    IF create-header IS NOT INITIAL.
      LOOP AT create-header ASSIGNING FIELD-SYMBOL(<ls_new_header>).

** Set the Start Info to run immediately
        ls_start_info-start_immediately = abap_true.

** Prepare the parameters
        lt_job_parameters = VALUE #( ( name    = 'MD_HDR_UUID'
                                       t_value = VALUE #( ( sign   = 'I'
                                                            option = 'EQ'
                                                            low    = <ls_new_header>-id ) ) ) ).
** Schedule Job
        TRY.
            cl_apj_rt_api=>schedule_job(
              EXPORTING
                iv_job_template_name   = 'ZAJT_EXCEL_MASS_PROCESS'
                iv_job_text            = |Process Excel: { <ls_new_header>-id }|
                is_start_info          = ls_start_info
                it_job_parameter_value = lt_job_parameters
              IMPORTING
                ev_jobname             = DATA(lv_jobname)
                ev_jobcount            = DATA(lv_jobcount)
            ).

** Put Message on Screen
            reported-header = VALUE #(  ( id = <ls_new_header>-id
                                          %msg = new_message_with_text( severity = if_abap_behv_message=>severity-success
                                                                        text     = |Job { lv_jobname } is Scheduled| ) )  ).
          CATCH cx_apj_rt_content cx_apj_rt INTO DATA(lx_content).

        ENDTRY.
      ENDLOOP.
    ENDIF.
  ENDMETHOD.

ENDCLASS.

CLASS lhc_header DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR header RESULT result.
    METHODS update_status FOR DETERMINE ON SAVE
      IMPORTING keys FOR header~update_status.
    METHODS refreh FOR MODIFY
      IMPORTING keys FOR ACTION header~refreh RESULT result.
    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR header RESULT result.
    METHODS file FOR VALIDATE ON SAVE
      IMPORTING keys FOR header~file.

ENDCLASS.

CLASS lhc_header IMPLEMENTATION.

  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD update_status.
** Read the current data
    READ ENTITIES OF zi_excel_header IN LOCAL MODE
    ENTITY header
    ALL FIELDS WITH CORRESPONDING #( keys )
    RESULT DATA(lt_excel_hdr).

    LOOP AT lt_excel_hdr INTO DATA(ls_excel_hdr).
      IF ls_excel_hdr-excelupload IS NOT INITIAL.
        MODIFY ENTITIES OF zi_excel_header IN LOCAL MODE
        ENTITY header
        UPDATE FIELDS ( status )
        WITH VALUE #( ( %key      = ls_excel_hdr-%key
                        %is_draft = ls_excel_hdr-%is_draft
                        status    = 'S'
                        %control-status = if_abap_behv=>mk-on ) )
        .
      ENDIF.
    ENDLOOP.
  ENDMETHOD.

  METHOD refreh.

    READ ENTITIES OF zi_excel_header IN LOCAL MODE
    ENTITY header
    ALL FIELDS WITH CORRESPONDING #( keys )
    RESULT DATA(lt_excel_hdr).

    result = VALUE #( FOR ls_hdr IN lt_excel_hdr ( %key = ls_hdr-%key %is_draft = ls_hdr-%is_draft
                                                   %param = CORRESPONDING #( ls_hdr ) ) ).

  ENDMETHOD.

  METHOD get_instance_features.

*    READ ENTITIES OF zi_excel_header IN LOCAL MODE
*    ENTITY header
*    ALL FIELDS WITH CORRESPONDING #( keys )
*    RESULT DATA(lt_excel_hdr).
*
*    result = VALUE #( FOR ls_hdr IN lt_excel_hdr ( %is_draft = ls_hdr-%is_draft
*                                                   id      = ls_hdr-id
*
*                                                   %update   = COND #( WHEN ls_hdr-status = 'N' or ls_hdr-status is iNITIAL
*                                                                       THEN if_abap_behv=>fc-o-enabled ELSE if_abap_behv=>fc-o-disabled ) ) ).
*

  ENDMETHOD.

  METHOD file.


    READ ENTITIES OF zi_excel_header IN LOCAL MODE
    ENTITY header
    ALL FIELDS WITH CORRESPONDING #( keys )
    RESULT DATA(lt_excel_hdr).

    LOOP AT lt_excel_hdr INTO DATA(ls_hdr).

      IF ls_hdr-status = 'N' AND ls_hdr-excelupload IS INITIAL.
        failed-header = VALUE #( ( %key = ls_hdr-%key %is_draft = ls_hdr-%is_draft ) ).

        reported-header = VALUE #( ( %key = ls_hdr-%key
                                     %is_draft = ls_hdr-%is_draft
                                     %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
                                                                       text     = |Please Upload File to start.| ) ) ) .


      ENDIF.

    ENDLOOP.
  ENDMETHOD.

ENDCLASS.
