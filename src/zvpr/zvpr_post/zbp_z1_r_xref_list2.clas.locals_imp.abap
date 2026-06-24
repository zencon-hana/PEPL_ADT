CLASS lhc_zz1_r_xref_list DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zz1_r_xref_list RESULT result.

    METHODS create FOR MODIFY
      IMPORTING entities FOR CREATE zz1_r_xref_list.

    METHODS update FOR MODIFY
      IMPORTING entities FOR UPDATE zz1_r_xref_list.

    METHODS delete FOR MODIFY
      IMPORTING keys FOR DELETE zz1_r_xref_list.

    METHODS read FOR READ
      IMPORTING keys FOR READ zz1_r_xref_list RESULT result.

    METHODS lock FOR LOCK
      IMPORTING keys FOR LOCK zz1_r_xref_list.

    METHODS post FOR MODIFY
      IMPORTING keys FOR ACTION zz1_r_xref_list~post RESULT result.

    METHODS postc FOR MODIFY
      IMPORTING keys FOR ACTION zz1_r_xref_list~postc RESULT result.
    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR zz1_r_xref_list RESULT result.
*    METHODS updglacc FOR MODIFY
*      IMPORTING keys FOR ACTION zz1_r_xref_list~updglacc RESULT result.



ENDCLASS.

CLASS lhc_zz1_r_xref_list IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD create.
  ENDMETHOD.

  METHOD update.
  ENDMETHOD.

  METHOD delete.
  ENDMETHOD.

  METHOD read.
    SELECT _list~* FROM zz1_r_xref_list AS _list
    INNER JOIN @keys AS _keys
    ON _keys~zprid = _list~zprid
    AND _keys~belnr = _list~belnr
    AND _keys~buzei = _list~buzei
    AND _keys~gjahr = _list~gjahr
    AND _keys~refno = _list~refno
    AND _keys~zline = _list~zline
    INTO TABLE @DATA(lt_result).

    result = CORRESPONDING #( lt_result ).
  ENDMETHOD.

  METHOD lock.




  ENDMETHOD.

  METHOD post.
** Read the selected item
    READ ENTITIES OF zz1_r_xref_list IN LOCAL MODE
    ENTITY zz1_r_xref_list
    ALL FIELDS WITH CORRESPONDING #( keys )
    RESULT DATA(lt_result).

* data(ls_glacc1) = keys[ 1 ]-%param-glacc.
*   zbp_z1_r_xref_list2=>lv_param = ls_glacc1.

** Populate the XREF Item
    zbp_z1_r_xref_list2=>gt_xref_item = CORRESPONDING #( lt_result ).

** Pass the Result
    result = VALUE #(  FOR ls_refresh IN lt_result ( %tky =  ls_refresh-%tky  ) ).

  ENDMETHOD.

  METHOD postc.
** Read the selected item
    READ ENTITIES OF zz1_r_xref_list IN LOCAL MODE
    ENTITY zz1_r_xref_list
    ALL FIELDS WITH CORRESPONDING #( keys )
    RESULT DATA(lt_result).


*   data(ls_glacc) = keys[ 1 ]-%param-glacc.
*   zbp_z1_r_xref_list2=>lv_param = ls_glacc.
** Populate the XREF Item
    zbp_z1_r_xref_list2=>gt_xref_item = CORRESPONDING #( lt_result ).

** Pass the Result
    result = VALUE #(  FOR ls_refresh IN lt_result ( %tky =  ls_refresh-%tky ) ).

  ENDMETHOD.



  METHOD get_instance_features.
** Read the selected item
    READ ENTITIES OF zz1_r_xref_list IN LOCAL MODE
    ENTITY zz1_r_xref_list
    ALL FIELDS WITH CORRESPONDING #( keys )
    RESULT DATA(lt_result).

* Pass the Results
    result = VALUE #( FOR ls_res IN lt_result ( %tky         = ls_res-%tky
                                                %action-post  = COND #( WHEN ls_res-crictpost = '3' THEN if_abap_behv=>fc-o-disabled )
                                                %action-postc = COND #( WHEN ls_res-crictpost = '3' THEN if_abap_behv=>fc-o-disabled ) ) ).

  ENDMETHOD.

*  METHOD UpdGlacc.
*
*  ENDMETHOD.

ENDCLASS.

CLASS lsc_zz1_r_xref_list DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PUBLIC SECTION.
    TYPES : tt_reported TYPE RESPONSE FOR REPORTED LATE zz1_r_xref_list,
            tt_failed   TYPE RESPONSE FOR FAILED LATE   zz1_r_xref_list,
            tt_post     TYPE TABLE FOR ACTION IMPORT    i_journalentrytp~post,
            tt_mapped   TYPE TABLE FOR MAPPED EARLY     i_journalentrytp\\journalentry,

** For Mapped linkage to Posting Document
            BEGIN OF ty_mapped_xref,
              xref TYPE zvpr_xref,
              cid  TYPE abp_behv_cid,
            END   OF ty_mapped_xref.

** Data Declaration
    DATA gt_update    TYPE STANDARD TABLE OF ty_mapped_xref.
    DATA gt_mapped    TYPE TABLE FOR MAPPED EARLY i_journalentrytp\\journalentry.

    METHODS post_bdef
      IMPORTING it_post     TYPE tt_post
      EXPORTING et_reported TYPE tt_reported
                et_failed   TYPE tt_failed .
  PROTECTED SECTION.

    METHODS finalize REDEFINITION.

    METHODS check_before_save REDEFINITION.

    METHODS save REDEFINITION.

    METHODS cleanup REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_zz1_r_xref_list IMPLEMENTATION.

  METHOD finalize.

** Data Declarations
    DATA: lt_je_deep  TYPE TABLE FOR ACTION IMPORT i_journalentrytp~post,
          gs_reported TYPE tt_reported,
          gs_failed   TYPE tt_failed,
          ls_sum_item TYPE zz1_r_xref_list,
          ls_vpr_xref TYPE ty_mapped_xref,
          lv_cid      TYPE abp_behv_cid.




*** Initiate the Table
*    APPEND INITIAL LINE TO lt_je_deep ASSIGNING FIELD-SYMBOL(<je_deep>).
*    <je_deep>-%cid = lv_cid.


** Start Looping at the only to the Combination of the Vendor , Purchase Order and Purchase Order Item
    LOOP AT zbp_z1_r_xref_list2=>gt_xref_item INTO DATA(ls_item_group) GROUP BY ( lifnr = ls_item_group-lifnr
                                                                            ebeln = ls_item_group-ebeln
                                                                            ebelp = ls_item_group-ebelp )
                                                                            ASCENDING
                                                                            ASSIGNING FIELD-SYMBOL(<ls_group>) .

** Generate UUID for %CID
    TRY.
        lv_cid = to_upper( cl_uuid_factory=>create_system_uuid( )->create_uuid_x16( ) ).
      CATCH cx_uuid_error.
        ASSERT 1 = 0.
    ENDTRY.

** Now loop on to the Group Results
 clear : ls_sum_item.
      LOOP AT GROUP <ls_group> INTO DATA(ls_item).


** Fill the Linkage Table
        ls_vpr_xref-xref = CORRESPONDING #( ls_item  ).
        ls_vpr_xref-cid = lv_cid.
        APPEND ls_vpr_xref TO gt_update.


** Start Summarization of the Amount
        ls_sum_item-netpr = ls_sum_item-netpr + ls_item-netpr.
        ls_sum_item-dmbtr = ls_sum_item-dmbtr + ls_item-dmbtr.
        ls_sum_item-cgst  = ls_sum_item-cgst  + ls_item-cgst.
        ls_sum_item-sgst  = ls_sum_item-sgst  + ls_item-sgst.
        ls_sum_item-igst  = ls_sum_item-igst  + ls_item-igst.
        ls_sum_item-total = ls_sum_item-total + ls_item-total.


      ENDLOOP.

      zbp_z1_r_xref_list2=>lv_param  = ls_item-hkont.

** Initiate the Table
    APPEND INITIAL LINE TO lt_je_deep ASSIGNING FIELD-SYMBOL(<je_deep>).
    <je_deep>-%cid = lv_cid.

** Check the document Type
      IF ls_sum_item-netpr < 0 .
        DATA(lv_doctype) = 'KG'.
*        ls_sum_item-dmbtr = ls_sum_item-dmbtr * -1 .
*        ls_sum_item-cgst  = ls_sum_item-cgst * -1 .
*        ls_sum_item-sgst  = ls_sum_item-sgst * -1 .
*        ls_sum_item-igst  = ls_sum_item-igst * -1.
         ls_sum_item-total = ls_sum_item-total  * -1.
      ELSE.
        lv_doctype   = 'KR'.
        ls_sum_item-total = ls_sum_item-total  * -1.
      ENDIF.

** Account Payable
      APPEND  VALUE #(  glaccountlineitem = |000001|
                        supplier          = ls_item-lifnr
                        glaccount         = ls_item-akont
                        businessplace     = ls_item-bupla
                        taxcode           = ls_item-mwskz
                        _currencyamount = VALUE #( (  journalentryitemamount = ls_sum_item-total
                                                      currency               = ls_item-waers ) ) )
                  TO <je_deep>-%param-_apitems .

** GL Items
      APPEND VALUE #(  glaccountlineitem = |000002|
                       glaccount = ls_item-hkont"'0000403001'
                       valuedate = sy-datum
                       taxcode = ls_item-mwskz
                       taxitemacctgdocitemref = |000001|
                       CostCenter = 'AEPO0001'
                       _currencyamount = VALUE #( (  journalentryitemamount = ls_sum_item-dmbtr
                                                     currency               = ls_item-waers ) ) )
                TO <je_deep>-%param-_glitems .


** taxes
      IF ls_sum_item-cgst IS NOT INITIAL AND ls_sum_item-sgst IS NOT INITIAL.
        APPEND VALUE #(  glaccountlineitem      = |000003|
                         taxcode                = ls_item-mwskz
                         conditiontype          = 'JICG'
                         taxitemacctgdocitemref = |000001|
                         taxcountry             = 'IN'
                         _currencyamount = VALUE #( ( journalentryitemamount = ls_sum_item-cgst
                                                      currency               = ls_item-waers
                                                      taxbaseamount          = ls_sum_item-dmbtr ) )  )
                     TO   <je_deep>-%param-_taxitems .

        APPEND VALUE #( glaccountlineitem     = |000004|
                       taxcode                = ls_item-mwskz
                       conditiontype          = 'JISG'
                       taxitemacctgdocitemref = |000001|
                       taxcountry             = 'IN'
                       _currencyamount = VALUE #( ( journalentryitemamount = ls_sum_item-sgst
                                                    currency               = ls_item-waers
                                                    taxbaseamount          = ls_sum_item-dmbtr ) ) )
                     TO   <je_deep>-%param-_taxitems .


        IF ls_sum_item-netpr > 0  and ls_item-wthsubject = 'X'.
** WithHolding Tax
          APPEND VALUE #(  withholdingtaxcode     = ls_item-wtxcode "'4Q'"
                           withholdingtaxtype     = ls_item-wtxtyp
                            _currencyamount = VALUE #( ( journalentryitemamount = ( ls_sum_item-total  * ls_item-txper ) / 100
                                                         currency               = ls_item-waers
                                                         taxbaseamount          = ls_sum_item-dmbtr  ) )
)
                       TO   <je_deep>-%param-_withholdingtaxitems .
        ENDIF.
      ELSE.
** taxes
        APPEND VALUE #(  glaccountlineitem      =  |000003|
                         taxcode                = ls_item-mwskz
                         conditiontype          = 'JIIG'
                         taxitemacctgdocitemref = |000001|
                         taxcountry             = 'IN'
                          _currencyamount = VALUE #( ( journalentryitemamount = ls_sum_item-igst
                                                      currency                = ls_item-waers
                                                      taxbaseamount           = ls_sum_item-dmbtr ) )  )
                     TO   <je_deep>-%param-_taxitems .

        IF ls_sum_item-netpr > 0 AND ls_item-wthsubject = 'X'.
** WithHolding Tax
          APPEND VALUE #(  withholdingtaxcode     = ls_item-wtxcode
                           withholdingtaxtype     = ls_item-wtxtyp
                            _currencyamount = VALUE #( ( journalentryitemamount = ( ls_sum_item-total  * ls_item-txper ) / 100
                                                         currency               = ls_item-waers
                                                         taxbaseamount          = ls_sum_item-dmbtr ) ) )
                       TO   <je_deep>-%param-_withholdingtaxitems.
        ENDIF.

      ENDIF.

** Header
      <je_deep>-%param-companycode                  = ls_item-bukrs.
      <je_deep>-%param-documentreferenceid          = ls_item-refno."'BKPFF'.
      <je_deep>-%param-createdbyuser                = sy-uname.
      <je_deep>-%param-businesstransactiontype      = 'RFBU'.
      <je_deep>-%param-accountingdocumenttype       = lv_doctype.
      <je_deep>-%param-documentdate                 = ls_item-refdt."sy-datum.
      <je_deep>-%param-postingdate                  = sy-datum.
      <je_deep>-%param-taxreportingdate             = sy-datum.
      <je_deep>-%param-taxdeterminationdate         = sy-datum.
      <je_deep>-%param-accountingdocumentheadertext = ls_item-zprid .

** Post
      post_bdef( EXPORTING it_post = lt_je_deep
                 IMPORTING et_failed   = DATA(ls_failed)
                           et_reported = DATA(ls_reported) ) .

      clear : lt_je_deep.
      clear : ls_sum_item.
      APPEND LINES OF ls_failed-zz1_r_xref_list   TO gs_failed-zz1_r_xref_list.
      APPEND LINES OF ls_reported-zz1_r_xref_list TO gs_reported-zz1_r_xref_list.

    ENDLOOP.

    failed-zz1_r_xref_list = CORRESPONDING #( gs_failed-zz1_r_xref_list ).
    reported-zz1_r_xref_list = CORRESPONDING #( gs_reported-zz1_r_xref_list ).

  ENDMETHOD.

  METHOD post_bdef.
    MODIFY ENTITIES OF i_journalentrytp FORWARDING PRIVILEGED
     ENTITY journalentry
     EXECUTE post FROM it_post
     FAILED DATA(ls_failed_deep)
     REPORTED DATA(ls_reported_deep)
     MAPPED DATA(ls_mapped_deep).

    IF ls_failed_deep  IS   INITIAL.
      APPEND LINES OF ls_mapped_deep-journalentry TO gt_mapped.
    ELSE.
      et_reported-zz1_r_xref_list = CORRESPONDING #( ls_reported_deep-journalentry ).
      et_failed-zz1_r_xref_list   = CORRESPONDING #( ls_failed_deep-journalentry ).

    ENDIF.
    wait up to 2 seconds.
  ENDMETHOD.


  METHOD check_before_save.
  ENDMETHOD.

  METHOD save.
** Loop into the Successful Records
    LOOP AT gt_mapped ASSIGNING FIELD-SYMBOL(<ls_mapped>).

** Get the Journal Entry Number
      CONVERT KEY OF i_journalentrytp FROM <ls_mapped>-%pid TO DATA(ls_key).

** Update the Table with the Journal Entry Number and Fiscal year
      LOOP AT  gt_update ASSIGNING FIELD-SYMBOL(<ls_item>) WHERE cid = <ls_mapped>-%cid.

        <ls_item>-xref-supiv = ls_key-accountingdocument.
        <ls_item>-xref-supyr = ls_key-fiscalyear.

** Modify the Table
        MODIFY zvpr_xref FROM @<ls_item>-xref .

      ENDLOOP.

    ENDLOOP.

  ENDMETHOD.

  METHOD cleanup.

  CLEAR: zbp_z1_r_xref_list2=>gt_xref_item,
         gt_mapped,
         gt_update.


  ENDMETHOD.

  METHOD cleanup_finalize.
  ENDMETHOD.

ENDCLASS.
