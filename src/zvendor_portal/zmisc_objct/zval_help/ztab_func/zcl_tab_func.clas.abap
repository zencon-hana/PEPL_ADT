CLASS zcl_tab_func DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES : if_oo_adt_classrun, if_amdp_marker_hdb.

    CLASS-METHODS : get_po_head FOR TABLE FUNCTION ztf_po_head,
      get_po_det FOR TABLE FUNCTION ztf_po_item.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_TAB_FUNC IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
  ENDMETHOD.


  METHOD get_po_head BY DATABASE FUNCTION FOR HDB LANGUAGE
                     SQLSCRIPT OPTIONS READ-ONLY USING zi_pord_f4 zi_schd_f4.

    it_data = select mandt as client,
                     porder as ebeln,
                     bukrs as bukrs,
                     doctype as bsart,
                     supplier as lifnr,
                     name as lname
                  from zi_pord_f4
              UNION
               SELECT  mandt AS client,
                       orderno AS ebeln,
                       bukrs AS bukrs,
                       doctype AS bsart,
                       supplier AS lifnr,
                       name AS lname
                  FROM zi_schd_f4;

    RETURN select * from :it_data;

  ENDMETHOD.


  METHOD get_po_det BY DATABASE FUNCTION FOR HDB LANGUAGE
                    SQLSCRIPT OPTIONS READ-ONLY USING zi_pord_f4 zi_schd_f4.

    it_data = select mandt as client,
                     porder as ebeln,
                     item as ebelp,
                     bukrs as bukrs,
                     plant as werks,
                     supplant as splnt,
                     strloc as lgort,
                     material as matnr,
                     description as maktx,
                     unit as meins,
                     currency as waers,
                     netprice as netpr,
                     netqty   as peins,
                     supplier as lifnr,
                     name as lname,
                     po_cat as po_cat
                  from zi_pord_f4
              UNION
               SELECT  mandt AS client,
                       orderno AS ebeln,
                       item AS ebelp,
                       bukrs AS bukrs,
                       plant AS werks,
                       supplant AS splnt,
                       strloc AS lgort,
                       material AS matnr,
                       description AS maktx,
                       unit AS meins,
                       currency AS waers,
                       netprice AS netpr,
                       netqty   as peins,
                       supplier AS lifnr,
                       name AS lname,
                       po_cat as po_cat
                  FROM zi_schd_f4;

    RETURN select * from :it_data;
  ENDMETHOD.
ENDCLASS.
