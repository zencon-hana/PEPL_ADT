CLASS lhc_buffer DEFINITION.
  PUBLIC SECTION.

    TYPES: ty_buff TYPE zdt_purc_sync.

    TYPES tt_buff TYPE TABLE OF ty_buff WITH DEFAULT KEY.

    CLASS-DATA mt_buff TYPE tt_buff.
ENDCLASS.

CLASS lhc_ZI_PURC_SYNC DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR zi_purc_sync RESULT result.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zi_purc_sync RESULT result.

    METHODS read FOR READ
      IMPORTING keys FOR READ zi_purc_sync RESULT result.

    METHODS lock FOR LOCK
      IMPORTING keys FOR LOCK zi_purc_sync.

    METHODS post FOR MODIFY
      IMPORTING keys FOR ACTION zi_purc_sync~post RESULT result.

    METHODS precheck_post FOR PRECHECK
      IMPORTING keys FOR ACTION zi_purc_sync~post.

ENDCLASS.

CLASS lhc_ZI_PURC_SYNC IMPLEMENTATION.

  METHOD get_instance_features.
  ENDMETHOD.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD read.
    DATA(lo_read) = NEW zcl_purc_sync(  ).

    CALL METHOD lo_read->read
      EXPORTING
        keys     = keys
      CHANGING
        result   = result
        failed   = failed
        reported = reported.
  ENDMETHOD.

  METHOD lock.
  ENDMETHOD.

  METHOD post.
    DATA : record TYPE STANDARD TABLE OF zdt_purc_sync.

    DATA(lo_post) = NEW zcl_purc_sync(  ).

    IF keys IS NOT INITIAL.

      CALL METHOD lo_post->post
        EXPORTING
          keys     = keys
        IMPORTING
          record   = record
          error    = DATA(lt_error)
        CHANGING
          result   = result
          mapped   = mapped
          failed   = failed
          reported = reported.

      IF record IS NOT INITIAL.
        lhc_buffer=>mt_buff = CORRESPONDING #( record ).
      ENDIF.

      IF lt_error IS NOT INITIAL.
        LOOP AT lt_error INTO DATA(ls_error).
          APPEND VALUE #( %msg = new_message_with_text( severity = if_abap_behv_message=>severity-information
                                                        text     = ls_error )
              ) TO reported-zi_purc_sync.
        ENDLOOP.
      ENDIF.
    ELSE.
      APPEND VALUE #( %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error  ##NO_TEXT
                                                    text     = 'No Record has been selected' )
          ) TO reported-zi_purc_sync.
    ENDIF.

  ENDMETHOD.

  METHOD precheck_post.
    IF keys IS NOT INITIAL.
      SELECT PurchaseOrder,
             ReleaseIsNotCompleted
        FROM I_PurchaseOrderAPI01
         FOR ALL ENTRIES IN @keys
       WHERE PurchaseOrder EQ @keys-ebeln
        INTO TABLE @DATA(it_temp).

      IF it_temp IS NOT INITIAL.
        LOOP AT it_temp INTO DATA(wa_temp).
          IF wa_temp-ReleaseIsNotCompleted EQ 'X'.
            APPEND VALUE #( %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error  ##NO_TEXT
                                                          text     = |{ wa_temp-PurchaseOrder } is not Released| )
                ) TO reported-zi_purc_sync.
            CLEAR : wa_temp.
          ENDIF.
        ENDLOOP.
      ENDIF.
    ELSE.
      APPEND VALUE #( %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error  ##NO_TEXT
                                                    text     = 'No Record has been selected' )
          ) TO reported-zi_purc_sync.
    ENDIF.

    FREE : it_temp.
  ENDMETHOD.

ENDCLASS.

CLASS lsc_ZI_PURC_SYNC DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS finalize REDEFINITION.

    METHODS check_before_save REDEFINITION.

    METHODS save REDEFINITION.

    METHODS cleanup REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_ZI_PURC_SYNC IMPLEMENTATION.

  METHOD finalize.
  ENDMETHOD.

  METHOD check_before_save.
  ENDMETHOD.

  METHOD save.
    DATA : it_tabl TYPE STANDARD TABLE OF zdt_purc_sync,
           wa_tabl TYPE zdt_purc_sync,
           exc     TYPE REF TO cx_uuid_error.

    DATA(getpo_uuid) = cl_uuid_factory=>create_system_uuid( ).

    FREE : it_tabl.

    IF lhc_buffer=>mt_buff IS NOT INITIAL.
      CALL METHOD zcl_clear_table=>clean_purc_sync_dt( ).

      LOOP AT lhc_buffer=>mt_buff INTO DATA(wa_buff).
        TRY.
            DATA(uuid_po)    = getpo_uuid->create_uuid_x16( ).
          CATCH cx_uuid_error INTO exc .
            DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( exc )->if_message~get_longtext( ).
            ##NO_HANDLER
        ENDTRY.
        wa_tabl = CORRESPONDING #( wa_buff ).
        wa_tabl-sap_uuid = uuid_po.
        wa_tabl-userid = cl_abap_context_info=>get_user_technical_name(  ).
        APPEND : wa_tabl TO it_tabl.
        CLEAR : wa_buff, wa_tabl, uuid_po.
      ENDLOOP.

      IF it_tabl IS NOT INITIAL.
        INSERT zdt_purc_sync FROM TABLE @it_tabl.
      ENDIF.
    ENDIF.
  ENDMETHOD.

  METHOD cleanup.
    FREE : lhc_buffer=>mt_buff.
  ENDMETHOD.

  METHOD cleanup_finalize.
    FREE : lhc_buffer=>mt_buff.
  ENDMETHOD.

ENDCLASS.
