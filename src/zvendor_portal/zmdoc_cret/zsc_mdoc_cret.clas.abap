"! <p class="shorttext synchronized">Consumption model for client proxy - generated</p>
"! This class has been generated based on the metadata with namespace
"! <em>API_MATERIAL_DOCUMENT_SRV</em>
CLASS zsc_mdoc_cret DEFINITION
  PUBLIC
  INHERITING FROM /iwbep/cl_v4_abs_pm_model_prov
  CREATE PUBLIC.

  PUBLIC SECTION.

    TYPES:
      "! <p class="shorttext synchronized">Types for "OData Primitive Types"</p>
      BEGIN OF tys_types_for_prim_types,
        "! Used for primitive type MATERIAL_DOCUMENT
        material_document        TYPE c LENGTH 10,
        "! Used for primitive type MATERIAL_DOCUMENT_2
        material_document_2      TYPE c LENGTH 10,
        "! Used for primitive type MATERIAL_DOCUMENT_ITEM
        material_document_item   TYPE c LENGTH 4,
        "! Used for primitive type MATERIAL_DOCUMENT_YEAR
        material_document_year   TYPE c LENGTH 4,
        "! Used for primitive type MATERIAL_DOCUMENT_YEAR_2
        material_document_year_2 TYPE c LENGTH 4,
        "! Used for primitive type POSTING_DATE
        posting_date             TYPE timestamp,
        "! Used for primitive type POSTING_DATE_2
        posting_date_2           TYPE timestamp,
      END OF tys_types_for_prim_types.

    TYPES:
      "! <p class="shorttext synchronized">Parameters of function Cancel</p>
      "! <em>with the internal name</em> CANCEL
      BEGIN OF tys_parameters_1,
        "! MaterialDocumentYear
        material_document_year TYPE c LENGTH 4,
        "! MaterialDocument
        material_document      TYPE c LENGTH 10,
        "! PostingDate
        posting_date           TYPE timestamp,
      END OF tys_parameters_1,
      "! <p class="shorttext synchronized">List of TYS_PARAMETERS_1</p>
      tyt_parameters_1 TYPE STANDARD TABLE OF tys_parameters_1 WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">Parameters of function CancelItem</p>
      "! <em>with the internal name</em> CANCEL_ITEM
      BEGIN OF tys_parameters_2,
        "! MaterialDocumentYear
        material_document_year TYPE c LENGTH 4,
        "! MaterialDocument
        material_document      TYPE c LENGTH 10,
        "! MaterialDocumentItem
        material_document_item TYPE c LENGTH 4,
        "! PostingDate
        posting_date           TYPE timestamp,
      END OF tys_parameters_2,
      "! <p class="shorttext synchronized">List of TYS_PARAMETERS_2</p>
      tyt_parameters_2 TYPE STANDARD TABLE OF tys_parameters_2 WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">A_MaterialDocumentHeaderType</p>
      BEGIN OF tys_a_material_document_head_2,
        "! <em>Key property</em> MaterialDocumentYear
        material_document_year     TYPE c LENGTH 4,
        "! <em>Key property</em> MaterialDocument
        material_document          TYPE c LENGTH 10,
        "! InventoryTransactionType
        inventory_transaction_type TYPE c LENGTH 2,
        "! DocumentDate
        document_date              TYPE datn,
        "! PostingDate
        posting_date               TYPE datn,
        "! CreationDate
        creation_date              TYPE datn,
        "! CreationTime
        creation_time              TYPE timn,
        "! CreatedByUser
        created_by_user            TYPE c LENGTH 12,
        "! MaterialDocumentHeaderText
        material_document_header_t TYPE c LENGTH 25,
        "! ReferenceDocument
        reference_document         TYPE c LENGTH 16,
        "! VersionForPrintingSlip
        version_for_printing_slip  TYPE c LENGTH 1,
        "! ManualPrintIsTriggered
        manual_print_is_triggered  TYPE c LENGTH 1,
        "! CtrlPostgForExtWhseMgmtSyst
        ctrl_postg_for_ext_whse_mg TYPE c LENGTH 1,
        "! GoodsMovementCode
        goods_movement_code        TYPE c LENGTH 2,
      END OF tys_a_material_document_head_2,
      "! <p class="shorttext synchronized">List of A_MaterialDocumentHeaderType</p>
      tyt_a_material_document_head_2 TYPE STANDARD TABLE OF tys_a_material_document_head_2 WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">A_MaterialDocumentItemType</p>
      BEGIN OF tys_a_material_document_item_t,
        "! <em>Key property</em> MaterialDocumentYear
        material_document_year     TYPE c LENGTH 4,
        "! <em>Key property</em> MaterialDocument
        material_document          TYPE c LENGTH 10,
        "! <em>Key property</em> MaterialDocumentItem
        material_document_item     TYPE c LENGTH 4,
        "! Material
        material                   TYPE c LENGTH 40,
        "! Plant
        plant                      TYPE c LENGTH 4,
        "! StorageLocation
        storage_location           TYPE c LENGTH 4,
        "! Batch
        batch                      TYPE c LENGTH 10,
        "! BatchBySupplier
        batch_by_supplier          TYPE c LENGTH 15,
        "! GoodsMovementType
        goods_movement_type        TYPE c LENGTH 3,
        "! InventoryStockType
        inventory_stock_type       TYPE c LENGTH 2,
        "! InventoryValuationType
        inventory_valuation_type   TYPE c LENGTH 10,
        "! InventorySpecialStockType
        inventory_special_stock_ty TYPE c LENGTH 1,
        "! Supplier
        supplier                   TYPE c LENGTH 10,
        "! Customer
        customer                   TYPE c LENGTH 10,
        "! SalesOrder
        sales_order                TYPE c LENGTH 10,
        "! SalesOrderItem
        sales_order_item           TYPE c LENGTH 6,
        "! SalesOrderScheduleLine
        sales_order_schedule_line  TYPE c LENGTH 4,
        "! PurchaseOrder
        purchase_order             TYPE c LENGTH 10,
        "! PurchaseOrderItem
        purchase_order_item        TYPE c LENGTH 5,
        "! WBSElement
        wbselement                 TYPE c LENGTH 24,
        "! ManufacturingOrder
        manufacturing_order        TYPE c LENGTH 12,
        "! ManufacturingOrderItem
        manufacturing_order_item   TYPE c LENGTH 4,
        "! GoodsMovementRefDocType
        goods_movement_ref_doc_typ TYPE c LENGTH 1,
        "! GoodsMovementReasonCode
        goods_movement_reason_code TYPE c LENGTH 4,
        "! Delivery
        delivery                   TYPE c LENGTH 10,
        "! DeliveryItem
        delivery_item              TYPE c LENGTH 6,
        "! AccountAssignmentCategory
        account_assignment_categor TYPE c LENGTH 1,
        "! CostCenter
        cost_center                TYPE c LENGTH 10,
        "! ControllingArea
        controlling_area           TYPE c LENGTH 4,
        "! CostObject
        cost_object                TYPE c LENGTH 12,
        "! GLAccount
        glaccount                  TYPE c LENGTH 10,
        "! FunctionalArea
        functional_area            TYPE c LENGTH 16,
        "! ProfitabilitySegment
        profitability_segment      TYPE c LENGTH 10,
        "! ProfitCenter
        profit_center              TYPE c LENGTH 10,
        "! MasterFixedAsset
        master_fixed_asset         TYPE c LENGTH 12,
        "! FixedAsset
        fixed_asset                TYPE c LENGTH 4,
        "! MaterialBaseUnitISOCode
        material_base_unit_isocode TYPE c LENGTH 3,
        "! MaterialBaseUnitSAPCode
        material_base_unit_sapcode TYPE c LENGTH 3,
        "! MaterialBaseUnit
        material_base_unit         TYPE c LENGTH 3,
        "! QuantityInBaseUnit
        quantity_in_base_unit      TYPE p LENGTH 7 DECIMALS 3,
        "! EntryUnitISOCode
        entry_unit_isocode         TYPE c LENGTH 3,
        "! EntryUnitSAPCode
        entry_unit_sapcode         TYPE c LENGTH 3,
        "! EntryUnit
        entry_unit                 TYPE c LENGTH 3,
        "! QuantityInEntryUnit
        quantity_in_entry_unit     TYPE p LENGTH 7 DECIMALS 3,
        "! CompanyCodeCurrency
        company_code_currency      TYPE c LENGTH 5,
        "! GdsMvtExtAmtInCoCodeCrcy
        gds_mvt_ext_amt_in_co_code TYPE p LENGTH 8 DECIMALS 3,
        "! SlsPrcAmtInclVATInCoCodeCrcy
        sls_prc_amt_incl_vatin_co  TYPE p LENGTH 8 DECIMALS 3,
        "! FiscalYear
        fiscal_year                TYPE c LENGTH 4,
        "! FiscalYearPeriod
        fiscal_year_period         TYPE c LENGTH 7,
        "! FiscalYearVariant
        fiscal_year_variant        TYPE c LENGTH 2,
        "! IssgOrRcvgMaterial
        issg_or_rcvg_material      TYPE c LENGTH 40,
        "! IssgOrRcvgBatch
        issg_or_rcvg_batch         TYPE c LENGTH 10,
        "! IssuingOrReceivingPlant
        issuing_or_receiving_plant TYPE c LENGTH 4,
        "! IssuingOrReceivingStorageLoc
        issuing_or_receiving_stora TYPE c LENGTH 4,
        "! IssuingOrReceivingStockType
        issuing_or_receiving_stock TYPE c LENGTH 2,
        "! IssgOrRcvgSpclStockInd
        issg_or_rcvg_spcl_stock_in TYPE c LENGTH 1,
        "! IssuingOrReceivingValType
        issuing_or_receiving_val_t TYPE c LENGTH 10,
        "! IsCompletelyDelivered
        is_completely_delivered    TYPE abap_bool,
        "! MaterialDocumentItemText
        material_document_item_tex TYPE c LENGTH 50,
        "! GoodsRecipientName
        goods_recipient_name       TYPE c LENGTH 12,
        "! UnloadingPointName
        unloading_point_name       TYPE c LENGTH 25,
        "! ShelfLifeExpirationDate
        shelf_life_expiration_date TYPE datn,
        "! ManufactureDate
        manufacture_date           TYPE datn,
        "! SerialNumbersAreCreatedAutomly
        serial_numbers_are_created TYPE abap_bool,
        "! Reservation
        reservation                TYPE c LENGTH 10,
        "! ReservationItem
        reservation_item           TYPE c LENGTH 4,
        "! ReservationItemRecordType
        reservation_item_record_ty TYPE c LENGTH 1,
        "! ReservationIsFinallyIssued
        reservation_is_finally_iss TYPE abap_bool,
        "! SpecialStockIdfgSalesOrder
        special_stock_idfg_sales_o TYPE c LENGTH 10,
        "! SpecialStockIdfgSalesOrderItem
        special_stock_idfg_sales_2 TYPE c LENGTH 6,
        "! SpecialStockIdfgWBSElement
        special_stock_idfg_wbselem TYPE c LENGTH 24,
        "! IsAutomaticallyCreated
        is_automatically_created   TYPE c LENGTH 1,
        "! MaterialDocumentLine
        material_document_line     TYPE c LENGTH 6,
        "! MaterialDocumentParentLine
        material_document_parent_l TYPE c LENGTH 6,
        "! HierarchyNodeLevel
        hierarchy_node_level       TYPE c LENGTH 2,
        "! GoodsMovementIsCancelled
        goods_movement_is_cancelle TYPE abap_bool,
        "! ReversedMaterialDocumentYear
        reversed_material_document TYPE c LENGTH 4,
        "! ReversedMaterialDocument
        reversed_material_docume_2 TYPE c LENGTH 10,
        "! ReversedMaterialDocumentItem
        reversed_material_docume_3 TYPE c LENGTH 4,
        "! ReferenceDocumentFiscalYear
        reference_document_fiscal  TYPE c LENGTH 4,
        "! InvtryMgmtRefDocumentItem
        invtry_mgmt_ref_document_i TYPE c LENGTH 4,
        "! InvtryMgmtReferenceDocument
        invtry_mgmt_reference_docu TYPE c LENGTH 10,
        "! MaterialDocumentPostingType
        material_document_posting  TYPE c LENGTH 1,
        "! InventoryUsabilityCode
        inventory_usability_code   TYPE c LENGTH 1,
        "! EWMWarehouse
        ewmwarehouse               TYPE c LENGTH 4,
        "! EWMStorageBin
        ewmstorage_bin             TYPE c LENGTH 18,
        "! DebitCreditCode
        debit_credit_code          TYPE c LENGTH 1,
        "! Alternate Unit Quantity
        yy1_erfmg_mmi              TYPE p LENGTH 7 DECIMALS 3,
        "! alternate unit quantity unit
        yy1_erfmg_mmiu             TYPE c LENGTH 3,
        "! gate entry number
        yy1_gate_entry_no_mmi      TYPE c LENGTH 10,
        "! HSN Code
        yy1_hsn_code1_mmi          TYPE c LENGTH 8,
        "! SGST Amount
        yy1_migo_sgst1_mmi         TYPE p LENGTH 8 DECIMALS 3,
        "! SGST Amount unit
        yy1_migo_sgst1_mmic        TYPE c LENGTH 5,
        "! IGST Amount
        yy1_migo_igst1_mmi         TYPE p LENGTH 8 DECIMALS 3,
        "! IGST Unit
        yy1_migo_igst1_mmic        TYPE c LENGTH 5,
        "! CGST Amount
        yy1_migo_cgst1_mmi         TYPE p LENGTH 8 DECIMALS 3,
        "! CGST Unit
        yy1_migo_cgst1_mmic        TYPE c LENGTH 5,
        "! delivery note quantity
        yy1_del_note_qty_mmi       TYPE p LENGTH 7 DECIMALS 3,
        "! delivery note quantity unit
        yy1_del_note_qty_mmiu      TYPE c LENGTH 3,
        "! Item Rate
        yy1_item_rate1_mmi         TYPE p LENGTH 8 DECIMALS 3,
        "! Item Rate Unit
        yy1_item_rate1_mmic        TYPE c LENGTH 5,
        "! delivery note quantity unit
        yy1_del_note_qty_mmit      TYPE c LENGTH 3,
        "! alternate unit quantity unit
        yy1_erfmg_mmit             TYPE c LENGTH 3,
        "! Item  quantity unit
        yy1_item_rate1_mmit        TYPE c LENGTH 3,
        " ! CGST Unit
        yy1_migo_cgst1_mmit        TYPE c LENGTH 3,
        " ! IGST Unit
        yy1_migo_igst1_mmit        TYPE c LENGTH 3,
        "! SGST unit
        yy1_migo_sgst1_mmit        TYPE c LENGTH 3,


      END OF tys_a_material_document_item_t,
      "! <p class="shorttext synchronized">List of A_MaterialDocumentItemType</p>
      tyt_a_material_document_item_t TYPE STANDARD TABLE OF tys_a_material_document_item_t WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">A_SerialNumberMaterialDocumentType</p>
      BEGIN OF tys_a_serial_number_material_2,
        "! <em>Key property</em> Material
        material                   TYPE c LENGTH 40,
        "! <em>Key property</em> SerialNumber
        serial_number              TYPE c LENGTH 18,
        "! <em>Key property</em> MaterialDocument
        material_document          TYPE c LENGTH 10,
        "! <em>Key property</em> MaterialDocumentItem
        material_document_item     TYPE c LENGTH 4,
        "! <em>Key property</em> MaterialDocumentYear
        material_document_year     TYPE c LENGTH 4,
        "! ManufacturerSerialNumber
        manufacturer_serial_number TYPE c LENGTH 30,
        "! SerialNumberIsRecursive
        serial_number_is_recursive TYPE c LENGTH 1,
      END OF tys_a_serial_number_material_2,
      "! <p class="shorttext synchronized">List of A_SerialNumberMaterialDocumentType</p>
      tyt_a_serial_number_material_2 TYPE STANDARD TABLE OF tys_a_serial_number_material_2 WITH DEFAULT KEY.


    CONSTANTS:
      "! <p class="shorttext synchronized">Internal Names of the entity sets</p>
      BEGIN OF gcs_entity_set,
        "! A_MaterialDocumentHeader
        "! <br/> Collection of type 'A_MaterialDocumentHeaderType'
        a_material_document_header TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'A_MATERIAL_DOCUMENT_HEADER',
        "! A_MaterialDocumentItem
        "! <br/> Collection of type 'A_MaterialDocumentItemType'
        a_material_document_item   TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'A_MATERIAL_DOCUMENT_ITEM',
        "! A_SerialNumberMaterialDocument
        "! <br/> Collection of type 'A_SerialNumberMaterialDocumentType'
        a_serial_number_material_d TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'A_SERIAL_NUMBER_MATERIAL_D',
      END OF gcs_entity_set .

    CONSTANTS:
      "! <p class="shorttext synchronized">Internal Names of the function imports</p>
      BEGIN OF gcs_function_import,
        "! Cancel
        "! <br/> See structure type {@link ..tys_parameters_1} for the parameters
        cancel      TYPE /iwbep/if_cp_runtime_types=>ty_operation_name VALUE 'CANCEL',
        "! CancelItem
        "! <br/> See structure type {@link ..tys_parameters_2} for the parameters
        cancel_item TYPE /iwbep/if_cp_runtime_types=>ty_operation_name VALUE 'CANCEL_ITEM',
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
        "! <p class="shorttext synchronized">Internal names for A_MaterialDocumentHeaderType</p>
        "! See also structure type {@link ..tys_a_material_document_head_2}
        BEGIN OF a_material_document_head_2,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! to_MaterialDocumentItem
            to_material_document_item TYPE /iwbep/if_v4_pm_types=>ty_internal_name VALUE 'TO_MATERIAL_DOCUMENT_ITEM',
          END OF navigation,
        END OF a_material_document_head_2,
        "! <p class="shorttext synchronized">Internal names for A_MaterialDocumentItemType</p>
        "! See also structure type {@link ..tys_a_material_document_item_t}
        BEGIN OF a_material_document_item_t,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! to_MaterialDocumentHeader
            to_material_document_heade TYPE /iwbep/if_v4_pm_types=>ty_internal_name VALUE 'TO_MATERIAL_DOCUMENT_HEADE',
            "! to_SerialNumbers
            to_serial_numbers          TYPE /iwbep/if_v4_pm_types=>ty_internal_name VALUE 'TO_SERIAL_NUMBERS',
          END OF navigation,
        END OF a_material_document_item_t,
        "! <p class="shorttext synchronized">Internal names for A_SerialNumberMaterialDocumentType</p>
        "! See also structure type {@link ..tys_a_serial_number_material_2}
        BEGIN OF a_serial_number_material_2,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! Dummy field - Structure must not be empty
            dummy TYPE int1 VALUE 0,
          END OF navigation,
        END OF a_serial_number_material_2,
      END OF gcs_entity_type.


    METHODS /iwbep/if_v4_mp_basic_pm~define REDEFINITION.


  PRIVATE SECTION.

    "! <p class="shorttext synchronized">Model</p>
    DATA mo_model TYPE REF TO /iwbep/if_v4_pm_model.


    "! <p class="shorttext synchronized">Define A_MaterialDocumentHeaderType</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_a_material_document_head_2 RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define A_MaterialDocumentItemType</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_a_material_document_item_t RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define A_SerialNumberMaterialDocumentType</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_a_serial_number_material_2 RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define Cancel</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_cancel RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define CancelItem</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_cancel_item RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define all primitive types</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS define_primitive_types RAISING /iwbep/cx_gateway.

ENDCLASS.



CLASS ZSC_MDOC_CRET IMPLEMENTATION.


  METHOD /iwbep/if_v4_mp_basic_pm~define.

    mo_model = io_model.
    mo_model->set_schema_namespace( 'API_MATERIAL_DOCUMENT_SRV' ) ##NO_TEXT.

    def_a_material_document_head_2( ).
    def_a_material_document_item_t( ).
    def_a_serial_number_material_2( ).
    def_cancel( ).
    def_cancel_item( ).
    define_primitive_types( ).

  ENDMETHOD.


  METHOD define_primitive_types.

    DATA lo_primitive_type TYPE REF TO /iwbep/if_v4_pm_prim_type.


    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'MATERIAL_DOCUMENT'
                            iv_element             = VALUE tys_types_for_prim_types-material_document( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'MATERIAL_DOCUMENT_2'
                            iv_element             = VALUE tys_types_for_prim_types-material_document_2( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'MATERIAL_DOCUMENT_ITEM'
                            iv_element             = VALUE tys_types_for_prim_types-material_document_item( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'MATERIAL_DOCUMENT_YEAR'
                            iv_element             = VALUE tys_types_for_prim_types-material_document_year( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'MATERIAL_DOCUMENT_YEAR_2'
                            iv_element             = VALUE tys_types_for_prim_types-material_document_year_2( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'POSTING_DATE'
                            iv_element             = VALUE tys_types_for_prim_types-posting_date( ) ).
    lo_primitive_type->set_edm_type( 'DateTimeOffset' ) ##NO_TEXT.
    lo_primitive_type->set_edm_type_v2( 'DateTime' ) ##NO_TEXT.

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'POSTING_DATE_2'
                            iv_element             = VALUE tys_types_for_prim_types-posting_date_2( ) ).
    lo_primitive_type->set_edm_type( 'DateTimeOffset' ) ##NO_TEXT.
    lo_primitive_type->set_edm_type_v2( 'DateTime' ) ##NO_TEXT.

  ENDMETHOD.


  METHOD def_a_material_document_head_2.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'A_MATERIAL_DOCUMENT_HEAD_2'
                                    is_structure              = VALUE tys_a_material_document_head_2( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'A_MaterialDocumentHeaderType' ) ##NO_TEXT.


    lo_entity_set = lo_entity_type->create_entity_set( 'A_MATERIAL_DOCUMENT_HEADER' ).
    lo_entity_set->set_edm_name( 'A_MaterialDocumentHeader' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'MATERIAL_DOCUMENT_YEAR' ).
    lo_primitive_property->set_edm_name( 'MaterialDocumentYear' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'MATERIAL_DOCUMENT' ).
    lo_primitive_property->set_edm_name( 'MaterialDocument' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'INVENTORY_TRANSACTION_TYPE' ).
    lo_primitive_property->set_edm_name( 'InventoryTransactionType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 2 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'DOCUMENT_DATE' ).
    lo_primitive_property->set_edm_name( 'DocumentDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'DateTime' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'POSTING_DATE' ).
    lo_primitive_property->set_edm_name( 'PostingDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'DateTime' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CREATION_DATE' ).
    lo_primitive_property->set_edm_name( 'CreationDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'DateTime' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CREATION_TIME' ).
    lo_primitive_property->set_edm_name( 'CreationTime' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'TimeOfDay' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'Time' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CREATED_BY_USER' ).
    lo_primitive_property->set_edm_name( 'CreatedByUser' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 12 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'MATERIAL_DOCUMENT_HEADER_T' ).
    lo_primitive_property->set_edm_name( 'MaterialDocumentHeaderText' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 25 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'REFERENCE_DOCUMENT' ).
    lo_primitive_property->set_edm_name( 'ReferenceDocument' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 16 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'VERSION_FOR_PRINTING_SLIP' ).
    lo_primitive_property->set_edm_name( 'VersionForPrintingSlip' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'MANUAL_PRINT_IS_TRIGGERED' ).
    lo_primitive_property->set_edm_name( 'ManualPrintIsTriggered' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CTRL_POSTG_FOR_EXT_WHSE_MG' ).
    lo_primitive_property->set_edm_name( 'CtrlPostgForExtWhseMgmtSyst' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'GOODS_MOVEMENT_CODE' ).
    lo_primitive_property->set_edm_name( 'GoodsMovementCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 2 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_navigation_property = lo_entity_type->create_navigation_property( 'TO_MATERIAL_DOCUMENT_ITEM' ).
    lo_navigation_property->set_edm_name( 'to_MaterialDocumentItem' ) ##NO_TEXT.
    lo_navigation_property->set_target_entity_type_name( 'A_MATERIAL_DOCUMENT_ITEM_T' ).
    lo_navigation_property->set_target_multiplicity( /iwbep/if_v4_pm_types=>gcs_nav_multiplicity-to_many_optional ).

  ENDMETHOD.


  METHOD def_a_material_document_item_t.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'A_MATERIAL_DOCUMENT_ITEM_T'
                                    is_structure              = VALUE tys_a_material_document_item_t( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'A_MaterialDocumentItemType' ) ##NO_TEXT.


    lo_entity_set = lo_entity_type->create_entity_set( 'A_MATERIAL_DOCUMENT_ITEM' ).
    lo_entity_set->set_edm_name( 'A_MaterialDocumentItem' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'MATERIAL_DOCUMENT_YEAR' ).
    lo_primitive_property->set_edm_name( 'MaterialDocumentYear' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'MATERIAL_DOCUMENT' ).
    lo_primitive_property->set_edm_name( 'MaterialDocument' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'MATERIAL_DOCUMENT_ITEM' ).
    lo_primitive_property->set_edm_name( 'MaterialDocumentItem' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'MATERIAL' ).
    lo_primitive_property->set_edm_name( 'Material' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 40 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PLANT' ).
    lo_primitive_property->set_edm_name( 'Plant' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'STORAGE_LOCATION' ).
    lo_primitive_property->set_edm_name( 'StorageLocation' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'BATCH' ).
    lo_primitive_property->set_edm_name( 'Batch' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'BATCH_BY_SUPPLIER' ).
    lo_primitive_property->set_edm_name( 'BatchBySupplier' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 15 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'GOODS_MOVEMENT_TYPE' ).
    lo_primitive_property->set_edm_name( 'GoodsMovementType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'INVENTORY_STOCK_TYPE' ).
    lo_primitive_property->set_edm_name( 'InventoryStockType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 2 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'INVENTORY_VALUATION_TYPE' ).
    lo_primitive_property->set_edm_name( 'InventoryValuationType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'INVENTORY_SPECIAL_STOCK_TY' ).
    lo_primitive_property->set_edm_name( 'InventorySpecialStockType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SUPPLIER' ).
    lo_primitive_property->set_edm_name( 'Supplier' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CUSTOMER' ).
    lo_primitive_property->set_edm_name( 'Customer' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SALES_ORDER' ).
    lo_primitive_property->set_edm_name( 'SalesOrder' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SALES_ORDER_ITEM' ).
    lo_primitive_property->set_edm_name( 'SalesOrderItem' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 6 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SALES_ORDER_SCHEDULE_LINE' ).
    lo_primitive_property->set_edm_name( 'SalesOrderScheduleLine' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PURCHASE_ORDER' ).
    lo_primitive_property->set_edm_name( 'PurchaseOrder' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PURCHASE_ORDER_ITEM' ).
    lo_primitive_property->set_edm_name( 'PurchaseOrderItem' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 5 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'WBSELEMENT' ).
    lo_primitive_property->set_edm_name( 'WBSElement' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 24 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'MANUFACTURING_ORDER' ).
    lo_primitive_property->set_edm_name( 'ManufacturingOrder' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 12 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'MANUFACTURING_ORDER_ITEM' ).
    lo_primitive_property->set_edm_name( 'ManufacturingOrderItem' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'GOODS_MOVEMENT_REF_DOC_TYP' ).
    lo_primitive_property->set_edm_name( 'GoodsMovementRefDocType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'GOODS_MOVEMENT_REASON_CODE' ).
    lo_primitive_property->set_edm_name( 'GoodsMovementReasonCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'DELIVERY' ).
    lo_primitive_property->set_edm_name( 'Delivery' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'DELIVERY_ITEM' ).
    lo_primitive_property->set_edm_name( 'DeliveryItem' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 6 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ACCOUNT_ASSIGNMENT_CATEGOR' ).
    lo_primitive_property->set_edm_name( 'AccountAssignmentCategory' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'COST_CENTER' ).
    lo_primitive_property->set_edm_name( 'CostCenter' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CONTROLLING_AREA' ).
    lo_primitive_property->set_edm_name( 'ControllingArea' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'COST_OBJECT' ).
    lo_primitive_property->set_edm_name( 'CostObject' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 12 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'GLACCOUNT' ).
    lo_primitive_property->set_edm_name( 'GLAccount' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'FUNCTIONAL_AREA' ).
    lo_primitive_property->set_edm_name( 'FunctionalArea' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 16 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PROFITABILITY_SEGMENT' ).
    lo_primitive_property->set_edm_name( 'ProfitabilitySegment' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PROFIT_CENTER' ).
    lo_primitive_property->set_edm_name( 'ProfitCenter' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'MASTER_FIXED_ASSET' ).
    lo_primitive_property->set_edm_name( 'MasterFixedAsset' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 12 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'FIXED_ASSET' ).
    lo_primitive_property->set_edm_name( 'FixedAsset' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'MATERIAL_BASE_UNIT_ISOCODE' ).
    lo_primitive_property->set_edm_name( 'MaterialBaseUnitISOCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'MATERIAL_BASE_UNIT_SAPCODE' ).
    lo_primitive_property->set_edm_name( 'MaterialBaseUnitSAPCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'MATERIAL_BASE_UNIT' ).
    lo_primitive_property->set_edm_name( 'MaterialBaseUnit' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'QUANTITY_IN_BASE_UNIT' ).
    lo_primitive_property->set_edm_name( 'QuantityInBaseUnit' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 13 ) ##NUMBER_OK.
    lo_primitive_property->set_scale( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ENTRY_UNIT_ISOCODE' ).
    lo_primitive_property->set_edm_name( 'EntryUnitISOCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ENTRY_UNIT_SAPCODE' ).
    lo_primitive_property->set_edm_name( 'EntryUnitSAPCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ENTRY_UNIT' ).
    lo_primitive_property->set_edm_name( 'EntryUnit' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'QUANTITY_IN_ENTRY_UNIT' ).
    lo_primitive_property->set_edm_name( 'QuantityInEntryUnit' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 13 ) ##NUMBER_OK.
    lo_primitive_property->set_scale( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'COMPANY_CODE_CURRENCY' ).
    lo_primitive_property->set_edm_name( 'CompanyCodeCurrency' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 5 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'GDS_MVT_EXT_AMT_IN_CO_CODE' ).
    lo_primitive_property->set_edm_name( 'GdsMvtExtAmtInCoCodeCrcy' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 14 ) ##NUMBER_OK.
    lo_primitive_property->set_scale( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SLS_PRC_AMT_INCL_VATIN_CO' ).
    lo_primitive_property->set_edm_name( 'SlsPrcAmtInclVATInCoCodeCrcy' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 14 ) ##NUMBER_OK.
    lo_primitive_property->set_scale( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'FISCAL_YEAR' ).
    lo_primitive_property->set_edm_name( 'FiscalYear' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'FISCAL_YEAR_PERIOD' ).
    lo_primitive_property->set_edm_name( 'FiscalYearPeriod' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 7 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'FISCAL_YEAR_VARIANT' ).
    lo_primitive_property->set_edm_name( 'FiscalYearVariant' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 2 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ISSG_OR_RCVG_MATERIAL' ).
    lo_primitive_property->set_edm_name( 'IssgOrRcvgMaterial' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 40 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ISSG_OR_RCVG_BATCH' ).
    lo_primitive_property->set_edm_name( 'IssgOrRcvgBatch' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ISSUING_OR_RECEIVING_PLANT' ).
    lo_primitive_property->set_edm_name( 'IssuingOrReceivingPlant' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ISSUING_OR_RECEIVING_STORA' ).
    lo_primitive_property->set_edm_name( 'IssuingOrReceivingStorageLoc' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ISSUING_OR_RECEIVING_STOCK' ).
    lo_primitive_property->set_edm_name( 'IssuingOrReceivingStockType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 2 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ISSG_OR_RCVG_SPCL_STOCK_IN' ).
    lo_primitive_property->set_edm_name( 'IssgOrRcvgSpclStockInd' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ISSUING_OR_RECEIVING_VAL_T' ).
    lo_primitive_property->set_edm_name( 'IssuingOrReceivingValType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'IS_COMPLETELY_DELIVERED' ).
    lo_primitive_property->set_edm_name( 'IsCompletelyDelivered' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'MATERIAL_DOCUMENT_ITEM_TEX' ).
    lo_primitive_property->set_edm_name( 'MaterialDocumentItemText' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 50 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'GOODS_RECIPIENT_NAME' ).
    lo_primitive_property->set_edm_name( 'GoodsRecipientName' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 12 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'UNLOADING_POINT_NAME' ).
    lo_primitive_property->set_edm_name( 'UnloadingPointName' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 25 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SHELF_LIFE_EXPIRATION_DATE' ).
    lo_primitive_property->set_edm_name( 'ShelfLifeExpirationDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'DateTime' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'MANUFACTURE_DATE' ).
    lo_primitive_property->set_edm_name( 'ManufactureDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'DateTime' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SERIAL_NUMBERS_ARE_CREATED' ).
    lo_primitive_property->set_edm_name( 'SerialNumbersAreCreatedAutomly' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'RESERVATION' ).
    lo_primitive_property->set_edm_name( 'Reservation' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'RESERVATION_ITEM' ).
    lo_primitive_property->set_edm_name( 'ReservationItem' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'RESERVATION_ITEM_RECORD_TY' ).
    lo_primitive_property->set_edm_name( 'ReservationItemRecordType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'RESERVATION_IS_FINALLY_ISS' ).
    lo_primitive_property->set_edm_name( 'ReservationIsFinallyIssued' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SPECIAL_STOCK_IDFG_SALES_O' ).
    lo_primitive_property->set_edm_name( 'SpecialStockIdfgSalesOrder' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SPECIAL_STOCK_IDFG_SALES_2' ).
    lo_primitive_property->set_edm_name( 'SpecialStockIdfgSalesOrderItem' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 6 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SPECIAL_STOCK_IDFG_WBSELEM' ).
    lo_primitive_property->set_edm_name( 'SpecialStockIdfgWBSElement' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 24 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'IS_AUTOMATICALLY_CREATED' ).
    lo_primitive_property->set_edm_name( 'IsAutomaticallyCreated' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'MATERIAL_DOCUMENT_LINE' ).
    lo_primitive_property->set_edm_name( 'MaterialDocumentLine' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 6 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'MATERIAL_DOCUMENT_PARENT_L' ).
    lo_primitive_property->set_edm_name( 'MaterialDocumentParentLine' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 6 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'HIERARCHY_NODE_LEVEL' ).
    lo_primitive_property->set_edm_name( 'HierarchyNodeLevel' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 2 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'GOODS_MOVEMENT_IS_CANCELLE' ).
    lo_primitive_property->set_edm_name( 'GoodsMovementIsCancelled' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'REVERSED_MATERIAL_DOCUMENT' ).
    lo_primitive_property->set_edm_name( 'ReversedMaterialDocumentYear' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'REVERSED_MATERIAL_DOCUME_2' ).
    lo_primitive_property->set_edm_name( 'ReversedMaterialDocument' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'REVERSED_MATERIAL_DOCUME_3' ).
    lo_primitive_property->set_edm_name( 'ReversedMaterialDocumentItem' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'REFERENCE_DOCUMENT_FISCAL' ).
    lo_primitive_property->set_edm_name( 'ReferenceDocumentFiscalYear' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'INVTRY_MGMT_REF_DOCUMENT_I' ).
    lo_primitive_property->set_edm_name( 'InvtryMgmtRefDocumentItem' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'INVTRY_MGMT_REFERENCE_DOCU' ).
    lo_primitive_property->set_edm_name( 'InvtryMgmtReferenceDocument' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'MATERIAL_DOCUMENT_POSTING' ).
    lo_primitive_property->set_edm_name( 'MaterialDocumentPostingType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'INVENTORY_USABILITY_CODE' ).
    lo_primitive_property->set_edm_name( 'InventoryUsabilityCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'EWMWAREHOUSE' ).
    lo_primitive_property->set_edm_name( 'EWMWarehouse' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'EWMSTORAGE_BIN' ).
    lo_primitive_property->set_edm_name( 'EWMStorageBin' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 18 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'DEBIT_CREDIT_CODE' ).
    lo_primitive_property->set_edm_name( 'DebitCreditCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_navigation_property = lo_entity_type->create_navigation_property( 'TO_MATERIAL_DOCUMENT_HEADE' ).
    lo_navigation_property->set_edm_name( 'to_MaterialDocumentHeader' ) ##NO_TEXT.
    lo_navigation_property->set_target_entity_type_name( 'A_MATERIAL_DOCUMENT_HEAD_2' ).
    lo_navigation_property->set_target_multiplicity( /iwbep/if_v4_pm_types=>gcs_nav_multiplicity-to_one ).

    lo_navigation_property = lo_entity_type->create_navigation_property( 'TO_SERIAL_NUMBERS' ).
    lo_navigation_property->set_edm_name( 'to_SerialNumbers' ) ##NO_TEXT.
    lo_navigation_property->set_target_entity_type_name( 'A_SERIAL_NUMBER_MATERIAL_2' ).
    lo_navigation_property->set_target_multiplicity( /iwbep/if_v4_pm_types=>gcs_nav_multiplicity-to_many_optional ).

  ENDMETHOD.


  METHOD def_a_serial_number_material_2.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'A_SERIAL_NUMBER_MATERIAL_2'
                                    is_structure              = VALUE tys_a_serial_number_material_2( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'A_SerialNumberMaterialDocumentType' ) ##NO_TEXT.


    lo_entity_set = lo_entity_type->create_entity_set( 'A_SERIAL_NUMBER_MATERIAL_D' ).
    lo_entity_set->set_edm_name( 'A_SerialNumberMaterialDocument' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'MATERIAL' ).
    lo_primitive_property->set_edm_name( 'Material' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 40 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SERIAL_NUMBER' ).
    lo_primitive_property->set_edm_name( 'SerialNumber' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 18 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'MATERIAL_DOCUMENT' ).
    lo_primitive_property->set_edm_name( 'MaterialDocument' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'MATERIAL_DOCUMENT_ITEM' ).
    lo_primitive_property->set_edm_name( 'MaterialDocumentItem' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'MATERIAL_DOCUMENT_YEAR' ).
    lo_primitive_property->set_edm_name( 'MaterialDocumentYear' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'MANUFACTURER_SERIAL_NUMBER' ).
    lo_primitive_property->set_edm_name( 'ManufacturerSerialNumber' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 30 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SERIAL_NUMBER_IS_RECURSIVE' ).
    lo_primitive_property->set_edm_name( 'SerialNumberIsRecursive' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

  ENDMETHOD.


  METHOD def_cancel.

    DATA:
      lo_function        TYPE REF TO /iwbep/if_v4_pm_function,
      lo_function_import TYPE REF TO /iwbep/if_v4_pm_func_imp,
      lo_parameter       TYPE REF TO /iwbep/if_v4_pm_func_param,
      lo_return          TYPE REF TO /iwbep/if_v4_pm_func_return.


    lo_function = mo_model->create_function( 'CANCEL' ).
    lo_function->set_edm_name( 'Cancel' ) ##NO_TEXT.

    " Name of the runtime structure that represents the parameters of this operation
    lo_function->/iwbep/if_v4_pm_fu_advanced~set_parameter_structure_info( VALUE tys_parameters_1( ) ).

    lo_function_import = lo_function->create_function_import( 'CANCEL' ).
    lo_function_import->set_edm_name( 'Cancel' ) ##NO_TEXT.
    lo_function_import->/iwbep/if_v4_pm_func_imp_v2~set_http_method( 'POST' ).


    lo_parameter = lo_function->create_parameter( 'MATERIAL_DOCUMENT_YEAR' ).
    lo_parameter->set_edm_name( 'MaterialDocumentYear' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'MATERIAL_DOCUMENT_YEAR' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'MATERIAL_DOCUMENT' ).
    lo_parameter->set_edm_name( 'MaterialDocument' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'MATERIAL_DOCUMENT' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'POSTING_DATE' ).
    lo_parameter->set_edm_name( 'PostingDate' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'POSTING_DATE' ).
    lo_parameter->set_is_nullable( ).

    lo_return = lo_function->create_return( ).
    lo_return->set_entity_type( 'A_MATERIAL_DOCUMENT_HEAD_2' ).

  ENDMETHOD.


  METHOD def_cancel_item.

    DATA:
      lo_function        TYPE REF TO /iwbep/if_v4_pm_function,
      lo_function_import TYPE REF TO /iwbep/if_v4_pm_func_imp,
      lo_parameter       TYPE REF TO /iwbep/if_v4_pm_func_param,
      lo_return          TYPE REF TO /iwbep/if_v4_pm_func_return.


    lo_function = mo_model->create_function( 'CANCEL_ITEM' ).
    lo_function->set_edm_name( 'CancelItem' ) ##NO_TEXT.

    " Name of the runtime structure that represents the parameters of this operation
    lo_function->/iwbep/if_v4_pm_fu_advanced~set_parameter_structure_info( VALUE tys_parameters_2( ) ).

    lo_function_import = lo_function->create_function_import( 'CANCEL_ITEM' ).
    lo_function_import->set_edm_name( 'CancelItem' ) ##NO_TEXT.
    lo_function_import->/iwbep/if_v4_pm_func_imp_v2~set_http_method( 'POST' ).


    lo_parameter = lo_function->create_parameter( 'MATERIAL_DOCUMENT_YEAR' ).
    lo_parameter->set_edm_name( 'MaterialDocumentYear' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'MATERIAL_DOCUMENT_YEAR_2' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'MATERIAL_DOCUMENT' ).
    lo_parameter->set_edm_name( 'MaterialDocument' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'MATERIAL_DOCUMENT_2' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'MATERIAL_DOCUMENT_ITEM' ).
    lo_parameter->set_edm_name( 'MaterialDocumentItem' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'MATERIAL_DOCUMENT_ITEM' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'POSTING_DATE' ).
    lo_parameter->set_edm_name( 'PostingDate' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'POSTING_DATE_2' ).
    lo_parameter->set_is_nullable( ).

    lo_return = lo_function->create_return( ).
    lo_return->set_entity_type( 'A_MATERIAL_DOCUMENT_ITEM_T' ).

  ENDMETHOD.
ENDCLASS.
