CLASS lhc_zi_packing_list_hed DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PUBLIC SECTION.
    CLASS-DATA gt_pending TYPE TABLE OF zpacking_list.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zi_packing_list_hed RESULT result.

    METHODS update FOR MODIFY
      IMPORTING entities FOR UPDATE zi_packing_list_hed.

    METHODS read FOR READ
      IMPORTING keys FOR READ zi_packing_list_hed RESULT result.

    METHODS lock FOR LOCK
      IMPORTING keys FOR LOCK zi_packing_list_hed.

    METHODS createpackinglist FOR MODIFY
      IMPORTING keys FOR ACTION zi_packing_list_hed~createpackinglist RESULT result.

    METHODS updateheaderdetails FOR MODIFY
      IMPORTING keys FOR ACTION zi_packing_list_hed~updateheaderdetails.

ENDCLASS.

CLASS lhc_zi_packing_list_hed IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD update.
  ENDMETHOD.

  METHOD read.
  ENDMETHOD.

  METHOD lock.
  ENDMETHOD.

  METHOD createpackinglist.
   READ ENTITIES OF zi_packing_list_hed IN LOCAL MODE
     ENTITY zi_packing_list_hed
       ALL FIELDS WITH CORRESPONDING #( keys )
     RESULT DATA(lt_data)
     FAILED DATA(ls_failed).
  ENDMETHOD.

  METHOD updateheaderdetails.
  ENDMETHOD.

ENDCLASS.

CLASS lsc_zi_packing_list_hed DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS finalize REDEFINITION.

    METHODS check_before_save REDEFINITION.

    METHODS save REDEFINITION.

    METHODS cleanup REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_zi_packing_list_hed IMPLEMENTATION.

  METHOD finalize.
  ENDMETHOD.

  METHOD check_before_save.
  ENDMETHOD.

  METHOD save.
  ENDMETHOD.

  METHOD cleanup.
  ENDMETHOD.

  METHOD cleanup_finalize.
  ENDMETHOD.

ENDCLASS.
