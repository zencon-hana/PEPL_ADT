CLASS zcl_vendor DEFINITION
  PUBLIC
  INHERITING FROM zcl_excel_process

  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
  PROTECTED SECTION.

    METHODS: perform REDEFINITION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_VENDOR IMPLEMENTATION.


METHOD perform.

*--------------------------------------------------------------------*
* DATA
*--------------------------------------------------------------------*

  DATA: lt_bp TYPE TABLE OF zst_vendor.

  lt_bp = CORRESPONDING #( ct_excel_data ).

  DELETE lt_bp WHERE name1 IS INITIAL.

*--------------------------------------------------------------------*
* BP TABLES
*--------------------------------------------------------------------*

  DATA:
    lt_bp_create TYPE TABLE FOR CREATE i_businesspartnertp_3\\businesspartner,

    lt_address TYPE TABLE FOR CREATE
    i_businesspartnertp_3\\businesspartner\_businesspartneraddress,

    lt_role TYPE TABLE FOR CREATE
    i_businesspartnertp_3\\businesspartner\_businesspartnerrole,

    lt_tax TYPE TABLE FOR CREATE
    i_businesspartnertp_3\\businesspartner\_businesspartnertaxnumber,

    lt_bank TYPE TABLE FOR CREATE
    i_businesspartnertp_3\\businesspartner\_businesspartnerbank,

    lt_ident TYPE TABLE FOR CREATE
    i_businesspartnertp_3\\businesspartner\_businesspartneridentification.

*--------------------------------------------------------------------*
* BUILD DATA
*--------------------------------------------------------------------*

  LOOP AT lt_bp INTO DATA(ls_bp).

    DATA(lv_cid) = |BP{ sy-tabix }|.

*--------------------------------------------------------------------*
* ROOT BP
*--------------------------------------------------------------------*

    APPEND VALUE #(

      %cid = lv_cid

      businesspartnercategory = '2'

      businesspartnergrouping = ls_bp-bp_grouping

      businesspartner = ls_bp-external_bp

      organizationbpname1 = ls_bp-name1
      organizationbpname2 = ls_bp-name2
      organizationbpname3 = ls_bp-name3

      searchterm1 = ls_bp-search_term1
      searchterm2 = ls_bp-search_term2

      authorizationgroup = ls_bp-authorization_group

      %control-businesspartnercategory = if_abap_behv=>mk-on
      %control-businesspartnergrouping = if_abap_behv=>mk-on
      %control-businesspartner         = if_abap_behv=>mk-on

      %control-organizationbpname1 = if_abap_behv=>mk-on
      %control-organizationbpname2 = if_abap_behv=>mk-on
      %control-organizationbpname3 = if_abap_behv=>mk-on

      %control-searchterm1 = if_abap_behv=>mk-on
      %control-searchterm2 = if_abap_behv=>mk-on

      %control-authorizationgroup = if_abap_behv=>mk-on

    ) TO lt_bp_create.

*--------------------------------------------------------------------*
* ADDRESS
*--------------------------------------------------------------------*

    DATA ls_address LIKE LINE OF lt_address.

    ls_address-%cid_ref = lv_cid.

    ls_address-%target = VALUE #( (

        country     = ls_bp-country
        region      = ls_bp-region_state
        cityname    = ls_bp-city
        postalcode  = ls_bp-postal_code

        streetname  = ls_bp-street
        streetprefixname = ls_bp-street_2
*        streetprefixname2 = ls_bp-street_3

        housenumber = ls_bp-house_no

*        spars = ls_bp-language

*        faxnumber = ls_bp-fax_no

        %control-country     = if_abap_behv=>mk-on
        %control-region      = if_abap_behv=>mk-on
        %control-cityname    = if_abap_behv=>mk-on
        %control-postalcode  = if_abap_behv=>mk-on

        %control-streetname        = if_abap_behv=>mk-on
        %control-streetprefixname = if_abap_behv=>mk-on
*        %control-streetprefixname2 = if_abap_behv=>mk-on

        %control-housenumber = if_abap_behv=>mk-on
*        %control-language    = if_abap_behv=>mk-on
*       %control-faxnumber   = if_abap_behv=>mk-on

    ) ).

    APPEND ls_address TO lt_address.

*--------------------------------------------------------------------*
* ROLE 1
*--------------------------------------------------------------------*

    IF ls_bp-bp_role_1 IS NOT INITIAL.

      DATA ls_role LIKE LINE OF lt_role.

      ls_role-%cid_ref = lv_cid.

      ls_role-%target = VALUE #( (

          businesspartnerrole = ls_bp-bp_role_1

          %control-businesspartnerrole = if_abap_behv=>mk-on

      ) ).

      APPEND ls_role TO lt_role.

    ENDIF.

*--------------------------------------------------------------------*
* ROLE 2
*--------------------------------------------------------------------*

    IF ls_bp-bp_role_2 IS NOT INITIAL.

      DATA ls_role2 LIKE LINE OF lt_role.

      ls_role2-%cid_ref = lv_cid.

      ls_role2-%target = VALUE #( (

          businesspartnerrole = ls_bp-bp_role_2

          %control-businesspartnerrole = if_abap_behv=>mk-on

      ) ).

      APPEND ls_role2 TO lt_role.

    ENDIF.

*--------------------------------------------------------------------*
* ROLE 3
*--------------------------------------------------------------------*

    IF ls_bp-bp_role_3 IS NOT INITIAL.

      DATA ls_role3 LIKE LINE OF lt_role.

      ls_role3-%cid_ref = lv_cid.

      ls_role3-%target = VALUE #( (

          businesspartnerrole = ls_bp-bp_role_3

          %control-businesspartnerrole = if_abap_behv=>mk-on

      ) ).

      APPEND ls_role3 TO lt_role.

    ENDIF.

*--------------------------------------------------------------------*
* TAX
*--------------------------------------------------------------------*

    IF ls_bp-tax_number_gstn IS NOT INITIAL.

      DATA ls_tax LIKE LINE OF lt_tax.

      ls_tax-%cid_ref = lv_cid.

      ls_tax-%target = VALUE #( (

          bptaxtype   = ls_bp-tax_category
          bptaxnumber = ls_bp-tax_number_gstn

          %control-bptaxtype   = if_abap_behv=>mk-on
          %control-bptaxnumber = if_abap_behv=>mk-on

      ) ).

      APPEND ls_tax TO lt_tax.

    ENDIF.

*--------------------------------------------------------------------*
* BANK
*--------------------------------------------------------------------*

    IF ls_bp-bank_account IS NOT INITIAL.

      DATA ls_bank LIKE LINE OF lt_bank.

      ls_bank-%cid_ref = lv_cid.

      ls_bank-%target = VALUE #( (

          bankcountrykey = ls_bp-country
          banknumber     = ls_bp-bank_key
          bankaccount    = ls_bp-bank_account

          bankcontrolkey = ls_bp-control_key
          bankaccountreferencetext = ls_bp-bank_ref
          bankaccountholdername = ls_bp-account_holder

          %control-bankcountrykey = if_abap_behv=>mk-on
          %control-banknumber     = if_abap_behv=>mk-on
          %control-bankaccount    = if_abap_behv=>mk-on

          %control-bankcontrolkey = if_abap_behv=>mk-on
          %control-bankaccountreferencetext = if_abap_behv=>mk-on
          %control-bankaccountholdername = if_abap_behv=>mk-on

      ) ).

      APPEND ls_bank TO lt_bank.

    ENDIF.

*--------------------------------------------------------------------*
* IDENTIFICATION - PAN
*--------------------------------------------------------------------*

    IF ls_bp-pan_number IS NOT INITIAL.

      DATA ls_ident LIKE LINE OF lt_ident.

      ls_ident-%cid_ref = lv_cid.

      ls_ident-%target = VALUE #( (

          bpidentificationtype   = 'IN1'
          bpidentificationnumber = ls_bp-pan_number

          %control-bpidentificationtype   = if_abap_behv=>mk-on
          %control-bpidentificationnumber = if_abap_behv=>mk-on

      ) ).

      APPEND ls_ident TO lt_ident.

    ENDIF.

  ENDLOOP.

*--------------------------------------------------------------------*
* CREATE BUSINESS PARTNER
*--------------------------------------------------------------------*

  MODIFY ENTITIES OF i_businesspartnertp_3

    ENTITY businesspartner
    CREATE FROM lt_bp_create

    ENTITY businesspartner
    CREATE BY \_businesspartneraddress
    FROM lt_address

    ENTITY businesspartner
    CREATE BY \_businesspartnerrole
    FROM lt_role

    ENTITY businesspartner
    CREATE BY \_businesspartnertaxnumber
    FROM lt_tax

    ENTITY businesspartner
    CREATE BY \_businesspartnerbank
    FROM lt_bank

    ENTITY businesspartner
    CREATE BY \_businesspartneridentification
    FROM lt_ident

    MAPPED DATA(ls_mapped)
    FAILED DATA(ls_failed)
    REPORTED DATA(ls_reported).

*--------------------------------------------------------------------*
* COMMIT BP
*--------------------------------------------------------------------*

  COMMIT ENTITIES BEGIN

    RESPONSE OF i_businesspartnertp_3

    FAILED DATA(ls_commit_failed)
    REPORTED DATA(ls_commit_reported).

  COMMIT ENTITIES END.

*--------------------------------------------------------------------*
* SUCCESS
*--------------------------------------------------------------------*

  IF ls_commit_failed IS INITIAL.

    LOOP AT ls_mapped-businesspartner INTO DATA(ls_created).

      READ TABLE lt_bp INTO DATA(ls_excel)
      INDEX sy-tabix.

*

*--------------------------------------------------------------------*
* FINAL COMMIT
*--------------------------------------------------------------------*

      COMMIT ENTITIES.

*--------------------------------------------------------------------*
* SUCCESS MESSAGE
*--------------------------------------------------------------------*

      add_message(

        iv_type = 'S'
        iv_rows = CONV #( sy-tabix )

        iv_message =
        |Vendor Created : { ls_created-businesspartner }|

      ).

    ENDLOOP.

*--------------------------------------------------------------------*
* ERROR
*--------------------------------------------------------------------*

  ELSE.

    LOOP AT ls_commit_reported-businesspartner
    INTO DATA(ls_error).

      add_message(

        iv_type = 'E'
        iv_rows = CONV #( sy-tabix )

        iv_message =
        ls_error-%msg->if_message~get_text( )

      ).

    ENDLOOP.

  ENDIF.

*--------------------------------------------------------------------*
* UPDATE LOGS
*--------------------------------------------------------------------*

  me->update_logs( ).

ENDMETHOD.
ENDCLASS.
