CLASS zcl_purchase_voucher DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    TYPES : tt_read_keys    TYPE TABLE FOR READ IMPORT zi_purchase_vchr_head,
            tt_read_rslt    TYPE TABLE FOR READ RESULT zi_purchase_vchr_head,
            tt_priview_rslt TYPE TABLE FOR ACTION RESULT zi_purchase_vchr_head~priview,
            tt_print_rslt   TYPE TABLE FOR ACTION RESULT zi_purchase_vchr_head~zip,
            tt_print_keys   TYPE TABLE FOR ACTION IMPORT zi_purchase_vchr_head~zip,
            tt_priview_keys TYPE TABLE FOR ACTION IMPORT zi_purchase_vchr_head~priview.

    TYPES : tt_fail_early TYPE RESPONSE FOR FAILED EARLY zi_purchase_vchr_head,
            tt_rept_early TYPE RESPONSE FOR REPORTED EARLY zi_purchase_vchr_head,
            tt_mapp_early TYPE RESPONSE FOR MAPPED EARLY zi_purchase_vchr_head.


    METHODS: read   IMPORTING keys     TYPE tt_read_keys
                    CHANGING  result   TYPE tt_read_rslt
                              failed   TYPE tt_fail_early
                              reported TYPE tt_rept_early,

      print_doc IMPORTING keys     TYPE tt_print_keys
                CHANGING  result   TYPE tt_print_rslt
                          mapped   TYPE tt_mapp_early
                          failed   TYPE tt_fail_early
                          reported TYPE tt_rept_early,

      priview1 IMPORTING keys     TYPE tt_priview_keys
               CHANGING  result   TYPE tt_priview_rslt
                         mapped   TYPE tt_mapp_early
                         failed   TYPE tt_fail_early
                         reported TYPE tt_rept_early   .
    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_PURCHASE_VOUCHER IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
  ENDMETHOD.


  METHOD print_doc.
    DATA: lv_uuid TYPE sysuuid_x16,
          lv_url  TYPE string.


    IF keys IS NOT INITIAL.
      SELECT *
         FROM zi_purchase_vchr_head
          FOR ALL ENTRIES IN @keys
        WHERE companycode EQ @keys-companycode
          AND accountingdocument EQ @keys-accountingdocument
          AND fiscalyear EQ @keys-fiscalyear
         INTO TABLE @DATA(lt_invoices).

      IF lt_invoices IS NOT INITIAL.
        TRY.
            DATA(lo_form) = cl_fp_form_reader=>create_form_reader( CONV #( 'ZFM_PURCHASE_VOUCHER' ) ).
            DATA(lo_fdp_util) = cl_fp_fdp_services=>get_instance( lo_form->get_fdp_name( ) ).
            DATA(lo_zip)  = NEW cl_abap_zip( ).
            DATA lv_pdf_binary TYPE xstring.
            DATA ls_response TYPE zst_purchase_voucher.
            DATA output TYPE string.
            DATA(lv_layout) = lo_form->get_layout( ).
            DATA(lv_embed)  = lo_form->get_font_embed( ).

            LOOP AT lt_invoices INTO DATA(ls_invoice).

              DATA(lt_keys) = lo_fdp_util->get_keys( ).
              ASSIGN lt_keys[ name = 'COMPANYCODE' ] TO FIELD-SYMBOL(<fs_compcde>).
              IF <fs_compcde> IS ASSIGNED.
                <fs_compcde>-value = ls_invoice-companycode.
              ENDIF.

              ASSIGN lt_keys[ name = 'ACCOUNTINGDOCUMENT' ] TO FIELD-SYMBOL(<fs_doc>).
              IF <fs_doc> IS ASSIGNED.
                <fs_doc>-value = ls_invoice-accountingdocument.
              ENDIF.

              ASSIGN lt_keys[ name = 'FISCALYEAR' ] TO FIELD-SYMBOL(<fs_fisyer>).
              IF <fs_fisyer> IS ASSIGNED.
                <fs_fisyer>-value = ls_invoice-fiscalyear.
              ENDIF.

              TRY.
                  DATA(lv_xml) = lo_fdp_util->read_to_xml_v2( lt_keys ).

                  cl_fp_ads_util=>render_pdf(
                      EXPORTING
                        iv_locale     = 'en_US'
                        iv_xdp_layout = lv_layout
                        iv_xml_data   = lv_xml
                        is_options    = VALUE #( trace_level = 0 embed_fonts = lv_embed )
                      IMPORTING
                        ev_pdf        = lv_pdf_binary
                    ).
                  IF lv_pdf_binary IS NOT INITIAL.
                    output  = cl_web_http_utility=>encode_x_base64( lv_pdf_binary ).
                  ENDIF.
                  IF output IS NOT INITIAL.
                    ls_invoice-pdf_url = output.
                    ls_invoice-status  = 'SUCCESS'.
                    ls_invoice-message = 'Pdf file generated successfully'.
                  ENDIF.

                CATCH cx_fp_fdp_error cx_fp_ads_util INTO DATA(lx_loop_error).
                  lx_loop_error->if_message~get_longtext( ).

              ENDTRY.
              MODIFY lt_invoices FROM ls_invoice TRANSPORTING pdf_url status message .
              CLEAR : ls_invoice.
            ENDLOOP.


            IF lt_invoices IS NOT INITIAL.

              result = VALUE #( FOR ls_invoice1 IN lt_invoices
                              ( %key   = CORRESPONDING #( ls_invoice1 )
                                %param = CORRESPONDING #( ls_invoice1 ) ) ).

            ENDIF.


            DATA lv_error TYPE abap_bool VALUE abap_false.

          CATCH cx_fp_fdp_error cx_fp_ads_util INTO DATA(lx_loop_error1).
            lv_error = abap_true.
            lx_loop_error1->if_message~get_longtext( ).

          CATCH cx_fp_form_reader INTO DATA(lx_form_reader).
            DATA(lv_msg) = lx_form_reader->get_text( ).
            "handle exception
        ENDTRY.
      ENDIF.
    ENDIF.
  ENDMETHOD.


  METHOD priview1.
    DATA: lv_uuid TYPE sysuuid_x16,
          lv_url  TYPE string.
    DATA ls_response TYPE zst_purchase_voucher.
    DATA lv_error TYPE abap_bool VALUE abap_false.
    IF keys IS NOT INITIAL.
      SELECT *
         FROM zi_purchase_vchr_head
          FOR ALL ENTRIES IN @keys
        WHERE companycode EQ @keys-companycode
          AND accountingdocument EQ @keys-accountingdocument
          AND fiscalyear EQ @keys-fiscalyear
         INTO TABLE @DATA(lt_invoices).

      IF lt_invoices IS NOT INITIAL.
        TRY.
            DATA(lo_form) = cl_fp_form_reader=>create_form_reader( CONV #( 'ZFM_PURCHASE_VOUCHER' ) ).
            DATA(lo_fdp_util) = cl_fp_fdp_services=>get_instance( lo_form->get_fdp_name( ) ).
            DATA(lo_zip)  = NEW cl_abap_zip( ).

            DATA(lv_layout) = lo_form->get_layout( ).
            DATA(lv_embed)  = lo_form->get_font_embed( ).

            LOOP AT lt_invoices INTO DATA(ls_invoice).

              DATA(lt_keys) = lo_fdp_util->get_keys( ).
              ASSIGN lt_keys[ name = 'COMPANYCODE' ] TO FIELD-SYMBOL(<fs_compcde>).
              IF <fs_compcde> IS ASSIGNED.
                <fs_compcde>-value = ls_invoice-companycode.
              ENDIF.

              ASSIGN lt_keys[ name = 'ACCOUNTINGDOCUMENT' ] TO FIELD-SYMBOL(<fs_doc>).
              IF <fs_doc> IS ASSIGNED.
                <fs_doc>-value = ls_invoice-accountingdocument.
              ENDIF.

              ASSIGN lt_keys[ name = 'FISCALYEAR' ] TO FIELD-SYMBOL(<fs_fisyer>).
              IF <fs_fisyer> IS ASSIGNED.
                <fs_fisyer>-value = ls_invoice-fiscalyear.
              ENDIF.

              TRY.
                  DATA(lv_xml) = lo_fdp_util->read_to_xml_v2( lt_keys ).

                  cl_fp_ads_util=>render_pdf(
                      EXPORTING
                        iv_locale     = 'en_US'
                        iv_xdp_layout = lv_layout
                        iv_xml_data   = lv_xml
                        is_options    = VALUE #( trace_level = 0 embed_fonts = lv_embed )
                      IMPORTING
                        ev_pdf        = DATA(lv_pdf_binary)
                    ).
                  DATA(lv_filename) = |Invoice_{ ls_invoice-accountingdocument } { sy-uname }.pdf|.

                  lo_zip->add( name    = lv_filename
                               content = lv_pdf_binary ).


                CATCH cx_fp_fdp_error cx_fp_ads_util INTO DATA(lx_loop_error).
                  lx_loop_error->if_message~get_longtext( ).

              ENDTRY.

            ENDLOOP.
            DATA(lv_zip_binary) = lo_zip->save( ).
            IF lv_pdf_binary IS NOT INITIAL.
              DATA(output)  = cl_web_http_utility=>encode_x_base64( lv_pdf_binary ).
            ENDIF.
            IF output IS NOT INITIAL.
              ls_response-status  = 'SUCCESS'.
              ls_response-message = 'ZIP file generated successfully'.
              ls_response-pdf_url = output.

              result = VALUE #( ( %key   = CORRESPONDING #(  ls_invoice )
                                  %param = ls_response ) ).

            ENDIF.

          CATCH cx_fp_fdp_error cx_fp_ads_util INTO DATA(lx_loop_error1).
            lv_error = abap_true.
            lx_loop_error1->if_message~get_longtext( ).
            lx_loop_error1->if_message~get_longtext( ).
            ls_response-status  = 'ERROR'.
            ls_response-message = lx_loop_error1->get_text( ).
          CATCH cx_fp_form_reader INTO DATA(lx_form).

            DATA(lv_msg) = lx_form->get_text( ).
            "handle exception
        ENDTRY.
      ENDIF.
    ENDIF.
  ENDMETHOD.


  METHOD read.
    IF keys IS NOT INITIAL.
      SELECT *
        FROM zi_purchase_vchr_head
         FOR ALL ENTRIES IN @keys
       WHERE companycode EQ @keys-companycode
         AND accountingdocument EQ @keys-accountingdocument
         AND fiscalyear EQ @keys-fiscalyear
        INTO TABLE @DATA(lt_read).

      IF lt_read IS NOT INITIAL.
        result = CORRESPONDING #( lt_read ).
      ENDIF.
    ENDIF.
    FREE: lt_read.
  ENDMETHOD.
ENDCLASS.
