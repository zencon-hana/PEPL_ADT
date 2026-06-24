CLASS zcl_comm_user DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
   types : ty_tabl type zdt_comm_user,
            tt_tabl type standard table of zdt_comm_user.

    data : wa_tabl type ty_tabl,
           it_tabl type tt_tabl.
    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_COMM_USER IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.
         DATA(system_uuid) = cl_uuid_factory=>create_system_uuid( ).

        select *
          from zdt_comm_user"#EC CI_ALL_FIELDS_NEEDED
          into table @data(it_user)."#EC CI_NOWHERE

        delete from zdt_comm_user."#EC CI_NOWHERE

        TRY.
            data(uuid_x16) = system_uuid->create_uuid_x16( ).
            wa_tabl-sap_uuid = uuid_x16.
            wa_tabl-uname = 'ZVP_USER'.
            wa_tabl-passd = 'ja(]jkjQSlwWkBB)5n8TxKE9&P+AM6A{[qWv6M=H'.

            append : wa_tabl to it_tabl.
             clear : wa_tabl, uuid_x16.
          CATCH cx_uuid_error into data(lx_uuid).
            DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( lx_uuid )->if_message~get_longtext( ).
            "handle exception
        ENDTRY.

        insert zdt_comm_user from table @it_tabl.

        free : it_tabl.

  ENDMETHOD.
ENDCLASS.
