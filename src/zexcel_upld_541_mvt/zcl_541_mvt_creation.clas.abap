CLASS zcl_541_mvt_creation DEFINITION
  PUBLIC
  INHERITING FROM zcl_excel_process
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
  PROTECTED SECTION.
    METHODS: perform REDEFINITION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_541_MVT_CREATION IMPLEMENTATION.


  METHOD perform.

    DATA lt_mvt TYPE TABLE OF zst_541_mv_creation.

    lt_mvt = CORRESPONDING #( ct_excel_data ).
    DELETE lt_mvt WHERE material IS INITIAL.

    LOOP AT lt_mvt ASSIGNING FIELD-SYMBOL(<ls_mvt>).

      <ls_mvt>-vendor   = |{ <ls_mvt>-vendor ALPHA = IN }|.
      <ls_mvt>-material = |{ <ls_mvt>-material ALPHA = IN }|.
      <ls_mvt>-batch    = |{ <ls_mvt>-batch ALPHA = IN }|.

    ENDLOOP.

    LOOP AT lt_mvt INTO DATA(lg_group)
      GROUP BY (
        vendor = lg_group-vendor
        plant  = lg_group-plant
      ).

      REPLACE ALL OCCURRENCES OF '.' IN  lg_group-budat WITH space.
      CONDENSE lg_group-budat.

      CONCATENATE lg_group-budat+04(04)
                  lg_group-budat+02(02)
                  lg_group-budat+00(02)
            INTO lg_group-budat.
      CONDENSE lg_group-budat.

      REPLACE ALL OCCURRENCES OF '.' IN  lg_group-bldat WITH space.
      CONDENSE lg_group-bldat.
      CONCATENATE lg_group-bldat+04(04)
                  lg_group-bldat+02(02)
                  lg_group-bldat+00(02)
            INTO lg_group-bldat.

      CONDENSE lg_group-bldat.

      MODIFY ENTITIES OF i_materialdocumenttp

     ENTITY materialdocument

     CREATE
     SET FIELDS WITH VALUE
     #(
       (
         %cid = 'MATDOC_HDR'

         goodsmovementcode = '04'
         postingdate       = lg_group-budat "sy-datum "
         documentdate      = lg_group-bldat "sy-datum"
         materialdocumentheadertext = lg_group-bktxt

         %control = VALUE #(
           goodsmovementcode = cl_abap_behv=>flag_changed
           postingdate       = cl_abap_behv=>flag_changed
           documentdate      = cl_abap_behv=>flag_changed
           materialdocumentheadertext = cl_abap_behv=>flag_changed
         )
       )
     )

     CREATE BY \_materialdocumentitem
     AUTO FILL CID
     SET FIELDS WITH VALUE
     #(
       (
         %cid_ref = 'MATDOC_HDR'

         %target = VALUE #(

           FOR ls_item IN lt_mvt
           WHERE (
             vendor = lg_group-vendor
             AND plant = lg_group-plant
           )

           (

             material                    = ls_item-material
             plant                       = ls_item-plant
             storagelocation             = ls_item-storage_location
             batch                       = ls_item-batch

             goodsmovementtype           = '541'

             supplier                    = ls_item-vendor

             entryunit                   = ls_item-unit_of_measure
             quantityinentryunit         = ls_item-quantity

*             inventoryspecialstocktype   = 'O'

             %control = VALUE #(

               material                  = cl_abap_behv=>flag_changed
               plant                     = cl_abap_behv=>flag_changed
               storagelocation           = cl_abap_behv=>flag_changed
               batch                     = cl_abap_behv=>flag_changed
               goodsmovementtype         = cl_abap_behv=>flag_changed
               supplier                  = cl_abap_behv=>flag_changed
               entryunit                 = cl_abap_behv=>flag_changed
               quantityinentryunit       = cl_abap_behv=>flag_changed
               inventoryspecialstocktype = cl_abap_behv=>flag_changed

             )

           )

         )

       )
     )

     MAPPED DATA(ls_mapped)
     FAILED DATA(ls_failed)
     REPORTED DATA(ls_reported).

      IF ls_failed IS INITIAL.

        COMMIT ENTITIES BEGIN

          RESPONSE OF i_materialdocumenttp

          FAILED DATA(ls_save_failed)
          REPORTED DATA(ls_save_reported).

        COMMIT ENTITIES END.

        IF ls_save_failed IS INITIAL.

          LOOP AT ls_mapped-materialdocument
            INTO DATA(ls_matdoc).

            add_message(

              iv_type = 'S'
              iv_rows = CONV #( lg_group-vendor )

              iv_message =
              |Material Document Created Successfully : { ls_matdoc-materialdocument }|

            ).

          ENDLOOP.

        ELSE.

          LOOP AT ls_save_reported-materialdocument
            INTO DATA(ls_rep_hdr).

            add_message(

              iv_type = 'E'
              iv_rows = CONV #( lg_group-vendor )
              iv_message = ls_rep_hdr-%msg->if_message~get_text( )

            ).

          ENDLOOP.


          LOOP AT ls_save_reported-materialdocumentitem
            INTO DATA(ls_rep_item).

            add_message(

              iv_type = 'E'
              iv_rows = CONV #( lg_group-vendor )
              iv_message = ls_rep_item-%msg->if_message~get_text( )

            ).

          ENDLOOP.

        ENDIF.

      ELSE.

        LOOP AT ls_reported-materialdocument
          INTO DATA(ls_err_hdr).

          add_message(

            iv_type = 'E'
            iv_rows = CONV #( lg_group-vendor )
            iv_message = ls_err_hdr-%msg->if_message~get_text( )

          ).

        ENDLOOP.


        LOOP AT ls_reported-materialdocumentitem
          INTO DATA(ls_err_item).

          add_message(

            iv_type = 'E'
            iv_rows = CONV #( lg_group-vendor )
            iv_message = ls_err_item-%msg->if_message~get_text( )

          ).

        ENDLOOP.

      ENDIF.

      CLEAR:
       ls_mapped,
       ls_failed,
       ls_reported,
       ls_save_failed,
       ls_save_reported.

    ENDLOOP.

    me->update_logs( ).

  ENDMETHOD.
ENDCLASS.
