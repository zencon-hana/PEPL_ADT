CLASS zcl_po_amdement DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    TYPES : tt_read_keys        TYPE TABLE FOR READ IMPORT zi_po_amedement,
            tt_result_keys      TYPE TABLE FOR READ RESULT zi_po_amedement,
            tt_failed_keys      TYPE RESPONSE FOR FAILED EARLY zi_po_amedement,
            tt_report_keys      TYPE RESPONSE FOR REPORTED EARLY zi_po_amedement,

            tt_priview_keys     TYPE TABLE FOR ACTION IMPORT zi_po_amedement~priview,
            tt_priview_result   TYPE TABLE FOR ACTION RESULT zi_po_amedement~priview,
            tt_priview_mapped   TYPE RESPONSE FOR MAPPED EARLY zi_po_amedement,
            tt_priview_failed   TYPE RESPONSE FOR FAILED EARLY zi_po_amedement,
            tt_priview_reported TYPE RESPONSE FOR REPORTED EARLY zi_po_amedement,

            tt_zip_keys         TYPE TABLE FOR ACTION IMPORT zi_po_amedement~zip,
            tt_zip_result       TYPE TABLE FOR ACTION RESULT zi_po_amedement~zip,
            tt_zip_mapped       TYPE RESPONSE FOR MAPPED EARLY zi_po_amedement,
            tt_zip_failed       TYPE RESPONSE FOR FAILED EARLY zi_po_amedement,
            tt_zip_reported     TYPE RESPONSE FOR REPORTED EARLY zi_po_amedement.

    METHODS : read IMPORTING keys     TYPE tt_read_keys
                   CHANGING  result   TYPE tt_result_keys
                             failed   TYPE tt_failed_keys
                             reported TYPE tt_report_keys,

      priview IMPORTING keys     TYPE tt_priview_keys
              CHANGING  result   TYPE tt_priview_result
                        mapped   TYPE tt_priview_mapped
                        failed   TYPE tt_priview_failed
                        reported TYPE tt_priview_reported,

      zip IMPORTING keys     TYPE tt_zip_keys
          CHANGING  result   TYPE tt_zip_result
                    mapped   TYPE tt_zip_mapped
                    failed   TYPE tt_zip_failed
                    reported TYPE tt_zip_reported.
    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_PO_AMDEMENT IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
  ENDMETHOD.


  METHOD priview.
    DATA: lv_uuid TYPE sysuuid_x16,
          lv_url  TYPE string.


    IF keys IS NOT INITIAL.
      SELECT *
         FROM zi_po_amedement
          FOR ALL ENTRIES IN @keys
   WHERE zprid EQ @keys-zprid
      and lifnr eq @keys-lifnr
         AND ebeln EQ @keys-ebeln
         AND ebelp EQ @keys-ebelp
*         AND kschl EQ @keys-kschl
*         AND newfr EQ @keys-newfr

         INTO TABLE @DATA(lt_invoices).


      IF lt_invoices IS NOT INITIAL.
        TRY.
            DATA(lo_form) = cl_fp_form_reader=>create_form_reader( CONV #( 'ZFM_VPR_PRINT' ) ).
            DATA(lo_fdp_util) = cl_fp_fdp_services=>get_instance( lo_form->get_fdp_name( ) ).
            DATA(lo_zip)  = NEW cl_abap_zip( ).
            DATA lv_pdf_binary TYPE xstring.
            DATA ls_response TYPE zst_vpr_print.
            DATA output TYPE string.
            DATA(lv_layout) = lo_form->get_layout( ).
            DATA(lv_embed)  = lo_form->get_font_embed( ).

            LOOP AT lt_invoices INTO DATA(ls_invoice).

              DATA(lt_keys) = lo_fdp_util->get_keys( ).
              ASSIGN lt_keys[ name = 'ZPRID' ] TO FIELD-SYMBOL(<fs_zprid>).
              IF <fs_zprid> IS ASSIGNED.
                <fs_zprid>-value = ls_invoice-zprid.
              ENDIF.

              ASSIGN lt_keys[ name = 'LIFNR' ] TO FIELD-SYMBOL(<fs_lifnr>).
              IF <fs_lifnr> IS ASSIGNED.
                <fs_lifnr>-value = ls_invoice-lifnr.
              ENDIF.

              ASSIGN lt_keys[ name = 'EBELN' ] TO FIELD-SYMBOL(<fs_ebeln>).
              IF <fs_ebeln> IS ASSIGNED.
                <fs_ebeln>-value = ls_invoice-ebeln.
              ENDIF.

              ASSIGN lt_keys[ name = 'EBELP' ] TO FIELD-SYMBOL(<fs_ebelp>).
              IF <fs_ebelp> IS ASSIGNED.
                <fs_ebelp>-value = ls_invoice-ebelp.
              ENDIF.

*              ASSIGN lt_keys[ name = 'KSCHL' ] TO FIELD-SYMBOL(<fs_kschl>).
*              IF <fs_kschl> IS ASSIGNED.
*                <fs_kschl>-value = ls_invoice-kschl.
*              ENDIF.
*
*              ASSIGN lt_keys[ name = 'NEWFR' ] TO FIELD-SYMBOL(<fs_newfr>).
*              IF <fs_newfr> IS ASSIGNED.
*                <fs_newfr>-value = ls_invoice-newfr.
*              ENDIF.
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

          CATCH cx_fp_form_reader.
            "handle exception
        ENDTRY.
      ENDIF.
    ENDIF.
  ENDMETHOD.


  METHOD read.
    IF keys IS NOT INITIAL.
    SELECT *
         FROM zi_po_amedement
          FOR ALL ENTRIES IN @keys
   WHERE zprid EQ @keys-zprid
      and lifnr eq @keys-lifnr
         AND ebeln EQ @keys-ebeln
         AND ebelp EQ @keys-ebelp
*         AND kschl EQ @keys-kschl
*         AND newfr EQ @keys-newfr
      INTO TABLE @DATA(lt_read).

      IF lt_read IS NOT INITIAL.
        result = CORRESPONDING #( lt_read ).
      ENDIF.
    ENDIF.
    FREE: lt_read.
  ENDMETHOD.


  METHOD zip.
    DATA: lv_uuid TYPE sysuuid_x16,
          lv_url  TYPE string.


    IF keys IS NOT INITIAL.
        SELECT *
         FROM zi_po_amedement
          FOR ALL ENTRIES IN @keys
   WHERE zprid EQ @keys-zprid
      and lifnr eq @keys-lifnr
         AND ebeln EQ @keys-ebeln
         AND ebelp EQ @keys-ebelp
*         AND kschl EQ @keys-kschl
*         AND newfr EQ @keys-newfr
         INTO TABLE @DATA(lt_invoices).

      IF lt_invoices IS NOT INITIAL.
        TRY.
            DATA(lo_form) = cl_fp_form_reader=>create_form_reader( CONV #( 'ZFM_VEND_DBCR' ) ).
            DATA(lo_fdp_util) = cl_fp_fdp_services=>get_instance( lo_form->get_fdp_name( ) ).
            DATA(lo_zip)  = NEW cl_abap_zip( ).
            DATA lv_pdf_binary TYPE xstring.
            DATA ls_response TYPE zst_vpr_print.
            DATA output TYPE string.
            DATA(lv_layout) = lo_form->get_layout( ).
            DATA(lv_embed)  = lo_form->get_font_embed( ).

            LOOP AT lt_invoices INTO DATA(ls_invoice).

              DATA(lt_keys) = lo_fdp_util->get_keys( ).
              ASSIGN lt_keys[ name = 'ZPRID' ] TO FIELD-SYMBOL(<fs_zprid>).
              IF <fs_zprid> IS ASSIGNED.
                <fs_zprid>-value = ls_invoice-zprid.
              ENDIF.

              ASSIGN lt_keys[ name = 'LIFNR' ] TO FIELD-SYMBOL(<fs_lifnr>).
              IF <fs_lifnr> IS ASSIGNED.
                <fs_lifnr>-value = ls_invoice-lifnr.
              ENDIF.

              ASSIGN lt_keys[ name = 'EBELN' ] TO FIELD-SYMBOL(<fs_ebeln>).
              IF <fs_ebeln> IS ASSIGNED.
                <fs_ebeln>-value = ls_invoice-ebeln.
              ENDIF.

              ASSIGN lt_keys[ name = 'EBELP' ] TO FIELD-SYMBOL(<fs_ebelp>).
              IF <fs_ebelp> IS ASSIGNED.
                <fs_ebelp>-value = ls_invoice-ebelp.
              ENDIF.
*              ASSIGN lt_keys[ name = 'KSCHL' ] TO FIELD-SYMBOL(<fs_kschl>).
*              IF <fs_kschl> IS ASSIGNED.
*                <fs_kschl>-value = ls_invoice-kschl.
*              ENDIF.
*
*              ASSIGN lt_keys[ name = 'NEWFR' ] TO FIELD-SYMBOL(<fs_newfr>).
*              IF <fs_newfr> IS ASSIGNED.
*                <fs_newfr>-value = ls_invoice-newfr.
*              ENDIF.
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

          CATCH cx_fp_form_reader.
            "handle exception
        ENDTRY.
      ENDIF.
    ENDIF.
  ENDMETHOD.
ENDCLASS.
