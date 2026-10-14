CLASS lhc_zmm_materialdocumentitem DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zmm_materialdocumentitem RESULT result.

    METHODS read FOR READ
      IMPORTING keys FOR READ zmm_materialdocumentitem RESULT result.

    METHODS lock FOR LOCK
      IMPORTING keys FOR LOCK zmm_materialdocumentitem.
    METHODS postcr FOR MODIFY
      IMPORTING keys FOR ACTION zmm_materialdocumentitem~postcr.


*    METHODS update FOR MODIFY
*      IMPORTING entities FOR UPDATE zmm_materialdocumentitem.


    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR zmm_materialdocumentitem RESULT result.
    METHODS returndelivery FOR MODIFY
      IMPORTING keys FOR ACTION zmm_materialdocumentitem~returndelivery.
*    METHODS postewaybill FOR MODIFY
*      IMPORTING keys FOR ACTION zmm_materialdocumentitem~postewaybill.
*    METHODS downloadeway FOR MODIFY
*      IMPORTING keys FOR ACTION zmm_materialdocumentitem~downloadeway RESULT result.
ENDCLASS.

CLASS lhc_zmm_materialdocumentitem IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.
  METHOD read.
  ENDMETHOD.

  METHOD lock.
  ENDMETHOD.

  METHOD postcr.
    zmm_cl_creditnotegr=>mt_postcrkeys = keys[].
  ENDMETHOD.



*  METHOD update.
*  ENDMETHOD.



  METHOD get_instance_features.
  ENDMETHOD.

  METHOD returndelivery.
    zmm_cl_creditnotegr=>mt_returndeliverykeys = keys[].
  ENDMETHOD.

*  METHOD PostEwayBill.
*    DATA:ls_ewaybill TYPE zzewaybill.
*    zcl_eway_integration_util=>get_instance(
*      RECEIVING
*        ro_eway_util = DATA(lo_eway_util)
*    ).
*
*    lo_eway_util->get_token(
*      IMPORTING
*        ev_token  = DATA(lv_token)
*        et_return = DATA(lt_return)
*    ).
*
*    IF lv_token IS NOT INITIAL.
*      DATA(supplierinvoice)        =  keys[ 1 ]-SupplierInvoice.
*      DATA(fiscalyear)             =  keys[ 1 ]-FiscalYear.
*      DATA(rdmaterialdocument)     =  keys[ 1 ]-RDMaterialDocument.
*      DATA(rdmaterialdocumentyear) =  keys[ 1 ]-RDMaterialDocumentYear.
*
*      lo_eway_util->get_ewabill_data(
*        EXPORTING
*          token                  = lv_token
*          supplierinvoice        = supplierinvoice
*          fiscalyear             = fiscalyear
*          rdmaterialdocument     = rdmaterialdocument
*          rdmaterialdocumentyear = rdmaterialdocumentyear
*        IMPORTING
*          eway_payload           = DATA(lv_eway_payload)
*          eway_payload_structure = DATA(lv_eway_payload_structure)
*          et_return              = lt_return
*      ).
*      IF lv_eway_payload IS NOT INITIAL AND lt_return IS INITIAL.
*        lo_eway_util->generate_eway(
*          EXPORTING
*            eway_payload     = lv_eway_payload
*          IMPORTING
*            eway_bill_number = DATA(lv_eway_bill_number)
*            et_return        = lt_return
*        ).
*      ELSE.
*        LOOP AT lt_return INTO DATA(ls_return).
*          APPEND VALUE #( %tky = keys[ 1 ]-%tky
*                 %msg =  new_message_with_text(
*                           severity = if_abap_behv_message=>severity-error
*                           text     = ls_return-message
*                         )
*                 )    TO reported-zmm_materialdocumentitem.
*
*        ENDLOOP.
*      ENDIF.
*    ENDIF.
*    IF  lv_eway_bill_number-results-message-ewaybillno IS NOT INITIAL.
*      ls_ewaybill-docno = supplierinvoice.
*      ls_ewaybill-gjahr = fiscalyear.
*      ls_ewaybill-ebillno = lv_eway_bill_number-results-message-ewaybillno.
*      ls_ewaybill-egen_dat = lv_eway_bill_number-results-message-ewaybilldate.
*      ls_ewaybill-vdtodate = lv_eway_bill_number-results-message-validupto.
*      ls_ewaybill-erdat = cl_abap_context_info=>get_system_date( ).
*      ls_ewaybill-ernam = cl_abap_context_info=>get_user_technical_name( ).
*      MOVE-CORRESPONDING ls_ewaybill TO zmm_cl_creditnotegr=>ms_ewaybill .
*      APPEND VALUE #( %tky = keys[ 1 ]-%tky
*              %msg =
*              new_message( id       = 'ZCRRTDLVR' number   = '006' v1 = lv_eway_bill_number-results-message-ewaybillno severity = if_abap_behv_message=>severity-success
*            )
*             )    TO reported-zmm_materialdocumentitem.
*
*
*    ELSE.
*      LOOP AT lt_return INTO ls_return.
*        APPEND VALUE #( %tky = keys[ 1 ]-%tky
*               %msg =  new_message_with_text(
*                         severity = if_abap_behv_message=>severity-error
*                         text     = ls_return-message
*                       )
*               )    TO reported-zmm_materialdocumentitem.
*
*      ENDLOOP.
*    ENDIF.
*    IF lt_return[] IS NOT INITIAL.
*      MOVE-CORRESPONDING lt_return TO zmm_cl_creditnotegr=>mt_return .
*    ENDIF.
*  ENDMETHOD.



*  METHOD DownloadEway.
*    DATA:ls_ewbl_man TYPE ty_ewbl_man.
*    DATA:lv_json TYPE zewaydownload.
*    zcl_eway_integration_util=>get_instance(
*      RECEIVING
*        ro_eway_util = DATA(lo_eway_util)
*    ).
*    DATA(supplierinvoice)        =  keys[ 1 ]-SupplierInvoice.
*    DATA(fiscalyear)             =  keys[ 1 ]-FiscalYear.
*    DATA(rdmaterialdocument)     =  keys[ 1 ]-RDMaterialDocument.
*    DATA(rdmaterialdocumentyear) =  keys[ 1 ]-RDMaterialDocumentYear.
*
*    lo_eway_util->get_ewabill_data(
*      EXPORTING
*        token                  = ''
*        supplierinvoice        = supplierinvoice
*        fiscalyear             = fiscalyear
*        rdmaterialdocument     = rdmaterialdocument
*        rdmaterialdocumentyear = rdmaterialdocumentyear
*      IMPORTING
*        eway_payload           = DATA(lv_eway_payload)
*        eway_payload_structure = DATA(lv_eway_payload_structure)
*        et_return              = DATA(lt_return)
*    ).
*    IF lt_return[] IS INITIAL.
*      lo_eway_util->map_ewaybill_download(
*        EXPORTING
*          eway_payload_structure       = lv_eway_payload_structure
*        IMPORTING
*          eway_payload_dwnld_structure = DATA(lv_eway_payload_dwnld)
*      ).
*      /ui2/cl_json=>serialize(
*           EXPORTING
*             data             = lv_eway_payload_dwnld
*             pretty_name   = /ui2/cl_json=>pretty_mode-camel_case
*           RECEIVING
*             r_json           = lv_json
*         ).
*      APPEND VALUE #(
*       materialdocumentyear     = keys[ 1 ]-materialdocumentyear
*       materialdocument         = keys[ 1 ]-materialdocument
*       materialdocumentitem     = keys[ 1 ]-materialdocumentitem
*       invoice                  = keys[ 1 ]-invoice
*       invoiceyear              = keys[ 1 ]-invoiceyear
*       invoiceitem              = keys[ 1 ]-invoiceitem
*       supplierinvoice          = keys[ 1 ]-supplierinvoice
*       fiscalyear               = keys[ 1 ]-fiscalyear
*       supplierinvoiceitem      = keys[ 1 ]-supplierinvoiceitem
*       rdmaterialdocumentyear   = keys[ 1 ]-rdmaterialdocumentyear
*       rdmaterialdocument       = keys[ 1 ]-rdmaterialdocument
*       rdmaterialdocumentitem   = keys[ 1 ]-rdmaterialdocumentitem
*       %param = VALUE #( EwayPayloaddwnld   = lv_json  )  ) TO result .
*    ENDIF.
*  ENDMETHOD.

ENDCLASS.

CLASS lsc_zmm_materialdocumentitem DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS finalize REDEFINITION.

    METHODS check_before_save REDEFINITION.

    METHODS save REDEFINITION.

    METHODS cleanup REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_zmm_materialdocumentitem IMPLEMENTATION.

  METHOD finalize.

    DATA:lt_keys TYPE STANDARD TABLE OF zmm_materialdocumentitem.

    DATA ls_invoice TYPE STRUCTURE FOR ACTION IMPORT i_supplierinvoicetp~create.
    DATA lt_invoice TYPE TABLE FOR ACTION IMPORT i_supplierinvoicetp~create.
    DATA:lv_check TYPE abap_boolean VALUE abap_false.
    cl_abap_context_info=>get_system_date(
      RECEIVING
        rv_date = DATA(lv_current_date)
    ).
    TRY.
        DATA(lv_cid) = cl_uuid_factory=>create_system_uuid( )->create_uuid_x16( ).
      CATCH cx_uuid_error ##NO_HANDLER.
        "Error handling
    ENDTRY.
    IF zmm_cl_creditnotegr=>mt_postcrkeys[] IS NOT INITIAL.
      MOVE-CORRESPONDING zmm_cl_creditnotegr=>mt_postcrkeys[] TO lt_keys.
      DATA(tky) =  zmm_cl_creditnotegr=>mt_postcrkeys[ 1 ]-%tky.
      DATA(lv_action) = 'CR'.
    ELSEIF zmm_cl_creditnotegr=>mt_returndeliverykeys IS NOT INITIAL.
      MOVE-CORRESPONDING zmm_cl_creditnotegr=>mt_returndeliverykeys[] TO lt_keys.
      tky =  zmm_cl_creditnotegr=>mt_returndeliverykeys[ 1 ]-%tky.
      lv_action = 'RD'.
    ELSEIF zmm_cl_creditnotegr=>ms_ewaybill IS NOT INITIAL.
      lv_action = 'EW'.
    ENDIF.
    IF lv_action = 'CR' OR lv_action = 'RD'.
      IF lt_keys IS NOT INITIAL.
        SELECT * FROM zmm_materialdocumentitem
     FOR ALL ENTRIES IN @lt_keys
     WHERE materialdocument    = @lt_keys-materialdocument
      AND materialdocumentyear = @lt_keys-materialdocumentyear
      AND materialdocumentitem = @lt_keys-materialdocumentitem
      AND invoice              = @lt_keys-invoice
      AND invoiceyear          = @lt_keys-invoiceyear
      AND invoiceitem          = @lt_keys-invoiceitem
      "AND RDMaterialDocumentYear = @lt_keys-RDMaterialDocumentYear
      "AND RDMaterialDocument     = @lt_keys-RDMaterialDocument
      "AND RDMaterialDocumentItem  = @lt_keys-RDMaterialDocumentItem
     INTO TABLE @DATA(lt_matdoc) UP TO 1 ROWS.
        IF lt_matdoc[] IS INITIAL.
          APPEND VALUE #( %tky = tky
                %msg =  new_message( id       = 'ZCRRTDLVR' number   = '002' severity = if_abap_behv_message=>severity-error
                )   ) TO reported-zmm_materialdocumentitem.
          lv_check = abap_true.
        ENDIF.
        IF lt_matdoc[] IS NOT INITIAL.
          DATA(ls_matdoc) =     lt_matdoc[ 1 ].
          IF lv_action = 'CR'.
            IF ls_matdoc-matlwrhsstkqtyinmatlbaseunit LE 0 .
              APPEND VALUE #( %tky = tky
                   %msg =  new_message( id       = 'ZCRRTDLVR' number   = '003' severity = if_abap_behv_message=>severity-error
                   )   ) TO reported-zmm_materialdocumentitem.
              lv_check = abap_true.
            ENDIF.
            IF ls_matdoc-materialdocbalquant LE 0 .
              APPEND VALUE #( %tky = tky
                   %msg =  new_message( id       = 'ZCRRTDLVR' number   = '004' severity = if_abap_behv_message=>severity-error
                   )   ) TO reported-zmm_materialdocumentitem.
              lv_check = abap_true.
            ENDIF.
          ENDIF.
*          IF ls_matdoc-inspectionlot IS NOT INITIAL AND
*             ls_matdoc-insplotusagedecisionvaluation NE 'A'.
*            lv_check = abap_true.
*            IF lv_action = 'CR'.
*              APPEND VALUE #( %tky = zmm_cl_creditnotegr=>mt_postcrkeys[ 1 ]-%tky
*              %msg =  new_message( id       = 'ZCRRTDLVR' number   = '001' severity = if_abap_behv_message=>severity-error
*              )   ) TO reported-zmm_materialdocumentitem.
*            ELSE.
*              APPEND VALUE #( %tky = zmm_cl_creditnotegr=>mt_returndeliverykeys[ 1 ]-%tky
*              %msg =  new_message( id       = 'ZCRRTDLVR' number   = '001' severity = if_abap_behv_message=>severity-error
*              )   ) TO reported-zmm_materialdocumentitem.
*            ENDIF.
*
*          ENDIF.
          CHECK lv_check = abap_false.
          SELECT _item~supplierinvoice,_item~fiscalyear,_item~supplierinvoiceitem,
          _item~purchaseorder,_item~purchaseorderitem,
          _item~referencedocument,_item~referencedocumentfiscalyear,_item~referencedocumentitem,
          _item~quantityinpurchaseorderunit,_item~supplierinvoiceitemamount,
          _header~invoicegrossamount,_header~postingdate,_header~supplierinvoiceidbyinvcgparty
          FROM  i_suplrinvcitempurordrefapi01 WITH PRIVILEGED ACCESS AS _item
          INNER JOIN i_supplierinvoiceapi01 WITH PRIVILEGED ACCESS AS _header
          ON _item~supplierinvoice  = _header~supplierinvoice AND
          _item~fiscalyear  = _header~fiscalyear
           FOR ALL ENTRIES IN @lt_keys
          WHERE _item~supplierinvoice    = @lt_keys-invoice
          AND _item~fiscalyear           = @lt_keys-invoiceyear
          AND _item~supplierinvoiceitem  = @lt_keys-invoiceitem
          AND _header~isinvoice = 'X'
          AND _header~reversedocument IS INITIAL
          INTO TABLE @DATA(lt_suplrinvcitem).

          SELECT purchaseorder,purchaseorderitem, suppliermaterialnumber,
                     netpriceamount,netpricequantity,i_purchaseorderitemtp_2~taxcode,
                     _taxrate~igst,_taxrate~cgst,_taxrate~sgst
                      FROM i_purchaseorderitemtp_2 WITH PRIVILEGED ACCESS "#EC CI_NO_TRANSFORM
                     LEFT OUTER JOIN zz1_r_tax_code AS _taxrate
                     ON i_purchaseorderitemtp_2~taxcode = _taxrate~taxcode
              FOR ALL ENTRIES IN @lt_matdoc[]
              WHERE (  purchaseorder    = @lt_matdoc-purchaseorder
               AND purchaseorderitem = @lt_matdoc-purchaseorderitem )
               INTO TABLE @DATA(lt_purchaseorderitem).
          SELECT schedulingagreement AS purchaseorder ,schedulingagreementitem AS purchaseorderitem, material AS suppliermaterialnumber,
                      netpriceamount,netpricequantity,i_schedgagrmtitmapi01~taxcode,
                      _taxrate~igst,_taxrate~cgst,_taxrate~sgst
                       FROM i_schedgagrmtitmapi01 WITH PRIVILEGED ACCESS
               LEFT OUTER JOIN zz1_r_tax_code AS _taxrate
                     ON i_schedgagrmtitmapi01~taxcode = _taxrate~taxcode
               FOR ALL ENTRIES IN @lt_matdoc[]
               WHERE (  schedulingagreement    = @lt_matdoc-purchaseorder
                AND schedulingagreementitem = @lt_matdoc-purchaseorderitem )
                INTO TABLE @DATA(lt_schedgagrmtitm). "#EC CI_NO_TRANSFORM

          IF lv_action = 'CR'.
*          SELECT SupplierInvoice,FiscalYear,WithholdingTaxType,
*                 DocumentCurrency,WithholdingTaxCode,WithholdingTaxBaseAmount,
*                  ManuallyEnteredWhldgTaxAmount
*                  FROM I_SuplrInvcHeaderWhldgTaxAPI01 WITH PRIVILEGED ACCESS
*                  FOR ALL ENTRIES IN @lt_keys
*                  WHERE supplierinvoice    = @lt_keys-Invoice
*                  AND   fiscalyear         = @lt_keys-Invoiceyear
*                  INTO TABLE @DATA(lt_WhldgTax).
            SELECT * FROM i_supplierwithholdingtax WITH PRIVILEGED ACCESS
            WHERE supplier = @ls_matdoc-supplier
            AND companycode = @ls_matdoc-companycode
            AND iswithholdingtaxsubject = 'X'
            INTO TABLE @DATA(lt_whldgtax).

            DATA(ls_para_cr) = zmm_cl_creditnotegr=>mt_postcrkeys[ 1 ].

            READ TABLE lt_purchaseorderitem INTO DATA(ls_purchaseorderitem)
                                            WITH KEY purchaseorder = ls_matdoc-purchaseorder
                                            purchaseorderitem = ls_matdoc-purchaseorderitem.
            IF sy-subrc NE 0.
              READ TABLE lt_schedgagrmtitm INTO DATA(ls_schedgagrmtitm)
                                               WITH KEY purchaseorder = ls_matdoc-purchaseorder
                                               purchaseorderitem = ls_matdoc-purchaseorderitem.
              IF sy-subrc EQ 0.
                MOVE-CORRESPONDING ls_schedgagrmtitm TO ls_purchaseorderitem.
              ENDIF.
            ENDIF.
            IF   ls_purchaseorderitem-igst IS INITIAL AND
            ls_purchaseorderitem-sgst IS INITIAL AND
            ls_purchaseorderitem-cgst IS INITIAL.
              lv_check = abap_true.
              APPEND VALUE #( %tky = zmm_cl_creditnotegr=>mt_postcrkeys[ 1 ]-%tky
                %msg =  new_message( id       = 'ZCRRTDLVR' number   = '005' severity = if_abap_behv_message=>severity-error
                )   ) TO reported-zmm_materialdocumentitem.
            ENDIF.
            CHECK lv_check = abap_false.
            READ TABLE lt_suplrinvcitem INTO DATA(ls_suplrinvcitem)
                                            WITH KEY referencedocument  = ls_matdoc-materialdocument
                                            referencedocumentfiscalyear = ls_matdoc-materialdocumentyear
                                            referencedocumentitem       = ls_matdoc-materialdocumentitem.

            ls_invoice-%cid                                 = lv_cid.

            ls_invoice-%param-supplierinvoiceiscreditmemo   = abap_true.
            ls_invoice-%param-companycode                   = ls_matdoc-companycode.
            ls_invoice-%param-invoicingparty                = ls_matdoc-supplier.
            ls_invoice-%param-postingdate                   = lv_current_date. "ls_matdoc-postingdate.
            ls_invoice-%param-documentdate                  = ls_matdoc-documentdate.
            ls_invoice-%param-documentcurrency              = ls_matdoc-companycodecurrency.
            ls_purchaseorderitem-netpriceamount = ls_suplrinvcitem-supplierinvoiceitemamount /  ls_suplrinvcitem-quantityinpurchaseorderunit.
            ls_invoice-%param-invoicegrossamount = ls_para_cr-%param-menge * ls_purchaseorderitem-netpriceamount.

            ls_invoice-%param-invoicegrossamount = ls_invoice-%param-invoicegrossamount
              + ( ls_invoice-%param-invoicegrossamount * ls_purchaseorderitem-igst ) / 100

              + ( ls_invoice-%param-invoicegrossamount * ls_purchaseorderitem-cgst ) / 100

              + ( ls_invoice-%param-invoicegrossamount * ls_purchaseorderitem-sgst ) / 100.

            "ls_invoice-%param-invoicegrossamount            = ls_purchaseorderitem-NetPriceAmount * ls_para_cr-%param-menge .
            ls_invoice-%param-taxiscalculatedautomatically  = abap_true.
            ls_invoice-%param-taxdeterminationdate = lv_current_date. "ls_matdoc-documentdate.

            ls_invoice-%param-documentheadertext = ls_para_cr-%param-bktxt.
            ls_invoice-%param-supplierpostinglineitemtext = ls_invoice-%param-documentheadertext.
            ls_invoice-%param-supplierinvoiceidbyinvcgparty = ls_suplrinvcitem-supplierinvoiceidbyinvcgparty.
            "ls_invoice-%param-documentheadertext = ls_matdoc-materialdocument.
            ls_invoice-%param-invoicereference = ls_suplrinvcitem-supplierinvoice.
            ls_invoice-%param-invoicereferencefiscalyear = ls_suplrinvcitem-fiscalyear.
*          ls_invoice-%param-_taxes = VALUE #(
*                                        ( taxcode           = ls_purchaseorderitem-taxcode
*                                          documentcurrency  = ls_matdoc-companycodecurrency
*                                          taxamountindoccry = ( ( ls_suplrinvcitem-invoicegrossamount / ls_suplrinvcitem-quantityinpurchaseorderunit ) * ls_para_cr-%param-menge )
*                                                                   - ls_para_cr-%param-menge * ls_purchaseorderitem-netpriceamount )
*                                      ) ).
            CONCATENATE ls_suplrinvcitem-supplierinvoice ls_suplrinvcitem-fiscalyear ls_suplrinvcitem-supplierinvoiceitem INTO  DATA(lv_supplierinvoiceitemtext).
            ls_invoice-%param-_itemswithporeference = VALUE #(
          ( supplierinvoiceitem         = '00001'
            purchaseorder               = ls_matdoc-purchaseorder
            supplierinvoiceitemtext     = lv_supplierinvoiceitemtext
            purchaseorderitem           = ls_matdoc-purchaseorderitem
            documentcurrency            = ls_matdoc-companycodecurrency
            supplierinvoiceitemamount   = ls_para_cr-%param-menge * ls_purchaseorderitem-netpriceamount
            purchaseorderquantityunit   = ls_matdoc-entryunit
            quantityinpurchaseorderunit = ls_para_cr-%param-menge
            taxcode                     = ls_purchaseorderitem-taxcode
            referencedocument           = ls_matdoc-materialdocument
            referencedocumentfiscalyear = ls_matdoc-materialdocumentyear
            referencedocumentitem       = ls_matdoc-materialdocumentitem

      )
         ).
            IF lt_whldgtax[] IS NOT INITIAL.
              ls_invoice-%param-_withholdingtaxes = VALUE #( FOR ls_whldgtax IN lt_whldgtax
               (         withholdingtaxtype = ls_whldgtax-withholdingtaxtype
                         withholdingtaxcode = ls_whldgtax-withholdingtaxcode
                         documentcurrency = ls_matdoc-companycodecurrency
                         whldgtxbaseamtindoccry = '0.00'
                         mnllyenteredwhldgtxamtindoccry = '0.00'
                         whldgtaxisenteredmanually = 'X'
                         whldgtaxbaseisenteredmanually = 'X' )
              ).
            ENDIF.
            INSERT ls_invoice INTO TABLE lt_invoice.

            MODIFY ENTITIES OF i_supplierinvoicetp FORWARDING PRIVILEGED
            ENTITY supplierinvoice
            EXECUTE  create FROM lt_invoice
            FAILED DATA(ls_failed)
            REPORTED DATA(ls_reported)
            MAPPED DATA(ls_mapped).

            IF ls_failed IS NOT INITIAL.

              LOOP AT ls_reported-supplierinvoice INTO DATA(ls_reported_supplierinvoice) .
                DATA(lv_message) = ls_reported_supplierinvoice-%msg.
                .
                " ls_reported_supplierinvoice-%msg->if_t100_dyn_msg~msgv1

                APPEND VALUE #( %tky = zmm_cl_creditnotegr=>mt_postcrkeys[ 1 ]-%tky %msg =  new_message(
                                                                                        id       = lv_message->if_t100_message~t100key-msgid
                                                                                        number   = lv_message->if_t100_message~t100key-msgno
                                                                                        severity = lv_message->m_severity
                                                                                        v1       = lv_message->if_t100_dyn_msg~msgv1
                                                                                        v2       = lv_message->if_t100_dyn_msg~msgv2
                                                                                        v3       = lv_message->if_t100_dyn_msg~msgv3
                                                                                        v4       = lv_message->if_t100_dyn_msg~msgv4
                                                                                      )   ) TO reported-zmm_materialdocumentitem.
              ENDLOOP.
              "Error handling
            ELSE.
*            APPEND VALUE #( %tky = zmm_cl_creditnotegr=>mt_postcrkeys[ 1 ]-%tky %msg =  new_message_with_text(
*                                                                                          severity = if_abap_behv_message=>severity-success
*                                                                                          text     = 'Credit Note Posted Successfully'
*                                                                                        )   ) TO reported-zmm_materialdocumentitem.
            ENDIF.
          ENDIF.
          IF lv_action = 'RD'.
            DATA(ls_para_rd) = zmm_cl_creditnotegr=>mt_returndeliverykeys[ 1 ].
            SELECT SINGLE  supplierinvoice,fiscalyear,supplierinvoiceitem,
                           quantityinpurchaseorderunit,purchaseorder,purchaseorderitem,
                           orderpriceunit   FROM   z_isuplrinvcitempurordrefapi01
                           WHERE supplierinvoice = @tky-supplierinvoice
                           AND fiscalyear = @tky-fiscalyear
                           AND supplierinvoiceitem = @tky-supplierinvoiceitem
                           INTO @DATA(ls_creditnote_quant).
            CONCATENATE ls_para_rd-supplierinvoice ls_para_rd-fiscalyear INTO DATA(lv_materialdocumentheadertext).


            SELECT materialdocument, materialdocumentyear, materialdocumentitem, purchaseorder,
                   purchaseorderitem, batch, goodsmovementtype,quantityinentryunit,quantityinbaseunit,plant,material,MaterialBaseUnit
              FROM i_materialdocumentitem_2
              WHERE materialdocument     = @tky-materialdocument
                AND materialdocumentyear = @tky-materialdocumentyear
                AND purchaseorder        = @ls_creditnote_quant-purchaseorder
                AND purchaseorderitem    = @ls_creditnote_quant-purchaseorderitem

              INTO TABLE @DATA(lt_matdoc_items).


            DATA(lv_batch) = VALUE #( lt_matdoc_items[ purchaseorder     = ls_creditnote_quant-purchaseorder
                                                       purchaseorderitem = ls_creditnote_quant-purchaseorderitem
                                                       GoodsMovementType = '101' ]-batch OPTIONAL ).


            DATA(lv_is_subcontracting) = COND abap_bool(
      WHEN line_exists( lt_matdoc_items[ goodsmovementtype = '544' ] ) OR
           line_exists( lt_matdoc_items[ goodsmovementtype = '546' ] ) OR
           line_exists( lt_matdoc_items[ goodsmovementtype = '543' ] ) OR
           line_exists( lt_matdoc_items[ goodsmovementtype = '545' ] )
      THEN abap_true
      ELSE abap_false
    ).

            TYPES ty_items TYPE TABLE FOR CREATE i_materialdocumenttp\_materialdocumentitem.
            DATA(lt_item_data) = VALUE ty_items( ( %cid_ref = 'CID_001' ) ).
            DATA(ls_item_data) = lt_item_data[ 1 ].
            CLEAR:lt_item_data,ls_item_data.
            ls_item_data-%cid_ref = 'CID_001' .
            DATA: lv_parent_line_num TYPE n LENGTH 6.
            lv_parent_line_num = '000001'.
            DATA(lv_parent_qty) = COND menge_d( WHEN lv_is_subcontracting = abap_true
                                                           THEN 0
                                                           ELSE ls_creditnote_quant-quantityinpurchaseorderunit ).

            " --- BUILD PARENT LINE (122) ---
            APPEND  VALUE #(
              %cid                         = 'CID_ITM_001'
              materialdocumentitem         = ls_matdoc-materialdocumentitem
              plant                        = ls_matdoc-plant
              material                     = ls_matdoc-material
              materialdocumentline         = lv_parent_line_num
              goodsmovementtype            = '122'
              storagelocation              = ls_para_rd-%param-lgort
*              quantityinentryunit          = lv_parent_qty
*            quantityinbaseunit           = lv_parent_qty
             quantityinentryunit          = ls_creditnote_quant-quantityinpurchaseorderunit
              quantityinbaseunit           = ls_creditnote_quant-quantityinpurchaseorderunit
      entryunit                    = ls_matdoc-entryunit
              materialbaseunit             = ls_matdoc-materialbaseunit
              batch                        = lv_batch
              supplier                     = ls_matdoc-supplier
              purchaseorder                = ls_matdoc-purchaseorder
              purchaseorderitem            = ls_matdoc-purchaseorderitem
              goodsmovementreasoncode      = ls_para_rd-%param-mvmtrsn
              invtrymgmtreferencedocument  = ls_matdoc-materialdocument
              invtrymgmtrefdocumentitem    = ls_matdoc-materialdocumentitem
              referencedocumentfiscalyear  = ls_matdoc-materialdocumentyear
              yy1_del_note_qty_mmi         = ls_creditnote_quant-quantityinpurchaseorderunit
              yy1_del_note_qty_mmiu        = ls_matdoc-entryunit
            goodsmovementrefdoctype      = 'B'
              %control-plant                        = cl_abap_behv=>flag_changed
              %control-material                     = cl_abap_behv=>flag_changed
              %control-goodsmovementtype            = cl_abap_behv=>flag_changed
              %control-storagelocation              = cl_abap_behv=>flag_changed
              %control-quantityinentryunit          = cl_abap_behv=>flag_changed
              %control-entryunit                    = cl_abap_behv=>flag_changed
              %control-quantityinbaseunit           = cl_abap_behv=>flag_changed
              %control-materialbaseunit             = cl_abap_behv=>flag_changed
              %control-batch                        = cl_abap_behv=>flag_changed
              %control-supplier                     = cl_abap_behv=>flag_changed
              %control-purchaseorder                = cl_abap_behv=>flag_changed
              %control-purchaseorderitem            = cl_abap_behv=>flag_changed
              %control-goodsmovementreasoncode      = cl_abap_behv=>flag_changed
              %control-invtrymgmtreferencedocument  = cl_abap_behv=>flag_changed
              %control-invtrymgmtrefdocumentitem    = cl_abap_behv=>flag_changed
              %control-referencedocumentfiscalyear  = cl_abap_behv=>flag_changed
              %control-materialdocumentline         = cl_abap_behv=>flag_changed
               %control-goodsmovementrefdoctype         = cl_abap_behv=>flag_changed
            )  TO ls_item_data-%target.

            IF lv_is_subcontracting = abap_true.

              DATA: lv_child_line_num TYPE n LENGTH 6.
              lv_child_line_num = lv_parent_line_num.
              LOOP AT lt_matdoc_items INTO DATA(ls_component) WHERE goodsmovementtype = '543' OR goodsmovementtype = '544'
                                                                                                OR  goodsmovementtype = '545' OR goodsmovementtype = '546'.
                lv_child_line_num += 1.

                DATA(lv_calc_entry_qty) = CONV menge_d( ( ls_component-quantityinentryunit / ls_matdoc-quantityinentryunit ) * ls_creditnote_quant-quantityinpurchaseorderunit ).
                DATA(lv_calc_base_qty)  =  CONV menge_d( ( ls_component-quantityinbaseunit / ls_matdoc-quantityinbaseunit ) * ls_creditnote_quant-quantityinpurchaseorderunit ).

                APPEND VALUE #(
                  %cid                         = |CID_ITM_00{ lv_child_line_num }|
                  materialdocumentitem         = ls_component-materialdocumentitem
                  plant                        = ls_component-plant
                  material                     = ls_component-material
                  goodsmovementtype            = ls_component-goodsmovementtype + 1
                  storagelocation              = ls_para_rd-%param-lgort

                  " Injected calculated proportional quantities here:
                  quantityinentryunit          = lv_calc_entry_qty
                  quantityinbaseunit           = lv_calc_base_qty
*
                  entryunit                    = ls_component-materialbaseunit
                 materialbaseunit             = ls_component-materialbaseunit
                  batch                        = ls_component-batch
                  purchaseorder                = ls_component-purchaseorder
                  purchaseorderitem            = ls_component-purchaseorderitem
             "     goodsmovementrefdoctype      = 'O'
                  invtrymgmtreferencedocument  = ls_matdoc-materialdocument
                  invtrymgmtrefdocumentitem    = ls_component-materialdocumentitem
                  referencedocumentfiscalyear  = ls_matdoc-materialdocumentyear
                materialdocumentline         = lv_child_line_num
                  materialdocumentparentline   = lv_parent_line_num
                   goodsmovementrefdoctype      =  'B'
                  %control-plant                        = cl_abap_behv=>flag_changed
                  %control-material                     = cl_abap_behv=>flag_changed
                  %control-goodsmovementtype            = cl_abap_behv=>flag_changed
                  %control-storagelocation              = cl_abap_behv=>flag_changed
                  %control-quantityinentryunit          = cl_abap_behv=>flag_changed
                  %control-entryunit                    = cl_abap_behv=>flag_changed
                  %control-quantityinbaseunit           = cl_abap_behv=>flag_changed
                  %control-materialbaseunit             = cl_abap_behv=>flag_changed
                  %control-batch                        = cl_abap_behv=>flag_changed
                  %control-purchaseorder                = cl_abap_behv=>flag_changed
                  %control-purchaseorderitem            = cl_abap_behv=>flag_changed
*                  %control-goodsmovementrefdoctype      = cl_abap_behv=>flag_changed
                  %control-invtrymgmtreferencedocument  = cl_abap_behv=>flag_changed
                  %control-invtrymgmtrefdocumentitem    = cl_abap_behv=>flag_changed
                  %control-referencedocumentfiscalyear  = cl_abap_behv=>flag_changed
                  %control-materialdocumentline         = cl_abap_behv=>flag_changed
                   %control-materialdocumentparentline         = cl_abap_behv=>flag_changed
                     %control-goodsmovementrefdoctype         = cl_abap_behv=>flag_changed
                ) TO ls_item_data-%target.
              ENDLOOP.
            ENDIF.
            APPEND ls_item_data TO lt_item_data.
            MODIFY ENTITIES OF i_materialdocumenttp PRIVILEGED
                       ENTITY materialdocument
                       CREATE FROM VALUE #( ( %cid                          = 'CID_001'
                                              goodsmovementcode             = '01'
                                              postingdate                   = lv_current_date "ls_matdoc-postingdate
                                              documentdate                  = ls_matdoc-documentdate
                                              referencedocument             = ls_matdoc-referencedocument
                                              materialdocumentheadertext    = lv_materialdocumentheadertext
                                              %control-goodsmovementcode    = cl_abap_behv=>flag_changed
                                              %control-postingdate          = cl_abap_behv=>flag_changed
                                              %control-documentdate         = cl_abap_behv=>flag_changed
                                              %control-referencedocument    = cl_abap_behv=>flag_changed
                                              %control-materialdocumentheadertext = cl_abap_behv=>flag_changed
                                          ) )
                       ENTITY materialdocument
                       CREATE BY \_materialdocumentitem
                       FROM lt_item_data
*                       FROM VALUE #( (
*                                       %cid_ref = 'CID_001'
*                                       %target = VALUE #( ( %cid                           = 'CID_ITM_001'
*
*                                                            plant                          = ls_matdoc-plant
*                                                            material                       = ls_matdoc-material
*                                                            materialdocumentline           = ls_matdoc-materialdocumentitem
*                                                            goodsmovementtype              = '122'
*                                                            storagelocation                = ls_para_rd-%param-lgort "ls_matdoc-storagelocation
*                                                            quantityinentryunit            = ls_creditnote_quant-quantityinpurchaseorderunit
*                                                            entryunit                      = ls_matdoc-entryunit
*                                                            quantityinbaseunit             = ls_creditnote_quant-quantityinpurchaseorderunit
*                                                            materialbaseunit               = ls_matdoc-materialbaseunit
*                                                            batch                          = lv_batch
*                                                            supplier                       = ls_matdoc-supplier
*                                                            purchaseorder                  =  ls_matdoc-purchaseorder
*                                                            purchaseorderitem              =  ls_matdoc-purchaseorderitem
*                                                            goodsmovementrefdoctype        = lv_ref_doc_type
*                                                            goodsmovementreasoncode        = ls_para_rd-%param-mvmtrsn
*                                                            invtrymgmtreferencedocument    = ls_matdoc-materialdocument
*                                                            invtrymgmtrefdocumentitem      = ls_matdoc-materialdocumentitem
*                                                            referencedocumentfiscalyear    = ls_matdoc-materialdocumentyear
*                                                            yy1_del_note_qty_mmi = ls_creditnote_quant-quantityinpurchaseorderunit
*                                                            yy1_del_note_qty_mmiu = ls_matdoc-entryunit
*
*                                                            %control-plant                 = cl_abap_behv=>flag_changed
*                                                            %control-material              = cl_abap_behv=>flag_changed
*                                                            %control-goodsmovementtype     = cl_abap_behv=>flag_changed
*                                                            %control-storagelocation       = cl_abap_behv=>flag_changed
*                                                            %control-quantityinentryunit   = cl_abap_behv=>flag_changed
*                                                            %control-entryunit             = cl_abap_behv=>flag_changed
*                                                            %control-quantityinbaseunit    = cl_abap_behv=>flag_changed
*                                                            %control-materialbaseunit      = cl_abap_behv=>flag_changed
*                                                            %control-batch                 = cl_abap_behv=>flag_changed
*                                                            %control-supplier              = cl_abap_behv=>flag_changed
*                                                            %control-purchaseorder         = cl_abap_behv=>flag_changed
*                                                            %control-purchaseorderitem     = cl_abap_behv=>flag_changed
*                                                            %control-goodsmovementrefdoctype         = cl_abap_behv=>flag_changed
*                                                            %control-goodsmovementreasoncode     = cl_abap_behv=>flag_changed
*                                                            %control-invtrymgmtreferencedocument         = cl_abap_behv=>flag_changed
*                                                            %control-invtrymgmtrefdocumentitem     = cl_abap_behv=>flag_changed
*                                                            %control-referencedocumentfiscalyear     = cl_abap_behv=>flag_changed
*                                                            %control-yy1_del_note_qty_mmi = cl_abap_behv=>flag_changed
*                                                            %control-yy1_del_note_qty_mmiu = cl_abap_behv=>flag_changed
*                                                        ) )
*
*
*                                   ) )
                       MAPPED   DATA(ls_create_mapped)
                       FAILED   DATA(ls_create_failed)
                       REPORTED DATA(ls_create_reported).
            IF ls_create_failed IS NOT INITIAL.

              LOOP AT ls_create_reported-materialdocument INTO DATA(ls_reported_materialdocument) .
                lv_message = ls_reported_materialdocument-%msg.


                APPEND VALUE #( %tky = zmm_cl_creditnotegr=>mt_returndeliverykeys[ 1 ]-%tky %msg =  new_message(
                                                                                        id       = lv_message->if_t100_message~t100key-msgid
                                                                                        number   = lv_message->if_t100_message~t100key-msgno
                                                                                        severity = lv_message->m_severity
                                                                                        v1       = lv_message->if_t100_dyn_msg~msgv1
                                                                                        v2       = lv_message->if_t100_dyn_msg~msgv2
                                                                                        v3       = lv_message->if_t100_dyn_msg~msgv3
                                                                                        v4       = lv_message->if_t100_dyn_msg~msgv4
                                                                                      )   ) TO reported-zmm_materialdocumentitem.
              ENDLOOP.
              LOOP AT ls_create_reported-materialdocumentitem INTO DATA(ls_reported_materialdocitem) .
                lv_message = ls_reported_materialdocitem-%msg.


                APPEND VALUE #( %tky = zmm_cl_creditnotegr=>mt_returndeliverykeys[ 1 ]-%tky %msg =  new_message(
                                                                                        id       = lv_message->if_t100_message~t100key-msgid
                                                                                        number   = lv_message->if_t100_message~t100key-msgno
                                                                                        severity = lv_message->m_severity
                                                                                        v1       = lv_message->if_t100_dyn_msg~msgv1
                                                                                        v2       = lv_message->if_t100_dyn_msg~msgv2
                                                                                        v3       = lv_message->if_t100_dyn_msg~msgv3
                                                                                        v4       = lv_message->if_t100_dyn_msg~msgv4
                                                                                      )   ) TO reported-zmm_materialdocumentitem.
              ENDLOOP.
              "Error handling
            ELSE.

*            APPEND VALUE #( %tky = zmm_cl_creditnotegr=>mt_returndeliverykeys[ 1 ]-%tky %msg =  new_message_with_text(
*                                                                                          severity = if_abap_behv_message=>severity-success
*                                                                                          text     = 'Return Delivery Posted Successfully'
*                                                                                        )
*
*                                                                                          ) TO reported-zmm_materialdocumentitem.
            ENDIF.
          ENDIF.
        ENDIF.
      ENDIF.
    ELSEIF lv_action = 'EW'.

    ENDIF.

  ENDMETHOD.

  METHOD check_before_save.
  ENDMETHOD.

  METHOD save.

    IF zmm_cl_creditnotegr=>ms_ewaybill IS NOT INITIAL.
      MODIFY zzewaybill FROM @zmm_cl_creditnotegr=>ms_ewaybill.
    ENDIF.
    IF zmm_cl_creditnotegr=>mt_return[] IS NOT INITIAL.
      DATA: application_log TYPE REF TO if_bali_log,
            lv_externalid   TYPE cl_bali_header_setter=>ty_external_id.
      CONCATENATE zmm_cl_creditnotegr=>ms_ewaybill-docno  zmm_cl_creditnotegr=>ms_ewaybill-gjahr INTO lv_externalid.
      TRY.
          application_log = cl_bali_log=>create_with_header(
                                 header = cl_bali_header_setter=>create( object      = 'ZMM_EWAYBILL'
                                                                         subobject   = 'ZMM_EWAYBILL'
                                                                         external_id = lv_externalid ) ).
          LOOP AT zmm_cl_creditnotegr=>mt_return[] INTO DATA(ls_return).

            DATA(application_log_free_text) = cl_bali_free_text_setter=>create(
                                   severity = if_bali_constants=>c_severity_status
                                   text = CONV #( ls_return-message ) ).
            application_log_free_text->set_detail_level( detail_level = '1' ).
            application_log->add_item( item = application_log_free_text ).
            cl_bali_log_db=>get_instance( )->save_log(
                                                       log = application_log
                                                       assign_to_current_appl_job = abap_true
                                                       ).
          ENDLOOP.
        CATCH cx_bali_runtime ##NO_HANDLER.
          "handle exception
      ENDTRY.
    ENDIF.
  ENDMETHOD.

  METHOD cleanup.
  ENDMETHOD.

  METHOD cleanup_finalize.
    CLEAR:zmm_cl_creditnotegr=>mt_returndeliverykeys,
    zmm_cl_creditnotegr=>mt_postcrkeys,
    zmm_cl_creditnotegr=>ms_ewaybill.

  ENDMETHOD.

ENDCLASS.
