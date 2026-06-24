CLASS lsc_zi_pcking_list_head DEFINITION INHERITING FROM cl_abap_behavior_saver.

  PROTECTED SECTION.

    METHODS save_modified REDEFINITION.

ENDCLASS.

CLASS lsc_zi_pcking_list_head IMPLEMENTATION.

  METHOD save_modified.
  IF create-packinglist IS NOT INITIAL.
    LOOP AT create-packinglist INTO DATA(ls_create).
      UPDATE zpacking_list
        SET salesdocument = @ls_create-SalesDocument,
            buyorderno    = @ls_create-BuyOrderNo,
            buyerdate     = @ls_create-BuyerDate,
            soldtoparty   = @ls_create-SoldToParty,
            shiptoparty   = @ls_create-ShipToParty,
            precarriageby = @ls_create-PreCarriageBy,
            customsealno  = @ls_create-CustomSealNo,
            portsealno    = @ls_create-PortSealNo,
            notifyto      = @ls_create-NotifyTo,
            portofloading = @ls_create-PortOfLoading,
            containerno = @ls_create-continerno
        WHERE packinglistno = @ls_create-PackingListNo
          AND deliverydoc  <> @space.
    ENDLOOP.
  ENDIF.

  " Handle UPDATE
  IF update-packinglist IS NOT INITIAL.
    LOOP AT update-packinglist INTO DATA(ls_update).
      UPDATE zpacking_list
        SET salesdocument = @ls_update-SalesDocument,
            buyorderno    = @ls_update-BuyOrderNo,
            buyerdate     = @ls_update-BuyerDate,
            soldtoparty   = @ls_update-SoldToParty,
            shiptoparty   = @ls_update-ShipToParty,
            precarriageby = @ls_update-PreCarriageBy,
            customsealno  = @ls_update-CustomSealNo,
            portsealno    = @ls_update-PortSealNo,
            notifyto      = @ls_update-NotifyTo,
            portofloading = @ls_update-PortOfLoading,
            containerno = @ls_update-continerno
        WHERE packinglistno = @ls_update-PackingListNo
          AND deliverydoc  <> @space.
    ENDLOOP.
  ENDIF.

  " Handle DELETE
  IF delete-packinglist IS NOT INITIAL.
    LOOP AT delete-packinglist INTO DATA(ls_delete).
      DELETE FROM zpacking_list
        WHERE packinglistno = @ls_delete-PackingListNo.
    ENDLOOP.
  ENDIF.
  ENDMETHOD.

ENDCLASS.

CLASS lhc_packinglist DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR packinglist RESULT result.

    METHODS setcreatedinfo FOR DETERMINE ON MODIFY
      IMPORTING keys FOR packinglist~setcreatedinfo.

    METHODS validatesalesdoc FOR VALIDATE ON SAVE
      IMPORTING keys FOR packinglist~validatesalesdoc.
    METHODS updateoncreate FOR DETERMINE ON MODIFY
      IMPORTING keys FOR packinglist~updateoncreate.
    METHODS updateheaderdata FOR MODIFY
      IMPORTING keys FOR ACTION packinglist~updateheaderdata.





ENDCLASS.

CLASS lhc_packinglist IMPLEMENTATION.

  METHOD get_global_authorizations.
  ENDMETHOD.

  METHOD setcreatedinfo.
*   MODIFY ENTITIES OF ZI_PCKING_LIST_HEAD IN LOCAL MODE
*      ENTITY PackingList
*        UPDATE FIELDS ( CreatedBy CreatedAt )
*        WITH VALUE #(
*          FOR key IN keys
*          ( %tky      = key-%tky
*            CreatedBy = cl_abap_context_info=>get_user_technical_name( )
*            CreatedAt = cl_abap_context_info=>get_system_date( ) )
*        ).
  ENDMETHOD.

  METHOD validatesalesdoc.
*  READ ENTITIES OF ZI_PCKING_LIST_HEAD IN LOCAL MODE
*      ENTITY PackingList
*        FIELDS ( SalesDocument )
*        WITH CORRESPONDING #( keys )
*      RESULT DATA(lt_packing).
*
*
*    LOOP AT lt_packing INTO DATA(ls_packing1).
*      IF ls_packing1-SalesDocument IS INITIAL.
*        APPEND VALUE #( %tky = ls_packing1-%tky )
*          TO failed-packinglist.
*        APPEND VALUE #(
*            %tky                   = ls_packing1-%tky
*            %state_area            = 'VALIDATE_SALESDOC'
*            %msg                   = new_message_with_text(
*                                       severity = if_abap_behv_message=>severity-error
*                                       text     = 'Sales Document cannot be empty' )
*            %element-SalesDocument = if_abap_behv=>mk-on )
*          TO reported-packinglist.
*      ENDIF.
*    ENDLOOP.
  ENDMETHOD.



  METHOD UpdateOnCreate.

  ENDMETHOD.

  METHOD UpdateHeaderData.
    READ ENTITIES OF ZI_PCKING_LIST_HEAD IN LOCAL MODE
      ENTITY PackingList
      ALL FIELDS WITH CORRESPONDING #( keys )
      RESULT DATA(lt_header).

    IF lt_header IS INITIAL.
      RETURN.
    ENDIF.

    DATA lt_update TYPE TABLE FOR UPDATE ZI_PCKING_LIST_HEAD.

    LOOP AT lt_header INTO DATA(ls_header).
      APPEND VALUE #(
        %tky          = ls_header-%tky
        SalesDocument = ls_header-SalesDocument
        BuyOrderNo    = ls_header-BuyOrderNo
        BuyerDate     = ls_header-BuyerDate
        SoldToParty   = ls_header-SoldToParty
        ShipToParty   = ls_header-ShipToParty
        PreCarriageBy = ls_header-PreCarriageBy
        CustomSealNo  = ls_header-CustomSealNo
        PortSealNo    = ls_header-PortSealNo
        NotifyTo      = ls_header-NotifyTo
        PortOfLoading = ls_header-PortOfLoading
        %control-SalesDocument = if_abap_behv=>mk-on
        %control-BuyOrderNo    = if_abap_behv=>mk-on
        %control-BuyerDate     = if_abap_behv=>mk-on
        %control-SoldToParty   = if_abap_behv=>mk-on
        %control-ShipToParty   = if_abap_behv=>mk-on
        %control-PreCarriageBy = if_abap_behv=>mk-on
        %control-CustomSealNo  = if_abap_behv=>mk-on
        %control-PortSealNo    = if_abap_behv=>mk-on
        %control-NotifyTo      = if_abap_behv=>mk-on
        %control-PortOfLoading = if_abap_behv=>mk-on
      ) TO lt_update.
    ENDLOOP.

    MODIFY ENTITIES OF ZI_PCKING_LIST_HEAD IN LOCAL MODE
      ENTITY PackingList
      UPDATE FROM lt_update
      FAILED failed
      REPORTED reported.
  ENDMETHOD.

ENDCLASS.
