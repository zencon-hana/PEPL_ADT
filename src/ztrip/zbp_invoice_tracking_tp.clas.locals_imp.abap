CLASS lhc_tracking DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR tracking RESULT result.
    METHODS generatetrip FOR MODIFY
      IMPORTING keys FOR ACTION tracking~generatetrip RESULT result.
    METHODS get_global_features FOR GLOBAL FEATURES
      IMPORTING REQUEST requested_features FOR tracking RESULT result.
    METHODS validatebillingnumber FOR VALIDATE ON SAVE
      IMPORTING keys FOR tracking~validatebillingnumber.
    METHODS determinebillingdocument FOR DETERMINE ON SAVE
      IMPORTING keys FOR tracking~determinebillingdocument.

ENDCLASS.

CLASS lhc_tracking IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD generatetrip.

    DATA:lv_tknum TYPE ztknum.
    "SELECT MAX( tknum ) FROM zinvoice_tracking_p INTO @DATA(lv_tknum).
    READ   ENTITIES OF zinvoice_tracking_tp IN LOCAL MODE ENTITY tracking
    ALL FIELDS WITH CORRESPONDING #( keys )
    RESULT DATA(lt_trip).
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
    lv_tknum = lv_tripno.
    LOOP AT lt_trip ASSIGNING FIELD-SYMBOL(<fs_trip>).
      <fs_trip>-tknum = lv_tknum.
    ENDLOOP.
    MODIFY ENTITIES OF zinvoice_tracking_tp IN LOCAL MODE ENTITY tracking
    UPDATE
    FROM VALUE #( FOR ls_trip IN lt_trip
                ( %tky = ls_trip-%tky tknum = ls_trip-tknum %control-tknum = if_abap_behv=>mk-on ) )
                FAILED DATA(lt_failed)
                REPORTED DATA(lt_reported).

    READ   ENTITIES OF zinvoice_tracking_tp IN LOCAL MODE ENTITY tracking
     ALL FIELDS WITH CORRESPONDING #( keys )
     RESULT lt_trip.

    result = VALUE #( FOR ls_trip IN lt_trip ( %tky = ls_trip-%tky %param = ls_trip ) ).

  ENDMETHOD.

  METHOD get_global_features.
    result-%create = if_abap_behv=>mk-off.
    result-%delete = if_abap_behv=>mk-off.
  ENDMETHOD..

  METHOD validatebillingnumber.
    READ   ENTITIES OF zinvoice_tracking_tp IN LOCAL MODE ENTITY tracking
      ALL FIELDS WITH CORRESPONDING #( keys )
      RESULT DATA(lt_trip).
    IF lt_trip[] IS NOT INITIAL.
      SELECT vbeln FROM zinvoice_tracking_p
      FOR ALL ENTRIES IN @lt_trip
      WHERE vbeln = @lt_trip-vbeln
      INTO TABLE @DATA(lt_billingdocuments).
      SELECT billingdocument,documentreferenceid FROM i_billingdocument WITH PRIVILEGED ACCESS
        FOR ALL ENTRIES IN @lt_trip
       WHERE documentreferenceid = @lt_trip-reference
       INTO TABLE @DATA(lt_billingdocuments_ref).
    ENDIF.
    LOOP AT lt_trip INTO DATA(ls_trip) WHERE fileupload IS NOT INITIAL.
      IF line_exists( lt_billingdocuments[ vbeln = ls_trip-vbeln  ] ).
        APPEND VALUE #( %tky = ls_trip-%tky ) TO failed-tracking.
        APPEND VALUE #( %tky = ls_trip-%tky %msg = new_message(
                                                     id       = 'ZBILLTRP'
                                                     number   = '01'
                                                     severity = if_abap_behv_message=>severity-error
                                                     v1       = ls_trip-vbeln
                                                   ) ) TO reported-tracking.
      ENDIF.
      IF NOT line_exists( lt_billingdocuments_ref[ documentreferenceid = ls_trip-reference  ] ).
        APPEND VALUE #( %tky = ls_trip-%tky ) TO failed-tracking.
        APPEND VALUE #( %tky = ls_trip-%tky %msg = new_message(
                                                     id       = 'ZBILLTRP'
                                                     number   = '03'
                                                     severity = if_abap_behv_message=>severity-error
                                                     v1       = ls_trip-reference

                                                   ) ) TO reported-tracking.
      ENDIF.
    ENDLOOP.
  ENDMETHOD.

  METHOD determinebillingdocument.
    DATA:lv_update TYPE abap_boolean.
    READ   ENTITIES OF zinvoice_tracking_tp IN LOCAL MODE ENTITY tracking
        ALL FIELDS WITH CORRESPONDING #( keys )
        RESULT DATA(lt_trip).
    IF lt_trip[] IS NOT INITIAL.
      SELECT billingdocument,documentreferenceid FROM i_billingdocument WITH PRIVILEGED ACCESS
        FOR ALL ENTRIES IN @lt_trip
       WHERE documentreferenceid = @lt_trip-reference
       INTO TABLE @DATA(lt_billingdocuments_ref).
    ENDIF.
    LOOP AT lt_trip ASSIGNING FIELD-SYMBOL(<fs_trip>) WHERE fileupload IS NOT INITIAL.
      READ TABLE lt_billingdocuments_ref INTO DATA(ls_billingdocuments_ref)
      WITH KEY documentreferenceid = <fs_trip>-reference.
      IF sy-subrc EQ 0.
        <fs_trip>-vbeln = ls_billingdocuments_ref-billingdocument.
        CLEAR:<fs_trip>-deleted.
        lv_update = abap_true.
      ELSE.
        <fs_trip>-deleted = 'X'.
      ENDIF.
    ENDLOOP.
    IF lv_update = abap_true.
      MODIFY ENTITIES OF zinvoice_tracking_tp IN LOCAL MODE ENTITY tracking
        UPDATE  FIELDS ( vbeln ) WITH VALUE #( FOR ls_trip IN  lt_trip
        ( %tky = ls_trip-%tky vbeln  = ls_trip-vbeln
        deleted = ls_trip-vbeln
        "reference  = ls_trip-reference
        "fileupload  = ls_trip-fileupload
          %control = VALUE #( vbeln = if_abap_behv=>mk-on deleted = if_abap_behv=>mk-on ) ) )
          REPORTED DATA(lt_entity_updated).
      reported = CORRESPONDING #( DEEP lt_entity_updated ).
    ENDIF.
  ENDMETHOD.

ENDCLASS.
