CLASS zcl_gate_out DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    types : tt_map_early type response for mapped early zi_gate_out,
            tt_fail_early type response for failed early zi_gate_out,
            tt_rept_early type response for reported early zi_gate_out.

    types : tt_keys_gdat type table for action import zi_gate_out~getdata,
            tt_keys_post type table for action import zi_gate_out~postgateentry,
            tt_rslt_post type table for action result zi_gate_out~postgateentry.

    types : ty_out_gate type zdt_out_gate,
            tt_out_gate type standard table of ty_out_gate with default key,
            ty_gate_entry type zdt_gate_entry,
            tt_gate_entry type standard table of ty_gate_entry with default key.

    data : ls_gate_entry type ty_gate_entry,
           lt_gate_entry type tt_gate_entry.

    METHODS :   getdata importing   keys        type tt_keys_gdat
                        exporting   ep_tabl     type tt_out_gate
                        changing    mapped      type tt_map_early
                                    failed      type tt_fail_early
                                    reported    type tt_rept_early,

                postgateentry   importing   keys        type tt_keys_post
                                exporting   ep_tabl     type tt_gate_entry
                                changing    result      type tt_rslt_post
                                            mapped      type tt_map_early
                                            failed      type tt_fail_early
                                            reported    type tt_rept_early.

    CLASS-METHODS : get_uuid RETURNING VALUE(rt_uuid) TYPE sysuuid_x16.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_GATE_OUT IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  ENDMETHOD.


  METHOD getdata.
    types : begin of ty_keys,
                vbeln type I_BillingDocumentItem-BillingDocument,
            end of ty_keys,
            tt_keys type standard table of ty_keys with default key.

    types : begin of ty_lips,
                vbeln type I_MaterialDocumentItemTP-DeliveryDocument,
                posnr type I_MaterialDocumentItemTP-DeliveryDocumentItem,
                invno type I_BillingDocumentItem-BillingDocument,
                invit type I_BillingDocumentItem-BillingDocumentItem,
            end of ty_lips,
            tt_lips type standard table of ty_lips with default key.

    types : begin of ty_bdoc,
                invno type xblnr,
            end of ty_bdoc,
            tt_bdoc type standard table of ty_bdoc with default key.

    types : tt_stable type standard table of string.

    data : ls_bdoc type ty_bdoc,
           lt_bdoc type tt_bdoc,
           lt_stab type tt_stable,
           lv_str1 type string,
           lv_str2 type string,
           lv_data_str type string.

    data : lt_keys type tt_keys,
           ls_keys type ty_keys,
           lt_data type tt_out_gate,
           ls_data type ty_out_gate,
           ls_lips type ty_lips,
           lt_lips type tt_lips.

    if keys is not initial.
        TRY.
            data(lv_sylang) = cl_abap_context_info=>get_user_language_abap_format(  ).
            CATCH CX_ABAP_CONTEXT_INFO_ERROR into data(lx_error).
                data(exception_message) = cl_message_helper=>get_latest_t100_exception( lx_error )->if_message~get_longtext( ).

        ENDTRY.

*        loop at keys into data(ls_key).
*            ls_keys-vbeln = ls_key-%param-billdoc.
*
*            append : ls_keys to lt_keys.
*             clear : ls_keys, ls_key.
*        endloop.

        split keys[ 1 ]-%param-billdoc at ',' into table lt_stab.

        loop at lt_stab into data(ls_stab).
            ls_bdoc-invno = ls_stab(12).
            append : ls_bdoc to lt_bdoc.
             clear : ls_bdoc, ls_stab.
        endloop.

        select *
          from I_BillingDocument
           for all entries in @lt_bdoc
         where DocumentReferenceID eq @lt_bdoc-invno
           and BillingDocumentIsCancelled eq ''
          into table @data(lt_vbrk).

        if lt_vbrk is not initial.
            select *
              from I_Customer "#EC CI_ALL_FIELDS_NEEDED
               for all entries in @lt_vbrk
             where Customer eq @lt_vbrk-SoldToParty
              into table @data(lt_bill).

            select *
              from I_BillingDocumentItem
               for all entries in @lt_vbrk
             where BillingDocument eq @lt_vbrk-BillingDocument
              into table @data(lt_vbrp).

            select Docno,
                   Odn,
                   Vehicle_Number
              from zzeinv_cockpit
               for all entries in @lt_vbrk
             where Docno eq @lt_vbrk-BillingDocument
              into table @data(lt_einv).

            if lt_vbrp is not initial.
                delete lt_vbrp where Batch is not initial.
*                loop at lt_vbrp into data(ls_delv).
*                    ls_lips-vbeln = ls_delv-ReferenceSDDocument.
*                    ls_lips-posnr = ls_delv-ReferenceSDDocumentItem.
*                    ls_lips-invno = ls_delv-BillingDocument.
*                    ls_lips-invit = ls_delv-BillingDocumentItem.
*
*                    append : ls_lips to lt_lips.
*                     clear : ls_lips, ls_delv.
*                endloop.

                select *
                  from I_BillingDocumentItem  "#EC CI_FAE_LINES_ENSURED
                   for all entries in @lt_vbrk
                 where BillingDocument eq @lt_vbrk-BillingDocument
                   and Batch is not initial
                  into table @data(lt_vbrp_batch).

                select Product,
                       ProductDescription
                  from I_ProductDescription "#EC CI_FAE_LINES_ENSURED
                   for all entries in @lt_vbrp
                 where Product eq @lt_vbrp-Product
                   and Language eq @lv_sylang
                  into table @data(lt_desc).

                select *
                  from I_Customer "#EC CI_ALL_FIELDS_NEEDED
                   for all entries in @lt_vbrp "#EC CI_FAE_LINES_ENSURED
                 where Customer eq @lt_vbrp-ShipToParty
                  into table @data(lt_ship).

                select *
                  from I_CustomerMaterialTP_2 "#EC CI_ALL_FIELDS_NEEDED
                   for all entries in @lt_vbrp "#EC CI_FAE_LINES_ENSURED
                 where SalesOrganization eq @lt_vbrp-SalesOrganization
                   and DistributionChannel eq @lt_vbrp-DistributionChannel
                   and Customer eq @lt_vbrp-BillToParty
                   and Product eq @lt_vbrp-Product
                  into table @data(lt_kdmt).

                select MaterialDocument,
                       MaterialDocumentYear,
                       MaterialDocumentItem,
                       GoodsMovementType,
                       DeliveryDocument,
                       DeliveryDocumentItem
                  from I_MaterialDocumentItemTP "#EC CI_FAE_LINES_ENSURED
                   for all entries in @lt_vbrp
                 where DeliveryDocument eq @lt_vbrp-ReferenceSDDocument
*                   and DeliveryDocumentItem eq @lt_vbrp-ReferenceSDDocumentItem
                   and GoodsMovementType eq '601'
                  into table @data(lt_gmvt).

            endif.
        endif.

        if lt_vbrp is not initial.
            loop at lt_vbrp into data(ls_vbrp).
                read table lt_vbrk into data(ls_vbrk) with key BillingDocument = ls_vbrp-BillingDocument.
                read table lt_einv into data(ls_einv) with key Docno = ls_vbrk-BillingDocument.
                read table lt_bill into data(ls_bill) with key Customer = ls_vbrk-SoldToParty.
                read table lt_ship into data(ls_ship) with key Customer = ls_vbrp-ShipToParty.
                read table lt_desc into data(ls_desc) with key Product = ls_vbrp-Product.
                read table lt_kdmt into data(ls_kdmt) with key SalesOrganization = ls_vbrp-SalesOrganization
                                                               DistributionChannel = ls_vbrp-DistributionChannel
                                                               Customer = ls_vbrp-BillToParty
                                                               Product = ls_vbrp-Product.
                read table lt_gmvt into data(ls_gmvt) with key DeliveryDocument = ls_vbrp-ReferenceSDDocument.
*                if lt_vbrp_batch is not initial.
*                    loop at lt_vbrp_batch into data(ls_vbrp_batch) where BillingDocument = ls_vbrp-BillingDocument
*                                                                     and Product = ls_vbrp-Product.


                        ls_data-sap_uuid            = zcl_gate_out=>get_uuid(  ).
                        ls_data-billdoc_no          = ls_vbrp-BillingDocument.
                        ls_data-billdoc_item        = ls_vbrp-BillingDocumentItem.
                        ls_data-created_by          = cl_abap_context_info=>get_user_technical_name(  ).
                        ls_data-display_by          = cl_abap_context_info=>get_user_technical_name(  ).
                        ls_data-gate_cat            = 'OUT'.
                        ls_data-dir_ind             = '2'.
                        ls_data-bill_inv_no         = ls_vbrk-DocumentReferenceID.
                        ls_data-bill_dt             = ls_vbrk-BillingDocumentDate.
                        ls_data-cust_no             = ls_vbrk-SoldToParty.
                        ls_data-cust_name           = ls_bill-CustomerName.
                        ls_data-shp_cust_no         = ls_vbrp-ShipToParty.
                        ls_data-shp_cust_name       = ls_ship-CustomerName.
                        ls_data-comp_code           = ls_vbrk-CompanyCode.
                        ls_data-plant               = ls_vbrp-Plant.
                        ls_data-str_loc             = ls_vbrp-StorageLocation.
                        ls_data-material            = ls_vbrp-Product.
                        ls_data-mat_text            = ls_desc-ProductDescription.
                        ls_data-batch               = ls_vbrp-Batch.
                        ls_data-quantity            = ls_vbrp-BillingQuantity.
                        ls_data-unit                = ls_vbrp-BillingQuantityUnit.
                        ls_data-net_amount          = ls_vbrp-NetAmount.
                        ls_data-tax_amount          = ls_vbrp-TaxAmount.
                        ls_data-total_amount        = ( ( ls_data-net_amount * ls_data-quantity ) + ls_data-tax_amount ).
                        ls_data-cust_mat_code       = ls_kdmt-MaterialByCustomer.
                        ls_data-matdoc_no           = ls_gmvt-MaterialDocument.
                        ls_data-matdoc_yr           = ls_gmvt-MaterialDocumentYear.
                        ls_data-matdoc_item         = ''. "ls_gmvt-MaterialDocumentItem.
                        ls_data-vehicle_no          = COND #( WHEN keys[ 1 ]-%param-vehno is initial THEN ls_einv-Vehicle_Number
                                                              ELSE keys[ 1 ]-%param-vehno ).
                        GET TIME STAMP FIELD ls_data-created_at.

                        append : ls_data to lt_data.
                         clear : ls_data, ls_vbrk, ls_bill, ls_ship, ls_desc, ls_kdmt, ls_gmvt. "ls_vbrp_batch.
*                    endloop.
*                else.
*                    read table lt_vbrk into ls_vbrk with key BillingDocument = ls_vbrp-BillingDocument.
*                    read table lt_bill into ls_bill with key Customer = ls_vbrk-SoldToParty.
*                    read table lt_ship into ls_ship with key Customer = ls_vbrp-ShipToParty.
*                    read table lt_desc into ls_desc with key Product = ls_vbrp-Product.
*                    read table lt_kdmt into ls_kdmt with key SalesOrganization = ls_vbrp-SalesOrganization
*                                                                   DistributionChannel = ls_vbrp-DistributionChannel
*                                                                   Customer = ls_vbrp-BillToParty
*                                                                   Product = ls_vbrp-Product.
*                    read table lt_gmvt into ls_gmvt with key DeliveryDocument = ls_vbrp-ReferenceSDDocument
*                                                             DeliveryDocumentItem = ls_vbrp-ReferenceSDDocumentItem.
*
*                    ls_data-sap_uuid            = zcl_gate_out=>get_uuid(  ).
*                    ls_data-billdoc_no          = ls_vbrp-BillingDocument.
*                    ls_data-billdoc_item        = ls_vbrp-BillingDocumentItem.
*                    ls_data-created_by          = cl_abap_context_info=>get_user_technical_name(  ).
*                    ls_data-display_by          = cl_abap_context_info=>get_user_technical_name(  ).
*                    ls_data-gate_cat            = 'OUT'.
*                    ls_data-dir_ind             = '2'.
*                    ls_data-bill_inv_no         = ls_vbrk-DocumentReferenceID.
*                    ls_data-bill_dt             = ls_vbrk-BillingDocumentDate.
*                    ls_data-cust_no             = ls_vbrk-SoldToParty.
*                    ls_data-cust_name           = ls_bill-CustomerName.
*                    ls_data-shp_cust_no         = ls_vbrp-ShipToParty.
*                    ls_data-shp_cust_name       = ls_ship-CustomerName.
*                    ls_data-comp_code           = ls_vbrk-CompanyCode.
*                    ls_data-plant               = ls_vbrp-Plant.
*                    ls_data-str_loc             = ls_vbrp-StorageLocation.
*                    ls_data-material            = ls_vbrp-Product.
*                    ls_data-mat_text            = ls_desc-ProductDescription.
*                    ls_data-batch               = ls_vbrp-Batch.
*                    ls_data-quantity            = ls_vbrp-BillingQuantity.
*                    ls_data-unit                = ls_vbrp-BillingQuantityUnit.
*                    ls_data-net_amount          = ls_vbrp-NetAmount.
*                    ls_data-total_amount        = ( ls_data-net_amount * ls_data-quantity ).
*                    ls_data-cust_mat_code       = ls_kdmt-MaterialByCustomer.
*                    ls_data-matdoc_no           = ls_gmvt-MaterialDocument.
*                    ls_data-matdoc_yr           = ls_gmvt-MaterialDocumentYear.
*                    ls_data-matdoc_item         = ls_gmvt-MaterialDocumentItem.
*                    ls_data-vehicle_no          = keys[ 1 ]-%param-vehno.
*                    GET TIME STAMP FIELD ls_data-created_at.
*
*                    append : ls_data to lt_data.
*                     clear : ls_data, ls_vbrk, ls_bill, ls_ship, ls_desc, ls_kdmt, ls_gmvt.
*                endif.
                clear : ls_vbrp.
            endloop.

            if lt_data is not initial.
                ep_tabl = CORRESPONDING #( lt_data ).
            endif.
        endif.
    endif.

    free : lt_keys, lt_data, lt_vbrk, lt_vbrp, lt_bill, lt_ship,
           lt_desc, lt_kdmt, lt_gmvt, lt_stab, lt_vbrp_batch.
  ENDMETHOD.


  METHOD postgateentry.
     if keys is not initial.
        select *
          from zi_gate_out
           for all entries in @keys
         where SapUuid eq @keys-SapUuid
           and BilldocNo eq @keys-BilldocNo
           and BilldocItem eq @keys-BilldocItem
          into table @data(lt_enty).

        if lt_enty is not initial.
            select *
              from zdt_out_gate  "#EC CI_NO_TRANSFORM
               for all entries in @lt_enty
             where sap_uuid eq @lt_enty-SapUuid
               and billdoc_no eq @lt_enty-BilldocNo
               and billdoc_item eq @lt_enty-BilldocItem
              into table @data(lt_tabl).

            if lt_tabl is not initial.
                loop at lt_tabl into data(ls_tabl).
                    ls_gate_entry-sap_uuid          = ls_tabl-sap_uuid.
                    ls_gate_entry-gate_cat          = ls_tabl-gate_cat.
                    ls_gate_entry-dir_ind           = ls_tabl-dir_ind.
                    ls_gate_entry-comp_code         = ls_tabl-comp_code.
                    ls_gate_entry-plant             = ls_tabl-plant.
                    ls_gate_entry-str_loc           = ls_tabl-str_loc.
                    ls_gate_entry-material          = ls_tabl-material.
                    ls_gate_entry-mat_text          = ls_tabl-mat_text.
                    ls_gate_entry-quantity          = ls_tabl-quantity.
                    ls_gate_entry-unit              = ls_tabl-unit.
                    ls_gate_entry-matdoc_no         = ls_tabl-matdoc_no.
                    ls_gate_entry-matdoc_item       = ls_tabl-matdoc_item.
                    ls_gate_entry-matdoc_yr         = ls_tabl-matdoc_yr.
                    ls_gate_entry-billdoc_no        = ls_tabl-billdoc_no.
                    ls_gate_entry-billdoc_item      = ls_tabl-billdoc_item.
                    ls_gate_entry-vend_inv_no       = ls_tabl-bill_inv_no.
                    ls_gate_entry-vend_inv_dt       = ls_tabl-bill_dt.
                    ls_gate_entry-cust_mat_code     = ls_tabl-cust_mat_code.
                    ls_gate_entry-cust_no           = ls_tabl-cust_no.
                    ls_gate_entry-cust_name         = ls_tabl-cust_name.
                    ls_gate_entry-vehicle_no        = ls_tabl-vehicle_no.
                    ls_gate_entry-created_by        = cl_abap_context_info=>get_user_technical_name(  ).
                    GET TIME STAMP FIELD ls_gate_entry-created_at.

                    append : ls_gate_entry to lt_gate_entry.
                     clear : ls_gate_entry.
                endloop.

                if lt_gate_entry is not initial.
                    ep_tabl = CORRESPONDING #( lt_gate_entry ).
                endif.
            endif.
        endif.
        READ ENTITIES OF ZI_GATE_OUT
        ENTITY zi_gate_out
        ALL FIELDS WITH CORRESPONDING #( Keys )
        RESULT DATA(lt_result).

        result = VALUE #( for ls_result in lt_result ( %key = ls_result-%key
                                                       %param = CORRESPONDING #( ls_result ) ) ).
     endif.

     free : lt_gate_entry, lt_tabl, lt_enty.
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
ENDCLASS.
