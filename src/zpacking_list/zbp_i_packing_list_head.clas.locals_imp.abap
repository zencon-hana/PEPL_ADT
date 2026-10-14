CLASS lhc_zi_packing_list_head DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PUBLIC SECTION.
    CLASS-DATA gt_pending TYPE TABLE OF zpacking_list.
    CLASS-DATA gt_pending_update TYPE TABLE OF zpacking_list.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zi_packing_list_head RESULT result.

    METHODS read FOR READ
      IMPORTING keys FOR READ zi_packing_list_head RESULT result.

    METHODS lock FOR LOCK
      IMPORTING keys FOR LOCK zi_packing_list_head.

    METHODS sve FOR MODIFY
      IMPORTING keys FOR ACTION zi_packing_list_head~sve RESULT result.
    METHODS updateheaderdetails FOR MODIFY
      IMPORTING keys FOR ACTION zi_packing_list_head~updateheaderdetails.

ENDCLASS.

CLASS lhc_zi_packing_list_head IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD read.
    DATA(lo_read) = NEW zcl_packing_list( ).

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





  METHOD sve.
    READ ENTITIES OF zi_packing_list_head IN LOCAL MODE
     ENTITY zi_packing_list_head
       ALL FIELDS WITH CORRESPONDING #( keys )
     RESULT DATA(lt_data)
     FAILED DATA(ls_failed).

    LOOP AT lt_data INTO DATA(ls_data).
      DATA(ls_insert) = VALUE zpacking_list(

        salesdocument   = ls_data-exportref
        deliverydoc     = ls_data-deliverydocument
        deliverydocumentitem     = ls_data-deliverydocumentitem
        packinglistno   = ls_data-packinglistno
        material =       ls_data-product
        buyorderno      = ls_data-buyerno
        buyerdate       = ls_data-buyerdte
        soldtoparty     = ls_data-soldtoparty
        shiptoparty     = ls_data-shiptoparty
          precarriageby  = ls_data-precarriageby
        customsealno   = ls_data-customsealno
        portsealno     = ls_data-portsealno
        notifyto       = ls_data-notifyto
        portofloading  = ls_data-PortOfLoadingDescription
        containerno    = ls_data-containerno
        customername    = ls_data-consigneename
        cusstreet       = ls_data-streetname
        custpostalcde   = ls_data-postalcode
        custregio       = ls_data-regioncodedesc
        custcountry     = ls_data-finaldestinationcountry
        termofdelivery  = ls_data-termofdelivery
        termofpayment   = ls_data-PaymentTermsDescription
        deliverymode    = ls_data-delvmde
        portofdischarge = LS_DATA-PortOfDischargeDescription
        finaldestination = LS_DATA-FinalDestinationCountry
        totalnetweight  = LS_DATA-ItemNetWeight
        totalgrossweight =  LS_DATA-ItemGrossWeight
        placeofreceipt  = ls_data-placeofrecptbypre
        totaluom        = ls_data-uom
        totalquantity   = ls_data-actualdeliveryquantity
        marksid         = ls_data-marksid
        noofctns        = ls_data-noofcontainer
        invoiceno       = ls_data-BillingDocument
        invoicedte      = ls_data-invdte
        importexportcode = ls_data-importexportcode
        created_by      = sy-uname
        last_changed_by = sy-uname
      ).
      GET TIME STAMP FIELD ls_insert-created_at.
      ls_insert-last_changed_at = ls_insert-created_at.
      APPEND ls_insert TO lhc_zi_packing_list_head=>gt_pending.

      APPEND VALUE #( %key = ls_data-%key ) TO mapped-zi_packing_list_head.
    ENDLOOP.


  ENDMETHOD.

  METHOD updateheaderdetails.
    LOOP AT keys INTO DATA(ls_key).
      DATA(ls_param) = ls_key-%param.

      APPEND VALUE zpacking_list(
        packinglistno  = ls_param-packinglistno
*        salesdocument  = ls_param-salesdocument
*        buyorderno     = ls_param-buyorderno
*        buyerdate      = ls_param-buyerdate
*        soldtoparty    = ls_param-soldtoparty
*        shiptoparty    = ls_param-shiptoparty
*        precarriageby  = ls_param-precarriageby
*        customsealno   = ls_param-customsealno
*        portsealno     = ls_param-portsealno
        notifyto       = ls_param-notifyto
        remarks         = ls_param-remark
*       //  portofloading  = ls_param-portofloading
*        containerno    = ls_param-containerno
*        noofcontainer  = ls_param-noofcontainer
        last_changed_by = sy-uname
      ) TO lhc_zi_packing_list_head=>gt_pending_update.

      APPEND VALUE #( %key = ls_key-%key ) TO mapped-zi_packing_list_head.
    ENDLOOP.
  ENDMETHOD.

ENDCLASS.

CLASS lsc_zi_packing_list_head DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS finalize REDEFINITION.

    METHODS check_before_save REDEFINITION.

    METHODS save REDEFINITION.

    METHODS cleanup REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_zi_packing_list_head IMPLEMENTATION.

  METHOD finalize.
  ENDMETHOD.

  METHOD check_before_save.
  ENDMETHOD.

  METHOD save.
    IF lhc_zi_packing_list_head=>gt_pending IS NOT INITIAL.

      DATA : lv_packlist      TYPE zpacking_list-packinglistno,
             lv_salesdocument TYPE zpacking_list-salesdocument,
             lv_buyorderno    TYPE zpacking_list-buyorderno,
             lv_buyerdate     TYPE zpacking_list-buyerdate,
             lv_soldtoparty   TYPE zpacking_list-soldtoparty,
             lv_shiptoparty   TYPE zpacking_list-shiptoparty,
             lv_precarriageby TYPE zpacking_list-precarriageby,
             lv_customsealno  TYPE zpacking_list-customsealno,
             lv_portsealno    TYPE zpacking_list-portsealno,
             lv_notifyto      TYPE zpacking_list-notifyto,
             lv_portofloading TYPE zpacking_list-portofloading,
             lv_containerno   TYPE zpacking_list-containerno,
             lv_noofcnts      TYPE zpacking_list-noofctns,
             lv_markid        TYPE zpacking_list-marksid.

      DATA : lv_zpacking_list TYPE TABLE OF zpacking_list.


      SORT lhc_zi_packing_list_head=>gt_pending ASCENDING.





      LOOP AT lhc_zi_packing_list_head=>gt_pending
         ASSIGNING FIELD-SYMBOL(<entry1>).
        IF <entry1>-packinglistno IS NOT INITIAL.
          lv_packlist      = <entry1>-packinglistno.
*          lv_salesdocument = <entry1>-salesdocument.
*          lv_buyorderno    = <entry1>-buyorderno.
*          lv_buyerdate     = <entry1>-buyerdate.
*          lv_soldtoparty   = <entry1>-soldtoparty.
*          lv_shiptoparty   = <entry1>-shiptoparty.
*          lv_precarriageby = <entry1>-precarriageby.
*          lv_customsealno  = <entry1>-customsealno.
*          lv_portsealno    = <entry1>-portsealno.
*          lv_notifyto      = <entry1>-notifyto.
*          lv_portofloading = <entry1>-portofloading.
*          lv_containerno   = <entry1>-containerno.
*          lv_noofcnts      = <entry1>-noofctns.
*          lv_markid        = <entry1>-marksid.

        ENDIF.
        IF <entry1>-packinglistno IS INITIAL.
          <entry1>-packinglistno  =   lv_packlist.
*          <entry1>-salesdocument  =   lv_salesdocument   .
*          <entry1>-buyorderno     =   lv_buyorderno      .
*          <entry1>-buyerdate      =   lv_buyerdate       .
*          <entry1>-soldtoparty    =   lv_soldtoparty     .
*          <entry1>-shiptoparty    =   lv_shiptoparty     .
*          <entry1>-precarriageby  =   lv_precarriageby   .
*          <entry1>-customsealno   =   lv_customsealno    .
*          <entry1>-portsealno     =   lv_portsealno      .
*          <entry1>-notifyto       =   lv_notifyto        .
*          <entry1>-portofloading  =   lv_portofloading   .
*          <entry1>-containerno    =   lv_containerno     .
*          <entry1>-noofctns =  lv_noofcnts.
*          <entry1>-marksid = lv_markid.
*          SELECT SINGLE packinglistno
*      FROM zpacking_list
*      WHERE packinglistno = @<entry1>-packinglistno
*      INTO @DATA(lv_packinglistno).
*
*          IF sy-subrc <> 0.
*            INSERT zpacking_list FROM @<entry1>.
*          ENDIF.
        ENDIF.
      ENDLOOP.
      IF lv_packlist IS INITIAL.
        TRY.
            cl_numberrange_runtime=>number_get(
              EXPORTING
                nr_range_nr = '01'
                object      = 'ZNM_PACKLT'
              IMPORTING
                number      = DATA(lv_num)
                returncode  = DATA(lv_ret_code)
            ).
          CATCH cx_number_ranges INTO DATA(lx_form).
            DATA(lv_msg) = lx_form->get_text( ).
        ENDTRY.

        DATA(lv_packno) = lv_num+10(10).


        DATA: lv_po_no   TYPE string,
              lv_po_date TYPE string.

        LOOP AT lhc_zi_packing_list_head=>gt_pending INTO DATA(ls_upd1).

          SELECT yy1_customer_po_no1_bdh,
                 yy1_customer_po_date1_bdh
            FROM i_billingdocument WITH PRIVILEGED ACCESS
            WHERE DocumentReferenceID = @ls_upd1-invoiceno
            INTO TABLE @DATA(lt_fields).
        ENDLOOP.
          LOOP AT lt_fields INTO DATA(ls_fields).

            "PO Number
            IF ls_fields-yy1_customer_po_no1_bdh IS NOT INITIAL.
              IF lv_po_no IS INITIAL.
                lv_po_no = ls_fields-yy1_customer_po_no1_bdh.
              ELSE.
                lv_po_no = |{ lv_po_no }, { ls_fields-yy1_customer_po_no1_bdh }|.
              ENDIF.
            ENDIF.

            "PO Date
            IF ls_fields-yy1_customer_po_date1_bdh IS NOT INITIAL.
              IF lv_po_date IS INITIAL.
                lv_po_date = |{ ls_fields-yy1_customer_po_date1_bdh }|.
              ELSE.
                lv_po_date = |{ lv_po_date }, { ls_fields-yy1_customer_po_date1_bdh  }|.
              ENDIF.
            ENDIF.

          ENDLOOP.


        LOOP AT lhc_zi_packing_list_head=>gt_pending
          ASSIGNING FIELD-SYMBOL(<entry>).
          <entry>-packinglistno = lv_packno.
          <entry>-buyorderno = lv_po_no.
         <entry>-buyerdate =  lv_po_date.

        ENDLOOP.

        INSERT zpacking_list FROM TABLE @lhc_zi_packing_list_head=>gt_pending.

        IF sy-subrc = 0.

          APPEND VALUE #(
            %msg = new_message_with_text(
              severity = if_abap_behv_message=>severity-success
              text     = |Packing List { lv_packno } created successfully| )
          ) TO reported-zi_packing_list_head.  "
        ENDIF.
      ENDIF.
      CLEAR lhc_zi_packing_list_head=>gt_pending.
    ELSE.
      APPEND VALUE #(
            %msg = new_message_with_text(
              severity = if_abap_behv_message=>severity-success
              text     = |Packing List { lv_packno } created successfully| )
          ) TO reported-zi_packing_list_head.
    ENDIF.
    CLEAR : lv_salesdocument ,
lv_buyorderno   ,
lv_buyerdate  ,
lv_soldtoparty ,
lv_shiptoparty ,
lv_precarriageby,
lv_customsealno  ,
lv_portsealno   ,
lv_notifyto      ,
lv_portofloading ,
lv_containerno   ,
lv_packlist,
lv_noofcnts,
lv_markid.

    IF  lhc_zi_packing_list_head=>gt_pending_update IS NOT INITIAL.



      LOOP AT lhc_zi_packing_list_head=>gt_pending_update INTO DATA(ls_upd).
        GET TIME STAMP FIELD DATA(lv_ts).

        UPDATE zpacking_list
          SET salesdocument   = @ls_upd-salesdocument,
*              buyorderno      = @lv_po_no,
*              buyerdate       = @lv_po_date,
*              soldtoparty     = @ls_upd-soldtoparty,
*              shiptoparty     = @ls_upd-shiptoparty,
*              precarriageby   = @ls_upd-precarriageby,
*              customsealno    = @ls_upd-customsealno,
*              portsealno      = @ls_upd-portsealno,
              notifyto        = @ls_upd-notifyto,
              remarks         = @ls_upd-remarks,


*              portofloading   = @ls_upd-portofloading,
*              containerno     = @ls_upd-containerno,
              last_changed_by = @ls_upd-last_changed_by,
              last_changed_at = @lv_ts
          WHERE packinglistno = @ls_upd-packinglistno.
      ENDLOOP.

      CLEAR lhc_zi_packing_list_head=>gt_pending_update.
    ENDIF.
  ENDMETHOD.

  METHOD cleanup.
    CLEAR lhc_zi_packing_list_head=>gt_pending_update.
  ENDMETHOD.

  METHOD cleanup_finalize.
  ENDMETHOD.

ENDCLASS.
