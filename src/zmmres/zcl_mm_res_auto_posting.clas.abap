CLASS zcl_mm_res_auto_posting DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    INTERFACES if_apj_dt_exec_object.
    INTERFACES if_apj_rt_exec_object.
    INTERFACES if_oo_adt_classrun.

    TYPES:
      ty_res_create      TYPE TABLE FOR CREATE i_reservationdocumenttp,
      ty_item_assoc_link TYPE TABLE FOR CREATE i_reservationdocumenttp\_reservationdocumentitemtp,

      BEGIN OF ty_batch_split,
        batch        TYPE charg_d,
        assigned_qty TYPE mng01,
      END OF ty_batch_split,
      tt_batch_splits TYPE STANDARD TABLE OF ty_batch_split WITH DEFAULT KEY.

    CONSTANTS:
      application_log_object_name TYPE if_bali_object_handler=>ty_object VALUE 'ZMM_RES_GEN',
      mov_type_261                TYPE bwart VALUE '261',
      mov_type_311                TYPE bwart VALUE '311'.
    DATA:lt_item_data TYPE  ty_item_assoc_link.
    METHODS constructor.

  PRIVATE SECTION.
    DATA application_log TYPE REF TO if_bali_log.
    DATA out             TYPE REF TO if_oo_adt_classrun_out.

    TYPES: BEGIN OF ty_stock_buffer,
             material        TYPE matnr,
             plant           TYPE werks_d,
             storagelocation TYPE lgort_d,
             batch           TYPE charg_d,
             available_qty   TYPE mng01,
           END OF ty_stock_buffer.

    DATA mt_stock_buffer TYPE STANDARD TABLE OF ty_stock_buffer WITH DEFAULT KEY.
    DATA mt_read_flags   TYPE STANDARD TABLE OF string WITH DEFAULT KEY.
    " ----------------------------------------

    METHODS add_to_log IMPORTING i_text   TYPE string
                                 severity TYPE if_bali_constants=>ty_severity DEFAULT if_bali_constants=>c_severity_status.

    METHODS get_fifo_batches IMPORTING iv_product       TYPE matnr
                                       iv_plant         TYPE werks_d
                                       iv_sloc          TYPE lgort_d
                                       iv_req_qty       TYPE mng01
                             RETURNING VALUE(rt_splits) TYPE tt_batch_splits.
ENDCLASS.



CLASS ZCL_MM_RES_AUTO_POSTING IMPLEMENTATION.


  METHOD constructor.
    TRY.
        application_log = cl_bali_log=>create_with_header(
          header = cl_bali_header_setter=>create(
                    object = application_log_object_name
                    subobject = application_log_object_name ) ).
      CATCH cx_bali_runtime ##NO_HANDLER.
    ENDTRY.
  ENDMETHOD.


  METHOD add_to_log.
    TRY.
        IF sy-batch = abap_true AND application_log IS BOUND.
          DATA(log_item) = cl_bali_free_text_setter=>create( severity = severity text = CONV #( i_text ) ).
          application_log->add_item( item = log_item ).
        ELSEIF out IS BOUND.
          out->write( |{ severity }: { i_text }| ).
        ENDIF.
      CATCH cx_bali_runtime ##NO_HANDLER.
    ENDTRY.
  ENDMETHOD.


  METHOD if_apj_dt_exec_object~get_parameters.
    " 1. Production Order Parameter
    et_parameter_def = VALUE #( BASE et_parameter_def
      ( selname = 'P_AUFNR' kind = if_apj_dt_exec_object=>select_option datatype = 'C' length = 12 param_text = 'Production Order' changeable_ind = abap_true ) ).

    " 2. Requirement Date Parameter (From/To)
    et_parameter_def = VALUE #( BASE et_parameter_def
      ( selname = 'P_DATE'  kind = if_apj_dt_exec_object=>select_option datatype = 'D' length = 8  param_text = 'Requirement Date' changeable_ind = abap_true ) ).
  ENDMETHOD.


  METHOD if_apj_rt_exec_object~execute.
    DATA: lr_order TYPE RANGE OF aufnr,
          lr_date  TYPE RANGE OF datum.

    LOOP AT it_parameters INTO DATA(ls_param).
      CASE ls_param-selname.
        WHEN 'P_AUFNR'.
          APPEND VALUE #( sign = ls_param-sign option = ls_param-option low = ls_param-low high = ls_param-high ) TO lr_order.
        WHEN 'P_DATE'.
          APPEND VALUE #( sign = ls_param-sign option = ls_param-option low = ls_param-low high = ls_param-high ) TO lr_date.
      ENDCASE.
    ENDLOOP.

    TRY.
        SELECT header~reservation,
               header~resvnverificationcompanycode,
               header~orderid,
               item~reservationitem,
               item~product,
               item~plant,
               item~storagelocation AS target_sloc,
               prodplant~dfltstoragelocationextprocmt AS source_sloc,
               item~resvnitmrequiredqtyinentryunit,
               item~entryunit
          FROM i_reservationdocumentheader AS header
          INNER JOIN i_reservationdocumentitem AS item ON header~reservation = item~reservation
          LEFT OUTER JOIN i_manufacturingorder AS mfg_order ON header~orderid = mfg_order~manufacturingorder
          LEFT OUTER JOIN i_productplantsupplyplanning AS prodplant ON item~product = prodplant~product AND item~plant = prodplant~plant
          WHERE header~goodsmovementtype = @mov_type_261
            AND header~orderid IS NOT INITIAL
            AND item~reservationitemisfinallyissued = @abap_false
            AND item~reservationitmismarkedfordeltn = @abap_false
            AND item~storagelocation IS NOT INITIAL
            AND prodplant~dfltstoragelocationextprocmt IS NOT INITIAL
            AND header~orderid IN @lr_order
            AND header~reservationdate IN @lr_date
            AND concat( 'Ref 261:', header~orderid ) NOT IN (
                SELECT sub_item~reservationitemtext
                  FROM i_reservationdocumentitem AS sub_item
                  INNER JOIN i_reservationdocumentheader AS sub_hdr
                    ON sub_item~reservation = sub_hdr~reservation
                  WHERE sub_hdr~goodsmovementtype = @mov_type_311
                    AND sub_item~reservationitemtext LIKE 'Ref 261:%'
            )
          INTO TABLE @DATA(lt_all_items).

        IF lt_all_items IS INITIAL.
          add_to_log( 'No open 261 reservations found matching criteria.' ).
          cl_bali_log_db=>get_instance( )->save_log( log = application_log assign_to_current_appl_job = abap_true ).
          RETURN.
        ENDIF.

        DATA(lt_target_groups) = lt_all_items.
        SORT lt_target_groups BY source_sloc .
        DELETE ADJACENT DUPLICATES FROM lt_target_groups COMPARING source_sloc .

        LOOP AT lt_target_groups ASSIGNING FIELD-SYMBOL(<ls_group>).

          DATA(lv_hdr_cid) = |HDR_{ <ls_group>-source_sloc }|.
          DATA(lt_item_data) = VALUE ty_item_assoc_link( ( %cid_ref = lv_hdr_cid ) ).
          DATA(ls_item_data) = lt_item_data[ 1 ].
          DATA(lv_item_counter) = 0.

          LOOP AT lt_all_items INTO DATA(ls_item) WHERE source_sloc = <ls_group>-source_sloc.

            DATA(lt_splits) = me->get_fifo_batches(
                                iv_product = ls_item-product
                                iv_plant   = ls_item-plant
                                iv_sloc    = ls_item-source_sloc
                                iv_req_qty = ls_item-resvnitmrequiredqtyinentryunit ).

            IF lt_splits IS INITIAL.
              add_to_log( i_text = |Warning: No stock found for { ls_item-product } in { ls_item-source_sloc }|
                          severity = if_bali_constants=>c_severity_warning ).
              CONTINUE.
            ENDIF.

            LOOP AT lt_splits INTO DATA(ls_split).

              " Increment the counter for every single line we generate
              lv_item_counter += 1.

              " Generate a guaranteed unique CID like ITM_0001, ITM_0002, etc.
              DATA(lv_item_cid) = |ITM_{ lv_item_counter WIDTH = 4 ALIGN = RIGHT PAD = '0' }|.
              " Add trace log for batch split details
              add_to_log( i_text   = |Allocating { ls_split-assigned_qty } { ls_item-entryunit } | &&
                                     |for Material { ls_item-product } from Batch { ls_split-batch }|
                          severity = if_bali_constants=>c_severity_status ).
              APPEND VALUE #(
                 %cid                           = lv_item_cid " <--- Sequential Number Used Here
                 plant                          = ls_item-plant
                 product                        = ls_item-product
                 storagelocation                = ls_item-source_sloc
                 resvnitmrequiredqtyinentryunit = ls_split-assigned_qty
                 entryunit                      = ls_item-entryunit
                 goodsmovementisallowed         = abap_true
                 reservationitemtext            = |Ref 261:{ ls_item-orderid }|
                 batch                          = ls_split-batch

                 %control = VALUE #( plant                          = if_abap_behv=>mk-on
                                     product                        = if_abap_behv=>mk-on
                                     storagelocation                = if_abap_behv=>mk-on
                                     batch                          = if_abap_behv=>mk-on
                                     resvnitmrequiredqtyinentryunit = if_abap_behv=>mk-on
                                     entryunit                      = if_abap_behv=>mk-on
                                     goodsmovementisallowed         = if_abap_behv=>mk-on
                                     reservationitemtext            = if_abap_behv=>mk-on )
              ) TO ls_item_data-%target.

            ENDLOOP.
          ENDLOOP.

          IF ls_item_data-%target[] IS INITIAL.
            CONTINUE.
          ENDIF.
          CLEAR:lt_item_data.
          APPEND ls_item_data TO lt_item_data.
          MODIFY ENTITIES OF i_reservationdocumenttp
            ENTITY reservationdocument
              CREATE FROM VALUE ty_res_create( (
                  %cid                          = lv_hdr_cid
                  goodsmovementtype             = mov_type_311
                  reservationdate               = cl_abap_context_info=>get_system_date( )
                  resvnverificationcompanycode  = <ls_group>-resvnverificationcompanycode
                  issuingorreceivingstorageloc  = <ls_group>-target_sloc " RECEIVING SLoc
                  %control = VALUE #( goodsmovementtype = if_abap_behv=>mk-on reservationdate = if_abap_behv=>mk-on
                                      resvnverificationcompanycode = if_abap_behv=>mk-on issuingorreceivingstorageloc = if_abap_behv=>mk-on ) ) )
              CREATE BY \_reservationdocumentitemtp FROM lt_item_data
            MAPPED DATA(ls_mapped) FAILED DATA(ls_failed) REPORTED DATA(ls_reported).
          CLEAR:lt_item_data.
          " 5. Save Phase
          IF ls_failed IS INITIAL.
            COMMIT ENTITIES
               RESPONSE OF i_reservationdocumenttp
               FAILED DATA(ls_commit_failed)
               REPORTED DATA(ls_commit_reported).

            IF ls_commit_failed IS INITIAL.
              DATA lv_new_reservation TYPE rsnum.
              LOOP AT ls_mapped-reservationdocument ASSIGNING FIELD-SYMBOL(<ls_mapped_doc>).
                lv_new_reservation = <ls_mapped_doc>-reservation.
              ENDLOOP.
              add_to_log( |Success: 311 Res { lv_new_reservation } saved for Target SLoc { <ls_group>-target_sloc }| ).
            ELSE.
              add_to_log( i_text = |Commit failed for Target SLoc { <ls_group>-target_sloc }. Checking reasons:| severity = if_bali_constants=>c_severity_error ).
              LOOP AT ls_commit_reported-reservationdocument INTO DATA(ls_error_msg).
                add_to_log( i_text = ls_error_msg-%msg->if_message~get_text( ) severity = if_bali_constants=>c_severity_error ).
              ENDLOOP.
              LOOP AT ls_commit_reported-reservationdocumentitem INTO DATA(ls_item_error).
                add_to_log( i_text = ls_item_error-%msg->if_message~get_text( ) severity = if_bali_constants=>c_severity_error ).
              ENDLOOP.
            ENDIF.
          ELSE.
            add_to_log( i_text = |EML Buffer Error for Target SLoc { <ls_group>-target_sloc }| severity = if_bali_constants=>c_severity_error ).
          ENDIF.

        ENDLOOP.

        IF sy-batch = abap_true AND application_log IS BOUND.
          cl_bali_log_db=>get_instance( )->save_log( log = application_log assign_to_current_appl_job = abap_true ).
        ENDIF.

      CATCH cx_root INTO DATA(lx_error).
        add_to_log( i_text = lx_error->get_text( ) severity = if_bali_constants=>c_severity_error ).
        IF sy-batch = abap_true AND application_log IS BOUND.
          TRY.
              cl_bali_log_db=>get_instance( )->save_log( log = application_log assign_to_current_appl_job = abap_true ).
*            CATCH cx_bali_runtime.##NO_HANDLER
            CATCH cx_bali_runtime INTO DATA(lx_bali_runtime).
              DATA(lv_error_text) = lx_bali_runtime->get_text( ).
          ENDTRY.
        ENDIF.
    ENDTRY.
  ENDMETHOD.


  METHOD get_fifo_batches.
    DATA(lv_read_key) = |{ iv_product }-{ iv_plant }-{ iv_sloc }|.
    DATA(lv_remaining_qty) = iv_req_qty.

    IF NOT line_exists( mt_read_flags[ table_line = lv_read_key ] ).
      WITH +aggregated_stock AS (
          SELECT material,
                 plant,
                 storagelocation,
                 batch,
                 SUM( matlwrhsstkqtyinmatlbaseunit ) AS total_available_qty
            FROM i_materialstock_2
           WHERE material                 = @iv_product
             AND plant                    = @iv_plant
             AND storagelocation          = @iv_sloc
             AND inventoryspecialstocktype = '' " Unrestricted stock only
           GROUP BY material, plant, storagelocation, batch
        )
        SELECT stock~batch,
               stock~total_available_qty AS available_qty
          FROM +aggregated_stock AS stock
          INNER JOIN i_batch AS batch
            ON  stock~material = batch~material
            AND stock~batch    = batch~batch
            AND  stock~plant    = batch~plant
          WHERE stock~total_available_qty > 0 " Filter out negative/zero net pools
          AND batch~batchismarkedfordeletion = ' '
          ORDER BY batch~creationdatetime ASCENDING
          INTO TABLE @DATA(lt_db_stock).


      LOOP AT lt_db_stock INTO DATA(ls_db).
        APPEND VALUE #( material        = iv_product
                        plant           = iv_plant
                        storagelocation = iv_sloc
                        batch           = ls_db-batch
                        available_qty   = ls_db-available_qty ) TO mt_stock_buffer.
      ENDLOOP.

      APPEND lv_read_key TO mt_read_flags.
    ENDIF.

    LOOP AT mt_stock_buffer ASSIGNING FIELD-SYMBOL(<ls_stock>)
         WHERE material        = iv_product
           AND plant           = iv_plant
           AND storagelocation = iv_sloc
           AND available_qty   > 0.

      DATA(lv_take_qty) = COND mng01( WHEN lv_remaining_qty <= <ls_stock>-available_qty
                                      THEN lv_remaining_qty
                                      ELSE <ls_stock>-available_qty ).

      APPEND VALUE #( batch        = <ls_stock>-batch
                      assigned_qty = lv_take_qty ) TO rt_splits.

      <ls_stock>-available_qty = <ls_stock>-available_qty - lv_take_qty.
      lv_remaining_qty         = lv_remaining_qty - lv_take_qty.

      IF lv_remaining_qty <= 0.
        EXIT.
      ENDIF.

    ENDLOOP.

  ENDMETHOD.


  METHOD if_oo_adt_classrun~main.
    me->out = out.
    out->write( 'Starting Reservation Auto Posting via ADT...' ).

    DATA lt_parameters TYPE if_apj_dt_exec_object=>tt_templ_val.

    " --- Test Parameters ---
    " Uncomment and replace with a real order number in your system for testing via F9

    " APPEND VALUE #( selname = 'P_AUFNR' kind = if_apj_dt_exec_object=>select_option sign = 'I' option = 'EQ' low = '0000000025' ) TO lt_parameters.
    " APPEND VALUE #( selname = 'P_DATE' kind = if_apj_dt_exec_object=>select_option sign = 'I' option = 'BT' low = '20231001' high = cl_abap_context_info=>get_system_date( ) ) TO lt_parameters.

    TRY.
        if_apj_rt_exec_object~execute( lt_parameters ).
        out->write( 'Execution finished. Check logs.' ).
      CATCH cx_root INTO DATA(lx_error).
        out->write( |Critical Exception: { lx_error->get_text( ) }| ).
    ENDTRY.
  ENDMETHOD.
ENDCLASS.
