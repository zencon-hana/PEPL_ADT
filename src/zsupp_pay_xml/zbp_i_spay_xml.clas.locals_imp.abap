CLASS lhc_zi_spay_xml DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zi_spay_xml RESULT result.

    METHODS read FOR READ
      IMPORTING keys FOR READ zi_spay_xml RESULT result.

    METHODS lock FOR LOCK
      IMPORTING keys FOR LOCK zi_spay_xml.

    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR zi_spay_xml RESULT result.

    METHODS createbulkxml FOR MODIFY
      IMPORTING keys FOR ACTION zi_spay_xml~createbulkxml RESULT result.

    METHODS precheck_createbulkxml FOR PRECHECK
      IMPORTING keys FOR ACTION zi_spay_xml~createbulkxml.
    METHODS createbulkcsv FOR MODIFY
      IMPORTING keys FOR ACTION zi_spay_xml~createbulkcsv RESULT result.

    METHODS precheck_createbulkcsv FOR PRECHECK
      IMPORTING keys FOR ACTION zi_spay_xml~createbulkcsv.

ENDCLASS.

CLASS lhc_zi_spay_xml IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD read.
    if keys is not initial.
        data : lt_enty type standard table of zi_spay_xml.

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

        if lt_enty is not initial.
            result = CORRESPONDING #( lt_enty ).
        endif.

        free : lt_enty, lv_fields, lo_struct.
    endif.
  ENDMETHOD.

  METHOD lock.
  ENDMETHOD.

  METHOD get_instance_features.
  ENDMETHOD.

  METHOD createBulkXml.
    data : lv_hlink1 type string,
           lv_hlink2 type string.

    if keys is not initial.
        data(lo_cxml) = new zcl_spay_xml(  ).

        call method lo_cxml->createbulkxml
          EXPORTING
            keys     = keys
          IMPORTING
            ep_data  = data(lt_data)
          CHANGING
            result   = result
            mapped   = mapped
            failed   = failed
            reported = reported.

        if lt_data is not initial.
            loop at lt_data into data(ls_data).
                 INSERT VALUE #( stats = 'CXML' item = CORRESPONDING #( ls_data ) ) INTO TABLE lhc_buffer=>mt_buff_item.
                 clear : ls_data.
            endloop.
        endif.
    endif.
    free : lt_data.
  ENDMETHOD.

  METHOD precheck_createBulkXml.
  ENDMETHOD.

  METHOD createBulkCSV.
data : lv_hlink1 type string,
       lv_hlink2 type string.

    if keys is not initial.
        data(lo_cxml) = new zcl_spay_xml(  ).

        call method lo_cxml->createbulkcsv
          EXPORTING
            keys     = keys
          IMPORTING
            ep_data  = data(lt_data)
          CHANGING
            result   = result
            mapped   = mapped
            failed   = failed
            reported = reported.

        if lt_data is not initial.
            loop at lt_data into data(ls_data).
                 INSERT VALUE #( stats = 'CXML' item = CORRESPONDING #( ls_data ) ) INTO TABLE lhc_buffer=>mt_buff_item.
                 clear : ls_data.
            endloop.
        endif.
    endif.
    free : lt_data.
  ENDMETHOD.

  METHOD precheck_createBulkCSV.
  ENDMETHOD.

ENDCLASS.

CLASS lsc_zi_spay_xml DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS finalize REDEFINITION.

    METHODS check_before_save REDEFINITION.

    METHODS save REDEFINITION.

    METHODS cleanup REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_zi_spay_xml IMPLEMENTATION.

  METHOD finalize.
  ENDMETHOD.

  METHOD check_before_save.
  ENDMETHOD.

  METHOD save.
    data : lt_data type standard table of zdt_spay_xml,
           ls_data type zdt_spay_xml.

    if lhc_buffer=>mt_buff_item is not initial.
        loop at lhc_buffer=>mt_buff_item into data(ls_item).
            if ls_item-stats eq 'CXML'.
                call method zcl_spay_xml=>clean_spay_xml_dt(  ).
                call method zcl_spay_xml=>clean_stage_xml_dt(  ).
                clear : ls_item.
                exit.
            endif.
        endloop.

        loop at lhc_buffer=>mt_buff_item into ls_item.
            if ls_item-stats eq 'CXML'.
                ls_data = CORRESPONDING #( ls_item ).
                append : ls_data to lt_data.
                 clear : ls_data.
            endif.
        endloop.

        if lt_data is not initial.
            insert zdt_spay_xml from table @lt_data.
        endif.

        free : lt_data.
    endif.
  ENDMETHOD.

  METHOD cleanup.
    free : lhc_buffer=>mt_buff_item.
  ENDMETHOD.

  METHOD cleanup_finalize.
  ENDMETHOD.

ENDCLASS.
