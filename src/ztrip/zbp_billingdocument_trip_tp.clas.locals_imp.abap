CLASS lhc_zbillingdocument_trip_tp DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR tracking RESULT result.

    METHODS create FOR MODIFY
      IMPORTING entities FOR CREATE tracking.

    METHODS update FOR MODIFY
      IMPORTING entities FOR UPDATE tracking.

    METHODS delete FOR MODIFY
      IMPORTING keys FOR DELETE tracking.

    METHODS read FOR READ
      IMPORTING keys FOR READ tracking RESULT result.

    METHODS lock FOR LOCK
      IMPORTING keys FOR LOCK tracking.
    METHODS generatetrip FOR MODIFY
      IMPORTING keys FOR ACTION tracking~generatetrip RESULT result.
    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR tracking RESULT result.

ENDCLASS.

CLASS lhc_zbillingdocument_trip_tp IMPLEMENTATION.

  METHOD get_instance_authorizations.

  ENDMETHOD.

  METHOD create.
  ENDMETHOD.

  METHOD update.
    "zcl_billingdocument_trip=>get_instance( )->set_data( it_tracking = entities ).
    DATA:lt_delivery_update LIKE entities.
    DATA:lv_tknum TYPE ztknum.
    DATA:lv_delivery_update_flag TYPE abap_boolean.
    "DATA(lt_tracking_saving) =  zcl_billingdocument_trip=>get_instance( )->get_data( ) .
    SELECT * FROM zbillingdocument_trip_p
    FOR ALL ENTRIES IN @entities
    WHERE billingdocument = @entities-billingdocument
    INTO TABLE @DATA(lt_trip).
    DATA(generate_trip) = abap_true.
    LOOP  AT lt_trip INTO DATA(ls_trip_temp) WHERE tknum IS NOT INITIAL.
      generate_trip = abap_false.
    ENDLOOP.
    IF generate_trip = abap_false.
      LOOP  AT lt_trip INTO ls_trip_temp WHERE tknum IS NOT INITIAL.
        generate_trip = abap_false.
        APPEND VALUE #( billingdocument = ls_trip_temp-billingdocument %msg = new_message(
                                                     id       = 'ZBILLTRP'
                                                     number   = '06'
                                                     severity = if_abap_behv_message=>severity-error
                                                     v1 = ls_trip_temp-billingdocument
                                                   ) ) TO reported-tracking.
      ENDLOOP.
    ENDIF.
    CHECK  generate_trip = abap_true.
    READ   ENTITIES OF zinvoice_tracking_tp  ENTITY tracking
    ALL FIELDS WITH VALUE #( FOR ls_trip IN lt_trip WHERE ( dbkey IS NOT   INITIAL )
                            ( dbkey = ls_trip-dbkey ) )
    RESULT DATA(lt_trip_tobe_updated).
    LOOP AT lt_trip_tobe_updated ASSIGNING FIELD-SYMBOL(<fs_trip_tobe_updated>).

      READ TABLE entities  INTO DATA(ls_tracking_saving_temp)
                 WITH KEY billingdocument = <fs_trip_tobe_updated>-vbeln.
      IF sy-subrc EQ 0.
        IF ls_tracking_saving_temp-%control-acknumber = if_abap_behv=>mk-on.
          <fs_trip_tobe_updated>-acknumber = ls_tracking_saving_temp-acknumber.
        ENDIF.

        IF ls_tracking_saving_temp-%control-dname = if_abap_behv=>mk-on.
          <fs_trip_tobe_updated>-dname = ls_tracking_saving_temp-dname.
          lv_delivery_update_flag = abap_true.
        ENDIF.

        IF ls_tracking_saving_temp-%control-vehno = if_abap_behv=>mk-on.
          <fs_trip_tobe_updated>-vehno = ls_tracking_saving_temp-vehno.
          lv_delivery_update_flag = abap_true.
        ENDIF.
        IF ls_tracking_saving_temp-%control-tnam = if_abap_behv=>mk-on.
          <fs_trip_tobe_updated>-tnam = ls_tracking_saving_temp-tnam.
          lv_delivery_update_flag = abap_true.
        ENDIF.
        READ TABLE lt_trip  INTO DATA(ls_trip_delivery)
                WITH KEY billingdocument = ls_tracking_saving_temp-billingdocument.
        IF sy-subrc eq 0 and  ls_trip_delivery-DeliveryDocument IS NOT INITIAL AND lv_delivery_update_flag = abap_true.
          ls_tracking_saving_temp-DeliveryDocument = ls_trip_delivery-DeliveryDocument.
          APPEND ls_tracking_saving_temp TO lt_delivery_update.
        ENDIF.
        CLEAR:lv_delivery_update_flag,ls_trip_delivery.
      ENDIF.
    ENDLOOP.

    LOOP AT lt_trip ASSIGNING FIELD-SYMBOL(<fs_trip_tobe_created>) WHERE dbkey IS INITIAL.
      READ TABLE entities  INTO ls_tracking_saving_temp
                 WITH KEY billingdocument = <fs_trip_tobe_created>-billingdocument.
      IF sy-subrc EQ 0.
        IF ls_tracking_saving_temp-%control-acknumber = if_abap_behv=>mk-on.
          <fs_trip_tobe_created>-acknumber = ls_tracking_saving_temp-acknumber.
        ENDIF.

        IF ls_tracking_saving_temp-%control-dname = if_abap_behv=>mk-on.
          <fs_trip_tobe_created>-dname = ls_tracking_saving_temp-dname.
          lv_delivery_update_flag = abap_true.
        ENDIF.

        IF ls_tracking_saving_temp-%control-vehno = if_abap_behv=>mk-on.
          <fs_trip_tobe_created>-vehno = ls_tracking_saving_temp-vehno.
          lv_delivery_update_flag = abap_true.
        ENDIF.
        IF ls_tracking_saving_temp-%control-tnam = if_abap_behv=>mk-on.
          <fs_trip_tobe_created>-tnam = ls_tracking_saving_temp-tnam.
          lv_delivery_update_flag = abap_true.
        ENDIF.
        IF <fs_trip_tobe_created>-DeliveryDocument IS NOT INITIAL AND lv_delivery_update_flag = abap_true.
          APPEND ls_tracking_saving_temp TO lt_delivery_update.
        ENDIF.
        CLEAR:lv_delivery_update_flag.
      ENDIF.
    ENDLOOP.
    MODIFY ENTITIES OF zinvoice_tracking_tp  ENTITY tracking
    UPDATE
    FROM VALUE #( FOR ls_trip_tobe_saved IN lt_trip_tobe_updated
                ( %tky      = ls_trip_tobe_saved-%tky
                  "vbeln = ls_trip_tobe_saved-vbeln
                  tnam      = ls_trip_tobe_saved-tnam
                  dname     = ls_trip_tobe_saved-dname
                  vehno     = ls_trip_tobe_saved-vehno
                  acknumber = ls_trip_tobe_saved-acknumber
                  %control  = VALUE #(
                                       "vbeln = if_abap_behv=>mk-on
                                       tnam = if_abap_behv=>mk-on
                                       dname = if_abap_behv=>mk-on
                                       vehno = if_abap_behv=>mk-on
                                       acknumber = if_abap_behv=>mk-on ) ) )
     CREATE
     FROM VALUE #( FOR ls_trip IN lt_trip WHERE ( dbkey IS  INITIAL )
                  ( %cid      = ls_trip-billingdocument
                     vbeln    = ls_trip-billingdocument
                     tnam     = ls_trip-tnam
                     dname = ls_trip-dname
                     vehno     = ls_trip-vehno
                     acknumber = ls_trip-acknumber
                     %control = VALUE #( vbeln = if_abap_behv=>mk-on
                                         tnam = if_abap_behv=>mk-on
                                         dname = if_abap_behv=>mk-on
                                         vehno = if_abap_behv=>mk-on
                                         acknumber = if_abap_behv=>mk-on ) )
                   )
                  FAILED DATA(lt_failed)
                  REPORTED DATA(lt_reported).
    IF lt_failed IS INITIAL AND lt_delivery_update[] IS NOT INITIAL.
    "  zcl_outbound_delivery_update=>update_outdelvrs_bulk( it_delivries = lt_delivery_update[] ).
    ENDIF.
  ENDMETHOD.

  METHOD delete.
  ENDMETHOD.

  METHOD read.
  ENDMETHOD.

  METHOD lock.
  ENDMETHOD.

  METHOD generatetrip.
    DATA:lv_tknum TYPE ztknum.
    DATA:lt_trip_save TYPE STANDARD TABLE OF ztrip_hdr,
         ls_trip_save LIKE LINE OF lt_trip_save.
    "SELECT MAX( tknum ) FROM zinvoice_tracking_p INTO @DATA(lv_tknum).
    SELECT * FROM zbillingdocument_trip_p
    FOR ALL ENTRIES IN @keys
    WHERE billingdocument = @keys-billingdocument
    INTO TABLE @DATA(lt_trip).

    READ   ENTITIES OF zinvoice_tracking_tp  ENTITY tracking
    ALL FIELDS WITH VALUE #( FOR ls_trip IN lt_trip WHERE ( dbkey IS NOT   INITIAL )
                            ( dbkey = ls_trip-dbkey ) )
    RESULT DATA(lt_trip_tobe_updated).
    DATA(generate_trip) = abap_true.
    LOOP  AT lt_trip INTO DATA(ls_trip_temp) WHERE tknum IS NOT INITIAL.
      generate_trip = abap_false.
    ENDLOOP.
    IF generate_trip = abap_true.
      LOOP  AT lt_trip INTO ls_trip_temp WHERE tnam IS INITIAL OR
      dname IS INITIAL OR
      vehno IS INITIAL OR
      acknumber IS INITIAL.
        generate_trip = abap_false.
        APPEND VALUE #( billingdocument = ls_trip_temp-billingdocument %msg = new_message(
                                                     id       = 'ZBILLTRP'
                                                     number   = '05'
                                                     severity = if_abap_behv_message=>severity-error
                                                     v1 = ls_trip_temp-billingdocument
                                                   ) ) TO reported-tracking.
      ENDLOOP.
      CHECK  generate_trip = abap_true.
      TRY.
          cl_numberrange_runtime=>number_get(
            EXPORTING
              nr_range_nr       = '01'
              object            = 'ZBILLTRP'
            IMPORTING
              number            = DATA(lv_tripno)
          ).
        CATCH cx_number_ranges ##NO_HANDLER.
          "handle exception
      ENDTRY.
      lv_tknum = |{ lv_tripno ALPHA = OUT }|. .
      LOOP AT lt_trip ASSIGNING FIELD-SYMBOL(<fs_trip>).

        <fs_trip>-tknum = lv_tknum.
        IF <fs_trip>-dbkey IS INITIAL.
        ENDIF.
        APPEND VALUE #( billingdocument = <fs_trip>-billingdocument %msg = new_message(
                                                     id       = 'ZBILLTRP'
                                                     number   = '04'
                                                     severity = if_abap_behv_message=>severity-success
                                                     v1 = <fs_trip>-billingdocument
                                                   ) ) TO reported-tracking.
      ENDLOOP.

      MODIFY ENTITIES OF zinvoice_tracking_tp  ENTITY tracking
        UPDATE
        FROM VALUE #( FOR ls_trip_tobe_updated IN lt_trip_tobe_updated
                    ( %tky  = ls_trip_tobe_updated-%tky
                      tknum = lv_tknum
                      %control = VALUE #( tknum = if_abap_behv=>mk-on ) ) )
     CREATE
     FROM VALUE #( FOR ls_trip IN lt_trip WHERE ( dbkey IS  INITIAL )
                  ( %cid      = ls_trip-billingdocument
                     tknum    = ls_trip-tknum
                     vbeln    = ls_trip-billingdocument
                     %control = VALUE #( tknum = if_abap_behv=>mk-on
                                         vbeln = if_abap_behv=>mk-on ) )
                   )
                  FAILED DATA(lt_failed)
                  REPORTED DATA(lt_reported).

      READ   ENTITIES OF zinvoice_tracking_tp  ENTITY tracking
       ALL FIELDS WITH CORRESPONDING #( keys )
       RESULT DATA(lt_trip_result).
      result = VALUE #( FOR ls_trip_result IN lt_trip ( billingdocument = ls_trip_result-billingdocument %param = CORRESPONDING #( ls_trip_result ) ) ).
    ELSE.
      LOOP AT keys INTO DATA(ls_keys).

        APPEND VALUE #( %tky = ls_keys-%tky ) TO failed-tracking.
        APPEND VALUE #( %tky = ls_keys-%tky %msg = new_message(
                                                     id       = 'ZBILLTRP'
                                                     number   = '02'
                                                     severity = if_abap_behv_message=>severity-error
                                                   ) ) TO reported-tracking.
        EXIT.
      ENDLOOP.
    ENDIF.
    "    result = VALUE #( FOR ls_trip_result IN lt_trip_result ( %tky = ls_trip_result-%tky %param = ls_trip ) ).
  ENDMETHOD.

  METHOD get_instance_features.

    READ ENTITIES OF zinvoice_tracking_tp  ENTITY tracking
    ALL FIELDS WITH CORRESPONDING #( keys )
    RESULT DATA(lt_data).
    LOOP AT lt_data INTO DATA(ls_data) WHERE Tknum IS NOT INITIAL.
    ENDLOOP.
  ENDMETHOD.

ENDCLASS.

CLASS lsc_zbillingdocument_trip_tp DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS finalize REDEFINITION.

    METHODS check_before_save REDEFINITION.

    METHODS save REDEFINITION.

    METHODS cleanup REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_zbillingdocument_trip_tp IMPLEMENTATION.

  METHOD finalize.
  ENDMETHOD.

  METHOD check_before_save.

  ENDMETHOD.

  METHOD save.


  ENDMETHOD.

  METHOD cleanup.
  ENDMETHOD.

  METHOD cleanup_finalize.
  ENDMETHOD.

ENDCLASS.
