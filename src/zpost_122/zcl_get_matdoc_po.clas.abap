CLASS zcl_get_matdoc_po DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.


    INTERFACES if_sadl_exit_calc_element_read .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_GET_MATDOC_PO IMPLEMENTATION.


  METHOD if_sadl_exit_calc_element_read~get_calculation_info.
  ENDMETHOD.


  METHOD if_sadl_exit_calc_element_read~calculate.
    DATA lt_original_data TYPE STANDARD TABLE OF zmm_materialdocumentitem_c WITH DEFAULT KEY.
    lt_original_data = CORRESPONDING #( it_original_data ).
    IF lt_original_data[] IS NOT INITIAL.
      SELECT purchaseorder,purchaseorderitem, suppliermaterialnumber,
                    netpriceamount,netpricequantity,taxcode FROM i_purchaseorderitemtp_2
             FOR ALL ENTRIES IN @lt_original_data[]
             WHERE
              ( suppliermaterialnumber = @lt_original_data-materialdocumentstr )
              and suppliermaterialnumber is NOT INITIAL
              INTO TABLE @DATA(lt_matdoc_po).
      SORT lt_matdoc_po BY suppliermaterialnumber.
    ENDIF.
    LOOP AT lt_original_data ASSIGNING FIELD-SYMBOL(<fs_original_data>).
      READ TABLE lt_matdoc_po INTO DATA(ls_matdoc_po) WITH KEY suppliermaterialnumber = <fs_original_data>-materialdocumentstr.
      IF     sy-subrc EQ 0.
        <fs_original_data>-RDPurchaseOrder =  ls_matdoc_po-purchaseorder.
      ENDIF.

    ENDLOOP.
    ct_calculated_data = CORRESPONDING #(  lt_original_data ).

  ENDMETHOD.
ENDCLASS.
