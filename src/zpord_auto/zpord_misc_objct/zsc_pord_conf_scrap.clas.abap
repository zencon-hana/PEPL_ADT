"! <p class="shorttext synchronized">Consumption model for client proxy - generated</p>
"! This class has been generated based on the metadata with namespace
"! <em>YY1_SCRAP_CDS</em>
CLASS zsc_pord_conf_scrap DEFINITION
  PUBLIC
  INHERITING FROM /iwbep/cl_v4_abs_pm_model_prov
  CREATE PUBLIC.

  PUBLIC SECTION.

    TYPES:
      "! <p class="shorttext synchronized">Types for "OData Primitive Types"</p>
      BEGIN OF tys_types_for_prim_types,
        "! Used for primitive type PLANT
        plant           TYPE c LENGTH 4,
        "! Used for primitive type SAP_DESCRIPTION
        sap_description TYPE c LENGTH 80,
        "! Used for primitive type SCRAP_REASON
        scrap_reason    TYPE c LENGTH 10,
        "! Used for primitive type SCRAP_RSN_DESC
        scrap_rsn_desc  TYPE c LENGTH 60,
        "! Used for primitive type WORKCTR
        workctr         TYPE c LENGTH 10,
      END OF tys_types_for_prim_types.

    TYPES:
      "! <p class="shorttext synchronized">Parameters of function YY1_SCRAPSap_upsert</p>
      "! <em>with the internal name</em> YY_1_SCRAPSAP_UPSERT
      BEGIN OF tys_parameters_1,
        "! PLANT
        plant           TYPE c LENGTH 4,
        "! WORKCTR
        workctr         TYPE c LENGTH 10,
        "! ScrapReason
        scrap_reason    TYPE c LENGTH 10,
        "! ScrapRsnDesc
        scrap_rsn_desc  TYPE c LENGTH 60,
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
      "! <p class="shorttext synchronized">YY1_SCRAPType</p>
      BEGIN OF tys_yy_1_scraptype,
        "! <em>Key property</em> SAP_UUID
        sap_uuid                   TYPE sysuuid_x16,
        "! PLANT
        plant                      TYPE c LENGTH 4,
        "! WORKCTR
        workctr                    TYPE c LENGTH 10,
        "! ScrapReason
        scrap_reason               TYPE c LENGTH 10,
        "! ScrapRsnDesc
        scrap_rsn_desc             TYPE c LENGTH 60,
        "! SAP_Description
        sap_description            TYPE c LENGTH 80,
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
        "! SAP_LifecycleStatus
        sap_lifecycle_status       TYPE c LENGTH 1,
        "! SAP_LifecycleStatus_Text
        sap_lifecycle_status_text  TYPE c LENGTH 60,
      END OF tys_yy_1_scraptype,
      "! <p class="shorttext synchronized">List of YY1_SCRAPType</p>
      tyt_yy_1_scraptype TYPE STANDARD TABLE OF tys_yy_1_scraptype WITH DEFAULT KEY.


    CONSTANTS:
      "! <p class="shorttext synchronized">Internal Names of the entity sets</p>
      BEGIN OF gcs_entity_set,
        "! I_Scbo_ILM_Status_Text
        "! <br/> Collection of type 'I_Scbo_ILM_Status_TextType'
        i_scbo_ilm_status_text TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'I_SCBO_ILM_STATUS_TEXT',
        "! P_Scbo_User
        "! <br/> Collection of type 'P_Scbo_UserType'
        p_scbo_user            TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'P_SCBO_USER',
        "! YY1_SCRAP
        "! <br/> Collection of type 'YY1_SCRAPType'
        yy_1_scrap             TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'YY_1_SCRAP',
      END OF gcs_entity_set .

    CONSTANTS:
      "! <p class="shorttext synchronized">Internal Names of the function imports</p>
      BEGIN OF gcs_function_import,
        "! YY1_SCRAPSap_upsert
        "! <br/> See structure type {@link ..tys_parameters_1} for the parameters
        yy_1_scrapsap_upsert TYPE /iwbep/if_cp_runtime_types=>ty_operation_name VALUE 'YY_1_SCRAPSAP_UPSERT',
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
        "! <p class="shorttext synchronized">Internal names for YY1_SCRAPType</p>
        "! See also structure type {@link ..tys_yy_1_scraptype}
        BEGIN OF yy_1_scraptype,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! to_ILM_Status_Text
            to_ilm_status_text         TYPE /iwbep/if_v4_pm_types=>ty_internal_name VALUE 'TO_ILM_STATUS_TEXT',
            "! to_SAPSysAdminDataChangeUser
            to_sapsys_admin_data_chang TYPE /iwbep/if_v4_pm_types=>ty_internal_name VALUE 'TO_SAPSYS_ADMIN_DATA_CHANG',
            "! to_SAPSysAdminDataCreateUser
            to_sapsys_admin_data_creat TYPE /iwbep/if_v4_pm_types=>ty_internal_name VALUE 'TO_SAPSYS_ADMIN_DATA_CREAT',
          END OF navigation,
        END OF yy_1_scraptype,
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

    "! <p class="shorttext synchronized">Define YY1_SCRAPType</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_yy_1_scraptype RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define YY1_SCRAPSap_upsert</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_yy_1_scrapsap_upsert RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define all primitive types</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS define_primitive_types RAISING /iwbep/cx_gateway.

ENDCLASS.



CLASS ZSC_PORD_CONF_SCRAP IMPLEMENTATION.


  METHOD /iwbep/if_v4_mp_basic_pm~define.

    mo_model = io_model.
    mo_model->set_schema_namespace( 'YY1_SCRAP_CDS' ) ##NO_TEXT.

    def_i_scbo_ilm_status_text_typ( ).
    def_p_scbo_user_type( ).
    def_yy_1_scraptype( ).
    def_yy_1_scrapsap_upsert( ).
    define_primitive_types( ).

  ENDMETHOD.


  METHOD define_primitive_types.

    DATA lo_primitive_type TYPE REF TO /iwbep/if_v4_pm_prim_type.


    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'PLANT'
                            iv_element             = VALUE tys_types_for_prim_types-plant( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'SAP_DESCRIPTION'
                            iv_element             = VALUE tys_types_for_prim_types-sap_description( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'SCRAP_REASON'
                            iv_element             = VALUE tys_types_for_prim_types-scrap_reason( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'SCRAP_RSN_DESC'
                            iv_element             = VALUE tys_types_for_prim_types-scrap_rsn_desc( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'WORKCTR'
                            iv_element             = VALUE tys_types_for_prim_types-workctr( ) ).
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


  METHOD def_yy_1_scrapsap_upsert.

    DATA:
      lo_function        TYPE REF TO /iwbep/if_v4_pm_function,
      lo_function_import TYPE REF TO /iwbep/if_v4_pm_func_imp,
      lo_parameter       TYPE REF TO /iwbep/if_v4_pm_func_param,
      lo_return          TYPE REF TO /iwbep/if_v4_pm_func_return.


    lo_function = mo_model->create_function( 'YY_1_SCRAPSAP_UPSERT' ).
    lo_function->set_edm_name( 'YY1_SCRAPSap_upsert' ) ##NO_TEXT.

    " Name of the runtime structure that represents the parameters of this operation
    lo_function->/iwbep/if_v4_pm_fu_advanced~set_parameter_structure_info( VALUE tys_parameters_1( ) ).

    lo_function_import = lo_function->create_function_import( 'YY_1_SCRAPSAP_UPSERT' ).
    lo_function_import->set_edm_name( 'YY1_SCRAPSap_upsert' ) ##NO_TEXT.
    lo_function_import->/iwbep/if_v4_pm_func_imp_v2~set_http_method( 'POST' ).


    lo_parameter = lo_function->create_parameter( 'PLANT' ).
    lo_parameter->set_edm_name( 'PLANT' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'PLANT' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'WORKCTR' ).
    lo_parameter->set_edm_name( 'WORKCTR' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'WORKCTR' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'SCRAP_REASON' ).
    lo_parameter->set_edm_name( 'ScrapReason' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'SCRAP_REASON' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'SCRAP_RSN_DESC' ).
    lo_parameter->set_edm_name( 'ScrapRsnDesc' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'SCRAP_RSN_DESC' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'SAP_DESCRIPTION' ).
    lo_parameter->set_edm_name( 'SAP_Description' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'SAP_DESCRIPTION' ).
    lo_parameter->set_is_nullable( ).

    lo_return = lo_function->create_return( ).
    lo_return->set_entity_type( 'YY_1_SCRAPTYPE' ).

  ENDMETHOD.


  METHOD def_yy_1_scraptype.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'YY_1_SCRAPTYPE'
                                    is_structure              = VALUE tys_yy_1_scraptype( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'YY1_SCRAPType' ) ##NO_TEXT.


    lo_entity_set = lo_entity_type->create_entity_set( 'YY_1_SCRAP' ).
    lo_entity_set->set_edm_name( 'YY1_SCRAP' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAP_UUID' ).
    lo_primitive_property->set_edm_name( 'SAP_UUID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Guid' ) ##NO_TEXT.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PLANT' ).
    lo_primitive_property->set_edm_name( 'PLANT' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'WORKCTR' ).
    lo_primitive_property->set_edm_name( 'WORKCTR' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SCRAP_REASON' ).
    lo_primitive_property->set_edm_name( 'ScrapReason' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SCRAP_RSN_DESC' ).
    lo_primitive_property->set_edm_name( 'ScrapRsnDesc' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 60 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SAP_DESCRIPTION' ).
    lo_primitive_property->set_edm_name( 'SAP_Description' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 80 ) ##NUMBER_OK.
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
