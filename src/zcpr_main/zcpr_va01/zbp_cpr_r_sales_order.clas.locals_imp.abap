CLASS lsc_zcpr_r_sales_order DEFINITION INHERITING FROM cl_abap_behavior_saver.

  PROTECTED SECTION.

    METHODS save_modified REDEFINITION.

ENDCLASS.

CLASS lsc_zcpr_r_sales_order IMPLEMENTATION.

  METHOD save_modified.
  if zbp_cpr_r_sales_order=>lv_cr_dr = 'C'.
  LOOP AT zbp_cpr_r_sales_order=>lt_map_credit ASSIGNING FIELD-SYMBOL(<fs_mapped_record>).

      SELECT SINGLE * FROM zcpr_item_db_01
      WHERE amdno = @<fs_mapped_record>-%cid+0(10)
        and amdid = @<fs_mapped_record>-%cid+10(10)
      INTO @DATA(ls_item_upd).

      SELECT  * FROM zcpr_xref
      WHERE amdid = @<fs_mapped_record>-%cid+10(10)
      INTO TABLE @DATA(lt_xref_upd).

      CONVERT KEY OF i_creditmemorequesttp FROM <fs_mapped_record>-%pid TO FINAL(ls_record_key).

      ls_item_upd-aubel = ls_record_key-CreditMemoRequest.
      ls_item_upd-aupos = conv #( '10' ).

    ENDLOOP.

    LOOP AT lt_xref_upd into DATA(ls_xref).
      ls_xref-aubel = ls_record_key-CreditMemoRequest.
      ls_xref-aupos = conv #( '10' ).

      MODIFY zcpr_xref from @ls_xref.
    ENDLOOP.

    MODIFY zcpr_item_db_01 FROM @ls_item_upd.

  ELSE.
  LOOP AT zbp_cpr_r_sales_order=>lt_map_debit ASSIGNING FIELD-SYMBOL(<fs_mapped_record2>).

      SELECT SINGLE * FROM zcpr_item_db_01
      WHERE amdno = @<fs_mapped_record2>-%cid+0(10)
        and amdid = @<fs_mapped_record2>-%cid+10(10)
      INTO @ls_item_upd.

      SELECT  * FROM zcpr_xref
      WHERE amdid = @<fs_mapped_record2>-%cid+10(10)
      INTO TABLE @lt_xref_upd.

      CONVERT KEY OF i_debitmemorequesttp FROM <fs_mapped_record2>-%pid TO FINAL(ls_record_key2).

      ls_item_upd-aubel = ls_record_key2-DebitMemoRequest.
      ls_item_upd-aupos = conv #( '10' ).

    ENDLOOP.

    LOOP AT lt_xref_upd into ls_xref.
      ls_xref-aubel = ls_record_key2-DebitMemoRequest.
      ls_xref-aupos = conv #( '10' ).

      MODIFY zcpr_xref from @ls_xref.
    ENDLOOP.
    MODIFY zcpr_item_db_01 FROM @ls_item_upd.
  ENDIF.

  ENDMETHOD.

ENDCLASS.

CLASS lhc_zcpr_r_sales_order DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zcpr_r_sales_order RESULT result.
    METHODS create_so FOR MODIFY
      IMPORTING keys FOR ACTION zcpr_r_sales_order~create_so .
    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR zcpr_r_sales_order RESULT result.

ENDCLASS.

CLASS lhc_zcpr_r_sales_order IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD create_so.
    READ ENTITIES OF zcpr_r_sales_order IN LOCAL MODE
    ENTITY zcpr_r_sales_order
    ALL FIELDS WITH CORRESPONDING #( keys )
    RESULT DATA(lt_result).


    DATA : lt_credit_memo TYPE TABLE FOR CREATE i_creditmemorequesttp\\CreditMemoRequest.
    DATA : lt_credit_memo_item TYPE TABLE FOR CREATE i_creditmemorequesttp\\CreditMemoRequest\_item.
    DATA : lt_credit_memo_partner TYPE TABLE FOR CREATE i_CREDITMEMOREQUESTITEMTP\_ITEMPARTNER.
    DATA : lt_credit_memo_pricing TYPE TABLE FOR CREATE i_CREDITMEMOREQUESTITEMTP\_ItemPricingElement.

    DATA : lt_debit_memo TYPE TABLE FOR CREATE i_debitmemorequesttp\\debitMemoRequest.
    DATA : lt_debit_memo_item TYPE TABLE FOR CREATE i_debitmemorequesttp\\debitMemoRequest\_item.
    DATA : lt_debit_memo_partner TYPE TABLE FOR CREATE i_debitMEMOREQUESTITEMTP\_ITEMPARTNER.
    DATA : lt_debit_memo_pricing TYPE TABLE FOR CREATE i_debitMEMOREQUESTITEMTP\_ItemPricingElement.

    DATA : lv_item_count TYPE i.
    LOOP AT lt_result INTO DATA(ls_result).
      if ls_result-netpr < 0.
      IF  lt_credit_memo IS INITIAL.
        lt_credit_memo = VALUE #( ( %cid      = |{ ls_result-amdno  }{ ls_result-amdid }|
                                   %data     = VALUE #( creditmemorequesttype = 'G2' "cond #( when ( ls_result-newpr - ls_result-oldpr ) > 0 THEN 'L2' ELSE 'G2' )
                                                        salesorganization     = ls_result-vkorg
                                                        distributionchannel   = ls_result-vtweg
                                                        organizationdivision  = ls_result-spart
                                                        soldtoparty           = ls_result-kunnr
                                                        PricingDate           = ls_result-newfr
                                                        PurchaseOrderByCustomer = ls_result-bstnk
                                                        SDDocumentReason      = 205


                                                         )  ) ).
      ENDIF.

      lv_item_count = lv_item_count + 1.

      lt_credit_memo_item = VALUE #( (  %cid_ref   = |{ ls_result-amdno  }{ ls_result-amdid }|
                                      CreditMemoRequest = space
                                      %target    = VALUE #( ( %cid                       = |{ lv_item_count + 1 }|
                                                              product                    = ls_result-matnr
                                                              requestedquantity          = ls_result-fking
                                                              PricingDate                = ls_result-newfr
                                                              Plant                      = ls_Result-werks
                                                               )  ) ) ) .

      lt_credit_memo_partner = VALUE #( ( %cid_ref       = |{ lv_item_count + 1 }|
                                         CreditMemoRequest     = space
                                         CreditMemoRequestItem = space
                                        %target        = VALUE #( ( %cid                       = |IP_{ lv_item_count + 1 }|
                                                                    partnerfunctionforedit     = 'WE'
                                                                    customer                   = ls_result-kunwe ) ) ) ).
    else.

IF  lt_debit_memo IS INITIAL.
        lt_debit_memo = VALUE #( ( %cid      = |{ ls_result-amdno  }{ ls_result-amdid }|
                                   %data     = VALUE #( debitmemorequesttype = 'L2' "cond #( when ( ls_result-newpr - ls_result-oldpr ) > 0 THEN 'L2' ELSE 'G2' )
                                                        salesorganization     = ls_result-vkorg
                                                        distributionchannel   = ls_result-vtweg
                                                        organizationdivision  = ls_result-spart
                                                        soldtoparty           = ls_result-kunnr
                                                        PricingDate           = ls_result-newfr
                                                        PurchaseOrderByCustomer = ls_result-bstnk
                                                        SDDocumentReason      = 205


                                                         )  ) ).
      ENDIF.

      lv_item_count = lv_item_count + 1.

      lt_debit_memo_item = VALUE #( (  %cid_ref   = |{ ls_result-amdno  }{ ls_result-amdid }|
                                      debitMemoRequest = space
                                      %target    = VALUE #( ( %cid                       = |{ lv_item_count + 1 }|
                                                              product                    = ls_result-matnr
                                                              requestedquantity          = ls_result-fking
                                                              PricingDate                = ls_result-newfr
                                                              Plant                      = ls_Result-werks

                                                               )  ) ) ) .

      lt_debit_memo_partner = VALUE #( ( %cid_ref       = |{ lv_item_count + 1 }|
                                         debitMemoRequest     = space
                                         debitMemoRequestItem = space
                                        %target        = VALUE #( ( %cid                       = |IP_{ lv_item_count + 1 }|
                                                                    partnerfunctionforedit     = 'WE'
                                                                    customer                   = ls_result-kunwe ) ) ) ).


    ENDIF.


    ENDLOOP.

   if  ls_result-netpr < 0 .
    MODIFY ENTITIES OF i_creditmemorequesttp
      ENTITY CreditMemoRequest
        CREATE
            FIELDS ( CreditMemoRequestType
                     salesorganization
                     distributionchannel
                     organizationdivision
                     soldtoparty
                     PurchaseOrderByCustomer
                     PricingDate
                      )
        WITH lt_credit_memo
        CREATE BY \_item
          FIELDS ( product
                   requestedquantity
                   PricingDate
                   Plant )
          WITH  lt_credit_memo_item
      ENTITY CreditMemoRequestItem
        CREATE BY \_itempartner
          FIELDS ( partnerfunctionforedit
                   customer )
          WITH lt_credit_memo_partner
        MAPPED   DATA(ls_mapped)
        FAILED   DATA(ls_failed)
        REPORTED DATA(ls_reported).

      CLEAR zbp_cpr_r_sales_order=>lt_map_credit.

      IF ls_mapped IS NOT INITIAL AND ls_failed IS INITIAL.
        zbp_cpr_r_sales_order=>lv_cr_dr = 'C'.
        zbp_cpr_r_sales_order=>lt_map_credit =  ls_mapped-creditmemorequest .
      ENDIF.

     ELSE.
     MODIFY ENTITIES OF i_debitmemorequesttp
      ENTITY debitMemoRequest
        CREATE
            FIELDS ( debitMemoRequestType
                     salesorganization
                     distributionchannel
                     organizationdivision
                     soldtoparty
                     PurchaseOrderByCustomer
                     PricingDate
                     SDDocumentReason  )
        WITH lt_debit_memo
        CREATE BY \_item
          FIELDS ( product
                   requestedquantity
                   PricingDate
                   Plant )
          WITH  lt_debit_memo_item
      ENTITY debitMemoRequestItem
        CREATE BY \_itempartner
          FIELDS ( partnerfunctionforedit
                   customer )
          WITH lt_debit_memo_partner
        MAPPED   DATA(ls_mapped2)
        FAILED   DATA(ls_failed2)
        REPORTED DATA(ls_reported2).

      CLEAR zbp_cpr_r_sales_order=>lt_map_debit.

      IF ls_mapped2 IS NOT INITIAL AND ls_failed2 IS INITIAL.
        zbp_cpr_r_sales_order=>lv_cr_dr = 'D'.
        zbp_cpr_r_sales_order=>lt_map_debit =  ls_mapped2-debitmemorequest .
      ENDIF.
     ENDIF.




  ENDMETHOD.

  METHOD get_instance_features.

   READ ENTITIES OF zcpr_r_sales_order IN LOCAL MODE
    ENTITY  zcpr_r_sales_order
    FIELDS ( ccriticlty ) WITH CORRESPONDING #( keys )
    RESULT DATA(lt_item).

    result = VALUE #( FOR ls_item IN lt_item
                      ( %key                 = ls_item-%key
                        %action-create_so = COND #( WHEN ls_item-ccriticlty = '2' THEN if_abap_behv=>fc-o-enabled
                                                       ELSE if_abap_behv=>fc-o-enabled ) ) ).

  ENDMETHOD.

ENDCLASS.
