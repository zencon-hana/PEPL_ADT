CLASS zcl_prd_ver_creation DEFINITION
PUBLIC
  INHERITING FROM zcl_excel_process
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

** Redefine Start Process
*    meTHODS start_process REDEFINITION.
  PROTECTED SECTION.
** Start Process
    METHODS: perform REDEFINITION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_PRD_VER_CREATION IMPLEMENTATION.


  METHOD perform.

*----------------------------------------------------------------------*
* Data Declaration
*----------------------------------------------------------------------*
    DATA:
      lt_pv TYPE TABLE OF zst_prd_ver_creation.

*----------------------------------------------------------------------*
* Get Excel Data
*----------------------------------------------------------------------*
    lt_pv = CORRESPONDING #( ct_excel_data ).

*----------------------------------------------------------------------*
* Remove Empty Records
*----------------------------------------------------------------------*
    DELETE lt_pv WHERE material IS INITIAL.

*----------------------------------------------------------------------*
* Loop Through Excel Records
*----------------------------------------------------------------------*
    LOOP AT lt_pv INTO DATA(ls_pv).

*----------------------------------------------------------------------*
* Date Conversion
* Excel Format : DDMMYYYY
* SAP Format   : YYYYMMDD
*----------------------------------------------------------------------*
      CONCATENATE ls_pv-validfrom+4(4)
                  ls_pv-validfrom+2(2)
                  ls_pv-validfrom(2)
             INTO DATA(lv_valid_from).

      CONCATENATE ls_pv-validto+4(4)
                  ls_pv-validto+2(2)
                  ls_pv-validto(2)
             INTO DATA(lv_valid_to).

*----------------------------------------------------------------------*
* Create Production Version
*----------------------------------------------------------------------*
      MODIFY ENTITIES OF i_productionversiontp

        ENTITY productionversion

        CREATE
        SET FIELDS WITH VALUE
        #( (

              %cid = |PV_{ sy-tabix }|

              material                   = ls_pv-material
              plant                      = ls_pv-plant

              productionversion          = ls_pv-prod_ver
              productionversiontext      = ls_pv-prod_ver_text

*        validitystartdate          = lv_valid_from
*        validityenddate            = lv_valid_to

              execbillofoperationstype   = ls_pv-tasklisttype
              execbillofoperationsgroup  = ls_pv-groupid
              execbillofoperationsvariant  = ls_pv-groupcounter
              billofmaterialvariantusage = '1' "ls_pv-bomusage
              billofmaterialvariant      = ls_pv-alternativebom

           ) )

        MAPPED  DATA(ls_mapped)
        FAILED  DATA(ls_failed)
        REPORTED DATA(ls_reported).

*----------------------------------------------------------------------*
* Commit Data
*----------------------------------------------------------------------*
      IF ls_failed IS INITIAL.

        COMMIT ENTITIES BEGIN

          RESPONSE OF i_productionversiontp

            FAILED   DATA(ls_save_failed)
            REPORTED DATA(ls_save_reported).

        COMMIT ENTITIES END.

*----------------------------------------------------------------------*
* Success Message
*----------------------------------------------------------------------*
*      IF ls_save_failed IS INITIAL.
*
*        LOOP AT ls_save_reported-productionversion
*             INTO DATA(ls_success).
*
*          add_message(
*              iv_type    = 'S'
*              iv_rows    = CONV #( ls_pv-material )
*              iv_message = |Production Version Created Successfully : { ls_pv-material }|
**              iv_message = ls_success-%msg->if_message~get_text( )
*          ).
*
*        ENDLOOP.

        IF ls_save_failed IS INITIAL.

          add_message(
              iv_type    = 'S'
              iv_rows    = CONV #( ls_pv-material )
              iv_message = |Production Version Created Successfully : { ls_pv-material }|
          ).

        ELSE.

*----------------------------------------------------------------------*
* Commit Error Message
*----------------------------------------------------------------------*
          LOOP AT ls_save_reported-productionversion
               INTO DATA(ls_commit_error).

            add_message(
                iv_type    = 'E'
                iv_rows    = CONV #( ls_pv-material )
                iv_message = ls_commit_error-%msg->if_message~get_text( )
            ).

          ENDLOOP.

        ENDIF.

      ELSE.

*----------------------------------------------------------------------*
* EML Error Message
*----------------------------------------------------------------------*
        LOOP AT ls_reported-productionversion
             INTO DATA(ls_error).

          add_message(
              iv_type    = 'E'
              iv_rows    = CONV #( ls_pv-material )
              iv_message = ls_error-%msg->if_message~get_text( )
          ).

        ENDLOOP.

      ENDIF.

*----------------------------------------------------------------------*
* Clear Work Areas
*----------------------------------------------------------------------*
      CLEAR:
        ls_mapped,
        ls_failed,
        ls_reported,
        ls_save_failed,
        ls_save_reported.

    ENDLOOP.

  ENDMETHOD.
ENDCLASS.
