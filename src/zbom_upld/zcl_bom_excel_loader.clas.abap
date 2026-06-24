"==============================================================================
" ZCL_BOM_EXCEL_LOADER
"
" Accepts a CSV file (UTF-8, comma or semicolon delimited).
" Save the BOM_UPLOAD Excel sheet as CSV before uploading.
"
" Column order (matches BOM_UPLOAD sheet):
"  1  Document Number
"  2  Material
"  3  Plant
"  4  BOM Usage
"  5  Alternative BOM
"  6  Valid From          (DD.MM.YYYY)
"  7  Base Quantity
"  8  BOM Status
"  9  BOM Component
" 10  Component Base Qty
" 11  Component Unit of Measure
" 12  Item Category
" 13  Item Number
" 14  Component Scrap in Percent
" 15  Issue Loc for Production Order
" 16  Indicator for Costing
"==============================================================================
CLASS zcl_bom_excel_loader DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.

    TYPES:
      BEGIN OF ty_bom_row,
        doc_number    TYPE i,
        material      TYPE matnr,
        plant         TYPE werks_d,
        bom_usage     TYPE c LENGTH 1,
        alt_bom       TYPE c LENGTH 2,
        valid_from    TYPE datum,
        base_qty      TYPE menge_d,
        bom_status    TYPE c LENGTH 1,
        component     TYPE matnr,
        comp_qty      TYPE menge_d,
        comp_uom      TYPE meins,
        item_category TYPE c LENGTH 1,
        item_no       TYPE numc4,
        scrap_pct     TYPE p LENGTH 8 DECIMALS 2,
        issue_loc     TYPE lgort_d,
        costing_ind   TYPE c LENGTH 1,
      END OF ty_bom_row,
      tt_bom_rows TYPE STANDARD TABLE OF ty_bom_row WITH EMPTY KEY,
      tt_messages TYPE STANDARD TABLE OF bapiret2 WITH EMPTY KEY.

    CLASS-METHODS:

      load_from_xstring
        IMPORTING
          iv_xstring   TYPE xstring
        EXPORTING
          ev_uuid      TYPE sysuuid_x16
          et_messages  TYPE tt_messages,

      parse_csv
        IMPORTING
          iv_xstring   TYPE xstring
        EXPORTING
          et_rows      TYPE tt_bom_rows
          et_messages  TYPE tt_messages.

  PRIVATE SECTION.
    CLASS-METHODS:

      split_csv_line
        IMPORTING
          iv_line        TYPE string
          iv_delimiter   TYPE c
        RETURNING
          VALUE(rt_cols) TYPE string_table,

      str_to_date
        IMPORTING
          iv_str         TYPE string
        RETURNING
          VALUE(rv_datum) TYPE datum.

ENDCLASS.



CLASS ZCL_BOM_EXCEL_LOADER IMPLEMENTATION.


  METHOD load_from_xstring.

    CLEAR et_messages.

    parse_csv(
      EXPORTING iv_xstring  = iv_xstring
      IMPORTING et_rows     = DATA(lt_rows)
                et_messages = et_messages ).

    IF et_messages IS NOT INITIAL. RETURN. ENDIF.

    IF lt_rows IS INITIAL.
      APPEND VALUE bapiret2( type = 'W'
        message = 'No data rows found in CSV' ) TO et_messages.
      RETURN.
    ENDIF.

    ev_uuid = cl_system_uuid=>create_uuid_x16_static( ).
    DATA lt_insert TYPE STANDARD TABLE OF zbom_upload_item.
    DATA(lv_seq) = 0.

    LOOP AT lt_rows INTO DATA(ls).
      lv_seq += 1.
      APPEND VALUE zbom_upload_item(
        client        = sy-mandt
        upload_uuid   = ev_uuid
        item_seq      = lv_seq
        sort_string   = CONV #( ls-doc_number )
        material      = ls-material
        plant         = ls-plant
        bom_usage     = ls-bom_usage
        alt_bom       = COND #( WHEN ls-alt_bom IS INITIAL THEN '01' ELSE ls-alt_bom )
        base_qty      = ls-base_qty
        base_uom      = ls-comp_uom
        valid_from    = ls-valid_from
        valid_to      = '99991231'
        item_no       = ls-item_no
        item_category = ls-item_category
        component     = ls-component
        comp_qty      = ls-comp_qty
        comp_uom      = ls-comp_uom
        item_text     = COND #( WHEN ls-scrap_pct > 0
                                THEN |Scrap { ls-scrap_pct }%|
                                ELSE '' )
        upload_status = ' '
        created_by    = sy-uname
        last_changed_by = sy-uname
      ) TO lt_insert.
    ENDLOOP.

    INSERT zbom_upload_item FROM TABLE @lt_insert.
    IF sy-subrc = 0.
      APPEND VALUE bapiret2( type = 'S'
        message = |{ lines( lt_rows ) } rows staged. UUID: { ev_uuid }| )
        TO et_messages.
    ELSE.
      APPEND VALUE bapiret2( type = 'E'
        message = |DB insert failed. UUID: { ev_uuid }| ) TO et_messages.
    ENDIF.
  ENDMETHOD.


  METHOD parse_csv.

  " Pure string parsing — no external API needed, fully Cloud-compliant.
  " Converts xstring → string (UTF-8), splits by LF, parses each line.

    " Convert xstring to string using cl_abap_conv_codepage (Cloud-released)
    DATA lv_csv TYPE string.
    TRY.
        lv_csv = cl_abap_conv_codepage=>create_in( codepage = 'UTF-8')->convert( source = iv_xstring ).
      CATCH cx_root INTO DATA(lx).
        APPEND VALUE bapiret2( type = 'E'
          message = |CSV conversion error: { lx->get_text( ) }| ) TO et_messages.
        RETURN.
    ENDTRY.

    " Normalise line endings: replace CRLF with LF
    REPLACE ALL OCCURRENCES OF cl_abap_char_utilities=>cr_lf
      IN lv_csv WITH cl_abap_char_utilities=>newline.

    " Split into lines
    DATA lt_lines TYPE string_table.
    SPLIT lv_csv AT cl_abap_char_utilities=>newline INTO TABLE lt_lines.

    IF lt_lines IS INITIAL.
      APPEND VALUE bapiret2( type = 'W'
        message = 'CSV file is empty' ) TO et_messages.
      RETURN.
    ENDIF.

    " Auto-detect delimiter from first non-empty line
    DATA(lv_delim) = ','.
    LOOP AT lt_lines INTO DATA(lv_first) WHERE table_line IS NOT INITIAL.
      IF lv_first CS ';'. lv_delim = ';'. ENDIF.
      EXIT.
    ENDLOOP.

    " Process lines
    LOOP AT lt_lines INTO DATA(lv_line).
      DATA(lv_tabix) = sy-tabix.
      IF lv_line IS INITIAL. CONTINUE. ENDIF.

      DATA(lt_cols) = split_csv_line( iv_line = lv_line iv_delimiter = lv_delim ).

      " Need at least 13 columns
      IF lines( lt_cols ) < 13. CONTINUE. ENDIF.

      " Read column 1 — must be numeric (skip header rows)
      DATA(lv_c1) = condense( VALUE string( lt_cols[ 1 ] OPTIONAL ) ).
      IF lv_c1 IS INITIAL. CONTINUE. ENDIF.
      IF NOT ( lv_c1 CO '0123456789' ). CONTINUE. ENDIF.
      DATA(lv_docno) = CONV i( lv_c1 ).
      IF lv_docno = 0. CONTINUE. ENDIF.

      " Read all 16 columns safely
      DATA(lv_mat)   = condense( VALUE string( lt_cols[ 2  ] OPTIONAL ) ).
      DATA(lv_pla)   = condense( VALUE string( lt_cols[ 3  ] OPTIONAL ) ).
      DATA(lv_usg)   = condense( VALUE string( lt_cols[ 4  ] OPTIONAL ) ).
      DATA(lv_alt)   = condense( VALUE string( lt_cols[ 5  ] OPTIONAL ) ).
      DATA(lv_vfr)   = condense( VALUE string( lt_cols[ 6  ] OPTIONAL ) ).
      DATA(lv_bqty)  = condense( VALUE string( lt_cols[ 7  ] OPTIONAL ) ).
      DATA(lv_bstat) = condense( VALUE string( lt_cols[ 8  ] OPTIONAL ) ).
      DATA(lv_comp)  = condense( VALUE string( lt_cols[ 9  ] OPTIONAL ) ).
      DATA(lv_cqty)  = condense( VALUE string( lt_cols[ 10 ] OPTIONAL ) ).
      DATA(lv_cuom)  = condense( VALUE string( lt_cols[ 11 ] OPTIONAL ) ).
      DATA(lv_icat)  = condense( VALUE string( lt_cols[ 12 ] OPTIONAL ) ).
      DATA(lv_ino)   = condense( VALUE string( lt_cols[ 13 ] OPTIONAL ) ).
      DATA(lv_scrap) = condense( VALUE string( lt_cols[ 14 ] OPTIONAL ) ).
      DATA(lv_iloc)  = condense( VALUE string( lt_cols[ 15 ] OPTIONAL ) ).
      DATA(lv_cost)  = condense( VALUE string( lt_cols[ 16 ] OPTIONAL ) ).

      APPEND VALUE ty_bom_row(
        doc_number    = lv_docno
        material      = CONV #( to_upper( lv_mat ) )
        plant         = CONV #( lv_pla )
        bom_usage     = CONV #( lv_usg )
        alt_bom       = CONV #( COND #( WHEN lv_alt IS INITIAL THEN '01'
                                         ELSE |{ lv_alt ALPHA = IN WIDTH = 2 }| ) )
        valid_from    = str_to_date( lv_vfr )
        base_qty      = CONV #( lv_bqty )
        bom_status    = CONV #( COND #( WHEN lv_bstat IS INITIAL THEN '1'
                                         ELSE lv_bstat ) )
        component     = CONV #( to_upper( lv_comp ) )
        comp_qty      = CONV #( lv_cqty )
        comp_uom      = CONV #( to_upper( lv_cuom ) )
        item_category = CONV #( to_upper( lv_icat ) )
        item_no       = CONV #( lv_ino )
        scrap_pct     = CONV #( COND #( WHEN lv_scrap IS INITIAL THEN '0'
                                         ELSE lv_scrap ) )
        issue_loc     = CONV #( lv_iloc )
        costing_ind   = CONV #( to_upper( lv_cost ) )
      ) TO et_rows.
    ENDLOOP.
  ENDMETHOD.


  METHOD split_csv_line.

  " Splits a CSV line by delimiter, handling double-quoted fields.
    DATA lv_in      TYPE string.
    DATA lv_len     TYPE i.
    DATA lv_pos     TYPE i.
    DATA lv_char    TYPE c.
    DATA lv_field   TYPE string.
    DATA lv_quoted  TYPE abap_bool VALUE abap_false.

    lv_in  = iv_line.
    lv_len = strlen( lv_in ).

    DO lv_len TIMES.
      lv_pos  = sy-index - 1.
      lv_char = lv_in+lv_pos(1).

      IF lv_char = '"'.
        lv_quoted = COND abap_bool( WHEN lv_quoted = abap_false
                                    THEN abap_true ELSE abap_false ).

      ELSEIF lv_char = iv_delimiter AND lv_quoted = abap_false.
        APPEND lv_field TO rt_cols.
        CLEAR lv_field.

      ELSE.
        lv_field = |{ lv_field }{ lv_char }|.
      ENDIF.
    ENDDO.

    " Append last field
    APPEND lv_field TO rt_cols.
  ENDMETHOD.


  METHOD str_to_date.

    CLEAR rv_datum.
    DATA(lv) = condense( iv_str ).
    IF lv IS INITIAL. RETURN. ENDIF.
    " DD.MM.YYYY → YYYYMMDD
    IF strlen( lv ) = 10 AND lv+2(1) = '.'.
      rv_datum = |{ lv+6(4) }{ lv+3(2) }{ lv+0(2) }|.
    ELSEIF strlen( lv ) = 8.
      rv_datum = lv.
    ENDIF.
  ENDMETHOD.
ENDCLASS.
