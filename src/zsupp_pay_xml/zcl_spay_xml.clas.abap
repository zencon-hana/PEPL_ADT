CLASS zcl_spay_xml DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
    TYPES : tt_keys_cxml TYPE TABLE FOR ACTION IMPORT zi_spay_xml~createbulkxml,
            tt_rslt_cxml TYPE TABLE FOR ACTION RESULT zi_spay_xml~createbulkxml,
            tt_keys_ccsv type table for action import zi_spay_xml~createbulkcsv,
            tt_rslt_ccsv type table for action result zi_spay_xml~createbulkcsv.

    TYPES : tt_map_early  TYPE RESPONSE FOR MAPPED EARLY zi_spay_xml,
            tt_fail_early TYPE RESPONSE FOR FAILED EARLY zi_spay_xml,
            tt_rept_early TYPE RESPONSE FOR REPORTED EARLY zi_spay_xml.

    types : ty_table type zdt_spay_xml,
            tt_table type standard table of zdt_spay_xml.

************************************************************************
* Generic Types
************************************************************************
    TYPES: BEGIN OF ty_cd,
             cd TYPE string,
           END OF ty_cd.

    TYPES: BEGIN OF ty_schmenm,
             cd TYPE string,
           END OF ty_schmenm.

    TYPES: BEGIN OF ty_othr,
             id      TYPE string,
             schmenm TYPE ty_schmenm,
           END OF ty_othr.

    TYPES: BEGIN OF ty_orgid,
             othr TYPE ty_othr,
           END OF ty_orgid.

    TYPES: BEGIN OF ty_id,
             orgid TYPE ty_orgid,
           END OF ty_id.

************************************************************************
* Postal Address
************************************************************************

    TYPES: BEGIN OF ty_pstladr,
             strtnm       TYPE string,
             pstcd        TYPE string,
             twnnm        TYPE string,
             ctrysubdvsn  TYPE string,
             ctry         TYPE string,
             adr_line     TYPE string_table,
           END OF ty_pstladr.

************************************************************************
* Group Header
************************************************************************
    TYPES: BEGIN OF ty_initgpty,
             nm TYPE string,
             id TYPE ty_id,
           END OF ty_initgpty.

    TYPES: BEGIN OF ty_grphdr,
             msgid    TYPE string,
             credttm  TYPE string,
             nboftxs  TYPE string,
             ctrlsum  TYPE string,
             initgpty TYPE ty_initgpty,
           END OF ty_grphdr.

************************************************************************
* Debtor
************************************************************************
    TYPES: BEGIN OF ty_dbtr,
             nm        TYPE string,
             pstladr   TYPE ty_pstladr,
             id        TYPE ty_id,
             ctryofres TYPE string,
           END OF ty_dbtr.

************************************************************************
* Debtor Account
************************************************************************
    TYPES: BEGIN OF ty_dbtracct,
             id  TYPE ty_orgid,
             ccy TYPE string,
           END OF ty_dbtracct.

************************************************************************
* Debtor Agent
************************************************************************
    TYPES: BEGIN OF ty_fininstnid_dbtr,
             bic TYPE string,
           END OF ty_fininstnid_dbtr.

    TYPES: BEGIN OF ty_dbtragt,
             fininstnid TYPE ty_fininstnid_dbtr,
           END OF ty_dbtragt.

************************************************************************
* Payment Identification
************************************************************************
    TYPES: BEGIN OF ty_pmtid,
             instrid    TYPE string,
             endtoendid TYPE string,
           END OF ty_pmtid.

    TYPES: BEGIN OF ty_pmttpinf,
             instrprty TYPE string,
           END OF ty_pmttpinf.

************************************************************************
* Amount
************************************************************************
    TYPES: BEGIN OF ty_instdamt,
             ccy   TYPE string,
             value TYPE string,
           END OF ty_instdamt.

    TYPES: BEGIN OF ty_amt,
             instdamt TYPE ty_instdamt,
           END OF ty_amt.

************************************************************************
* Creditor Agent
************************************************************************
    TYPES: BEGIN OF ty_clrsysid,
             cd TYPE string,
           END OF ty_clrsysid.

    TYPES: BEGIN OF ty_clrsysmmbid,
             clrsysid TYPE ty_clrsysid,
             mmbid    TYPE string,
           END OF ty_clrsysmmbid.

    TYPES: BEGIN OF ty_fininstnid_cdtr,
             clrsysmmbid TYPE ty_clrsysmmbid,
             nm          TYPE string,
             pstladr     TYPE ty_pstladr,
           END OF ty_fininstnid_cdtr.

    TYPES: BEGIN OF ty_brnchid,
             id TYPE string,
           END OF ty_brnchid.

    TYPES: BEGIN OF ty_cdtragt,
             fininstnid TYPE ty_fininstnid_cdtr,
             brnchid    TYPE ty_brnchid,
           END OF ty_cdtragt.

************************************************************************
* Creditor
************************************************************************
    TYPES: BEGIN OF ty_cdtr,
             nm      TYPE string,
             pstladr TYPE ty_pstladr,
           END OF ty_cdtr.

************************************************************************
* Creditor Account
************************************************************************
    TYPES: BEGIN OF ty_cdtracct,
             id TYPE ty_orgid,
             nm type string,
           END OF ty_cdtracct.

************************************************************************
* Tax
************************************************************************
    TYPES: BEGIN OF ty_taxid,
             taxid TYPE string,
           END OF ty_taxid.

    TYPES: BEGIN OF ty_taxblbaseamt,
             ccy   TYPE string,
             value TYPE string,
           END OF ty_taxblbaseamt.

    TYPES: BEGIN OF ty_ttlamt,
             ccy   TYPE string,
             value TYPE string,
           END OF ty_ttlamt.

    TYPES: BEGIN OF ty_taxamt,
             taxblbaseamt TYPE ty_taxblbaseamt,
             ttlamt       TYPE ty_ttlamt,
           END OF ty_taxamt.

    TYPES: BEGIN OF ty_rcrd,
             tp     TYPE string,
             taxamt TYPE ty_taxamt,
           END OF ty_rcrd.

    TYPES: BEGIN OF ty_tax,
             cdtr  TYPE ty_taxid,
             dbtr  TYPE ty_taxid,
             refnb TYPE string,
             dt    TYPE string,
             rcrd  TYPE ty_rcrd,
           END OF ty_tax.

************************************************************************
* Credit Transfer Transaction (Now with Table Type)
************************************************************************
    TYPES: BEGIN OF ty_cdttrftxinf,
             pmtid    TYPE ty_pmtid,
             pmttpinf TYPE ty_pmttpinf,
             amt      TYPE ty_amt,
             chrgbr   TYPE string,
             cdtragt  TYPE ty_cdtragt,
             cdtr     TYPE ty_cdtr,
             cdtracct TYPE ty_cdtracct,
             tax      TYPE ty_tax,
           END OF ty_cdttrftxinf,
           tt_cdttrftxinf TYPE STANDARD TABLE OF ty_cdttrftxinf WITH EMPTY KEY.

************************************************************************
* Payment Information (Flat Structure)
************************************************************************
    TYPES: BEGIN OF ty_pmtinf,
             pmtinfid    TYPE string,
             pmtmtd      TYPE string,
             btchbookg   TYPE string,
             nboftxs     TYPE string,
             ctrlsum     TYPE string,
             reqdexctndt TYPE string,
             dbtr        TYPE ty_dbtr,
             dbtracct    TYPE ty_dbtracct,
             dbtragt     TYPE ty_dbtragt,
             cdttrftxinf TYPE tt_cdttrftxinf, " Modified to internal table
           END OF ty_pmtinf.

************************************************************************
* Root
************************************************************************
    TYPES: BEGIN OF ty_cstmrcdttrfinitn,
             grphdr TYPE ty_grphdr,
             pmtinf TYPE ty_pmtinf, " Modified to flat structure
           END OF ty_cstmrcdttrfinitn.

    TYPES: BEGIN OF ty_document,
             cstmrcdttrfinitn TYPE ty_cstmrcdttrfinitn,
           END OF ty_document.

    TYPES: BEGIN OF ty_ret_doc,
             xml_xstr TYPE xstring,
             xml_str  TYPE string,
             xml_err  TYPE string,
           END OF ty_ret_doc.

************************************************************************
* CITI Bank CSV Structure
************************************************************************
" Define the explicit Citibank layout structure type
    TYPES: BEGIN OF ty_citi_tsv_layout,
             col_a_dbtraccno       TYPE string,
             col_b_valuedate       TYPE string,
             col_c_custrefno       TYPE string,
             col_d_benename        TYPE string,
             col_e_paymenttype     TYPE string,
             col_f_beneaccno       TYPE string,
             col_g_beneifsc        TYPE string,
             col_h_beneacctype     TYPE string,
             col_i_amount          TYPE string,
             col_j_pmtdetails1     TYPE string,
             col_k_pmtdetails2     TYPE string,
             col_l_pmtdetails3     TYPE string,
             col_m_pmtdetails4     TYPE string,
             col_n_blank           TYPE string,
             col_o_payableloc      TYPE string,
             col_p_blank           TYPE string,
             col_q_printloc        TYPE string,
             col_r_beneaddr1       TYPE string,
             col_s_beneaddr2       TYPE string,
             col_t_beneaddr3       TYPE string,
             col_u_beneaddr4       TYPE string,
             col_v_deliverymethod  TYPE string,
             col_w_chequeno        TYPE string,
             col_x_beneemail       TYPE string,
             col_y_blank           TYPE string,
             col_z_blank           TYPE string,
             col_aa_printdate      TYPE string,
           END OF ty_citi_tsv_layout.

    TYPES : tt_citi_tsv_layout type standard table of ty_citi_tsv_layout with default key.

    TYPES : ty_num TYPE c LENGTH 10.

    CLASS-DATA : gv_num  TYPE n LENGTH 10,
                 ge_num  TYPE cl_numberrange_runtime=>nr_number,
                 ls_document TYPE ty_document,
                 ls_payment  TYPE ty_cdttrftxinf,
                 lt_spay_xml_dt type standard table of zdt_spay_xml with default key,
                 lt_xml_stage type standard table of zdt_xml_stage with default key.

    METHODS :   createbulkxml   IMPORTING keys     TYPE    tt_keys_cxml
                                exporting ep_data  type    tt_table
                                CHANGING  result   TYPE    tt_rslt_cxml
                                          mapped   TYPE    tt_map_early
                                          failed   TYPE    tt_fail_early
                                          reported TYPE    tt_rept_early,
                createbulkcsv   importing   keys        type tt_keys_ccsv
                                exporting   ep_data     type tt_table
                                changing    result      type tt_rslt_ccsv
                                            mapped      type tt_map_early
                                            failed      type tt_fail_early
                                            reported    type tt_rept_early.

    CLASS-METHODS:  create_xml returning value(rt_xml) type ty_ret_doc,
                    create_xml_cls  IMPORTING   is_document TYPE ty_document
                                    RETURNING   VALUE(rv_xml) TYPE ty_ret_doc,
                    get_xml_id  EXPORTING   ev_msgid TYPE string
                                            ev_pmtid TYPE string,
                    get_mid_num_next RETURNING VALUE(rt_num) TYPE ty_num,
                    get_pid_num_next RETURNING VALUE(rt_num) TYPE ty_num,
                    clean_spay_xml_dt RETURNING VALUE(rt_resp) TYPE string,
                    clean_stage_xml_dt RETURNING VALUE(rt_resp) TYPE string,
                    get_uuid RETURNING VALUE(rt_uuid) TYPE sysuuid_x16.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.

ENDCLASS.



CLASS ZCL_SPAY_XML IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  ENDMETHOD.


  METHOD createbulkxml.
    data : ls_cdttrftxinf type ty_cdttrftxinf,
           lt_cdttrftxinf type tt_cdttrftxinf.

    data : lt_xml_stage TYPE TABLE FOR CREATE zi_xml_stage,
           ls_enty type zi_spay_xml,
           lt_enty type standard table of zi_spay_xml with default key,
           ls_data type ty_table,
           lt_data type tt_table.

    data : lv_totamt type dmbtr,
           lv_cdat type cl_abap_context_info=>ty_system_date,
           lv_ctim type cl_abap_context_info=>ty_system_time,
           lv_txnct type i,
           lv_uuid type string.

    if keys is not initial.

        DATA(lo_struct) = CAST cl_abap_structdescr(
                            cl_abap_typedescr=>describe_by_name( 'ZI_SPAY_XML' )
                          ).
        DATA(lv_fields) = VALUE string( ).

        LOOP AT lo_struct->components ASSIGNING FIELD-SYMBOL(<fs_comp>).
          IF <fs_comp>-name NE 'DOWNLOADURL'.
            lv_fields = COND #( WHEN lv_fields IS INITIAL THEN <fs_comp>-name
                                ELSE |{ lv_fields }, { <fs_comp>-name }| ).
          ENDIF.
        ENDLOOP.

        select (lv_fields)
          from zi_spay_xml
           for all entries in @keys
         where CompanyCode eq @keys-CompanyCode
           and AccountingDocument eq @keys-AccountingDocument
           and FiscalYear eq @keys-FiscalYear
           and AccountingDocumentItem eq @keys-AccountingDocumentItem
           and Supplier eq @keys-Supplier
          into table @lt_enty.

        clear : lv_fields, lo_struct.

        if lt_enty is not initial.
            lv_cdat = cl_abap_context_info=>get_system_date( ).
            lv_ctim = cl_abap_context_info=>get_system_time( ).

            lv_txnct = 0.

            loop at lt_enty into ls_enty.
                lv_txnct = lv_txnct + 1.

                ls_cdttrftxinf-pmtid-instrid = |01-{ ls_enty-CompanyCode }{ ls_enty-AccountingDocument }{ ls_enty-FiscalYear }|.
                ls_cdttrftxinf-pmtid-endtoendid = |000{ ls_enty-AccountingDocument(9) }|.

                ls_cdttrftxinf-pmttpinf-instrprty = |NORM|.

                ls_cdttrftxinf-amt-instdamt-value = ls_enty-NetAmountInTransCurrency.
                CONDENSE ls_cdttrftxinf-amt-instdamt-value NO-GAPS.
                ls_cdttrftxinf-amt-instdamt-ccy = ls_enty-Currency.

                lv_totamt = lv_totamt + ls_enty-NetAmountInTransCurrency.

                ls_cdttrftxinf-chrgbr = |SHAR|.

                ls_cdttrftxinf-cdtragt-fininstnid-clrsysmmbid-clrsysid-cd = |INFSC|.
                ls_cdttrftxinf-cdtragt-fininstnid-clrsysmmbid-mmbid = |{ ls_enty-c_BankAccount }|.

                ls_cdttrftxinf-cdtragt-fininstnid-nm = |{ ls_enty-c_BankName }|.

                ls_cdttrftxinf-cdtragt-fininstnid-pstladr-ctry = |{ ls_enty-c_Country }|.

                ls_cdttrftxinf-cdtragt-brnchid-id = |{ ls_enty-c_BankCityName }|.

                ls_cdttrftxinf-cdtr-nm = |{ ls_enty-c_SupplierName }|.
                ls_cdttrftxinf-cdtr-pstladr-strtnm = ls_enty-c_StreetName.
                ls_cdttrftxinf-cdtr-pstladr-pstcd = ls_enty-c_PostalCode.
                ls_cdttrftxinf-cdtr-pstladr-twnnm = ls_enty-c_CityName.
                ls_cdttrftxinf-cdtr-pstladr-ctrysubdvsn = ls_enty-c_Region.
                ls_cdttrftxinf-cdtr-pstladr-ctry = ls_enty-c_Country.

                ls_cdttrftxinf-cdtr-pstladr-adr_line = VALUE #( ( |{ ls_enty-c_StreetName }| ) ( |{ ls_enty-c_CityName } { ls_enty-c_PostalCode }| ) ).

                ls_cdttrftxinf-cdtracct-id-othr-id = ls_enty-c_BankAccount.
                ls_cdttrftxinf-cdtracct-id-othr-schmenm-cd = |BBAN|.

                ls_cdttrftxinf-tax-cdtr-taxid = |{ ls_enty-c_GSTIN }|.
                ls_cdttrftxinf-tax-dbtr-taxid = |{ ls_enty-d_GSTIN }|.

                ls_cdttrftxinf-tax-refnb = |{ ls_enty-Supplier }-{ ls_enty-AccountingDocument }|.

                ls_cdttrftxinf-tax-dt = |{ ls_enty-PostingDate(4) }-{ ls_enty-PostingDate+4(2) }-{ ls_enty-PostingDate+6(2) }|.


                ls_cdttrftxinf-tax-rcrd-tp = |WHT|.
                ls_cdttrftxinf-tax-rcrd-taxamt-taxblbaseamt-value = 0. "ls_enty-TotalWithholdingBaseAmount.
                CONDENSE ls_cdttrftxinf-tax-rcrd-taxamt-taxblbaseamt-value NO-GAPS.
                ls_cdttrftxinf-tax-rcrd-taxamt-taxblbaseamt-ccy = ls_enty-Currency.
                ls_cdttrftxinf-tax-rcrd-taxamt-ttlamt-value = 0. "ls_enty-TotalWithholdingTaxAmount.
                CONDENSE ls_cdttrftxinf-tax-rcrd-taxamt-ttlamt-value NO-GAPS.
                ls_cdttrftxinf-tax-rcrd-taxamt-ttlamt-ccy = ls_enty-Currency.

                append : ls_cdttrftxinf to ls_document-cstmrcdttrfinitn-pmtinf-cdttrftxinf. "lt_cdttrftxinf.
                 clear : ls_cdttrftxinf, ls_enty.
            endloop.

            read table lt_enty into ls_enty index 1. "#EC CI_NOORDER

            call method zcl_spay_xml=>get_xml_id
              IMPORTING
                ev_msgid = data(lv_msgid)
                ev_pmtid = data(lv_pmtid).

*            ls_document-cstmrcdttrfinitn-pmtinf-cdttrftxinf = CORRESPONDING #( lt_cdttrftxinf ).

            ls_document-cstmrcdttrfinitn-pmtinf-pmtinfid = lv_pmtid. "zcl_spay_xml=>get_pid_num_next(  ).

            ls_document-cstmrcdttrfinitn-pmtinf-pmtmtd = |TRF|.
            ls_document-cstmrcdttrfinitn-pmtinf-btchbookg = |false|.
            ls_document-cstmrcdttrfinitn-pmtinf-nboftxs = lv_txnct.
            CONDENSE ls_document-cstmrcdttrfinitn-pmtinf-nboftxs NO-GAPS.
            ls_document-cstmrcdttrfinitn-pmtinf-ctrlsum = lv_totamt.
            CONDENSE ls_document-cstmrcdttrfinitn-pmtinf-ctrlsum NO-GAPS.
            ls_document-cstmrcdttrfinitn-pmtinf-reqdexctndt = |{ lv_cdat(4) }-{ lv_cdat+4(2) }-{ lv_cdat+6(2) }|.

            ls_document-cstmrcdttrfinitn-pmtinf-dbtr-nm = ls_enty-d_Name.
            ls_document-cstmrcdttrfinitn-pmtinf-dbtr-pstladr-twnnm = ls_enty-d_CityName.
            ls_document-cstmrcdttrfinitn-pmtinf-dbtr-pstladr-ctry = ls_enty-d_Country.
*            ls_document-cstmrcdttrfinitn-pmtinf-dbtr-pstladr-adr_line = VALUE #( ( |{ ls_enty-d_StreetName }| ) ( |{ ls_enty-d_CityName } { ls_enty-d_PostalCode }| ) ).
            ls_document-cstmrcdttrfinitn-pmtinf-dbtr-pstladr-adr_line = VALUE #( ( |{ ls_enty-d_CityName }| ) ).
            ls_document-cstmrcdttrfinitn-pmtinf-dbtr-id-orgid-othr-id = |{ ls_enty-d_CustomerbyHB }|.
            ls_document-cstmrcdttrfinitn-pmtinf-dbtr-id-orgid-othr-schmenm-cd = |BANK|.
            ls_document-cstmrcdttrfinitn-pmtinf-dbtr-ctryofres = ls_enty-d_Country.

            ls_document-cstmrcdttrfinitn-pmtinf-dbtracct-id-othr-id = |{ ls_enty-d_BankAccount ALPHA = OUT }|.
            CONDENSE ls_document-cstmrcdttrfinitn-pmtinf-dbtracct-id-othr-id NO-GAPS.

            ls_document-cstmrcdttrfinitn-pmtinf-dbtracct-id-othr-schmenm-cd = |BBAN|.
            ls_document-cstmrcdttrfinitn-pmtinf-dbtracct-ccy = ls_enty-Currency.

            if ls_enty-d_SwiftCode CS 'MMB'.
                replace all OCCURRENCES OF 'MMB' in ls_enty-d_SwiftCode with ''.
                CONDENSE ls_enty-d_SwiftCode NO-GAPS.
            endif.
            ls_document-cstmrcdttrfinitn-pmtinf-dbtragt-fininstnid-bic = |CITIINBX|. "|{ ls_enty-d_SwiftCode }|.

            ls_document-cstmrcdttrfinitn-grphdr-msgid = lv_msgid. "zcl_spay_xml=>get_mid_num_next( ).

            ls_document-cstmrcdttrfinitn-grphdr-credttm = |{ lv_cdat(4) }-{ lv_cdat+4(2) }-{ lv_cdat+6(2) }T{ lv_ctim(2) }:{ lv_ctim+2(2) }:{ lv_ctim+4(2) }|.
            ls_document-cstmrcdttrfinitn-grphdr-nboftxs = lv_txnct.
            ls_document-cstmrcdttrfinitn-grphdr-ctrlsum = lv_totamt.
            ls_document-cstmrcdttrfinitn-grphdr-initgpty-nm = ls_enty-d_Name.
            ls_document-cstmrcdttrfinitn-grphdr-initgpty-id-orgid-othr-id = |{ ls_enty-d_CustomerbyHB }|.
            ls_document-cstmrcdttrfinitn-grphdr-initgpty-id-orgid-othr-schmenm-cd = |BANK|.

            clear : lv_msgid, lv_pmtid.

            if ls_document is not initial.

                data(lv_xml) = zcl_spay_xml=>create_xml_cls( is_document = ls_document ).

                if lv_xml-xml_err is initial.

                      GET TIME STAMP FIELD data(lv_tims).

                      TRY.
                          CONVERT TIME STAMP lv_tims TIME ZONE cl_abap_context_info=>get_user_time_zone(  )
                                       INTO DATE data(lv_budat)
                                            TIME data(lv_time).

                        CATCH cx_abap_context_info_error into data(lx_error).
                            DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( lx_error )->if_message~get_longtext( ).
                            "handle exception
                      ENDTRY.

                      data(lv_file_name) = |PAYMENT_{ ls_enty-supplier }_{ lv_budat DATE = ISO }_{ lv_time }|.

                      clear : lv_budat, lv_time, lv_tims.

                      APPEND VALUE #(
                          %cid                  = 'XML_STAG_1'
                          Filename              = |{ lv_file_name }.xml|
                          MimeType              = 'application/xml'
                          Attachment            = lv_xml-xml_xstr
                      ) TO lt_xml_stage.

                     MODIFY ENTITIES OF zi_xml_stage
                        ENTITY ZI_XML_STAGE
                        CREATE FIELDS ( Filename MimeType Attachment )
                          WITH lt_xml_stage
                        MAPPED DATA(ls_mapped)
                        FAILED DATA(ls_failed)
                      REPORTED DATA(ls_reported).

                     TRY.
                         data(lv_cotx_url) = cl_abap_context_info=>get_system_url( ).
                       CATCH cx_abap_context_info_error into data(lx_url_err).
                          exception_message = cl_message_helper=>get_latest_t100_exception( lx_url_err )->if_message~get_longtext( ).
                         "handle exception
                     ENDTRY.

                     CONCATENATE 'https://' lv_cotx_url ':443' INTO DATA(lv_url).

                     data(lv_base_url) = |https://{ lv_cotx_url }:443/sap/bc/http/sap/ZSPAY_XML_HTTP?sap-client={ syst-mandt }| ##NO_TEXT.

                     data(lv_dwn_lnk) = |{ lv_base_url }&uuid={ ls_mapped-zi_xml_stage[ 1 ]-ExportUuid }|.

                     loop at lt_enty into ls_enty.
                        ls_data-sap_uuid = zcl_spay_xml=>get_uuid(  ).
                        ls_data-compcode = ls_enty-CompanyCode.
                        ls_data-accdoc = ls_enty-AccountingDocument.
                        ls_data-fiscyr = ls_enty-FiscalYear.
                        ls_data-accdocitm = ls_enty-AccountingDocumentItem.
                        ls_data-supplier = ls_Enty-Supplier.
                        ls_data-createdby = ls_enty-SystemUser.
                        ls_data-downurl = lv_dwn_lnk.
                        ls_data-urlicon = |Download XML| ##NO_TEXT.

                        append : ls_data to lt_data.
                         clear : ls_data, ls_enty.
                     endloop.

                     if lt_data is not initial.
                        ep_data = CORRESPONDING #( lt_data ).
                     endif.
                endif.
            endif.

            clear : ls_enty, lv_txnct, lv_totamt, lv_cdat, lv_ctim, ls_mapped, ls_failed, ls_reported,
                    lv_cotx_url, lv_url, lv_base_url, lv_dwn_lnk.
            free : lt_cdttrftxinf, lt_xml_stage, lt_data, lt_enty.
        endif.
        READ ENTITIES OF ZI_SPAY_XML
        ENTITY zi_spay_xml
        ALL FIELDS WITH CORRESPONDING #( keys )
        RESULT data(lt_enty_read_result).

        result = VALUE #( for ls_enty_read_result in lt_enty_read_result ( %tky = ls_enty_read_result-%tky
                                                                           %param = CORRESPONDING #( ls_enty_read_result )  ) ).
    endif.
  ENDMETHOD.


  METHOD createbulkcsv.
    data : lt_xml_stage TYPE TABLE FOR CREATE zi_xml_stage,
           ls_enty type zi_spay_xml,
           lt_enty type standard table of zi_spay_xml with default key,
           ls_data type ty_table,
           lt_data type tt_table.

    data : lv_totamt type dmbtr,
           lv_cdat type cl_abap_context_info=>ty_system_date,
           lv_ctim type cl_abap_context_info=>ty_system_time,
           lv_txnct type i,
           lv_uuid type string.

    DATA: lt_file_data TYPE tt_citi_tsv_layout,
          ls_file_row  TYPE ty_citi_tsv_layout,
          lv_file_str  TYPE string,
          lc_tab       TYPE c length 1,
          lc_new       type string.

    lc_tab = cl_abap_char_utilities=>horizontal_tab.
    lc_new = |\n|.

    DATA(lo_struct) = CAST cl_abap_structdescr(
                        cl_abap_typedescr=>describe_by_name( 'ZI_SPAY_XML' )
                      ).
    DATA(lv_fields) = VALUE string( ).

    LOOP AT lo_struct->components ASSIGNING FIELD-SYMBOL(<fs_comp>).
      IF <fs_comp>-name NE 'DOWNLOADURL'.
        lv_fields = COND #( WHEN lv_fields IS INITIAL THEN <fs_comp>-name
                            ELSE |{ lv_fields }, { <fs_comp>-name }| ).
      ENDIF.
    ENDLOOP.

    if keys is not initial.
        select (lv_fields)
          from zi_spay_xml
           for all entries in @keys
         where CompanyCode eq @keys-CompanyCode
           and AccountingDocument eq @keys-AccountingDocument
           and FiscalYear eq @keys-FiscalYear
           and AccountingDocumentItem eq @keys-AccountingDocumentItem
           and Supplier eq @keys-Supplier
          into table @lt_enty.
    endif.

    clear : lv_fields, lo_struct.

    if lt_enty is not initial.
        lv_cdat = cl_abap_context_info=>get_system_date( ).
        lv_ctim = cl_abap_context_info=>get_system_time( ).

        loop at lt_enty into ls_enty.
            " A: Debit Account Number (Len 10, Numeric)
            DATA(lv_temp_dbtr) = |{ ls_enty-d_BankAccount ALPHA = OUT }|.
            CONDENSE lv_temp_dbtr NO-GAPS.
            ls_file_row-col_a_dbtraccno = COND #( WHEN strlen( lv_temp_dbtr ) > 10 THEN substring( val = lv_temp_dbtr len = 10 )
                                                  ELSE lv_temp_dbtr ).

            " B: Value Date (Len 8, YYYYMMDD)
            ls_file_row-col_b_valuedate = |{ ls_enty-PostingDate DATE = ISO }|.
            replace all OCCURRENCES OF '-' in ls_file_row-col_b_valuedate with ''.
            CONDENSE ls_file_row-col_b_valuedate NO-GAPS.

            " C: Customer Reference No (Len 16)
            DATA(lv_temp_ref) = ls_enty-AccountingDocument. CONDENSE lv_temp_ref.
            ls_file_row-col_c_custrefno = COND #( WHEN strlen( lv_temp_ref ) > 16 THEN substring( val = lv_temp_ref len = 16 )
                                                  ELSE lv_temp_ref ).

            " D: Beneficiary Name (Len 70)
            DATA(lv_temp_name) = ls_enty-c_SupplierName.
            CONDENSE lv_temp_name.
            ls_file_row-col_d_benename  = COND #( WHEN strlen( lv_temp_name ) > 70 THEN substring( val = lv_temp_name len = 70 )
                                                  ELSE lv_temp_name ).

            " E: Payment Type (Len 10)
            if ls_enty-NetAmountInTransCurrency lt 200000.
                ls_file_row-col_e_paymenttype = 'EFT'. "'NEFT'.
            else.
                ls_file_row-col_e_paymenttype = 'RTGS'.
            endif.

            " F: Beneficiary A/c Number (Len 30)
            DATA(lv_temp_bene_acc) = ls_enty-c_BankAccount.
            CONDENSE lv_temp_bene_acc NO-GAPS.
            ls_file_row-col_f_beneaccno = COND #( WHEN strlen( lv_temp_bene_acc ) > 30 THEN substring( val = lv_temp_bene_acc len = 30 )
                                                  ELSE lv_temp_bene_acc ).

            " G: Beneficiary Bank IFSC (Len 11)
            if ls_enty-c_SwiftCode CS 'MMB'.
                replace all OCCURRENCES OF 'MMB' in ls_enty-c_SwiftCode with ''.
                CONDENSE ls_enty-c_SwiftCode NO-GAPS.
            endif.

            DATA(lv_temp_ifsc) = ls_enty-c_SWIFTCode.
            CONDENSE lv_temp_ifsc NO-GAPS.
            ls_file_row-col_g_beneifsc  = COND #( WHEN strlen( lv_temp_ifsc ) > 11 THEN substring( val = lv_temp_ifsc len = 11 )
                                                  ELSE lv_temp_ifsc ).

            if ls_file_row-col_g_beneifsc eq ls_enty-d_BankKey.
                ls_file_row-col_e_paymenttype = 'ACTR'.
            endif.

            " H: Beneficiary A/c Type (Len 1)
            ls_file_row-col_h_beneacctype = ls_enty-c_BankAccountType.

            " I: Amount (Len 12.2, Forced Decimals)
            DATA(lv_temp_amt) = |{ ls_enty-NetAmountInTransCurrency NUMBER = RAW }| ##NO_TEXT.
             CONDENSE lv_temp_amt NO-GAPS.
            ls_file_row-col_i_amount    = lv_temp_amt.

            " J-M: Payment Details 1-4 (Len 35 each)
            ls_file_row-col_j_pmtdetails1 = 'Invoice Payment' ##NO_TEXT.
            " Columns K, L, M remain initial/blank strings

            " O: Payable Location Name (Len 35)
            DATA(lv_temp_loc) = ls_enty-c_BankCityName.
            ls_file_row-col_o_payableloc = COND #( WHEN strlen( lv_temp_loc ) > 35 THEN substring( val = lv_temp_loc len = 35 )
                                                   ELSE lv_temp_loc ).

            " Q: Print Location Name (Len 35)
            ls_file_row-col_q_printloc   = ls_file_row-col_o_payableloc.

            " R-U: Beneficiary Address 1-4 (Len 35 each)
*            ls_file_row-col_r_beneaddr1  = COND #( WHEN strlen( ls_enty-c_StreetName ) > 35 THEN substring( val = ls_enty-c_StreetName len = 35 )
*                                                   ELSE ls_enty-c_StreetName ).
*            ls_file_row-col_s_beneaddr2  = COND #( WHEN strlen( ls_enty-c_CityName ) > 35 THEN substring( val = ls_enty-c_CityName len = 35 )
*                                                   ELSE ls_enty-c_CityName ).
*            ls_file_row-col_t_beneaddr3  = COND #( WHEN strlen( ls_enty-c_Region ) > 35 THEN substring( val = ls_enty-c_Region len = 35 )
*                                                   ELSE ls_enty-c_Region ).
*            ls_file_row-col_u_beneaddr4  = COND #( WHEN strlen( ls_enty-c_Country ) > 35 THEN substring( val = ls_enty-c_Country len = 35 )
*                                                   ELSE ls_enty-c_Country ).

            ls_file_row-col_r_beneaddr1  = ''.
            ls_file_row-col_s_beneaddr2  = ''.
            ls_file_row-col_t_beneaddr3  = ''.
            ls_file_row-col_u_beneaddr4  = ''.

            " V: Delivery Method (Len 1)
            ls_file_row-col_v_deliverymethod = '1'.

            " AA: Print Date (Len 8, YYYYMMDD)
            ls_file_row-col_aa_printdate = ls_file_row-col_b_valuedate.

            append : ls_file_row to lt_file_data.
             clear : ls_file_row, ls_enty.
        endloop.

        if lt_file_data is not initial.
            lv_file_str = |Debit Account Number{ lc_tab }| &
                          |Value Date{ lc_tab }| &
                          |Customer Reference No{ lc_tab }| &
                          |Beneficiary Name{ lc_tab }| &
                          |Payment Type{ lc_tab }| &
                          |Bene Account Number{ lc_tab }| &
                          |Bank Code{ lc_tab }| &
                          |Account type{ lc_tab }| &
                          |Amount{ lc_tab }| &
                          |Payment Details 1{ lc_tab }| &
                          |Payment Details 2{ lc_tab }| &
                          |Payment Details 3{ lc_tab }| &
                          |Payment Details 4{ lc_tab }| &
                          |Blank{ lc_tab }| &
                          |Payable Location Name{ lc_tab }| &
                          |Blank{ lc_tab }| &
                          |Print Location Name{ lc_tab }| &
                          |Beneficiary Address 1{ lc_tab }| &
                          |Beneficiary Address 2{ lc_tab }| &
                          |Beneficiary Address 3{ lc_tab }| &
                          |Beneficiary Address 4{ lc_tab }| &
                          |Delivery Method{ lc_tab }| &
                          |Cheque Number{ lc_tab }| &
                          |Bene E-mail ID{ lc_tab }| &
                          |Blank{ lc_tab }| &
                          |Blank{ lc_tab }| &
                          |Print Date{ lc_new }| ##NO_TEXT.

            loop at lt_file_data into ls_file_row.
                lv_file_str = |{ lv_file_str }| &
                              |{ ls_file_row-col_a_dbtraccno }{ lc_tab }| &
                              |{ ls_file_row-col_b_valuedate }{ lc_tab }| &
                              |{ ls_file_row-col_c_custrefno }{ lc_tab }| &
                              |{ ls_file_row-col_d_benename }{ lc_tab }| &
                              |{ ls_file_row-col_e_paymenttype }{ lc_tab }| &
                              |{ ls_file_row-col_f_beneaccno }{ lc_tab }| &
                              |{ ls_file_row-col_g_beneifsc }{ lc_tab }| &
                              |{ ls_file_row-col_h_beneacctype }{ lc_tab }| &
                              |{ ls_file_row-col_i_amount }{ lc_tab }| &
                              |{ ls_file_row-col_j_pmtdetails1 }{ lc_tab }| &
                              |{ ls_file_row-col_k_pmtdetails2 }{ lc_tab }| &
                              |{ ls_file_row-col_l_pmtdetails3 }{ lc_tab }| &
                              |{ ls_file_row-col_m_pmtdetails4 }{ lc_tab }| &
                              |{ ls_file_row-col_n_blank }{ lc_tab }| &
                              |{ ls_file_row-col_o_payableloc }{ lc_tab }| &
                              |{ ls_file_row-col_p_blank }{ lc_tab }| &
                              |{ ls_file_row-col_q_printloc }{ lc_tab }| &
                              |{ ls_file_row-col_r_beneaddr1 }{ lc_tab }| &
                              |{ ls_file_row-col_s_beneaddr2 }{ lc_tab }| &
                              |{ ls_file_row-col_t_beneaddr3 }{ lc_tab }| &
                              |{ ls_file_row-col_u_beneaddr4 }{ lc_tab }| &
                              |{ ls_file_row-col_v_deliverymethod }{ lc_tab }| &
                              |{ ls_file_row-col_w_chequeno }{ lc_tab }| &
                              |{ ls_file_row-col_x_beneemail }{ lc_tab }| &
                              |{ ls_file_row-col_y_blank }{ lc_tab }| &
                              |{ ls_file_row-col_z_blank }{ lc_tab }| &
                              |{ ls_file_row-col_aa_printdate }{ lc_new }| ##NO_TEXT.

                clear : ls_file_row.
            endloop.

            DATA(lv_csv_xstring) = cl_abap_conv_codepage=>create_out( )->convert( source = lv_file_str ).

            read table lt_enty into ls_enty index 1."#EC CI_NOORDER

            GET TIME STAMP FIELD data(lv_tims).

            TRY.
                CONVERT TIME STAMP lv_tims TIME ZONE cl_abap_context_info=>get_user_time_zone(  )
                             INTO DATE data(lv_budat)
                                  TIME data(lv_time).

              CATCH cx_abap_context_info_error into data(lx_error).
                 DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( lx_error )->if_message~get_longtext( ).
                "handle exception
            ENDTRY.

            data(lv_file_name) = |PAYMENT_{ ls_enty-supplier }_{ lv_budat DATE = ISO }_{ lv_time }| ##NO_TEXT.

            clear : lv_budat, lv_time, lv_tims.

                  APPEND VALUE #(
                      %cid                  = 'TXT_STAG_1'
                      Filename              = |{ lv_file_name }.txt|
                      MimeType              = 'text/plain'
                      Attachment            = lv_csv_xstring
                  ) TO lt_xml_stage.

             MODIFY ENTITIES OF zi_xml_stage
                ENTITY ZI_XML_STAGE
                CREATE FIELDS ( Filename MimeType Attachment )
                  WITH lt_xml_stage
                MAPPED DATA(ls_mapped)
                FAILED DATA(ls_failed)
              REPORTED DATA(ls_reported).

              TRY.
                  data(lv_cotx_url) = cl_abap_context_info=>get_system_url( ).
                CATCH cx_abap_context_info_error into data(lx_url_err).
                    exception_message = cl_message_helper=>get_latest_t100_exception( lx_url_err )->if_message~get_longtext( ).
                  "handle exception
              ENDTRY.

              CONCATENATE 'https://' lv_cotx_url ':443' INTO DATA(lv_url).

              data(lv_base_url) = |https://{ lv_cotx_url }:443/sap/bc/http/sap/ZSPAY_XML_HTTP?sap-client={ syst-mandt }| ##NO_TEXT.

              data(lv_dwn_lnk) = |{ lv_base_url }&uuid={ ls_mapped-zi_xml_stage[ 1 ]-ExportUuid }| ##NO_TEXT.

              loop at lt_enty into ls_enty.
                 ls_data-sap_uuid = zcl_spay_xml=>get_uuid(  ).
                 ls_data-compcode = ls_enty-CompanyCode.
                 ls_data-accdoc = ls_enty-AccountingDocument.
                 ls_data-fiscyr = ls_enty-FiscalYear.
                 ls_data-accdocitm = ls_enty-AccountingDocumentItem.
                 ls_data-supplier = ls_Enty-Supplier.
                 ls_data-createdby = ls_enty-SystemUser.
                 ls_data-downurlcsv = lv_dwn_lnk.
                 ls_data-urliconcsv = |Download TSV| ##NO_TEXT.

                 append : ls_data to lt_data.
                  clear : ls_data, ls_enty.
              endloop.

             if lt_data is not initial.
                ep_data = CORRESPONDING #( lt_data ).
             endif.
        endif.

        READ ENTITIES OF ZI_SPAY_XML
        ENTITY zi_spay_xml
        ALL FIELDS WITH CORRESPONDING #( keys )
        RESULT data(lt_enty_read_result).

        result = VALUE #( for ls_enty_read_result in lt_enty_read_result ( %tky = ls_enty_read_result-%tky
                                                                           %param = CORRESPONDING #( ls_enty_read_result )  ) ).
    endif.

  ENDMETHOD.


  METHOD create_xml.

  ENDMETHOD.


  METHOD create_xml_cls.
    DATA: lv_xml_xstring TYPE xstring.

    TRY.
        CALL TRANSFORMATION zst_data_to_xml_conv
          SOURCE document = is_document
          RESULT XML       lv_xml_xstring.

        "Convert the raw binary XML (xstring) to a standard readable string (UTF-8)
        rv_xml-xml_str = cl_abap_conv_codepage=>create_in( )->convert( source = lv_xml_xstring ).

        if rv_xml-xml_str CS 'xsi:nil="false"'.
            replace all OCCURRENCES OF ' xsi:nil="false"' in rv_xml-xml_str with ''. "leading space of xsi is required.
        endif.

        rv_xml-xml_xstr = lv_xml_xstring.

      CATCH cx_transformation_error INTO DATA(lx_trans_err).
        rv_xml-xml_err = |Transformation Error: { lx_trans_err->get_text( ) }| ##NO_TEXT.
      CATCH cx_parameter_invalid_range into data(lx_invld_range).
        rv_xml-xml_err = |Conversion Error : { lx_invld_range->get_text( ) }| ##NO_TEXT. "'Error converting binary XML stream to UTF-8 String.'.
    ENDTRY.
  ENDMETHOD.


  METHOD get_mid_num_next.
    TRY.
        cl_numberrange_runtime=>number_get(
          EXPORTING
*         ignore_buffer     =
          nr_range_nr       = '01'
          object            = 'ZSUP_XML'
      IMPORTING
        number            = ge_num
        returncode        = DATA(ret_code)
      ).

      rt_num = ge_num+10(10).

      CATCH cx_number_ranges INTO DATA(cx_num).
        "handle exception
        RAISE SHORTDUMP cx_num.
    ENDTRY.
  ENDMETHOD.


  METHOD get_pid_num_next.
    TRY.
        cl_numberrange_runtime=>number_get(
          EXPORTING
*         ignore_buffer     =
          nr_range_nr       = '02'
          object            = 'ZSUP_XML'
      IMPORTING
        number            = ge_num
        returncode        = DATA(ret_code)
      ).

      rt_num = ge_num+10(10).

      CATCH cx_number_ranges INTO DATA(cx_num).
        "handle exception
        RAISE SHORTDUMP cx_num.
    ENDTRY.
  ENDMETHOD.


  METHOD get_xml_id.
    " Change these two types to the object reference variants:
    DATA: lt_tasks   TYPE cl_abap_parallel=>t_in_inst_tab,
          lt_results TYPE cl_abap_parallel=>t_out_inst_tab.

    " 1. Instantiate your custom task structure
    DATA(lo_task) = NEW lcl_nr_task( ).
    APPEND lo_task TO lt_tasks.

    " 2. Initialize the ABAP Cloud parallel processing engine
    DATA(lo_parallel) = NEW cl_abap_parallel( ).

    " 3. Dispatch the instance array
    lo_parallel->run_inst(
      EXPORTING
        p_in_tab  = lt_tasks
      IMPORTING
        p_out_tab = lt_results
    ).

    " 4. Extract the output parameters right back to your variables
    IF lt_results IS NOT INITIAL AND lt_results[ 1 ]-inst IS BOUND.
      DATA(lo_result) = CAST lcl_nr_task( lt_results[ 1 ]-inst ).

      ev_msgid = |{ lo_result->mv_msgid ALPHA = OUT }|.
      ev_pmtid = |{ lo_result->mv_pmtid ALPHA = OUT }|.
    ENDIF.
    FREE: lt_tasks, lt_results.
  ENDMETHOD.


  METHOD clean_spay_xml_dt.
    FREE : lt_spay_xml_dt.

    data(lv_user) = cl_abap_context_info=>get_user_technical_name(  ).

    SELECT *
      FROM zdt_spay_xml
     where createdby eq @lv_user
      INTO TABLE @lt_spay_xml_dt."#EC CI_NOWHERE

    IF lt_spay_xml_dt IS NOT INITIAL.
      DELETE FROM zdt_spay_xml where createdby eq @lv_user."#EC CI_NOWHERE
      FREE : lt_spay_xml_dt.

      SELECT *
        FROM zdt_spay_xml
        INTO TABLE @lt_spay_xml_dt."#EC CI_NOWHERE

      IF lt_spay_xml_dt IS INITIAL.
        rt_resp = 'Y'.
      ELSE.
        rt_resp   = 'N'.
      ENDIF.

      FREE : lt_spay_xml_dt.
    ELSE.
      rt_resp = 'NA'.
    ENDIF.
  ENDMETHOD.


  METHOD get_uuid.
    DATA: exc TYPE REF TO cx_uuid_error.
    DATA(getdat_uuid) = cl_uuid_factory=>create_system_uuid( ).

    TRY.
        DATA(uuid_get)    = getdat_uuid->create_uuid_x16( ).

        IF uuid_get IS NOT INITIAL.
          rt_uuid = uuid_get.
        ENDIF.
      CATCH cx_uuid_error INTO exc.
        DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( exc )->if_message~get_longtext( ).
        ##NO_HANDLER
    ENDTRY.
    CLEAR : uuid_get.
  ENDMETHOD.


  METHOD clean_stage_xml_dt.
    FREE : lt_xml_stage.

    data(lv_user) = cl_abap_context_info=>get_user_technical_name(  ).

    SELECT *
      FROM zdt_xml_stage
     where created_by eq @lv_user
      INTO TABLE @lt_xml_stage."#EC CI_NOWHERE

    IF lt_xml_stage IS NOT INITIAL.
      DELETE FROM zdt_xml_stage where created_by eq @lv_user."#EC CI_NOWHERE
      FREE : lt_xml_stage.

      SELECT *
        FROM zdt_xml_stage
        INTO TABLE @lt_xml_stage."#EC CI_NOWHERE

      IF lt_xml_stage IS INITIAL.
        rt_resp = 'Y'.
      ELSE.
        rt_resp   = 'N'.
      ENDIF.

      FREE : lt_xml_stage.
    ELSE.
      rt_resp = 'NA'.
    ENDIF.
  ENDMETHOD.
ENDCLASS.
