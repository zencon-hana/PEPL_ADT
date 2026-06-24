"! <p class="shorttext synchronized">Consumption model for client proxy - generated</p>
"! This class has been generated based on the metadata with namespace
"! <em>YY1_REWORK_CDS</em>
CLASS zsc_pord_conf_rework DEFINITION
  PUBLIC
  INHERITING FROM /iwbep/cl_v4_abs_pm_model_prov
  CREATE PUBLIC.

  PUBLIC SECTION.

    TYPES:
      "! <p class="shorttext synchronized">Types for "OData Primitive Types"</p>
      BEGIN OF tys_types_for_prim_types,
        "! Used for primitive type DESCRIPTION
        description     TYPE c LENGTH 40,
        "! Used for primitive type PLANT
        plant           TYPE c LENGTH 4,
        "! Used for primitive type REWOK_REASON
        rewok_reason    TYPE c LENGTH 10,
        "! Used for primitive type SAP_DESCRIPTION
        sap_description TYPE c LENGTH 80,
        "! Used for primitive type WORK_CENTER
        work_center     TYPE c LENGTH 8,
      END OF tys_types_for_prim_types.

    TYPES:
      "! <p class="shorttext synchronized">Parameters of function YY1_REWORKSap_upsert</p>
      "! <em>with the internal name</em> YY_1_REWORKSAP_UPSERT
      BEGIN OF tys_parameters_1,
        "! plant
        plant           TYPE c LENGTH 4,
        "! work_center
        work_center     TYPE c LENGTH 8,
        "! rewok_reason
        rewok_reason    TYPE c LENGTH 10,
        "! description
        description     TYPE c LENGTH 40,
        "! SAP_Description
        sap_description TYPE c LENGTH 80,
      END OF tys_parameters_1,
      "! <p class="shorttext synchronized">List of TYS_PARAMETERS_1</p>
      tyt_parameters_1 TYPE STANDARD TABLE OF tys_parameters_1 WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">I_Scbo_ILM_Status_TextType</p>
      BEGIN OF tys_i_scbo_ilm_status_text_typ,
        "! <em>Key property</em> language
        language    TYPE c LENGTH 2,
        "! <em>Key property</em> code
        code        TYPE c LENGTH 10,
        "! description
        description TYPE c LENGTH 60,
      END OF tys_i_scbo_ilm_status_text_typ,
      "! <p class="shorttext synchronized">List of I_Scbo_ILM_Status_TextType</p>
      tyt_i_scbo_ilm_status_text_typ TYPE STANDARD TABLE OF tys_i_scbo_ilm_status_text_typ WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">P_Scbo_UserType</p>
      BEGIN OF tys_p_scbo_user_type,
        "! <em>Key property</em> name
        name        TYPE c LENGTH 12,
        "! description
        description TYPE c LENGTH 80,
      END OF tys_p_scbo_user_type,
      "! <p class="shorttext synchronized">List of P_Scbo_UserType</p>
      tyt_p_scbo_user_type TYPE STANDARD TABLE OF tys_p_scbo_user_type WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">YY1_REWORKType</p>
      BEGIN OF tys_yy_1_reworktype,
        "! <em>Key property</em> SAP_UUID
        sap_uuid                   TYPE sysuuid_x16,
        "! plant
        plant                      TYPE c LENGTH 4,
        "! work_center
        work_center                TYPE c LENGTH 8,
        "! rewok_reason
        rewok_reason               TYPE c LENGTH 10,
        "! description
        description                TYPE c LENGTH 40,
        "! SAP_Description
        sap_description            TYPE c LENGTH 80,
        "! SAP_LifecycleStatus
        sap_lifecycle_status       TYPE c LENGTH 1,
        "! SAP_LifecycleStatus_Text
        sap_lifecycle_status_text  TYPE c LENGTH 60,
        "! SAP_CreatedDateTime
        sap_created_date_time      TYPE timestampl,
        "! SAP_CreatedByUser
        sap_created_by_user        TYPE c LENGTH 12,
        "! SAP_CreatedByUser_Text
        sap_created_by_user_text   TYPE c LENGTH 80,
        "! SAP_LastChangedDateTime
        sap_last_changed_date_time TYPE timestampl,
        "! SAP_LastChangedByUser
        sap_last_changed_by_user   TYPE c LENGTH 12,
        "! SAP_LastChangedByUser_Text
        sap_last_changed_by_user_t TYPE c LENGTH 80,
      END OF tys_yy_1_reworktype,
      "! <p class="shorttext synchronized">List of YY1_REWORKType</p>
      tyt_yy_1_reworktype TYPE STANDARD TABLE OF tys_yy_1_reworktype WITH DEFAULT KEY.


    CONSTANTS:
      "! <p class="shorttext synchronized">Internal Names of the entity sets</p>
      BEGIN OF gcs_entity_set,
        "! I_Scbo_ILM_Status_Text
        "! <br/> Collection of type 'I_Scbo_ILM_Status_TextType'
        i_scbo_ilm_status_text TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'I_SCBO_ILM_STATUS_TEXT',
        "! P_Scbo_User
        "! <br/> Collection of type 'P_Scbo_UserType'
        p_scbo_user            TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'P_SCBO_USER',
        "! YY1_REWORK
        "! <br/> Collection of type 'YY1_REWORKType'
        yy_1_rework            TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'YY_1_REWORK',
      END OF gcs_entity_set .

    CONSTANTS:
      "! <p class="shorttext synchronized">Internal Names of the function imports</p>
      BEGIN OF gcs_function_import,
        "! YY1_REWORKSap_upsert
        "! <br/> See structure type {@link ..tys_parameters_1} for the parameters
        yy_1_reworksap_upsert TYPE /iwbep/if_cp_runtime_types=>ty_operation_name VALUE 'YY_1_REWORKSAP_UPSERT',
      END OF gcs_function_import.

    CONSTANTS:
      "! <p class="shorttext synchronized">Internal Names of the bound functions</p>
      BEGIN OF gcs_bound_function,
         "! Dummy field - Structure must not be empty
         dummy TYPE int1 VALUE 0,
      END OF gcs_bound_function.

    CONSTANTS:
      "! <p class="shorttext synchronized">Internal names for complex types</p>
      BEGIN OF gcs_complex_type,
         "! Dummy field - Structure must not be empty
         dummy TYPE int1 VALUE 0,
      END OF gcs_complex_type.

    CONSTANTS:
      "! <p class="shorttext synchronized">Internal names for entity types</p>
      BEGIN OF gcs_entity_type,
        "! <p class="shorttext synchronized">Internal names for I_Scbo_ILM_Status_TextType</p>
        "! See also structure type {@link ..tys_i_scbo_ilm_status_text_typ}
        BEGIN OF i_scbo_ilm_status_text_typ,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! Dummy field - Structure must not be empty
            dummy TYPE int1 VALUE 0,
          END OF navigation,
        END OF i_scbo_ilm_status_text_typ,
        "! <p class="shorttext synchronized">Internal names for P_Scbo_UserType</p>
        "! See also structure type {@link ..tys_p_scbo_user_type}
        BEGIN OF p_scbo_user_type,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! Dummy field - Structure must not be empty
            dummy TYPE int1 VALUE 0,
          END OF navigation,
        END OF p_scbo_user_type,
        "! <p class="shorttext synchronized">Internal names for YY1_REWORKType</p>
        "! See also structure type {@link ..tys_yy_1_reworktype}
        BEGIN OF yy_1_reworktype,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! to_ILM_Status_Text
            to_ilm_status_text         TYPE /iwbep/if_v4_pm_types=>ty_internal_name VALUE 'TO_ILM_STATUS_TEXT',
            "! to_SAPSysAdminDataChangeUser
            to_sapsys_admin_data_chang TYPE /iwbep/if_v4_pm_types=>ty_internal_name VALUE 'TO_SAPSYS_ADMIN_DATA_CHANG',
            "! to_SAPSysAdminDataCreateUser
            to_sapsys_admin_data_creat TYPE /iwbep/if_v4_pm_types=>ty_internal_name VALUE 'TO_SAPSYS_ADMIN_DATA_CREAT',
          END OF navigation,
        END OF yy_1_reworktype,
      END OF gcs_entity_type.


    METHODS /iwbep/if_v4_mp_basic_pm~define REDEFINITION.


  PRIVATE SECTION.

    "! <p class="shorttext synchronized">Model</p>
    DATA mo_model TYPE REF TO /iwbep/if_v4_pm_model.


    "! <p class="shorttext synchronized">Define I_Scbo_ILM_Status_TextType</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_i_scbo_ilm_status_text_typ RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define P_Scbo_UserType</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_p_scbo_user_type RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define YY1_REWORKType</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_yy_1_reworktype RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define YY1_REWORKSap_upsert</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_yy_1_reworksap_upsert RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define all primitive types</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS define_primitive_types RAISING /iwbep/cx_gateway.

ENDCLASS.



CLASS ZSC_PORD_CONF_REWORK IMPLEMENTATION.


  METHOD /iwbep/if_v4_mp_basic_pm~define.

    mo_model = io_model.
    mo_model->set_schema_namespace( 'YY1_REWORK_CDS' ) ##NO_TEXT.

    def_i_scbo_ilm_status_text_typ( ).
    def_p_scbo_user_type( ).
    def_yy_1_reworktype( ).
    def_yy_1_reworksap_upsert( ).
    define_primitive_types( ).

  ENDMETHOD.


  METHOD define_primitive_types.

    DATA lo_primitive_type TYPE REF TO /iwbep/if_v4_pm_prim_type.


    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'DESCRIPTION'
                            iv_element             = VALUE tys_types_for_prim_types-description( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'PLANT'
                            iv_element             = VALUE tys_types_for_prim_types-plant( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'REWOK_REASON'
                            iv_element             = VALUE tys_types_for_prim_types-rewok_reason( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'SAP_DESCRIPTION'
                            iv_element             = VALUE tys_types_for_prim_types-sap_description( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'WORK_CENTER'
                            iv_element             = VALUE tys_types_for_prim_types-work_center( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

  ENDMETHOD.


  METHOD def_i_scbo_ilm_status_text_typ.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'I_SCBO_ILM_STATUS_TEXT_TYP'
                                    is_structure              = VALUE tys_i_scbo_ilm_status_text_typ( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'I_Scbo_ILM_Status_TextType' ) ##NO_TEXT.


    lo_entity_set = lo_entity_type->create_entity_set( 'I_SCBO_ILM_STATUS_TEXT' ).
    lo_entity_set->set_edm_name( 'I_Scbo_ILM_Status_Text' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'LANGUAGE' ).
    lo_primitive_property->set_edm_name( 'language' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 2 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CODE' ).
    lo_primitive_property->set_edm_name( 'code' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'DESCRIPTION' ).
    lo_primitive_property->set_edm_name( 'description' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 60 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

  ENDMETHOD.


  METHOD def_p_scbo_user_type.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'P_SCBO_USER_TYPE'
                                    is_structure              = VALUE tys_p_scbo_user_type( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'P_Scbo_UserType' ) ##NO_TEXT.


    lo_entity_set = lo_entity_type->create_entity_set( 'P_SCBO_USER' ).
    lo_entity_set->set_edm_name( 'P_Scbo_User' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'NAME' ).
    lo_primitive_property->set_edm_name( 'name' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 12 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'DESCRIPTION' ).
    lo_primitive_property->set_edm_name( 'description' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 80 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

  ENDMETHOD.


  METHOD def_yy_1_reworksap_upsert.

    DATA:
      lo_function        TYPE REF TO /iwbep/if_v4_pm_function,
      lo_function_import TYPE REF TO /iwbep/if_v4_pm_func_imp,
      lo_parameter       TYPE REF TO /iwbep/if_v4_pm_func_param,
      lo_return          TYPE REF TO /iwbep/if_v4_pm_func_return.


    lo_function = mo_model->create_function( 'YY_1_REWORKSAP_UPSERT' ).
    lo_function->set_edm_name( 'YY1_REWORKSap_upsert' ) ##NO_TEXT.

    " Name of the runtime structure that represents the parameters of this operation
    lo_function->/iwbep/if_v4_pm_fu_advanced~set_parameter_structure_info( VALUE tys_parameters_1( ) ).

    lo_function_import = lo_function->create_function_import( 'YY_1_REWORKSAP_UPSERT' ).
    lo_function_import->set_edm_name( 'YY1_REWORKSap_upsert' ) ##NO_TEXT.
    lo_function_import->/iwbep/if_v4_pm_func_imp_v2~set_http_method( 'POST' ).


    lo_parameter = lo_function->create_parameter( 'PLANT' ).
    lo_parameter->set_edm_name( 'plant' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'PLANT' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'WORK_CENTER' ).
    lo_parameter->set_edm_name( 'work_center' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'WORK_CENTER' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'REWOK_REASON' ).
    lo_parameter->set_edm_name( 'rewok_reason' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'REWOK_REASON' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'DESCRIPTION' ).
    lo_parameter->set_edm_name( 'description' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'DESCRIPTION' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'SAP_DESCRIPTION' ).
    lo_parameter->set_edm_name( 'SAP_Description' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'SAP_DESCRIPTION' ).
    lo_parameter->set_is_nullable( ).

    lo_return = lo_function->create_return( ).
    lo_return->set_entity_type( 'YY_1_REWORKTYPE' ).

  ENDMETHOD.


  METHOD def_yy_1_reworktype.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'YY_1_REWORKTYPE'
                                    is_structure              = VALUE tys_yy_1_reworktype( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'YY1_REWORKType' ) ##NO_TEXT.


    lo_entity_set = lo_entity_type->create_entity_set( 'YY_1_REWORK' ).
    lo_entity_set->set_edm_name( 'YY1_REWORK' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAP_UUID' ).
    lo_primitive_property->set_edm_name( 'SAP_UUID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Guid' ) ##NO_TEXT.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PLANT' ).
    lo_primitive_property->set_edm_name( 'plant' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'WORK_CENTER' ).
    lo_primitive_property->set_edm_name( 'work_center' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 8 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'REWOK_REASON' ).
    lo_primitive_property->set_edm_name( 'rewok_reason' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'DESCRIPTION' ).
    lo_primitive_property->set_edm_name( 'description' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 40 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAP_DESCRIPTION' ).
    lo_primitive_property->set_edm_name( 'SAP_Description' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 80 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAP_LIFECYCLE_STATUS' ).
    lo_primitive_property->set_edm_name( 'SAP_LifecycleStatus' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAP_LIFECYCLE_STATUS_TEXT' ).
    lo_primitive_property->set_edm_name( 'SAP_LifecycleStatus_Text' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 60 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAP_CREATED_DATE_TIME' ).
    lo_primitive_property->set_edm_name( 'SAP_CreatedDateTime' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'DateTimeOffset' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 7 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAP_CREATED_BY_USER' ).
    lo_primitive_property->set_edm_name( 'SAP_CreatedByUser' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 12 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAP_CREATED_BY_USER_TEXT' ).
    lo_primitive_property->set_edm_name( 'SAP_CreatedByUser_Text' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 80 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAP_LAST_CHANGED_DATE_TIME' ).
    lo_primitive_property->set_edm_name( 'SAP_LastChangedDateTime' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'DateTimeOffset' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 7 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAP_LAST_CHANGED_BY_USER' ).
    lo_primitive_property->set_edm_name( 'SAP_LastChangedByUser' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 12 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAP_LAST_CHANGED_BY_USER_T' ).
    lo_primitive_property->set_edm_name( 'SAP_LastChangedByUser_Text' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 80 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_navigation_property = lo_entity_type->create_navigation_property( 'TO_ILM_STATUS_TEXT' ).
    lo_navigation_property->set_edm_name( 'to_ILM_Status_Text' ) ##NO_TEXT.
    lo_navigation_property->set_target_entity_type_name( 'I_SCBO_ILM_STATUS_TEXT_TYP' ).
    lo_navigation_property->set_target_multiplicity( /iwbep/if_v4_pm_types=>gcs_nav_multiplicity-to_one_optional ).

    lo_navigation_property = lo_entity_type->create_navigation_property( 'TO_SAPSYS_ADMIN_DATA_CHANG' ).
    lo_navigation_property->set_edm_name( 'to_SAPSysAdminDataChangeUser' ) ##NO_TEXT.
    lo_navigation_property->set_target_entity_type_name( 'P_SCBO_USER_TYPE' ).
    lo_navigation_property->set_target_multiplicity( /iwbep/if_v4_pm_types=>gcs_nav_multiplicity-to_one_optional ).

    lo_navigation_property = lo_entity_type->create_navigation_property( 'TO_SAPSYS_ADMIN_DATA_CREAT' ).
    lo_navigation_property->set_edm_name( 'to_SAPSysAdminDataCreateUser' ) ##NO_TEXT.
    lo_navigation_property->set_target_entity_type_name( 'P_SCBO_USER_TYPE' ).
    lo_navigation_property->set_target_multiplicity( /iwbep/if_v4_pm_types=>gcs_nav_multiplicity-to_one_optional ).

  ENDMETHOD.
ENDCLASS.
