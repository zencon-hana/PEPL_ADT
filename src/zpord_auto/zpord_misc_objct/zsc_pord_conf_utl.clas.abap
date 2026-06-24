"! <p class="shorttext synchronized">Consumption model for client proxy - generated</p>
"! This class has been generated based on the metadata with namespace
"! <em>API_PROD_ORDER_CONFIRMATION_2_SRV</em>
CLASS zsc_pord_conf_utl DEFINITION
  PUBLIC
  INHERITING FROM /iwbep/cl_v4_abs_pm_model_prov
  CREATE PUBLIC.

  PUBLIC SECTION.

    TYPES:
      "! <p class="shorttext synchronized">Types for "OData Primitive Types"</p>
      BEGIN OF tys_types_for_prim_types,
        "! Used for primitive type ACTIVITY_IS_TO_BE_PROPOSED
        activity_is_to_be_proposed TYPE abap_bool,
        "! Used for primitive type ACTIVITY_IS_TO_BE_PROPOS_2
        activity_is_to_be_propos_2 TYPE abap_bool,
        "! Used for primitive type CONFIRMATION_COUNT
        confirmation_count         TYPE c LENGTH 8,
        "! Used for primitive type CONFIRMATION_GROUP
        confirmation_group         TYPE c LENGTH 10,
        "! Used for primitive type CONFIRMATION_GROUP_2
        confirmation_group_2       TYPE c LENGTH 10,
        "! Used for primitive type CONFIRMATION_GROUP_3
        confirmation_group_3       TYPE c LENGTH 10,
        "! Used for primitive type CONFIRMATION_REWORK_QUANTI
        confirmation_rework_quanti TYPE p LENGTH 7 DECIMALS 3,
        "! Used for primitive type CONFIRMATION_REWORK_QUAN_2
        confirmation_rework_quan_2 TYPE p LENGTH 7 DECIMALS 3,
        "! Used for primitive type CONFIRMATION_SCRAP_QUANTIT
        confirmation_scrap_quantit TYPE p LENGTH 7 DECIMALS 3,
        "! Used for primitive type CONFIRMATION_SCRAP_QUANT_2
        confirmation_scrap_quant_2 TYPE p LENGTH 7 DECIMALS 3,
        "! Used for primitive type CONFIRMATION_TEXT
        confirmation_text          TYPE c LENGTH 40,
        "! Used for primitive type CONFIRMATION_UNIT
        confirmation_unit          TYPE c LENGTH 3,
        "! Used for primitive type CONFIRMATION_UNIT_2
        confirmation_unit_2        TYPE c LENGTH 3,
        "! Used for primitive type CONFIRMATION_UNIT_ISOCODE
        confirmation_unit_isocode  TYPE c LENGTH 3,
        "! Used for primitive type CONFIRMATION_UNIT_ISOCOD_2
        confirmation_unit_isocod_2 TYPE c LENGTH 3,
        "! Used for primitive type CONFIRMATION_UNIT_SAPCODE
        confirmation_unit_sapcode  TYPE c LENGTH 3,
        "! Used for primitive type CONFIRMATION_UNIT_SAPCOD_2
        confirmation_unit_sapcod_2 TYPE c LENGTH 3,
        "! Used for primitive type CONFIRMATION_YIELD_QUANTIT
        confirmation_yield_quantit TYPE p LENGTH 7 DECIMALS 3,
        "! Used for primitive type CONFIRMATION_YIELD_QUANT_2
        confirmation_yield_quant_2 TYPE p LENGTH 7 DECIMALS 3,
        "! Used for primitive type DATE_AND_TIME_IS_TO_BE_PRO
        date_and_time_is_to_be_pro TYPE abap_bool,
        "! Used for primitive type DATE_AND_TIME_IS_TO_BE_P_2
        date_and_time_is_to_be_p_2 TYPE abap_bool,
        "! Used for primitive type EXTERNAL_SYSTEM_CONFIRMATI
        external_system_confirmati TYPE sysuuid_x16,
        "! Used for primitive type ORDER_CONFIRMATION_RECORD
        order_confirmation_record  TYPE c LENGTH 3,
        "! Used for primitive type ORDER_CONFIRMATION_RECOR_2
        order_confirmation_recor_2 TYPE c LENGTH 3,
        "! Used for primitive type ORDER_ID
        order_id                   TYPE c LENGTH 12,
        "! Used for primitive type ORDER_ID_2
        order_id_2                 TYPE c LENGTH 12,
        "! Used for primitive type ORDER_OPERATION
        order_operation            TYPE c LENGTH 4,
        "! Used for primitive type ORDER_OPERATION_2
        order_operation_2          TYPE c LENGTH 4,
        "! Used for primitive type ORDER_SUBOPERATION
        order_suboperation         TYPE c LENGTH 4,
        "! Used for primitive type ORDER_SUBOPERATION_2
        order_suboperation_2       TYPE c LENGTH 4,
        "! Used for primitive type PERSONNEL_IS_TO_BE_PROPOSE
        personnel_is_to_be_propose TYPE abap_bool,
        "! Used for primitive type PERSONNEL_IS_TO_BE_PROPO_2
        personnel_is_to_be_propo_2 TYPE abap_bool,
        "! Used for primitive type POSTING_DATE
        posting_date               TYPE datn,
        "! Used for primitive type QUANTITY_IS_TO_BE_PROPOSED
        quantity_is_to_be_proposed TYPE abap_bool,
        "! Used for primitive type QUANTITY_IS_TO_BE_PROPOS_2
        quantity_is_to_be_propos_2 TYPE abap_bool,
        "! Used for primitive type SEQUENCE
        sequence                   TYPE c LENGTH 6,
        "! Used for primitive type SEQUENCE_2
        sequence_2                 TYPE c LENGTH 6,
      END OF tys_types_for_prim_types.

    TYPES:
      "! <p class="shorttext synchronized">AProdnordconfmatldocitem</p>
      BEGIN OF tys_aprodnordconfmatldocitem,
        "! Batch
        batch                      TYPE c LENGTH 10,
        "! ConfirmationCount
        confirmation_count         TYPE c LENGTH 8,
        "! ConfirmationGroup
        confirmation_group         TYPE c LENGTH 10,
        "! Customer
        customer                   TYPE c LENGTH 10,
        "! EntryUnit
        entry_unit                 TYPE c LENGTH 3,
        "! EntryUnitISOCode
        entry_unit_isocode         TYPE c LENGTH 3,
        "! EntryUnitSAPCode
        entry_unit_sapcode         TYPE c LENGTH 3,
        "! EWMStorageBin
        ewmstorage_bin             TYPE c LENGTH 18,
        "! EWMWarehouse
        ewmwarehouse               TYPE c LENGTH 4,
        "! GoodsMovementReasonCode
        goods_movement_reason_code TYPE c LENGTH 4,
        "! GoodsMovementRefDocType
        goods_movement_ref_doc_typ TYPE c LENGTH 1,
        "! GoodsMovementType
        goods_movement_type        TYPE c LENGTH 3,
        "! HandlingUnitExternalID
        handling_unit_external_id  TYPE c LENGTH 20,
        "! InventorySpecialStockType
        inventory_special_stock_ty TYPE c LENGTH 1,
        "! InventoryUsabilityCode
        inventory_usability_code   TYPE c LENGTH 1,
        "! InventoryValuationType
        inventory_valuation_type   TYPE c LENGTH 10,
        "! IsCompletelyDelivered
        is_completely_delivered    TYPE abap_bool,
        "! ManufactureDate
        manufacture_date           TYPE datn,
        "! ManufacturingOrderCategory
        manufacturing_order_catego TYPE c LENGTH 2,
        "! Material
        material                   TYPE c LENGTH 40,
        "! MaterialDocument
        material_document          TYPE c LENGTH 10,
        "! MaterialDocumentItem
        material_document_item     TYPE c LENGTH 4,
        "! MaterialDocumentItemText
        material_document_item_tex TYPE c LENGTH 50,
        "! MaterialDocumentYear
        material_document_year     TYPE c LENGTH 4,
        "! OrderID
        order_id                   TYPE c LENGTH 12,
        "! OrderItem
        order_item                 TYPE c LENGTH 4,
        "! OrderType
        order_type                 TYPE c LENGTH 4,
        "! Plant
        plant                      TYPE c LENGTH 4,
        "! ProductionSupplyArea
        production_supply_area     TYPE c LENGTH 10,
        "! QuantityInEntryUnit
        quantity_in_entry_unit     TYPE p LENGTH 7 DECIMALS 3,
        "! Reservation
        reservation                TYPE c LENGTH 10,
        "! ReservationIsFinallyIssued
        reservation_is_finally_iss TYPE abap_bool,
        "! ReservationItem
        reservation_item           TYPE c LENGTH 4,
        "! SalesOrder
        sales_order                TYPE c LENGTH 10,
        "! SalesOrderItem
        sales_order_item           TYPE c LENGTH 6,
        "! ShelfLifeExpirationDate
        shelf_life_expiration_date TYPE datn,
        "! StorageBin
        storage_bin                TYPE c LENGTH 10,
        "! StorageLocation
        storage_location           TYPE c LENGTH 4,
        "! StorageType
        storage_type               TYPE c LENGTH 3,
        "! Supplier
        supplier                   TYPE c LENGTH 10,
        "! WBSElementExternalID
        wbselement_external_id     TYPE c LENGTH 24,
      END OF tys_aprodnordconfmatldocitem,
      "! <p class="shorttext synchronized">List of AProdnordconfmatldocitem</p>
      tyt_aprodnordconfmatldocitem TYPE STANDARD TABLE OF tys_aprodnordconfmatldocitem WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">AProductionorderconf2</p>
      BEGIN OF tys_aproductionorderconf_2,
        "! APIConfHasNoGoodsMovements
        apiconf_has_no_goods_movem TYPE abap_bool,
        "! BreakDurationUnit
        break_duration_unit        TYPE c LENGTH 3,
        "! BreakDurationUnitISOCode
        break_duration_unit_isocod TYPE c LENGTH 3,
        "! BreakDurationUnitSAPCode
        break_duration_unit_sapcod TYPE c LENGTH 3,
        "! BusinessProcessConfirmedQty
        business_process_confirmed TYPE p LENGTH 7 DECIMALS 3,
        "! BusinessProcessEntryUnit
        business_process_entry_uni TYPE c LENGTH 3,
        "! BusProcessEntrUnitISOCode
        bus_process_entr_unit_isoc TYPE c LENGTH 3,
        "! BusProcessEntryUnitSAPCode
        bus_process_entry_unit_sap TYPE c LENGTH 3,
        "! CapacityCategoryCode
        capacity_category_code     TYPE c LENGTH 3,
        "! CapacityRequirementSplit
        capacity_requirement_split TYPE int1,
        "! ConfirmationCount
        confirmation_count         TYPE c LENGTH 8,
        "! ConfirmationEntryDate
        confirmation_entry_date    TYPE datn,
        "! ConfirmationEntryTime
        confirmation_entry_time    TYPE timn,
        "! ConfirmationExternalEntryDate
        confirmation_external_entr TYPE datn,
        "! ConfirmationExternalEntryTime
        confirmation_external_en_2 TYPE timn,
        "! ConfirmationGroup
        confirmation_group         TYPE c LENGTH 10,
        "! ConfirmationReworkQuantity
        confirmation_rework_quanti TYPE p LENGTH 7 DECIMALS 3,
        "! ConfirmationScrapQuantity
        confirmation_scrap_quantit TYPE p LENGTH 7 DECIMALS 3,
        "! ConfirmationText
        confirmation_text          TYPE c LENGTH 40,
        "! ConfirmationUnit
        confirmation_unit          TYPE c LENGTH 3,
        "! ConfirmationUnitISOCode
        confirmation_unit_isocode  TYPE c LENGTH 3,
        "! ConfirmationUnitSAPCode
        confirmation_unit_sapcode  TYPE c LENGTH 3,
        "! ConfirmationYieldQuantity
        confirmation_yield_quantit TYPE p LENGTH 7 DECIMALS 3,
        "! ConfirmedBreakDuration
        confirmed_break_duration   TYPE p LENGTH 5 DECIMALS 3,
        "! ConfirmedExecutionEndDate
        confirmed_execution_end_da TYPE datn,
        "! ConfirmedExecutionEndTime
        confirmed_execution_end_ti TYPE timn,
        "! ConfirmedExecutionStartDate
        confirmed_execution_start  TYPE datn,
        "! ConfirmedExecutionStartTime
        confirmed_execution_star_2 TYPE timn,
        "! ConfirmedProcessingEndDate
        confirmed_processing_end_d TYPE datn,
        "! ConfirmedProcessingEndTime
        confirmed_processing_end_t TYPE timn,
        "! ConfirmedProcessingStartDate
        confirmed_processing_start TYPE datn,
        "! ConfirmedProcessingStartTime
        confirmed_processing_sta_2 TYPE timn,
        "! ConfirmedSetupEndDate
        confirmed_setup_end_date   TYPE datn,
        "! ConfirmedSetupEndTime
        confirmed_setup_end_time   TYPE timn,
        "! ConfirmedTeardownStartDate
        confirmed_teardown_start_d TYPE datn,
        "! ConfirmedTeardownStartTime
        confirmed_teardown_start_t TYPE timn,
        "! EmployeeSuitability
        employee_suitability       TYPE c LENGTH 2,
        "! EmployeeWageGroup
        employee_wage_group        TYPE c LENGTH 3,
        "! EmployeeWageType
        employee_wage_type         TYPE c LENGTH 4,
        "! EnteredByExternalUser
        entered_by_external_user   TYPE c LENGTH 12,
        "! EnteredByUser
        entered_by_user            TYPE c LENGTH 12,
        "! ExternalSystemConfirmation
        external_system_confirmati TYPE sysuuid_x16,
        "! FinalConfirmationType
        final_confirmation_type    TYPE c LENGTH 1,
        "! IsFinalConfirmation
        is_final_confirmation      TYPE abap_bool,
        "! IsReversal
        is_reversal                TYPE abap_bool,
        "! IsReversed
        is_reversed                TYPE abap_bool,
        "! Language
        language                   TYPE c LENGTH 2,
        "! LastChangeDate
        last_change_date           TYPE datn,
        "! LastChangedByUser
        last_changed_by_user       TYPE c LENGTH 12,
        "! Material
        material                   TYPE c LENGTH 40,
        "! NoFurtherBusinessProcQtyIsExpd
        no_further_business_proc_q TYPE abap_bool,
        "! NoFurtherOpWorkQuantity1IsExpd
        no_further_op_work_quantit TYPE abap_bool,
        "! NoFurtherOpWorkQuantity2IsExpd
        no_further_op_work_quant_2 TYPE abap_bool,
        "! NoFurtherOpWorkQuantity3IsExpd
        no_further_op_work_quant_3 TYPE abap_bool,
        "! NoFurtherOpWorkQuantity4IsExpd
        no_further_op_work_quant_4 TYPE abap_bool,
        "! NoFurtherOpWorkQuantity5IsExpd
        no_further_op_work_quant_5 TYPE abap_bool,
        "! NoFurtherOpWorkQuantity6IsExpd
        no_further_op_work_quant_6 TYPE abap_bool,
        "! NumberOfEmployees
        number_of_employees        TYPE p LENGTH 3 DECIMALS 2,
        "! OpConfirmedWorkQuantity1
        op_confirmed_work_quantity TYPE p LENGTH 7 DECIMALS 3,
        "! OpConfirmedWorkQuantity2
        op_confirmed_work_quanti_2 TYPE p LENGTH 7 DECIMALS 3,
        "! OpConfirmedWorkQuantity3
        op_confirmed_work_quanti_3 TYPE p LENGTH 7 DECIMALS 3,
        "! OpConfirmedWorkQuantity4
        op_confirmed_work_quanti_4 TYPE p LENGTH 7 DECIMALS 3,
        "! OpConfirmedWorkQuantity5
        op_confirmed_work_quanti_5 TYPE p LENGTH 7 DECIMALS 3,
        "! OpConfirmedWorkQuantity6
        op_confirmed_work_quanti_6 TYPE p LENGTH 7 DECIMALS 3,
        "! OpenReservationsIsCleared
        open_reservations_is_clear TYPE abap_bool,
        "! OpWorkQuantityUnit1
        op_work_quantity_unit_1    TYPE c LENGTH 3,
        "! OpWorkQuantityUnit2
        op_work_quantity_unit_2    TYPE c LENGTH 3,
        "! OpWorkQuantityUnit3
        op_work_quantity_unit_3    TYPE c LENGTH 3,
        "! OpWorkQuantityUnit4
        op_work_quantity_unit_4    TYPE c LENGTH 3,
        "! OpWorkQuantityUnit5
        op_work_quantity_unit_5    TYPE c LENGTH 3,
        "! OpWorkQuantityUnit6
        op_work_quantity_unit_6    TYPE c LENGTH 3,
        "! OrderConfirmationRecordType
        order_confirmation_record  TYPE c LENGTH 3,
        "! OrderID
        order_id                   TYPE c LENGTH 12,
        "! OrderOperation
        order_operation            TYPE c LENGTH 4,
        "! OrderOperationInternalID
        order_operation_internal_i TYPE c LENGTH 8,
        "! OrderPlannedTotalQty
        order_planned_total_qty    TYPE p LENGTH 7 DECIMALS 3,
        "! OrderSuboperation
        order_suboperation         TYPE c LENGTH 4,
        "! OrderType
        order_type                 TYPE c LENGTH 4,
        "! Personnel
        personnel                  TYPE c LENGTH 8,
        "! Plant
        plant                      TYPE c LENGTH 4,
        "! PostingDate
        posting_date               TYPE datn,
        "! ProductionUnit
        production_unit            TYPE c LENGTH 3,
        "! Sequence
        sequence                   TYPE c LENGTH 6,
        "! ShiftDefinition
        shift_definition           TYPE c LENGTH 4,
        "! ShiftGrouping
        shift_grouping             TYPE c LENGTH 2,
        "! TimeRecording
        time_recording             TYPE c LENGTH 8,
        "! VarianceReasonCode
        variance_reason_code       TYPE c LENGTH 4,
        "! WorkCenter
        work_center                TYPE c LENGTH 8,
        "! WorkCenterTypeCode
        work_center_type_code      TYPE c LENGTH 2,
        "! WorkQuantityUnit1ISOCode
        work_quantity_unit_1_isoco TYPE c LENGTH 3,
        "! WorkQuantityUnit1SAPCode
        work_quantity_unit_1_sapco TYPE c LENGTH 3,
        "! WorkQuantityUnit2ISOCode
        work_quantity_unit_2_isoco TYPE c LENGTH 3,
        "! WorkQuantityUnit2SAPCode
        work_quantity_unit_2_sapco TYPE c LENGTH 3,
        "! WorkQuantityUnit3ISOCode
        work_quantity_unit_3_isoco TYPE c LENGTH 3,
        "! WorkQuantityUnit3SAPCode
        work_quantity_unit_3_sapco TYPE c LENGTH 3,
        "! WorkQuantityUnit4ISOCode
        work_quantity_unit_4_isoco TYPE c LENGTH 3,
        "! WorkQuantityUnit4SAPCode
        work_quantity_unit_4_sapco TYPE c LENGTH 3,
        "! WorkQuantityUnit5ISOCode
        work_quantity_unit_5_isoco TYPE c LENGTH 3,
        "! WorkQuantityUnit5SAPCode
        work_quantity_unit_5_sapco TYPE c LENGTH 3,
        "! WorkQuantityUnit6ISOCode
        work_quantity_unit_6_isoco TYPE c LENGTH 3,
        "! WorkQuantityUnit6SAPCode
        work_quantity_unit_6_sapco TYPE c LENGTH 3,
      END OF tys_aproductionorderconf_2,
      "! <p class="shorttext synchronized">List of AProductionorderconf2</p>
      tyt_aproductionorderconf_2 TYPE STANDARD TABLE OF tys_aproductionorderconf_2 WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">Parameters of function CancelProdnOrdConf</p>
      "! <em>with the internal name</em> CANCEL_PRODN_ORD_CONF
      BEGIN OF tys_parameters_1,
        "! ConfirmationGroup
        confirmation_group         TYPE c LENGTH 10,
        "! ConfirmationCount
        confirmation_count         TYPE c LENGTH 8,
        "! PostingDate
        posting_date               TYPE datn,
        "! ConfirmationText
        confirmation_text          TYPE c LENGTH 40,
        "! ExternalSystemConfirmation
        external_system_confirmati TYPE sysuuid_x16,
      END OF tys_parameters_1,
      "! <p class="shorttext synchronized">List of TYS_PARAMETERS_1</p>
      tyt_parameters_1 TYPE STANDARD TABLE OF tys_parameters_1 WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">Parameters of function GetConfProposal</p>
      "! <em>with the internal name</em> GET_CONF_PROPOSAL
      BEGIN OF tys_parameters_2,
        "! ConfirmationGroup
        confirmation_group         TYPE c LENGTH 10,
        "! OrderID
        order_id                   TYPE c LENGTH 12,
        "! OrderOperation
        order_operation            TYPE c LENGTH 4,
        "! Sequence
        sequence                   TYPE c LENGTH 6,
        "! OrderSuboperation
        order_suboperation         TYPE c LENGTH 4,
        "! OrderConfirmationRecordType
        order_confirmation_record  TYPE c LENGTH 3,
        "! ConfirmationUnit
        confirmation_unit          TYPE c LENGTH 3,
        "! ConfirmationUnitISOCode
        confirmation_unit_isocode  TYPE c LENGTH 3,
        "! ConfirmationUnitSAPCode
        confirmation_unit_sapcode  TYPE c LENGTH 3,
        "! ConfirmationYieldQuantity
        confirmation_yield_quantit TYPE p LENGTH 7 DECIMALS 3,
        "! ConfirmationScrapQuantity
        confirmation_scrap_quantit TYPE p LENGTH 7 DECIMALS 3,
        "! ConfirmationReworkQuantity
        confirmation_rework_quanti TYPE p LENGTH 7 DECIMALS 3,
        "! QuantityIsToBeProposed
        quantity_is_to_be_proposed TYPE abap_bool,
        "! ActivityIsToBeProposed
        activity_is_to_be_proposed TYPE abap_bool,
        "! DateAndTimeIsToBeProposed
        date_and_time_is_to_be_pro TYPE abap_bool,
        "! PersonnelIsToBeProposed
        personnel_is_to_be_propose TYPE abap_bool,
      END OF tys_parameters_2,
      "! <p class="shorttext synchronized">List of TYS_PARAMETERS_2</p>
      tyt_parameters_2 TYPE STANDARD TABLE OF tys_parameters_2 WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">Parameters of function GetGdsMvtProposal</p>
      "! <em>with the internal name</em> GET_GDS_MVT_PROPOSAL
      BEGIN OF tys_parameters_3,
        "! ConfirmationGroup
        confirmation_group         TYPE c LENGTH 10,
        "! OrderID
        order_id                   TYPE c LENGTH 12,
        "! OrderOperation
        order_operation            TYPE c LENGTH 4,
        "! Sequence
        sequence                   TYPE c LENGTH 6,
        "! OrderSuboperation
        order_suboperation         TYPE c LENGTH 4,
        "! OrderConfirmationRecordType
        order_confirmation_record  TYPE c LENGTH 3,
        "! ConfirmationUnit
        confirmation_unit          TYPE c LENGTH 3,
        "! ConfirmationUnitISOCode
        confirmation_unit_isocode  TYPE c LENGTH 3,
        "! ConfirmationUnitSAPCode
        confirmation_unit_sapcode  TYPE c LENGTH 3,
        "! ConfirmationYieldQuantity
        confirmation_yield_quantit TYPE p LENGTH 7 DECIMALS 3,
        "! ConfirmationScrapQuantity
        confirmation_scrap_quantit TYPE p LENGTH 7 DECIMALS 3,
        "! ConfirmationReworkQuantity
        confirmation_rework_quanti TYPE p LENGTH 7 DECIMALS 3,
        "! QuantityIsToBeProposed
        quantity_is_to_be_proposed TYPE abap_bool,
        "! ActivityIsToBeProposed
        activity_is_to_be_proposed TYPE abap_bool,
        "! DateAndTimeIsToBeProposed
        date_and_time_is_to_be_pro TYPE abap_bool,
        "! PersonnelIsToBeProposed
        personnel_is_to_be_propose TYPE abap_bool,
      END OF tys_parameters_3,
      "! <p class="shorttext synchronized">List of TYS_PARAMETERS_3</p>
      tyt_parameters_3 TYPE STANDARD TABLE OF tys_parameters_3 WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">ProdnOrderConfBatchCharcType</p>
      BEGIN OF tys_prodn_order_conf_batch_c_2,
        "! <em>Key property</em> ConfirmationGroup
        confirmation_group     TYPE c LENGTH 10,
        "! <em>Key property</em> ConfirmationCount
        confirmation_count     TYPE c LENGTH 8,
        "! <em>Key property</em> MaterialDocument
        material_document      TYPE c LENGTH 10,
        "! <em>Key property</em> MaterialDocumentItem
        material_document_item TYPE c LENGTH 4,
        "! <em>Key property</em> MaterialDocumentYear
        material_document_year TYPE c LENGTH 4,
        "! <em>Key property</em> Plant
        plant                  TYPE c LENGTH 4,
        "! <em>Key property</em> Material
        material               TYPE c LENGTH 40,
        "! <em>Key property</em> Batch
        batch                  TYPE c LENGTH 10,
        "! <em>Key property</em> CharcInternalID
        charc_internal_id      TYPE c LENGTH 10,
        "! Characteristic
        characteristic         TYPE c LENGTH 30,
        "! CharcValue
        charc_value            TYPE c LENGTH 70,
        "! odata.etag
        etag                   TYPE string,
      END OF tys_prodn_order_conf_batch_c_2,
      "! <p class="shorttext synchronized">List of ProdnOrderConfBatchCharcType</p>
      tyt_prodn_order_conf_batch_c_2 TYPE STANDARD TABLE OF tys_prodn_order_conf_batch_c_2 WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">ProdnOrdConf2Type</p>
      BEGIN OF tys_prodn_ord_conf_2_type,
        "! <em>Key property</em> ConfirmationGroup
        confirmation_group         TYPE c LENGTH 10,
        "! <em>Key property</em> ConfirmationCount
        confirmation_count         TYPE c LENGTH 8,
        "! OrderID
        order_id                   TYPE c LENGTH 12,
        "! Sequence
        sequence                   TYPE c LENGTH 6,
        "! OrderOperation
        order_operation            TYPE c LENGTH 4,
        "! OrderSuboperation
        order_suboperation         TYPE c LENGTH 4,
        "! OrderType
        order_type                 TYPE c LENGTH 4,
        "! OrderOperationInternalID
        order_operation_internal_i TYPE c LENGTH 8,
        "! ConfirmationText
        confirmation_text          TYPE c LENGTH 40,
        "! Language
        language                   TYPE c LENGTH 2,
        "! Material
        material                   TYPE c LENGTH 40,
        "! OrderPlannedTotalQty
        order_planned_total_qty    TYPE p LENGTH 7 DECIMALS 3,
        "! ProductionUnit
        production_unit            TYPE c LENGTH 3,
        "! FinalConfirmationType
        final_confirmation_type    TYPE c LENGTH 1,
        "! IsFinalConfirmation
        is_final_confirmation      TYPE abap_bool,
        "! OpenReservationsIsCleared
        open_reservations_is_clear TYPE abap_bool,
        "! IsReversed
        is_reversed                TYPE abap_bool,
        "! IsReversal
        is_reversal                TYPE abap_bool,
        "! APIConfHasNoGoodsMovements
        apiconf_has_no_goods_movem TYPE abap_bool,
        "! OrderConfirmationRecordType
        order_confirmation_record  TYPE c LENGTH 3,
        "! ConfirmationEntryDate
        confirmation_entry_date    TYPE datn,
        "! ConfirmationEntryTime
        confirmation_entry_time    TYPE timn,
        "! EnteredByUser
        entered_by_user            TYPE c LENGTH 12,
        "! LastChangeDate
        last_change_date           TYPE datn,
        "! LastChangedByUser
        last_changed_by_user       TYPE c LENGTH 12,
        "! ConfirmationExternalEntryDate
        confirmation_external_entr TYPE datn,
        "! ConfirmationExternalEntryTime
        confirmation_external_en_2 TYPE timn,
        "! EnteredByExternalUser
        entered_by_external_user   TYPE c LENGTH 12,
        "! ExternalSystemConfirmation
        external_system_confirmati TYPE sysuuid_x16,
        "! Plant
        plant                      TYPE c LENGTH 4,
        "! WorkCenterTypeCode
        work_center_type_code      TYPE c LENGTH 2,
        "! WorkCenter
        work_center                TYPE c LENGTH 8,
        "! CapacityCategoryCode
        capacity_category_code     TYPE c LENGTH 3,
        "! CapacityRequirementSplit
        capacity_requirement_split TYPE int1,
        "! ShiftGrouping
        shift_grouping             TYPE c LENGTH 2,
        "! ShiftDefinition
        shift_definition           TYPE c LENGTH 4,
        "! Personnel
        personnel                  TYPE c LENGTH 8,
        "! TimeRecording
        time_recording             TYPE c LENGTH 8,
        "! EmployeeWageType
        employee_wage_type         TYPE c LENGTH 4,
        "! EmployeeWageGroup
        employee_wage_group        TYPE c LENGTH 3,
        "! BreakDurationUnit
        break_duration_unit        TYPE c LENGTH 3,
        "! BreakDurationUnitISOCode
        break_duration_unit_isocod TYPE c LENGTH 3,
        "! BreakDurationUnitSAPCode
        break_duration_unit_sapcod TYPE c LENGTH 3,
        "! ConfirmedBreakDuration
        confirmed_break_duration   TYPE p LENGTH 5 DECIMALS 3,
        "! EmployeeSuitability
        employee_suitability       TYPE c LENGTH 2,
        "! NumberOfEmployees
        number_of_employees        TYPE p LENGTH 3 DECIMALS 2,
        "! PostingDate
        posting_date               TYPE datn,
        "! ConfirmedExecutionStartDate
        confirmed_execution_start  TYPE datn,
        "! ConfirmedExecutionStartTime
        confirmed_execution_star_2 TYPE timn,
        "! ConfirmedSetupEndDate
        confirmed_setup_end_date   TYPE datn,
        "! ConfirmedSetupEndTime
        confirmed_setup_end_time   TYPE timn,
        "! ConfirmedProcessingStartDate
        confirmed_processing_start TYPE datn,
        "! ConfirmedProcessingStartTime
        confirmed_processing_sta_2 TYPE timn,
        "! ConfirmedProcessingEndDate
        confirmed_processing_end_d TYPE datn,
        "! ConfirmedProcessingEndTime
        confirmed_processing_end_t TYPE timn,
        "! ConfirmedTeardownStartDate
        confirmed_teardown_start_d TYPE datn,
        "! ConfirmedTeardownStartTime
        confirmed_teardown_start_t TYPE timn,
        "! ConfirmedExecutionEndDate
        confirmed_execution_end_da TYPE datn,
        "! ConfirmedExecutionEndTime
        confirmed_execution_end_ti TYPE timn,
        "! ConfirmationUnit
        confirmation_unit          TYPE c LENGTH 3,
        "! ConfirmationUnitISOCode
        confirmation_unit_isocode  TYPE c LENGTH 3,
        "! ConfirmationUnitSAPCode
        confirmation_unit_sapcode  TYPE c LENGTH 3,
        "! ConfirmationYieldQuantity
        confirmation_yield_quantit TYPE p LENGTH 7 DECIMALS 3,
        "! ConfirmationScrapQuantity
        confirmation_scrap_quantit TYPE p LENGTH 7 DECIMALS 3,
        "! ConfirmationReworkQuantity
        confirmation_rework_quanti TYPE p LENGTH 7 DECIMALS 3,
        "! VarianceReasonCode
        variance_reason_code       TYPE c LENGTH 4,
        "! OpWorkQuantityUnit1
        op_work_quantity_unit_1    TYPE c LENGTH 3,
        "! WorkQuantityUnit1ISOCode
        work_quantity_unit_1_isoco TYPE c LENGTH 3,
        "! WorkQuantityUnit1SAPCode
        work_quantity_unit_1_sapco TYPE c LENGTH 3,
        "! OpConfirmedWorkQuantity1
        op_confirmed_work_quantity TYPE p LENGTH 7 DECIMALS 3,
        "! NoFurtherOpWorkQuantity1IsExpd
        no_further_op_work_quantit TYPE abap_bool,
        "! OpWorkQuantityUnit2
        op_work_quantity_unit_2    TYPE c LENGTH 3,
        "! WorkQuantityUnit2ISOCode
        work_quantity_unit_2_isoco TYPE c LENGTH 3,
        "! WorkQuantityUnit2SAPCode
        work_quantity_unit_2_sapco TYPE c LENGTH 3,
        "! OpConfirmedWorkQuantity2
        op_confirmed_work_quanti_2 TYPE p LENGTH 7 DECIMALS 3,
        "! NoFurtherOpWorkQuantity2IsExpd
        no_further_op_work_quant_2 TYPE abap_bool,
        "! OpWorkQuantityUnit3
        op_work_quantity_unit_3    TYPE c LENGTH 3,
        "! WorkQuantityUnit3ISOCode
        work_quantity_unit_3_isoco TYPE c LENGTH 3,
        "! WorkQuantityUnit3SAPCode
        work_quantity_unit_3_sapco TYPE c LENGTH 3,
        "! OpConfirmedWorkQuantity3
        op_confirmed_work_quanti_3 TYPE p LENGTH 7 DECIMALS 3,
        "! NoFurtherOpWorkQuantity3IsExpd
        no_further_op_work_quant_3 TYPE abap_bool,
        "! OpWorkQuantityUnit4
        op_work_quantity_unit_4    TYPE c LENGTH 3,
        "! WorkQuantityUnit4ISOCode
        work_quantity_unit_4_isoco TYPE c LENGTH 3,
        "! WorkQuantityUnit4SAPCode
        work_quantity_unit_4_sapco TYPE c LENGTH 3,
        "! OpConfirmedWorkQuantity4
        op_confirmed_work_quanti_4 TYPE p LENGTH 7 DECIMALS 3,
        "! NoFurtherOpWorkQuantity4IsExpd
        no_further_op_work_quant_4 TYPE abap_bool,
        "! OpWorkQuantityUnit5
        op_work_quantity_unit_5    TYPE c LENGTH 3,
        "! WorkQuantityUnit5ISOCode
        work_quantity_unit_5_isoco TYPE c LENGTH 3,
        "! WorkQuantityUnit5SAPCode
        work_quantity_unit_5_sapco TYPE c LENGTH 3,
        "! OpConfirmedWorkQuantity5
        op_confirmed_work_quanti_5 TYPE p LENGTH 7 DECIMALS 3,
        "! NoFurtherOpWorkQuantity5IsExpd
        no_further_op_work_quant_5 TYPE abap_bool,
        "! OpWorkQuantityUnit6
        op_work_quantity_unit_6    TYPE c LENGTH 3,
        "! WorkQuantityUnit6ISOCode
        work_quantity_unit_6_isoco TYPE c LENGTH 3,
        "! WorkQuantityUnit6SAPCode
        work_quantity_unit_6_sapco TYPE c LENGTH 3,
        "! OpConfirmedWorkQuantity6
        op_confirmed_work_quanti_6 TYPE p LENGTH 7 DECIMALS 3,
        "! NoFurtherOpWorkQuantity6IsExpd
        no_further_op_work_quant_6 TYPE abap_bool,
        "! BusinessProcessEntryUnit
        business_process_entry_uni TYPE c LENGTH 3,
        "! BusProcessEntrUnitISOCode
        bus_process_entr_unit_isoc TYPE c LENGTH 3,
        "! BusProcessEntryUnitSAPCode
        bus_process_entry_unit_sap TYPE c LENGTH 3,
        "! BusinessProcessConfirmedQty
        business_process_confirmed TYPE p LENGTH 7 DECIMALS 3,
        "! NoFurtherBusinessProcQtyIsExpd
        no_further_business_proc_q TYPE abap_bool,
        "! Custom Fields Type
        "! Yy1AttendedByatnbyCfm
        YY1_ATTENDED_BYATNBY_CFM    TYPE C LENGTH 10,
        "! Yy1AttendedByatnprCfm
        YY1_ATTENDED_BYATNPR_CFM    TYPE C LENGTH 20,
        "! Yy1Downtime1Cfm
        YY1_DOWNTIME1_CFM           TYPE P LENGTH 13 DECIMALS 3,
        "! Yy1Downtime2Cfm
        YY1_DOWNTIME2_CFM           TYPE P LENGTH 13 DECIMALS 3,
        "! Yy1Downtime3Cfm
        YY1_DOWNTIME3_CFM           TYPE P LENGTH 13 DECIMALS 3,
        "! Yy1Downtime4Cfm
        YY1_DOWNTIME4_CFM           TYPE P LENGTH 13 DECIMALS 3,
        "! Yy1Downtime5Cfm
        YY1_DOWNTIME5_CFM           TYPE P LENGTH 13 DECIMALS 3,
        "! Yy1DowntimeCd2dncd2Cfm
        YY1_DOWNTIME_CD2DNCD2_CFM   TYPE C LENGTH 10,
        "! Yy1DowntimeCd2plnt2Cfm
        YY1_DOWNTIME_CD2PLNT2_CFM   TYPE C LENGTH 4,
        "! Yy1DowntimeCd3dncd3Cfm
        YY1_downtime_cd3dncd3_CFM   TYPE C LENGTH 10,
        "! Yy1DowntimeCd3plnt3Cfm
        YY1_downtime_cd3plnt3_CFM   TYPE C LENGTH 4,
        "! Yy1DowntimeCd4dncd4Cfm
        YY1_Downtime_Cd4dncd4_CFM   TYPE C LENGTH 10,
        "! Yy1DowntimeCd4plnt4Cfm
        YY1_Downtime_Cd4plnt4_CFM   TYPE C LENGTH 4,
        "! Yy1DowntimeCd5dncd5Cfm
        YY1_Downtime_Cd5dncd5_CFM   TYPE C LENGTH 10,
        "! Yy1DowntimeCd5plnt5Cfm
        YY1_Downtime_Cd5plnt5_CFM   TYPE C LENGTH 4,
        "! Yy1DowntimeCodedncd1Cfm
        YY1_downtime_codedncd1_CFM  TYPE C LENGTH 10,
        "! Yy1DowntimeCodewerksCfm
        YY1_downtime_codewerks_CFM  TYPE C LENGTH 4,
        "! Yy1Reworkcode1plantCfm
        YY1_reworkcode1plant_CFM    TYPE C LENGTH 4,
        "! Yy1Reworkcode1resonCfm
        YY1_reworkcode1reson_CFM    TYPE C LENGTH 10,
        "! Yy1Reworkcode2plantCfm
        YY1_REWORKCODE2PLANT_CFM    TYPE C LENGTH 4,
        "! Yy1Reworkcode2resonCfm
        YY1_REWORKCODE2RESON_CFM    TYPE C LENGTH 10,
        "! Yy1Reworkcode3plantCfm
        YY1_REWORKCODE3PLANT_CFM    TYPE C LENGTH 4,
        "! Yy1Reworkcode3resonCfm
        YY1_REWORKCODE3RESON_CFM    TYPE C LENGTH 10,
        "! Yy1Reworkcode4plantCfm
        YY1_REWORKCODE4PLANT_CFM    TYPE C LENGTH 4,
        "! Yy1Reworkcode4resonCfm
        YY1_REWORKCODE4RESON_CFM    TYPE C LENGTH 10,
        "! Yy1Reworkcode5plantCfm
        YY1_REWORKCODE5PLANT_CFM    TYPE C LENGTH 4,
        "! Yy1Reworkcode5resonCfm
        YY1_REWORKCODE5RESON_CFM    TYPE C LENGTH 10,
        "! Yy1Reworkcode6plantCfm
        YY1_REWORKCODE6PLANT_CFM    TYPE C LENGTH 4,
        "! Yy1Reworkcode6resonCfm
        YY1_REWORKCODE6RESON_CFM    TYPE C LENGTH 10,
        "! Yy1Reworkcode7plantCfm
        YY1_REWORKCODE7PLANT_CFM    TYPE C LENGTH 4,
        "! Yy1Reworkcode7resonCfm
        YY1_REWORKCODE7RESON_CFM    TYPE C LENGTH 10,
        "! Yy1ReworkQuanity1Cfm
        YY1_rework_quanity1_CFM     TYPE P LENGTH 13 DECIMALS 3,
        "! Yy1ReworkQuanity1Cfmu
        YY1_rework_quanity1_CFMU    TYPE C LENGTH 3,
        "! Yy1ReworkQuantity2Cfm
        YY1_rework_quantity2_CFM    TYPE P LENGTH 13 DECIMALS 3,
        "! Yy1ReworkQuantity2Cfmu
        YY1_rework_quantity2_CFMU   TYPE C LENGTH 3,
        "! Yy1ReworkQuantity3Cfm
        YY1_rework_quantity3_CFM    TYPE P LENGTH 13 DECIMALS 3,
        "! Yy1ReworkQuantity3Cfmu
        YY1_rework_quantity3_CFMU   TYPE C LENGTH 3,
        "! Yy1ReworkQuantity4Cfm
        YY1_rework_quantity4_CFM    TYPE P LENGTH 13 DECIMALS 3,
        "! Yy1ReworkQuantity4Cfmu
        YY1_rework_quantity4_CFMU   TYPE C LENGTH 3,
        "! Yy1ReworkQuantity5Cfm
        YY1_rework_quantity5_CFM    TYPE P LENGTH 13 DECIMALS 3,
        "! Yy1ReworkQuantity5Cfmu
        YY1_rework_quantity5_CFMU   TYPE C LENGTH 3,
        "! Yy1ReworkQuantity6Cfm
        YY1_REWORK_QUANTITY6_CFM    TYPE P LENGTH 13 DECIMALS 3,
        "! Yy1ReworkQuantity6Cfmu
        YY1_REWORK_QUANTITY6_CFMU   TYPE C LENGTH 3,
        "! Yy1ReworkQuantity7Cfm
        YY1_REWORK_QUANTITY7_CFM    TYPE P LENGTH 13 DECIMALS 3,
        "! Yy1ReworkQuantity7Cfmu
        YY1_REWORK_QUANTITY7_CFMU   TYPE C LENGTH 3,
        "! Yy1Scrapcode1plantCfm
        YY1_SCRAPCODE1PLANT_CFM     TYPE C LENGTH 4,
        "! Yy1Scrapcode1scrapCfm
        YY1_SCRAPCODE1SCRAP_CFM     TYPE C LENGTH 10,
        "! Yy1Scrapcode2plantCfm
        YY1_SCRAPCODE2PLANT_CFM     TYPE C LENGTH 4,
        "! Yy1Scrapcode2scrapCfm
        YY1_SCRAPCODE2SCRAP_CFM     TYPE C LENGTH 10,
        "! Yy1Scrapcode3plantCfm
        YY1_SCRAPCODE3PLANT_CFM     TYPE C LENGTH 4,
        "! Yy1Scrapcode3scrapCfm
        YY1_SCRAPCODE3SCRAP_CFM     TYPE C LENGTH 10,
        "! Yy1Scrapcode4plantCfm
        YY1_SCRAPCODE4PLANT_CFM     TYPE C LENGTH 4,
        "! Yy1Scrapcode4scrapCfm
        YY1_SCRAPCODE4SCRAP_CFM     TYPE C LENGTH 10,
        "! Yy1Scrapcode5plantCfm
        YY1_SCRAPCODE5PLANT_CFM     TYPE C LENGTH 4,
        "! Yy1Scrapcode5scrapCfm
        YY1_SCRAPCODE5SCRAP_CFM     TYPE C LENGTH 10,
        "! Yy1Scrapcode6plantCfm
        YY1_SCRAPCODE6PLANT_CFM     TYPE C LENGTH 4,
        "! Yy1Scrapcode6scrapCfm
        YY1_SCRAPCODE6SCRAP_CFM     TYPE C LENGTH 10,
        "! Yy1Scrapcode7plantCfm
        YY1_SCRAPCODE7PLANT_CFM     TYPE C LENGTH 4,
        "! Yy1Scrapcode7scrapCfm
        YY1_SCRAPCODE7SCRAP_CFM     TYPE C LENGTH 10,
        "! Yy1ScrapQty1Cfm
        YY1_SCRAP_QTY1_CFM          TYPE P LENGTH 13 DECIMALS 3,
        "! Yy1ScrapQty1Cfmu
        YY1_SCRAP_QTY1_CFMU         TYPE C LENGTH 3,
        "! Yy1ScrapQty2Cfm
        YY1_SCRAP_QTY2_CFM          TYPE P LENGTH 13 DECIMALS 3,
        "! Yy1ScrapQty2Cfmu
        YY1_SCRAP_QTY2_CFMU         TYPE C LENGTH 3,
        "! Yy1ScrapQty3Cfm
        YY1_SCRAP_QTY3_CFM          TYPE P LENGTH 13 DECIMALS 3,
        "! Yy1ScrapQty3Cfmu
        YY1_SCRAP_QTY3_CFMU         TYPE C LENGTH 3,
        "! Yy1ScrapQty4Cfm
        YY1_SCRAP_QTY4_CFM          TYPE P LENGTH 13 DECIMALS 3,
        "! Yy1ScrapQty4Cfmu
        YY1_SCRAP_QTY4_CFMU         TYPE C LENGTH 3,
        "! Yy1ScrapQty5Cfm
        YY1_SCRAP_QTY5_CFM          TYPE P LENGTH 13 DECIMALS 3,
        "! Yy1ScrapQty5Cfmu
        YY1_SCRAP_QTY5_CFMU         TYPE C LENGTH 3,
        "! Yy1ScrapQuantity6Cfm
        YY1_SCRAP_QUANTITY6_CFM     TYPE P LENGTH 13 DECIMALS 3,
        "! Yy1ScrapQuantity6Cfmu
        YY1_SCRAP_QUANTITY6_CFMU    TYPE C LENGTH 3,
        "! Yy1ScrapQuantity7Cfm
        YY1_SCRAP_QUANTITY7_CFM     TYPE P LENGTH 13 DECIMALS 3,
        "! Yy1ScrapQuantity7Cfmu
        YY1_SCRAP_QUANTITY7_CFMU    TYPE C LENGTH 3,
        "! Yy1ShiftCodeendtmCfm
        YY1_SHIFT_CODEENDTM_CFM     TYPE timn,
        "! Yy1ShiftCodeshfcdCfm
        YY1_SHIFT_CODESHFCD_CFM     TYPE C LENGTH 20,
        "! Yy1ShiftCodeshftmCfm
        YY1_SHIFT_CODESHFTM_CFM     TYPE C LENGTH 20,
        "! Yy1ShiftCodestrtmCfm
        YY1_SHIFT_CODESTRTM_CFM     TYPE timn,
        "! odata.etag
        etag                       TYPE string,
      END OF tys_prodn_ord_conf_2_type,
      "! <p class="shorttext synchronized">List of ProdnOrdConf2Type</p>
      tyt_prodn_ord_conf_2_type TYPE STANDARD TABLE OF tys_prodn_ord_conf_2_type WITH DEFAULT KEY.

    TYPES:
      "! <p class="shorttext synchronized">ProdnOrdConfMatlDocItmType</p>
      BEGIN OF tys_prodn_ord_conf_matl_doc__2,
        "! <em>Key property</em> ConfirmationGroup
        confirmation_group         TYPE c LENGTH 10,
        "! <em>Key property</em> ConfirmationCount
        confirmation_count         TYPE c LENGTH 8,
        "! <em>Key property</em> MaterialDocument
        material_document          TYPE c LENGTH 10,
        "! <em>Key property</em> MaterialDocumentItem
        material_document_item     TYPE c LENGTH 4,
        "! <em>Key property</em> MaterialDocumentYear
        material_document_year     TYPE c LENGTH 4,
        "! OrderType
        order_type                 TYPE c LENGTH 4,
        "! OrderID
        order_id                   TYPE c LENGTH 12,
        "! OrderItem
        order_item                 TYPE c LENGTH 4,
        "! ManufacturingOrderCategory
        manufacturing_order_catego TYPE c LENGTH 2,
        "! Material
        material                   TYPE c LENGTH 40,
        "! Plant
        plant                      TYPE c LENGTH 4,
        "! Reservation
        reservation                TYPE c LENGTH 10,
        "! ReservationItem
        reservation_item           TYPE c LENGTH 4,
        "! StorageLocation
        storage_location           TYPE c LENGTH 4,
        "! ProductionSupplyArea
        production_supply_area     TYPE c LENGTH 10,
        "! Batch
        batch                      TYPE c LENGTH 10,
        "! InventoryValuationType
        inventory_valuation_type   TYPE c LENGTH 10,
        "! GoodsMovementType
        goods_movement_type        TYPE c LENGTH 3,
        "! GoodsMovementReasonCode
        goods_movement_reason_code TYPE c LENGTH 4,
        "! GoodsMovementRefDocType
        goods_movement_ref_doc_typ TYPE c LENGTH 1,
        "! InventoryUsabilityCode
        inventory_usability_code   TYPE c LENGTH 1,
        "! InventorySpecialStockType
        inventory_special_stock_ty TYPE c LENGTH 1,
        "! SalesOrder
        sales_order                TYPE c LENGTH 10,
        "! SalesOrderItem
        sales_order_item           TYPE c LENGTH 6,
        "! WBSElementExternalID
        wbselement_external_id     TYPE c LENGTH 24,
        "! Supplier
        supplier                   TYPE c LENGTH 10,
        "! Customer
        customer                   TYPE c LENGTH 10,
        "! ReservationIsFinallyIssued
        reservation_is_finally_iss TYPE abap_bool,
        "! IsCompletelyDelivered
        is_completely_delivered    TYPE abap_bool,
        "! ShelfLifeExpirationDate
        shelf_life_expiration_date TYPE datn,
        "! ManufactureDate
        manufacture_date           TYPE datn,
        "! StorageType
        storage_type               TYPE c LENGTH 3,
        "! StorageBin
        storage_bin                TYPE c LENGTH 10,
        "! EWMWarehouse
        ewmwarehouse               TYPE c LENGTH 4,
        "! EWMStorageBin
        ewmstorage_bin             TYPE c LENGTH 18,
        "! HandlingUnitExternalID
        handling_unit_external_id  TYPE c LENGTH 20,
        "! MaterialDocumentItemText
        material_document_item_tex TYPE c LENGTH 50,
        "! EntryUnit
        entry_unit                 TYPE c LENGTH 3,
        "! EntryUnitISOCode
        entry_unit_isocode         TYPE c LENGTH 3,
        "! EntryUnitSAPCode
        entry_unit_sapcode         TYPE c LENGTH 3,
        "! QuantityInEntryUnit
        quantity_in_entry_unit     TYPE p LENGTH 7 DECIMALS 3,
        "! odata.etag
        etag                       TYPE string,
      END OF tys_prodn_ord_conf_matl_doc__2,
      "! <p class="shorttext synchronized">List of ProdnOrdConfMatlDocItmType</p>
      tyt_prodn_ord_conf_matl_doc__2 TYPE STANDARD TABLE OF tys_prodn_ord_conf_matl_doc__2 WITH DEFAULT KEY.


    CONSTANTS:
      "! <p class="shorttext synchronized">Internal Names of the entity sets</p>
      BEGIN OF gcs_entity_set,
        "! ProdnOrderConfBatchCharc
        "! <br/> Collection of type 'ProdnOrderConfBatchCharcType'
        prodn_order_conf_batch_cha TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'PRODN_ORDER_CONF_BATCH_CHA',
        "! ProdnOrdConf2
        "! <br/> Collection of type 'ProdnOrdConf2Type'
        prodn_ord_conf_2           TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'PRODN_ORD_CONF_2',
        "! ProdnOrdConfMatlDocItm
        "! <br/> Collection of type 'ProdnOrdConfMatlDocItmType'
        prodn_ord_conf_matl_doc_it TYPE /iwbep/if_cp_runtime_types=>ty_entity_set_name VALUE 'PRODN_ORD_CONF_MATL_DOC_IT',
      END OF gcs_entity_set .

    CONSTANTS:
      "! <p class="shorttext synchronized">Internal Names of the function imports</p>
      BEGIN OF gcs_function_import,
        "! CancelProdnOrdConf
        "! <br/> See structure type {@link ..tys_parameters_1} for the parameters
        cancel_prodn_ord_conf TYPE /iwbep/if_cp_runtime_types=>ty_operation_name VALUE 'CANCEL_PRODN_ORD_CONF',
        "! GetConfProposal
        "! <br/> See structure type {@link ..tys_parameters_2} for the parameters
        get_conf_proposal     TYPE /iwbep/if_cp_runtime_types=>ty_operation_name VALUE 'GET_CONF_PROPOSAL',
        "! GetGdsMvtProposal
        "! <br/> See structure type {@link ..tys_parameters_3} for the parameters
        get_gds_mvt_proposal  TYPE /iwbep/if_cp_runtime_types=>ty_operation_name VALUE 'GET_GDS_MVT_PROPOSAL',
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
        "! <p class="shorttext synchronized">Internal names for AProdnordconfmatldocitem</p>
        "! See also structure type {@link ..tys_aprodnordconfmatldocitem}
        BEGIN OF aprodnordconfmatldocitem,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! Dummy field - Structure must not be empty
            dummy TYPE int1 VALUE 0,
          END OF navigation,
        END OF aprodnordconfmatldocitem,
        "! <p class="shorttext synchronized">Internal names for AProductionorderconf2</p>
        "! See also structure type {@link ..tys_aproductionorderconf_2}
        BEGIN OF aproductionorderconf_2,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! Dummy field - Structure must not be empty
            dummy TYPE int1 VALUE 0,
          END OF navigation,
        END OF aproductionorderconf_2,
      END OF gcs_complex_type.

    CONSTANTS:
      "! <p class="shorttext synchronized">Internal names for entity types</p>
      BEGIN OF gcs_entity_type,
        "! <p class="shorttext synchronized">Internal names for ProdnOrderConfBatchCharcType</p>
        "! See also structure type {@link ..tys_prodn_order_conf_batch_c_2}
        BEGIN OF prodn_order_conf_batch_c_2,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! Dummy field - Structure must not be empty
            dummy TYPE int1 VALUE 0,
          END OF navigation,
        END OF prodn_order_conf_batch_c_2,
        "! <p class="shorttext synchronized">Internal names for ProdnOrdConf2Type</p>
        "! See also structure type {@link ..tys_prodn_ord_conf_2_type}
        BEGIN OF prodn_ord_conf_2_type,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! to_ProdnOrdConfMatlDocItm
            to_prodn_ord_conf_matl_doc TYPE /iwbep/if_v4_pm_types=>ty_internal_name VALUE 'TO_PRODN_ORD_CONF_MATL_DOC',
          END OF navigation,
        END OF prodn_ord_conf_2_type,
        "! <p class="shorttext synchronized">Internal names for ProdnOrdConfMatlDocItmType</p>
        "! See also structure type {@link ..tys_prodn_ord_conf_matl_doc__2}
        BEGIN OF prodn_ord_conf_matl_doc__2,
          "! <p class="shorttext synchronized">Navigation properties</p>
          BEGIN OF navigation,
            "! to_ProdnOrderConfBatchCharc
            to_prodn_order_conf_batch TYPE /iwbep/if_v4_pm_types=>ty_internal_name VALUE 'TO_PRODN_ORDER_CONF_BATCH',
          END OF navigation,
        END OF prodn_ord_conf_matl_doc__2,
      END OF gcs_entity_type.


    METHODS /iwbep/if_v4_mp_basic_pm~define REDEFINITION.


  PRIVATE SECTION.

    "! <p class="shorttext synchronized">Model</p>
    DATA mo_model TYPE REF TO /iwbep/if_v4_pm_model.


    "! <p class="shorttext synchronized">Define AProdnordconfmatldocitem</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_aprodnordconfmatldocitem RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define AProductionorderconf2</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_aproductionorderconf_2 RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define ProdnOrderConfBatchCharcType</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_prodn_order_conf_batch_c_2 RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define ProdnOrdConf2Type</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_prodn_ord_conf_2_type RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define ProdnOrdConfMatlDocItmType</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_prodn_ord_conf_matl_doc__2 RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define CancelProdnOrdConf</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_cancel_prodn_ord_conf RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define GetConfProposal</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_get_conf_proposal RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define GetGdsMvtProposal</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS def_get_gds_mvt_proposal RAISING /iwbep/cx_gateway.

    "! <p class="shorttext synchronized">Define all primitive types</p>
    "! @raising /iwbep/cx_gateway | <p class="shorttext synchronized">Gateway Exception</p>
    METHODS define_primitive_types RAISING /iwbep/cx_gateway.

ENDCLASS.



CLASS ZSC_PORD_CONF_UTL IMPLEMENTATION.


  METHOD /iwbep/if_v4_mp_basic_pm~define.

    mo_model = io_model.
    mo_model->set_schema_namespace( 'API_PROD_ORDER_CONFIRMATION_2_SRV' ) ##NO_TEXT.

    def_aprodnordconfmatldocitem( ).
    def_aproductionorderconf_2( ).
    def_prodn_order_conf_batch_c_2( ).
    def_prodn_ord_conf_2_type( ).
    def_prodn_ord_conf_matl_doc__2( ).
    def_cancel_prodn_ord_conf( ).
    def_get_conf_proposal( ).
    def_get_gds_mvt_proposal( ).
    define_primitive_types( ).

  ENDMETHOD.


  METHOD define_primitive_types.

    DATA lo_primitive_type TYPE REF TO /iwbep/if_v4_pm_prim_type.


    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'ACTIVITY_IS_TO_BE_PROPOSED'
                            iv_element             = VALUE tys_types_for_prim_types-activity_is_to_be_proposed( ) ).
    lo_primitive_type->set_edm_type( 'Boolean' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'ACTIVITY_IS_TO_BE_PROPOS_2'
                            iv_element             = VALUE tys_types_for_prim_types-activity_is_to_be_propos_2( ) ).
    lo_primitive_type->set_edm_type( 'Boolean' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'CONFIRMATION_COUNT'
                            iv_element             = VALUE tys_types_for_prim_types-confirmation_count( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'CONFIRMATION_GROUP'
                            iv_element             = VALUE tys_types_for_prim_types-confirmation_group( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'CONFIRMATION_GROUP_2'
                            iv_element             = VALUE tys_types_for_prim_types-confirmation_group_2( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'CONFIRMATION_GROUP_3'
                            iv_element             = VALUE tys_types_for_prim_types-confirmation_group_3( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'CONFIRMATION_REWORK_QUANTI'
                            iv_element             = VALUE tys_types_for_prim_types-confirmation_rework_quanti( ) ).
    lo_primitive_type->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_type->set_precision( 13 ) ##NUMBER_OK.
    lo_primitive_type->set_scale( 3 ) ##NUMBER_OK.

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'CONFIRMATION_REWORK_QUAN_2'
                            iv_element             = VALUE tys_types_for_prim_types-confirmation_rework_quan_2( ) ).
    lo_primitive_type->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_type->set_precision( 13 ) ##NUMBER_OK.
    lo_primitive_type->set_scale( 3 ) ##NUMBER_OK.

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'CONFIRMATION_SCRAP_QUANTIT'
                            iv_element             = VALUE tys_types_for_prim_types-confirmation_scrap_quantit( ) ).
    lo_primitive_type->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_type->set_precision( 13 ) ##NUMBER_OK.
    lo_primitive_type->set_scale( 3 ) ##NUMBER_OK.

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'CONFIRMATION_SCRAP_QUANT_2'
                            iv_element             = VALUE tys_types_for_prim_types-confirmation_scrap_quant_2( ) ).
    lo_primitive_type->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_type->set_precision( 13 ) ##NUMBER_OK.
    lo_primitive_type->set_scale( 3 ) ##NUMBER_OK.

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'CONFIRMATION_TEXT'
                            iv_element             = VALUE tys_types_for_prim_types-confirmation_text( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'CONFIRMATION_UNIT'
                            iv_element             = VALUE tys_types_for_prim_types-confirmation_unit( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'CONFIRMATION_UNIT_2'
                            iv_element             = VALUE tys_types_for_prim_types-confirmation_unit_2( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'CONFIRMATION_UNIT_ISOCODE'
                            iv_element             = VALUE tys_types_for_prim_types-confirmation_unit_isocode( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'CONFIRMATION_UNIT_ISOCOD_2'
                            iv_element             = VALUE tys_types_for_prim_types-confirmation_unit_isocod_2( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'CONFIRMATION_UNIT_SAPCODE'
                            iv_element             = VALUE tys_types_for_prim_types-confirmation_unit_sapcode( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'CONFIRMATION_UNIT_SAPCOD_2'
                            iv_element             = VALUE tys_types_for_prim_types-confirmation_unit_sapcod_2( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'CONFIRMATION_YIELD_QUANTIT'
                            iv_element             = VALUE tys_types_for_prim_types-confirmation_yield_quantit( ) ).
    lo_primitive_type->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_type->set_precision( 13 ) ##NUMBER_OK.
    lo_primitive_type->set_scale( 3 ) ##NUMBER_OK.

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'CONFIRMATION_YIELD_QUANT_2'
                            iv_element             = VALUE tys_types_for_prim_types-confirmation_yield_quant_2( ) ).
    lo_primitive_type->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_type->set_precision( 13 ) ##NUMBER_OK.
    lo_primitive_type->set_scale( 3 ) ##NUMBER_OK.

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'DATE_AND_TIME_IS_TO_BE_PRO'
                            iv_element             = VALUE tys_types_for_prim_types-date_and_time_is_to_be_pro( ) ).
    lo_primitive_type->set_edm_type( 'Boolean' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'DATE_AND_TIME_IS_TO_BE_P_2'
                            iv_element             = VALUE tys_types_for_prim_types-date_and_time_is_to_be_p_2( ) ).
    lo_primitive_type->set_edm_type( 'Boolean' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'EXTERNAL_SYSTEM_CONFIRMATI'
                            iv_element             = VALUE tys_types_for_prim_types-external_system_confirmati( ) ).
    lo_primitive_type->set_edm_type( 'Guid' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'ORDER_CONFIRMATION_RECORD'
                            iv_element             = VALUE tys_types_for_prim_types-order_confirmation_record( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'ORDER_CONFIRMATION_RECOR_2'
                            iv_element             = VALUE tys_types_for_prim_types-order_confirmation_recor_2( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'ORDER_ID'
                            iv_element             = VALUE tys_types_for_prim_types-order_id( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'ORDER_ID_2'
                            iv_element             = VALUE tys_types_for_prim_types-order_id_2( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'ORDER_OPERATION'
                            iv_element             = VALUE tys_types_for_prim_types-order_operation( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'ORDER_OPERATION_2'
                            iv_element             = VALUE tys_types_for_prim_types-order_operation_2( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'ORDER_SUBOPERATION'
                            iv_element             = VALUE tys_types_for_prim_types-order_suboperation( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'ORDER_SUBOPERATION_2'
                            iv_element             = VALUE tys_types_for_prim_types-order_suboperation_2( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'PERSONNEL_IS_TO_BE_PROPOSE'
                            iv_element             = VALUE tys_types_for_prim_types-personnel_is_to_be_propose( ) ).
    lo_primitive_type->set_edm_type( 'Boolean' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'PERSONNEL_IS_TO_BE_PROPO_2'
                            iv_element             = VALUE tys_types_for_prim_types-personnel_is_to_be_propo_2( ) ).
    lo_primitive_type->set_edm_type( 'Boolean' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'POSTING_DATE'
                            iv_element             = VALUE tys_types_for_prim_types-posting_date( ) ).
    lo_primitive_type->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_type->set_edm_type_v2( 'DateTime' ) ##NO_TEXT.

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'QUANTITY_IS_TO_BE_PROPOSED'
                            iv_element             = VALUE tys_types_for_prim_types-quantity_is_to_be_proposed( ) ).
    lo_primitive_type->set_edm_type( 'Boolean' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'QUANTITY_IS_TO_BE_PROPOS_2'
                            iv_element             = VALUE tys_types_for_prim_types-quantity_is_to_be_propos_2( ) ).
    lo_primitive_type->set_edm_type( 'Boolean' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'SEQUENCE'
                            iv_element             = VALUE tys_types_for_prim_types-sequence( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

    lo_primitive_type = mo_model->create_primitive_type_by_elem(
                            iv_primitive_type_name = 'SEQUENCE_2'
                            iv_element             = VALUE tys_types_for_prim_types-sequence_2( ) ).
    lo_primitive_type->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_type->set_scale_variable( ).

  ENDMETHOD.


  METHOD def_aprodnordconfmatldocitem.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_complex_type        TYPE REF TO /iwbep/if_v4_pm_cplx_type,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_complex_type = mo_model->create_complex_type_by_struct(
                                    iv_complex_type_name      = 'APRODNORDCONFMATLDOCITEM'
                                    is_structure              = VALUE tys_aprodnordconfmatldocitem( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_complex_type->set_edm_name( 'AProdnordconfmatldocitem' ) ##NO_TEXT.


    lo_primitive_property = lo_complex_type->get_primitive_property( 'BATCH' ).
    lo_primitive_property->set_edm_name( 'Batch' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'CONFIRMATION_COUNT' ).
    lo_primitive_property->set_edm_name( 'ConfirmationCount' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 8 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'CONFIRMATION_GROUP' ).
    lo_primitive_property->set_edm_name( 'ConfirmationGroup' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'CUSTOMER' ).
    lo_primitive_property->set_edm_name( 'Customer' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'ENTRY_UNIT' ).
    lo_primitive_property->set_edm_name( 'EntryUnit' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'ENTRY_UNIT_ISOCODE' ).
    lo_primitive_property->set_edm_name( 'EntryUnitISOCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'ENTRY_UNIT_SAPCODE' ).
    lo_primitive_property->set_edm_name( 'EntryUnitSAPCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'EWMSTORAGE_BIN' ).
    lo_primitive_property->set_edm_name( 'EWMStorageBin' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 18 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'EWMWAREHOUSE' ).
    lo_primitive_property->set_edm_name( 'EWMWarehouse' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'GOODS_MOVEMENT_REASON_CODE' ).
    lo_primitive_property->set_edm_name( 'GoodsMovementReasonCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'GOODS_MOVEMENT_REF_DOC_TYP' ).
    lo_primitive_property->set_edm_name( 'GoodsMovementRefDocType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'GOODS_MOVEMENT_TYPE' ).
    lo_primitive_property->set_edm_name( 'GoodsMovementType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'HANDLING_UNIT_EXTERNAL_ID' ).
    lo_primitive_property->set_edm_name( 'HandlingUnitExternalID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 20 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'INVENTORY_SPECIAL_STOCK_TY' ).
    lo_primitive_property->set_edm_name( 'InventorySpecialStockType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'INVENTORY_USABILITY_CODE' ).
    lo_primitive_property->set_edm_name( 'InventoryUsabilityCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'INVENTORY_VALUATION_TYPE' ).
    lo_primitive_property->set_edm_name( 'InventoryValuationType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'IS_COMPLETELY_DELIVERED' ).
    lo_primitive_property->set_edm_name( 'IsCompletelyDelivered' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'MANUFACTURE_DATE' ).
    lo_primitive_property->set_edm_name( 'ManufactureDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'DateTime' ) ##NO_TEXT.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'MANUFACTURING_ORDER_CATEGO' ).
    lo_primitive_property->set_edm_name( 'ManufacturingOrderCategory' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 2 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'MATERIAL' ).
    lo_primitive_property->set_edm_name( 'Material' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 40 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'MATERIAL_DOCUMENT' ).
    lo_primitive_property->set_edm_name( 'MaterialDocument' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'MATERIAL_DOCUMENT_ITEM' ).
    lo_primitive_property->set_edm_name( 'MaterialDocumentItem' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'MATERIAL_DOCUMENT_ITEM_TEX' ).
    lo_primitive_property->set_edm_name( 'MaterialDocumentItemText' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 50 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'MATERIAL_DOCUMENT_YEAR' ).
    lo_primitive_property->set_edm_name( 'MaterialDocumentYear' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'ORDER_ID' ).
    lo_primitive_property->set_edm_name( 'OrderID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 12 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'ORDER_ITEM' ).
    lo_primitive_property->set_edm_name( 'OrderItem' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'ORDER_TYPE' ).
    lo_primitive_property->set_edm_name( 'OrderType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'PLANT' ).
    lo_primitive_property->set_edm_name( 'Plant' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'PRODUCTION_SUPPLY_AREA' ).
    lo_primitive_property->set_edm_name( 'ProductionSupplyArea' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'QUANTITY_IN_ENTRY_UNIT' ).
    lo_primitive_property->set_edm_name( 'QuantityInEntryUnit' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 13 ) ##NUMBER_OK.
    lo_primitive_property->set_scale( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'RESERVATION' ).
    lo_primitive_property->set_edm_name( 'Reservation' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'RESERVATION_IS_FINALLY_ISS' ).
    lo_primitive_property->set_edm_name( 'ReservationIsFinallyIssued' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'RESERVATION_ITEM' ).
    lo_primitive_property->set_edm_name( 'ReservationItem' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'SALES_ORDER' ).
    lo_primitive_property->set_edm_name( 'SalesOrder' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'SALES_ORDER_ITEM' ).
    lo_primitive_property->set_edm_name( 'SalesOrderItem' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 6 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'SHELF_LIFE_EXPIRATION_DATE' ).
    lo_primitive_property->set_edm_name( 'ShelfLifeExpirationDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'DateTime' ) ##NO_TEXT.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'STORAGE_BIN' ).
    lo_primitive_property->set_edm_name( 'StorageBin' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'STORAGE_LOCATION' ).
    lo_primitive_property->set_edm_name( 'StorageLocation' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'STORAGE_TYPE' ).
    lo_primitive_property->set_edm_name( 'StorageType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'SUPPLIER' ).
    lo_primitive_property->set_edm_name( 'Supplier' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'WBSELEMENT_EXTERNAL_ID' ).
    lo_primitive_property->set_edm_name( 'WBSElementExternalID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 24 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

  ENDMETHOD.


  METHOD def_aproductionorderconf_2.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_complex_type        TYPE REF TO /iwbep/if_v4_pm_cplx_type,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_complex_type = mo_model->create_complex_type_by_struct(
                                    iv_complex_type_name      = 'APRODUCTIONORDERCONF_2'
                                    is_structure              = VALUE tys_aproductionorderconf_2( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_complex_type->set_edm_name( 'AProductionorderconf2' ) ##NO_TEXT.


    lo_primitive_property = lo_complex_type->get_primitive_property( 'APICONF_HAS_NO_GOODS_MOVEM' ).
    lo_primitive_property->set_edm_name( 'APIConfHasNoGoodsMovements' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'BREAK_DURATION_UNIT' ).
    lo_primitive_property->set_edm_name( 'BreakDurationUnit' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'BREAK_DURATION_UNIT_ISOCOD' ).
    lo_primitive_property->set_edm_name( 'BreakDurationUnitISOCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'BREAK_DURATION_UNIT_SAPCOD' ).
    lo_primitive_property->set_edm_name( 'BreakDurationUnitSAPCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'BUSINESS_PROCESS_CONFIRMED' ).
    lo_primitive_property->set_edm_name( 'BusinessProcessConfirmedQty' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 13 ) ##NUMBER_OK.
    lo_primitive_property->set_scale( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'BUSINESS_PROCESS_ENTRY_UNI' ).
    lo_primitive_property->set_edm_name( 'BusinessProcessEntryUnit' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'BUS_PROCESS_ENTR_UNIT_ISOC' ).
    lo_primitive_property->set_edm_name( 'BusProcessEntrUnitISOCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'BUS_PROCESS_ENTRY_UNIT_SAP' ).
    lo_primitive_property->set_edm_name( 'BusProcessEntryUnitSAPCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'CAPACITY_CATEGORY_CODE' ).
    lo_primitive_property->set_edm_name( 'CapacityCategoryCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'CAPACITY_REQUIREMENT_SPLIT' ).
    lo_primitive_property->set_edm_name( 'CapacityRequirementSplit' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Byte' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'CONFIRMATION_COUNT' ).
    lo_primitive_property->set_edm_name( 'ConfirmationCount' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 8 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'CONFIRMATION_ENTRY_DATE' ).
    lo_primitive_property->set_edm_name( 'ConfirmationEntryDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'DateTime' ) ##NO_TEXT.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'CONFIRMATION_ENTRY_TIME' ).
    lo_primitive_property->set_edm_name( 'ConfirmationEntryTime' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'TimeOfDay' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'Time' ) ##NO_TEXT.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'CONFIRMATION_EXTERNAL_ENTR' ).
    lo_primitive_property->set_edm_name( 'ConfirmationExternalEntryDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'DateTime' ) ##NO_TEXT.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'CONFIRMATION_EXTERNAL_EN_2' ).
    lo_primitive_property->set_edm_name( 'ConfirmationExternalEntryTime' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'TimeOfDay' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'Time' ) ##NO_TEXT.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'CONFIRMATION_GROUP' ).
    lo_primitive_property->set_edm_name( 'ConfirmationGroup' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'CONFIRMATION_REWORK_QUANTI' ).
    lo_primitive_property->set_edm_name( 'ConfirmationReworkQuantity' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 13 ) ##NUMBER_OK.
    lo_primitive_property->set_scale( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'CONFIRMATION_SCRAP_QUANTIT' ).
    lo_primitive_property->set_edm_name( 'ConfirmationScrapQuantity' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 13 ) ##NUMBER_OK.
    lo_primitive_property->set_scale( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'CONFIRMATION_TEXT' ).
    lo_primitive_property->set_edm_name( 'ConfirmationText' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 40 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'CONFIRMATION_UNIT' ).
    lo_primitive_property->set_edm_name( 'ConfirmationUnit' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'CONFIRMATION_UNIT_ISOCODE' ).
    lo_primitive_property->set_edm_name( 'ConfirmationUnitISOCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'CONFIRMATION_UNIT_SAPCODE' ).
    lo_primitive_property->set_edm_name( 'ConfirmationUnitSAPCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'CONFIRMATION_YIELD_QUANTIT' ).
    lo_primitive_property->set_edm_name( 'ConfirmationYieldQuantity' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 13 ) ##NUMBER_OK.
    lo_primitive_property->set_scale( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'CONFIRMED_BREAK_DURATION' ).
    lo_primitive_property->set_edm_name( 'ConfirmedBreakDuration' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 9 ) ##NUMBER_OK.
    lo_primitive_property->set_scale( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'CONFIRMED_EXECUTION_END_DA' ).
    lo_primitive_property->set_edm_name( 'ConfirmedExecutionEndDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'DateTime' ) ##NO_TEXT.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'CONFIRMED_EXECUTION_END_TI' ).
    lo_primitive_property->set_edm_name( 'ConfirmedExecutionEndTime' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'TimeOfDay' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'Time' ) ##NO_TEXT.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'CONFIRMED_EXECUTION_START' ).
    lo_primitive_property->set_edm_name( 'ConfirmedExecutionStartDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'DateTime' ) ##NO_TEXT.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'CONFIRMED_EXECUTION_STAR_2' ).
    lo_primitive_property->set_edm_name( 'ConfirmedExecutionStartTime' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'TimeOfDay' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'Time' ) ##NO_TEXT.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'CONFIRMED_PROCESSING_END_D' ).
    lo_primitive_property->set_edm_name( 'ConfirmedProcessingEndDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'DateTime' ) ##NO_TEXT.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'CONFIRMED_PROCESSING_END_T' ).
    lo_primitive_property->set_edm_name( 'ConfirmedProcessingEndTime' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'TimeOfDay' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'Time' ) ##NO_TEXT.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'CONFIRMED_PROCESSING_START' ).
    lo_primitive_property->set_edm_name( 'ConfirmedProcessingStartDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'DateTime' ) ##NO_TEXT.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'CONFIRMED_PROCESSING_STA_2' ).
    lo_primitive_property->set_edm_name( 'ConfirmedProcessingStartTime' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'TimeOfDay' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'Time' ) ##NO_TEXT.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'CONFIRMED_SETUP_END_DATE' ).
    lo_primitive_property->set_edm_name( 'ConfirmedSetupEndDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'DateTime' ) ##NO_TEXT.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'CONFIRMED_SETUP_END_TIME' ).
    lo_primitive_property->set_edm_name( 'ConfirmedSetupEndTime' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'TimeOfDay' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'Time' ) ##NO_TEXT.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'CONFIRMED_TEARDOWN_START_D' ).
    lo_primitive_property->set_edm_name( 'ConfirmedTeardownStartDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'DateTime' ) ##NO_TEXT.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'CONFIRMED_TEARDOWN_START_T' ).
    lo_primitive_property->set_edm_name( 'ConfirmedTeardownStartTime' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'TimeOfDay' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'Time' ) ##NO_TEXT.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'EMPLOYEE_SUITABILITY' ).
    lo_primitive_property->set_edm_name( 'EmployeeSuitability' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 2 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'EMPLOYEE_WAGE_GROUP' ).
    lo_primitive_property->set_edm_name( 'EmployeeWageGroup' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'EMPLOYEE_WAGE_TYPE' ).
    lo_primitive_property->set_edm_name( 'EmployeeWageType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'ENTERED_BY_EXTERNAL_USER' ).
    lo_primitive_property->set_edm_name( 'EnteredByExternalUser' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 12 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'ENTERED_BY_USER' ).
    lo_primitive_property->set_edm_name( 'EnteredByUser' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 12 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'EXTERNAL_SYSTEM_CONFIRMATI' ).
    lo_primitive_property->set_edm_name( 'ExternalSystemConfirmation' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Guid' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'FINAL_CONFIRMATION_TYPE' ).
    lo_primitive_property->set_edm_name( 'FinalConfirmationType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'IS_FINAL_CONFIRMATION' ).
    lo_primitive_property->set_edm_name( 'IsFinalConfirmation' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'IS_REVERSAL' ).
    lo_primitive_property->set_edm_name( 'IsReversal' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'IS_REVERSED' ).
    lo_primitive_property->set_edm_name( 'IsReversed' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'LANGUAGE' ).
    lo_primitive_property->set_edm_name( 'Language' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 2 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'LAST_CHANGE_DATE' ).
    lo_primitive_property->set_edm_name( 'LastChangeDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'DateTime' ) ##NO_TEXT.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'LAST_CHANGED_BY_USER' ).
    lo_primitive_property->set_edm_name( 'LastChangedByUser' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 12 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'MATERIAL' ).
    lo_primitive_property->set_edm_name( 'Material' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 40 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'NO_FURTHER_BUSINESS_PROC_Q' ).
    lo_primitive_property->set_edm_name( 'NoFurtherBusinessProcQtyIsExpd' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'NO_FURTHER_OP_WORK_QUANTIT' ).
    lo_primitive_property->set_edm_name( 'NoFurtherOpWorkQuantity1IsExpd' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'NO_FURTHER_OP_WORK_QUANT_2' ).
    lo_primitive_property->set_edm_name( 'NoFurtherOpWorkQuantity2IsExpd' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'NO_FURTHER_OP_WORK_QUANT_3' ).
    lo_primitive_property->set_edm_name( 'NoFurtherOpWorkQuantity3IsExpd' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'NO_FURTHER_OP_WORK_QUANT_4' ).
    lo_primitive_property->set_edm_name( 'NoFurtherOpWorkQuantity4IsExpd' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'NO_FURTHER_OP_WORK_QUANT_5' ).
    lo_primitive_property->set_edm_name( 'NoFurtherOpWorkQuantity5IsExpd' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'NO_FURTHER_OP_WORK_QUANT_6' ).
    lo_primitive_property->set_edm_name( 'NoFurtherOpWorkQuantity6IsExpd' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'NUMBER_OF_EMPLOYEES' ).
    lo_primitive_property->set_edm_name( 'NumberOfEmployees' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 5 ) ##NUMBER_OK.
    lo_primitive_property->set_scale( 2 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'OP_CONFIRMED_WORK_QUANTITY' ).
    lo_primitive_property->set_edm_name( 'OpConfirmedWorkQuantity1' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 13 ) ##NUMBER_OK.
    lo_primitive_property->set_scale( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'OP_CONFIRMED_WORK_QUANTI_2' ).
    lo_primitive_property->set_edm_name( 'OpConfirmedWorkQuantity2' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 13 ) ##NUMBER_OK.
    lo_primitive_property->set_scale( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'OP_CONFIRMED_WORK_QUANTI_3' ).
    lo_primitive_property->set_edm_name( 'OpConfirmedWorkQuantity3' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 13 ) ##NUMBER_OK.
    lo_primitive_property->set_scale( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'OP_CONFIRMED_WORK_QUANTI_4' ).
    lo_primitive_property->set_edm_name( 'OpConfirmedWorkQuantity4' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 13 ) ##NUMBER_OK.
    lo_primitive_property->set_scale( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'OP_CONFIRMED_WORK_QUANTI_5' ).
    lo_primitive_property->set_edm_name( 'OpConfirmedWorkQuantity5' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 13 ) ##NUMBER_OK.
    lo_primitive_property->set_scale( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'OP_CONFIRMED_WORK_QUANTI_6' ).
    lo_primitive_property->set_edm_name( 'OpConfirmedWorkQuantity6' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 13 ) ##NUMBER_OK.
    lo_primitive_property->set_scale( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'OPEN_RESERVATIONS_IS_CLEAR' ).
    lo_primitive_property->set_edm_name( 'OpenReservationsIsCleared' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'OP_WORK_QUANTITY_UNIT_1' ).
    lo_primitive_property->set_edm_name( 'OpWorkQuantityUnit1' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'OP_WORK_QUANTITY_UNIT_2' ).
    lo_primitive_property->set_edm_name( 'OpWorkQuantityUnit2' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'OP_WORK_QUANTITY_UNIT_3' ).
    lo_primitive_property->set_edm_name( 'OpWorkQuantityUnit3' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'OP_WORK_QUANTITY_UNIT_4' ).
    lo_primitive_property->set_edm_name( 'OpWorkQuantityUnit4' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'OP_WORK_QUANTITY_UNIT_5' ).
    lo_primitive_property->set_edm_name( 'OpWorkQuantityUnit5' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'OP_WORK_QUANTITY_UNIT_6' ).
    lo_primitive_property->set_edm_name( 'OpWorkQuantityUnit6' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'ORDER_CONFIRMATION_RECORD' ).
    lo_primitive_property->set_edm_name( 'OrderConfirmationRecordType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'ORDER_ID' ).
    lo_primitive_property->set_edm_name( 'OrderID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 12 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'ORDER_OPERATION' ).
    lo_primitive_property->set_edm_name( 'OrderOperation' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'ORDER_OPERATION_INTERNAL_I' ).
    lo_primitive_property->set_edm_name( 'OrderOperationInternalID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 8 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'ORDER_PLANNED_TOTAL_QTY' ).
    lo_primitive_property->set_edm_name( 'OrderPlannedTotalQty' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 13 ) ##NUMBER_OK.
    lo_primitive_property->set_scale( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'ORDER_SUBOPERATION' ).
    lo_primitive_property->set_edm_name( 'OrderSuboperation' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'ORDER_TYPE' ).
    lo_primitive_property->set_edm_name( 'OrderType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'PERSONNEL' ).
    lo_primitive_property->set_edm_name( 'Personnel' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 8 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'PLANT' ).
    lo_primitive_property->set_edm_name( 'Plant' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'POSTING_DATE' ).
    lo_primitive_property->set_edm_name( 'PostingDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'DateTime' ) ##NO_TEXT.

    lo_primitive_property = lo_complex_type->get_primitive_property( 'PRODUCTION_UNIT' ).
    lo_primitive_property->set_edm_name( 'ProductionUnit' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'SEQUENCE' ).
    lo_primitive_property->set_edm_name( 'Sequence' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 6 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'SHIFT_DEFINITION' ).
    lo_primitive_property->set_edm_name( 'ShiftDefinition' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'SHIFT_GROUPING' ).
    lo_primitive_property->set_edm_name( 'ShiftGrouping' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 2 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'TIME_RECORDING' ).
    lo_primitive_property->set_edm_name( 'TimeRecording' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 8 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'VARIANCE_REASON_CODE' ).
    lo_primitive_property->set_edm_name( 'VarianceReasonCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'WORK_CENTER' ).
    lo_primitive_property->set_edm_name( 'WorkCenter' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 8 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'WORK_CENTER_TYPE_CODE' ).
    lo_primitive_property->set_edm_name( 'WorkCenterTypeCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 2 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'WORK_QUANTITY_UNIT_1_ISOCO' ).
    lo_primitive_property->set_edm_name( 'WorkQuantityUnit1ISOCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'WORK_QUANTITY_UNIT_1_SAPCO' ).
    lo_primitive_property->set_edm_name( 'WorkQuantityUnit1SAPCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'WORK_QUANTITY_UNIT_2_ISOCO' ).
    lo_primitive_property->set_edm_name( 'WorkQuantityUnit2ISOCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'WORK_QUANTITY_UNIT_2_SAPCO' ).
    lo_primitive_property->set_edm_name( 'WorkQuantityUnit2SAPCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'WORK_QUANTITY_UNIT_3_ISOCO' ).
    lo_primitive_property->set_edm_name( 'WorkQuantityUnit3ISOCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'WORK_QUANTITY_UNIT_3_SAPCO' ).
    lo_primitive_property->set_edm_name( 'WorkQuantityUnit3SAPCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'WORK_QUANTITY_UNIT_4_ISOCO' ).
    lo_primitive_property->set_edm_name( 'WorkQuantityUnit4ISOCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'WORK_QUANTITY_UNIT_4_SAPCO' ).
    lo_primitive_property->set_edm_name( 'WorkQuantityUnit4SAPCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'WORK_QUANTITY_UNIT_5_ISOCO' ).
    lo_primitive_property->set_edm_name( 'WorkQuantityUnit5ISOCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'WORK_QUANTITY_UNIT_5_SAPCO' ).
    lo_primitive_property->set_edm_name( 'WorkQuantityUnit5SAPCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'WORK_QUANTITY_UNIT_6_ISOCO' ).
    lo_primitive_property->set_edm_name( 'WorkQuantityUnit6ISOCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_complex_type->get_primitive_property( 'WORK_QUANTITY_UNIT_6_SAPCO' ).
    lo_primitive_property->set_edm_name( 'WorkQuantityUnit6SAPCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

  ENDMETHOD.


  METHOD def_cancel_prodn_ord_conf.

    DATA:
      lo_function        TYPE REF TO /iwbep/if_v4_pm_function,
      lo_function_import TYPE REF TO /iwbep/if_v4_pm_func_imp,
      lo_parameter       TYPE REF TO /iwbep/if_v4_pm_func_param,
      lo_return          TYPE REF TO /iwbep/if_v4_pm_func_return.


    lo_function = mo_model->create_function( 'CANCEL_PRODN_ORD_CONF' ).
    lo_function->set_edm_name( 'CancelProdnOrdConf' ) ##NO_TEXT.

    " Name of the runtime structure that represents the parameters of this operation
    lo_function->/iwbep/if_v4_pm_fu_advanced~set_parameter_structure_info( VALUE tys_parameters_1( ) ).

    lo_function_import = lo_function->create_function_import( 'CANCEL_PRODN_ORD_CONF' ).
    lo_function_import->set_edm_name( 'CancelProdnOrdConf' ) ##NO_TEXT.
    lo_function_import->/iwbep/if_v4_pm_func_imp_v2~set_http_method( 'POST' ).


    lo_parameter = lo_function->create_parameter( 'CONFIRMATION_GROUP' ).
    lo_parameter->set_edm_name( 'ConfirmationGroup' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'CONFIRMATION_GROUP' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'CONFIRMATION_COUNT' ).
    lo_parameter->set_edm_name( 'ConfirmationCount' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'CONFIRMATION_COUNT' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'POSTING_DATE' ).
    lo_parameter->set_edm_name( 'PostingDate' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'POSTING_DATE' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'CONFIRMATION_TEXT' ).
    lo_parameter->set_edm_name( 'ConfirmationText' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'CONFIRMATION_TEXT' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'EXTERNAL_SYSTEM_CONFIRMATI' ).
    lo_parameter->set_edm_name( 'ExternalSystemConfirmation' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'EXTERNAL_SYSTEM_CONFIRMATI' ).
    lo_parameter->set_is_nullable( ).

    lo_return = lo_function->create_return( ).
    lo_return->set_entity_type( 'PRODN_ORD_CONF_2_TYPE' ).

  ENDMETHOD.


  METHOD def_get_conf_proposal.

    DATA:
      lo_function        TYPE REF TO /iwbep/if_v4_pm_function,
      lo_function_import TYPE REF TO /iwbep/if_v4_pm_func_imp,
      lo_parameter       TYPE REF TO /iwbep/if_v4_pm_func_param,
      lo_return          TYPE REF TO /iwbep/if_v4_pm_func_return.


    lo_function = mo_model->create_function( 'GET_CONF_PROPOSAL' ).
    lo_function->set_edm_name( 'GetConfProposal' ) ##NO_TEXT.

    " Name of the runtime structure that represents the parameters of this operation
    lo_function->/iwbep/if_v4_pm_fu_advanced~set_parameter_structure_info( VALUE tys_parameters_2( ) ).

    lo_function_import = lo_function->create_function_import( 'GET_CONF_PROPOSAL' ).
    lo_function_import->set_edm_name( 'GetConfProposal' ) ##NO_TEXT.
    lo_function_import->/iwbep/if_v4_pm_func_imp_v2~set_http_method( 'POST' ).


    lo_parameter = lo_function->create_parameter( 'CONFIRMATION_GROUP' ).
    lo_parameter->set_edm_name( 'ConfirmationGroup' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'CONFIRMATION_GROUP_2' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'ORDER_ID' ).
    lo_parameter->set_edm_name( 'OrderID' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'ORDER_ID' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'ORDER_OPERATION' ).
    lo_parameter->set_edm_name( 'OrderOperation' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'ORDER_OPERATION' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'SEQUENCE' ).
    lo_parameter->set_edm_name( 'Sequence' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'SEQUENCE' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'ORDER_SUBOPERATION' ).
    lo_parameter->set_edm_name( 'OrderSuboperation' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'ORDER_SUBOPERATION' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'ORDER_CONFIRMATION_RECORD' ).
    lo_parameter->set_edm_name( 'OrderConfirmationRecordType' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'ORDER_CONFIRMATION_RECORD' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'CONFIRMATION_UNIT' ).
    lo_parameter->set_edm_name( 'ConfirmationUnit' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'CONFIRMATION_UNIT' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'CONFIRMATION_UNIT_ISOCODE' ).
    lo_parameter->set_edm_name( 'ConfirmationUnitISOCode' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'CONFIRMATION_UNIT_ISOCODE' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'CONFIRMATION_UNIT_SAPCODE' ).
    lo_parameter->set_edm_name( 'ConfirmationUnitSAPCode' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'CONFIRMATION_UNIT_SAPCODE' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'CONFIRMATION_YIELD_QUANTIT' ).
    lo_parameter->set_edm_name( 'ConfirmationYieldQuantity' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'CONFIRMATION_YIELD_QUANTIT' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'CONFIRMATION_SCRAP_QUANTIT' ).
    lo_parameter->set_edm_name( 'ConfirmationScrapQuantity' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'CONFIRMATION_SCRAP_QUANTIT' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'CONFIRMATION_REWORK_QUANTI' ).
    lo_parameter->set_edm_name( 'ConfirmationReworkQuantity' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'CONFIRMATION_REWORK_QUANTI' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'QUANTITY_IS_TO_BE_PROPOSED' ).
    lo_parameter->set_edm_name( 'QuantityIsToBeProposed' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'QUANTITY_IS_TO_BE_PROPOSED' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'ACTIVITY_IS_TO_BE_PROPOSED' ).
    lo_parameter->set_edm_name( 'ActivityIsToBeProposed' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'ACTIVITY_IS_TO_BE_PROPOSED' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'DATE_AND_TIME_IS_TO_BE_PRO' ).
    lo_parameter->set_edm_name( 'DateAndTimeIsToBeProposed' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'DATE_AND_TIME_IS_TO_BE_PRO' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'PERSONNEL_IS_TO_BE_PROPOSE' ).
    lo_parameter->set_edm_name( 'PersonnelIsToBeProposed' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'PERSONNEL_IS_TO_BE_PROPOSE' ).
    lo_parameter->set_is_nullable( ).

    lo_return = lo_function->create_return( ).
    lo_return->set_complex_type( 'APRODUCTIONORDERCONF_2' ).

  ENDMETHOD.


  METHOD def_get_gds_mvt_proposal.

    DATA:
      lo_function        TYPE REF TO /iwbep/if_v4_pm_function,
      lo_function_import TYPE REF TO /iwbep/if_v4_pm_func_imp,
      lo_parameter       TYPE REF TO /iwbep/if_v4_pm_func_param,
      lo_return          TYPE REF TO /iwbep/if_v4_pm_func_return.


    lo_function = mo_model->create_function( 'GET_GDS_MVT_PROPOSAL' ).
    lo_function->set_edm_name( 'GetGdsMvtProposal' ) ##NO_TEXT.

    " Name of the runtime structure that represents the parameters of this operation
    lo_function->/iwbep/if_v4_pm_fu_advanced~set_parameter_structure_info( VALUE tys_parameters_3( ) ).

    lo_function_import = lo_function->create_function_import( 'GET_GDS_MVT_PROPOSAL' ).
    lo_function_import->set_edm_name( 'GetGdsMvtProposal' ) ##NO_TEXT.
    lo_function_import->/iwbep/if_v4_pm_func_imp_v2~set_http_method( 'POST' ).


    lo_parameter = lo_function->create_parameter( 'CONFIRMATION_GROUP' ).
    lo_parameter->set_edm_name( 'ConfirmationGroup' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'CONFIRMATION_GROUP_3' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'ORDER_ID' ).
    lo_parameter->set_edm_name( 'OrderID' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'ORDER_ID_2' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'ORDER_OPERATION' ).
    lo_parameter->set_edm_name( 'OrderOperation' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'ORDER_OPERATION_2' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'SEQUENCE' ).
    lo_parameter->set_edm_name( 'Sequence' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'SEQUENCE_2' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'ORDER_SUBOPERATION' ).
    lo_parameter->set_edm_name( 'OrderSuboperation' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'ORDER_SUBOPERATION_2' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'ORDER_CONFIRMATION_RECORD' ).
    lo_parameter->set_edm_name( 'OrderConfirmationRecordType' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'ORDER_CONFIRMATION_RECOR_2' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'CONFIRMATION_UNIT' ).
    lo_parameter->set_edm_name( 'ConfirmationUnit' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'CONFIRMATION_UNIT_2' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'CONFIRMATION_UNIT_ISOCODE' ).
    lo_parameter->set_edm_name( 'ConfirmationUnitISOCode' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'CONFIRMATION_UNIT_ISOCOD_2' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'CONFIRMATION_UNIT_SAPCODE' ).
    lo_parameter->set_edm_name( 'ConfirmationUnitSAPCode' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'CONFIRMATION_UNIT_SAPCOD_2' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'CONFIRMATION_YIELD_QUANTIT' ).
    lo_parameter->set_edm_name( 'ConfirmationYieldQuantity' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'CONFIRMATION_YIELD_QUANT_2' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'CONFIRMATION_SCRAP_QUANTIT' ).
    lo_parameter->set_edm_name( 'ConfirmationScrapQuantity' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'CONFIRMATION_SCRAP_QUANT_2' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'CONFIRMATION_REWORK_QUANTI' ).
    lo_parameter->set_edm_name( 'ConfirmationReworkQuantity' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'CONFIRMATION_REWORK_QUAN_2' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'QUANTITY_IS_TO_BE_PROPOSED' ).
    lo_parameter->set_edm_name( 'QuantityIsToBeProposed' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'QUANTITY_IS_TO_BE_PROPOS_2' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'ACTIVITY_IS_TO_BE_PROPOSED' ).
    lo_parameter->set_edm_name( 'ActivityIsToBeProposed' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'ACTIVITY_IS_TO_BE_PROPOS_2' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'DATE_AND_TIME_IS_TO_BE_PRO' ).
    lo_parameter->set_edm_name( 'DateAndTimeIsToBeProposed' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'DATE_AND_TIME_IS_TO_BE_P_2' ).
    lo_parameter->set_is_nullable( ).

    lo_parameter = lo_function->create_parameter( 'PERSONNEL_IS_TO_BE_PROPOSE' ).
    lo_parameter->set_edm_name( 'PersonnelIsToBeProposed' ) ##NO_TEXT.
    lo_parameter->set_primitive_type( 'PERSONNEL_IS_TO_BE_PROPO_2' ).
    lo_parameter->set_is_nullable( ).

    lo_return = lo_function->create_return( ).
    lo_return->set_complex_type( 'APRODNORDCONFMATLDOCITEM' ).
    lo_return->set_is_collection( ).

  ENDMETHOD.


  METHOD def_prodn_order_conf_batch_c_2.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'PRODN_ORDER_CONF_BATCH_C_2'
                                    is_structure              = VALUE tys_prodn_order_conf_batch_c_2( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'ProdnOrderConfBatchCharcType' ) ##NO_TEXT.


    lo_entity_set = lo_entity_type->create_entity_set( 'PRODN_ORDER_CONF_BATCH_CHA' ).
    lo_entity_set->set_edm_name( 'ProdnOrderConfBatchCharc' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'CONFIRMATION_GROUP' ).
    lo_primitive_property->set_edm_name( 'ConfirmationGroup' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CONFIRMATION_COUNT' ).
    lo_primitive_property->set_edm_name( 'ConfirmationCount' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 8 ) ##NUMBER_OK.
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

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PLANT' ).
    lo_primitive_property->set_edm_name( 'Plant' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'MATERIAL' ).
    lo_primitive_property->set_edm_name( 'Material' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 40 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'BATCH' ).
    lo_primitive_property->set_edm_name( 'Batch' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CHARC_INTERNAL_ID' ).
    lo_primitive_property->set_edm_name( 'CharcInternalID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CHARACTERISTIC' ).
    lo_primitive_property->set_edm_name( 'Characteristic' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 30 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CHARC_VALUE' ).
    lo_primitive_property->set_edm_name( 'CharcValue' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 70 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ETAG' ).
    lo_primitive_property->set_edm_name( 'ETAG' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->use_as_etag( ).
    lo_primitive_property->set_is_technical( ).

  ENDMETHOD.


  METHOD def_prodn_ord_conf_2_type.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'PRODN_ORD_CONF_2_TYPE'
                                    is_structure              = VALUE tys_prodn_ord_conf_2_type( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'ProdnOrdConf2Type' ) ##NO_TEXT.


    lo_entity_set = lo_entity_type->create_entity_set( 'PRODN_ORD_CONF_2' ).
    lo_entity_set->set_edm_name( 'ProdnOrdConf2' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'CONFIRMATION_GROUP' ).
    lo_primitive_property->set_edm_name( 'ConfirmationGroup' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CONFIRMATION_COUNT' ).
    lo_primitive_property->set_edm_name( 'ConfirmationCount' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 8 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ORDER_ID' ).
    lo_primitive_property->set_edm_name( 'OrderID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 12 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SEQUENCE' ).
    lo_primitive_property->set_edm_name( 'Sequence' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 6 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ORDER_OPERATION' ).
    lo_primitive_property->set_edm_name( 'OrderOperation' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ORDER_SUBOPERATION' ).
    lo_primitive_property->set_edm_name( 'OrderSuboperation' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ORDER_TYPE' ).
    lo_primitive_property->set_edm_name( 'OrderType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ORDER_OPERATION_INTERNAL_I' ).
    lo_primitive_property->set_edm_name( 'OrderOperationInternalID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 8 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CONFIRMATION_TEXT' ).
    lo_primitive_property->set_edm_name( 'ConfirmationText' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 40 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'LANGUAGE' ).
    lo_primitive_property->set_edm_name( 'Language' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 2 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'MATERIAL' ).
    lo_primitive_property->set_edm_name( 'Material' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 40 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ORDER_PLANNED_TOTAL_QTY' ).
    lo_primitive_property->set_edm_name( 'OrderPlannedTotalQty' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 13 ) ##NUMBER_OK.
    lo_primitive_property->set_scale( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PRODUCTION_UNIT' ).
    lo_primitive_property->set_edm_name( 'ProductionUnit' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'FINAL_CONFIRMATION_TYPE' ).
    lo_primitive_property->set_edm_name( 'FinalConfirmationType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'IS_FINAL_CONFIRMATION' ).
    lo_primitive_property->set_edm_name( 'IsFinalConfirmation' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OPEN_RESERVATIONS_IS_CLEAR' ).
    lo_primitive_property->set_edm_name( 'OpenReservationsIsCleared' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'IS_REVERSED' ).
    lo_primitive_property->set_edm_name( 'IsReversed' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'IS_REVERSAL' ).
    lo_primitive_property->set_edm_name( 'IsReversal' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'APICONF_HAS_NO_GOODS_MOVEM' ).
    lo_primitive_property->set_edm_name( 'APIConfHasNoGoodsMovements' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ORDER_CONFIRMATION_RECORD' ).
    lo_primitive_property->set_edm_name( 'OrderConfirmationRecordType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CONFIRMATION_ENTRY_DATE' ).
    lo_primitive_property->set_edm_name( 'ConfirmationEntryDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'DateTime' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CONFIRMATION_ENTRY_TIME' ).
    lo_primitive_property->set_edm_name( 'ConfirmationEntryTime' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'TimeOfDay' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'Time' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ENTERED_BY_USER' ).
    lo_primitive_property->set_edm_name( 'EnteredByUser' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 12 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'LAST_CHANGE_DATE' ).
    lo_primitive_property->set_edm_name( 'LastChangeDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'DateTime' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'LAST_CHANGED_BY_USER' ).
    lo_primitive_property->set_edm_name( 'LastChangedByUser' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 12 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CONFIRMATION_EXTERNAL_ENTR' ).
    lo_primitive_property->set_edm_name( 'ConfirmationExternalEntryDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'DateTime' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CONFIRMATION_EXTERNAL_EN_2' ).
    lo_primitive_property->set_edm_name( 'ConfirmationExternalEntryTime' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'TimeOfDay' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'Time' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ENTERED_BY_EXTERNAL_USER' ).
    lo_primitive_property->set_edm_name( 'EnteredByExternalUser' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 12 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'EXTERNAL_SYSTEM_CONFIRMATI' ).
    lo_primitive_property->set_edm_name( 'ExternalSystemConfirmation' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Guid' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PLANT' ).
    lo_primitive_property->set_edm_name( 'Plant' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'WORK_CENTER_TYPE_CODE' ).
    lo_primitive_property->set_edm_name( 'WorkCenterTypeCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 2 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'WORK_CENTER' ).
    lo_primitive_property->set_edm_name( 'WorkCenter' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 8 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CAPACITY_CATEGORY_CODE' ).
    lo_primitive_property->set_edm_name( 'CapacityCategoryCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CAPACITY_REQUIREMENT_SPLIT' ).
    lo_primitive_property->set_edm_name( 'CapacityRequirementSplit' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Byte' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SHIFT_GROUPING' ).
    lo_primitive_property->set_edm_name( 'ShiftGrouping' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 2 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'SHIFT_DEFINITION' ).
    lo_primitive_property->set_edm_name( 'ShiftDefinition' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PERSONNEL' ).
    lo_primitive_property->set_edm_name( 'Personnel' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 8 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'TIME_RECORDING' ).
    lo_primitive_property->set_edm_name( 'TimeRecording' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 8 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'EMPLOYEE_WAGE_TYPE' ).
    lo_primitive_property->set_edm_name( 'EmployeeWageType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'EMPLOYEE_WAGE_GROUP' ).
    lo_primitive_property->set_edm_name( 'EmployeeWageGroup' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'BREAK_DURATION_UNIT' ).
    lo_primitive_property->set_edm_name( 'BreakDurationUnit' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'BREAK_DURATION_UNIT_ISOCOD' ).
    lo_primitive_property->set_edm_name( 'BreakDurationUnitISOCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'BREAK_DURATION_UNIT_SAPCOD' ).
    lo_primitive_property->set_edm_name( 'BreakDurationUnitSAPCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CONFIRMED_BREAK_DURATION' ).
    lo_primitive_property->set_edm_name( 'ConfirmedBreakDuration' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 9 ) ##NUMBER_OK.
    lo_primitive_property->set_scale( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'EMPLOYEE_SUITABILITY' ).
    lo_primitive_property->set_edm_name( 'EmployeeSuitability' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 2 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'NUMBER_OF_EMPLOYEES' ).
    lo_primitive_property->set_edm_name( 'NumberOfEmployees' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 5 ) ##NUMBER_OK.
    lo_primitive_property->set_scale( 2 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'POSTING_DATE' ).
    lo_primitive_property->set_edm_name( 'PostingDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'DateTime' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CONFIRMED_EXECUTION_START' ).
    lo_primitive_property->set_edm_name( 'ConfirmedExecutionStartDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'DateTime' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CONFIRMED_EXECUTION_STAR_2' ).
    lo_primitive_property->set_edm_name( 'ConfirmedExecutionStartTime' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'TimeOfDay' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'Time' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CONFIRMED_SETUP_END_DATE' ).
    lo_primitive_property->set_edm_name( 'ConfirmedSetupEndDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'DateTime' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CONFIRMED_SETUP_END_TIME' ).
    lo_primitive_property->set_edm_name( 'ConfirmedSetupEndTime' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'TimeOfDay' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'Time' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CONFIRMED_PROCESSING_START' ).
    lo_primitive_property->set_edm_name( 'ConfirmedProcessingStartDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'DateTime' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CONFIRMED_PROCESSING_STA_2' ).
    lo_primitive_property->set_edm_name( 'ConfirmedProcessingStartTime' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'TimeOfDay' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'Time' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CONFIRMED_PROCESSING_END_D' ).
    lo_primitive_property->set_edm_name( 'ConfirmedProcessingEndDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'DateTime' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CONFIRMED_PROCESSING_END_T' ).
    lo_primitive_property->set_edm_name( 'ConfirmedProcessingEndTime' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'TimeOfDay' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'Time' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CONFIRMED_TEARDOWN_START_D' ).
    lo_primitive_property->set_edm_name( 'ConfirmedTeardownStartDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'DateTime' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CONFIRMED_TEARDOWN_START_T' ).
    lo_primitive_property->set_edm_name( 'ConfirmedTeardownStartTime' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'TimeOfDay' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'Time' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CONFIRMED_EXECUTION_END_DA' ).
    lo_primitive_property->set_edm_name( 'ConfirmedExecutionEndDate' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Date' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'DateTime' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CONFIRMED_EXECUTION_END_TI' ).
    lo_primitive_property->set_edm_name( 'ConfirmedExecutionEndTime' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'TimeOfDay' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).
    lo_primitive_property->set_edm_type_v2( 'Time' ) ##NO_TEXT.

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CONFIRMATION_UNIT' ).
    lo_primitive_property->set_edm_name( 'ConfirmationUnit' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CONFIRMATION_UNIT_ISOCODE' ).
    lo_primitive_property->set_edm_name( 'ConfirmationUnitISOCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CONFIRMATION_UNIT_SAPCODE' ).
    lo_primitive_property->set_edm_name( 'ConfirmationUnitSAPCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CONFIRMATION_YIELD_QUANTIT' ).
    lo_primitive_property->set_edm_name( 'ConfirmationYieldQuantity' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 13 ) ##NUMBER_OK.
    lo_primitive_property->set_scale( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CONFIRMATION_SCRAP_QUANTIT' ).
    lo_primitive_property->set_edm_name( 'ConfirmationScrapQuantity' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 13 ) ##NUMBER_OK.
    lo_primitive_property->set_scale( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CONFIRMATION_REWORK_QUANTI' ).
    lo_primitive_property->set_edm_name( 'ConfirmationReworkQuantity' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 13 ) ##NUMBER_OK.
    lo_primitive_property->set_scale( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'VARIANCE_REASON_CODE' ).
    lo_primitive_property->set_edm_name( 'VarianceReasonCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OP_WORK_QUANTITY_UNIT_1' ).
    lo_primitive_property->set_edm_name( 'OpWorkQuantityUnit1' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'WORK_QUANTITY_UNIT_1_ISOCO' ).
    lo_primitive_property->set_edm_name( 'WorkQuantityUnit1ISOCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'WORK_QUANTITY_UNIT_1_SAPCO' ).
    lo_primitive_property->set_edm_name( 'WorkQuantityUnit1SAPCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OP_CONFIRMED_WORK_QUANTITY' ).
    lo_primitive_property->set_edm_name( 'OpConfirmedWorkQuantity1' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 13 ) ##NUMBER_OK.
    lo_primitive_property->set_scale( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'NO_FURTHER_OP_WORK_QUANTIT' ).
    lo_primitive_property->set_edm_name( 'NoFurtherOpWorkQuantity1IsExpd' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OP_WORK_QUANTITY_UNIT_2' ).
    lo_primitive_property->set_edm_name( 'OpWorkQuantityUnit2' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'WORK_QUANTITY_UNIT_2_ISOCO' ).
    lo_primitive_property->set_edm_name( 'WorkQuantityUnit2ISOCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'WORK_QUANTITY_UNIT_2_SAPCO' ).
    lo_primitive_property->set_edm_name( 'WorkQuantityUnit2SAPCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OP_CONFIRMED_WORK_QUANTI_2' ).
    lo_primitive_property->set_edm_name( 'OpConfirmedWorkQuantity2' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 13 ) ##NUMBER_OK.
    lo_primitive_property->set_scale( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'NO_FURTHER_OP_WORK_QUANT_2' ).
    lo_primitive_property->set_edm_name( 'NoFurtherOpWorkQuantity2IsExpd' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OP_WORK_QUANTITY_UNIT_3' ).
    lo_primitive_property->set_edm_name( 'OpWorkQuantityUnit3' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'WORK_QUANTITY_UNIT_3_ISOCO' ).
    lo_primitive_property->set_edm_name( 'WorkQuantityUnit3ISOCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'WORK_QUANTITY_UNIT_3_SAPCO' ).
    lo_primitive_property->set_edm_name( 'WorkQuantityUnit3SAPCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OP_CONFIRMED_WORK_QUANTI_3' ).
    lo_primitive_property->set_edm_name( 'OpConfirmedWorkQuantity3' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 13 ) ##NUMBER_OK.
    lo_primitive_property->set_scale( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'NO_FURTHER_OP_WORK_QUANT_3' ).
    lo_primitive_property->set_edm_name( 'NoFurtherOpWorkQuantity3IsExpd' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OP_WORK_QUANTITY_UNIT_4' ).
    lo_primitive_property->set_edm_name( 'OpWorkQuantityUnit4' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'WORK_QUANTITY_UNIT_4_ISOCO' ).
    lo_primitive_property->set_edm_name( 'WorkQuantityUnit4ISOCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'WORK_QUANTITY_UNIT_4_SAPCO' ).
    lo_primitive_property->set_edm_name( 'WorkQuantityUnit4SAPCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OP_CONFIRMED_WORK_QUANTI_4' ).
    lo_primitive_property->set_edm_name( 'OpConfirmedWorkQuantity4' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 13 ) ##NUMBER_OK.
    lo_primitive_property->set_scale( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'NO_FURTHER_OP_WORK_QUANT_4' ).
    lo_primitive_property->set_edm_name( 'NoFurtherOpWorkQuantity4IsExpd' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OP_WORK_QUANTITY_UNIT_5' ).
    lo_primitive_property->set_edm_name( 'OpWorkQuantityUnit5' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'WORK_QUANTITY_UNIT_5_ISOCO' ).
    lo_primitive_property->set_edm_name( 'WorkQuantityUnit5ISOCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'WORK_QUANTITY_UNIT_5_SAPCO' ).
    lo_primitive_property->set_edm_name( 'WorkQuantityUnit5SAPCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OP_CONFIRMED_WORK_QUANTI_5' ).
    lo_primitive_property->set_edm_name( 'OpConfirmedWorkQuantity5' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 13 ) ##NUMBER_OK.
    lo_primitive_property->set_scale( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'NO_FURTHER_OP_WORK_QUANT_5' ).
    lo_primitive_property->set_edm_name( 'NoFurtherOpWorkQuantity5IsExpd' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OP_WORK_QUANTITY_UNIT_6' ).
    lo_primitive_property->set_edm_name( 'OpWorkQuantityUnit6' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'WORK_QUANTITY_UNIT_6_ISOCO' ).
    lo_primitive_property->set_edm_name( 'WorkQuantityUnit6ISOCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'WORK_QUANTITY_UNIT_6_SAPCO' ).
    lo_primitive_property->set_edm_name( 'WorkQuantityUnit6SAPCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'OP_CONFIRMED_WORK_QUANTI_6' ).
    lo_primitive_property->set_edm_name( 'OpConfirmedWorkQuantity6' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 13 ) ##NUMBER_OK.
    lo_primitive_property->set_scale( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'NO_FURTHER_OP_WORK_QUANT_6' ).
    lo_primitive_property->set_edm_name( 'NoFurtherOpWorkQuantity6IsExpd' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'BUSINESS_PROCESS_ENTRY_UNI' ).
    lo_primitive_property->set_edm_name( 'BusinessProcessEntryUnit' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'BUS_PROCESS_ENTR_UNIT_ISOC' ).
    lo_primitive_property->set_edm_name( 'BusProcessEntrUnitISOCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'BUS_PROCESS_ENTRY_UNIT_SAP' ).
    lo_primitive_property->set_edm_name( 'BusProcessEntryUnitSAPCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'BUSINESS_PROCESS_CONFIRMED' ).
    lo_primitive_property->set_edm_name( 'BusinessProcessConfirmedQty' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 13 ) ##NUMBER_OK.
    lo_primitive_property->set_scale( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'NO_FURTHER_BUSINESS_PROC_Q' ).
    lo_primitive_property->set_edm_name( 'NoFurtherBusinessProcQtyIsExpd' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ETAG' ).
    lo_primitive_property->set_edm_name( 'ETAG' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->use_as_etag( ).
    lo_primitive_property->set_is_technical( ).

    lo_navigation_property = lo_entity_type->create_navigation_property( 'TO_PRODN_ORD_CONF_MATL_DOC' ).
    lo_navigation_property->set_edm_name( 'to_ProdnOrdConfMatlDocItm' ) ##NO_TEXT.
    lo_navigation_property->set_target_entity_type_name( 'PRODN_ORD_CONF_MATL_DOC__2' ).
    lo_navigation_property->set_target_multiplicity( /iwbep/if_v4_pm_types=>gcs_nav_multiplicity-to_many_optional ).

  ENDMETHOD.


  METHOD def_prodn_ord_conf_matl_doc__2.

    DATA:
      lo_complex_property    TYPE REF TO /iwbep/if_v4_pm_cplx_prop,
      lo_entity_type         TYPE REF TO /iwbep/if_v4_pm_entity_type,
      lo_entity_set          TYPE REF TO /iwbep/if_v4_pm_entity_set,
      lo_navigation_property TYPE REF TO /iwbep/if_v4_pm_nav_prop,
      lo_primitive_property  TYPE REF TO /iwbep/if_v4_pm_prim_prop.


    lo_entity_type = mo_model->create_entity_type_by_struct(
                                    iv_entity_type_name       = 'PRODN_ORD_CONF_MATL_DOC__2'
                                    is_structure              = VALUE tys_prodn_ord_conf_matl_doc__2( )
                                    iv_do_gen_prim_props         = abap_true
                                    iv_do_gen_prim_prop_colls    = abap_true
                                    iv_do_add_conv_to_prim_props = abap_true ).

    lo_entity_type->set_edm_name( 'ProdnOrdConfMatlDocItmType' ) ##NO_TEXT.


    lo_entity_set = lo_entity_type->create_entity_set( 'PRODN_ORD_CONF_MATL_DOC_IT' ).
    lo_entity_set->set_edm_name( 'ProdnOrdConfMatlDocItm' ) ##NO_TEXT.


    lo_primitive_property = lo_entity_type->get_primitive_property( 'CONFIRMATION_GROUP' ).
    lo_primitive_property->set_edm_name( 'ConfirmationGroup' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_key( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'CONFIRMATION_COUNT' ).
    lo_primitive_property->set_edm_name( 'ConfirmationCount' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 8 ) ##NUMBER_OK.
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

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ORDER_TYPE' ).
    lo_primitive_property->set_edm_name( 'OrderType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ORDER_ID' ).
    lo_primitive_property->set_edm_name( 'OrderID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 12 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ORDER_ITEM' ).
    lo_primitive_property->set_edm_name( 'OrderItem' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'MANUFACTURING_ORDER_CATEGO' ).
    lo_primitive_property->set_edm_name( 'ManufacturingOrderCategory' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 2 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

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

    lo_primitive_property = lo_entity_type->get_primitive_property( 'STORAGE_LOCATION' ).
    lo_primitive_property->set_edm_name( 'StorageLocation' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'PRODUCTION_SUPPLY_AREA' ).
    lo_primitive_property->set_edm_name( 'ProductionSupplyArea' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'BATCH' ).
    lo_primitive_property->set_edm_name( 'Batch' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'INVENTORY_VALUATION_TYPE' ).
    lo_primitive_property->set_edm_name( 'InventoryValuationType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'GOODS_MOVEMENT_TYPE' ).
    lo_primitive_property->set_edm_name( 'GoodsMovementType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'GOODS_MOVEMENT_REASON_CODE' ).
    lo_primitive_property->set_edm_name( 'GoodsMovementReasonCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 4 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'GOODS_MOVEMENT_REF_DOC_TYP' ).
    lo_primitive_property->set_edm_name( 'GoodsMovementRefDocType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'INVENTORY_USABILITY_CODE' ).
    lo_primitive_property->set_edm_name( 'InventoryUsabilityCode' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'INVENTORY_SPECIAL_STOCK_TY' ).
    lo_primitive_property->set_edm_name( 'InventorySpecialStockType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 1 ) ##NUMBER_OK.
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

    lo_primitive_property = lo_entity_type->get_primitive_property( 'WBSELEMENT_EXTERNAL_ID' ).
    lo_primitive_property->set_edm_name( 'WBSElementExternalID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 24 ) ##NUMBER_OK.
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

    lo_primitive_property = lo_entity_type->get_primitive_property( 'RESERVATION_IS_FINALLY_ISS' ).
    lo_primitive_property->set_edm_name( 'ReservationIsFinallyIssued' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'IS_COMPLETELY_DELIVERED' ).
    lo_primitive_property->set_edm_name( 'IsCompletelyDelivered' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Boolean' ) ##NO_TEXT.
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

    lo_primitive_property = lo_entity_type->get_primitive_property( 'STORAGE_TYPE' ).
    lo_primitive_property->set_edm_name( 'StorageType' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'STORAGE_BIN' ).
    lo_primitive_property->set_edm_name( 'StorageBin' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 10 ) ##NUMBER_OK.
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

    lo_primitive_property = lo_entity_type->get_primitive_property( 'HANDLING_UNIT_EXTERNAL_ID' ).
    lo_primitive_property->set_edm_name( 'HandlingUnitExternalID' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 20 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'MATERIAL_DOCUMENT_ITEM_TEX' ).
    lo_primitive_property->set_edm_name( 'MaterialDocumentItemText' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 50 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ENTRY_UNIT' ).
    lo_primitive_property->set_edm_name( 'EntryUnit' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->set_max_length( 3 ) ##NUMBER_OK.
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

    lo_primitive_property = lo_entity_type->get_primitive_property( 'QUANTITY_IN_ENTRY_UNIT' ).
    lo_primitive_property->set_edm_name( 'QuantityInEntryUnit' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'Decimal' ) ##NO_TEXT.
    lo_primitive_property->set_precision( 13 ) ##NUMBER_OK.
    lo_primitive_property->set_scale( 3 ) ##NUMBER_OK.
    lo_primitive_property->set_is_nullable( ).

    lo_primitive_property = lo_entity_type->get_primitive_property( 'ETAG' ).
    lo_primitive_property->set_edm_name( 'ETAG' ) ##NO_TEXT.
    lo_primitive_property->set_edm_type( 'String' ) ##NO_TEXT.
    lo_primitive_property->use_as_etag( ).
    lo_primitive_property->set_is_technical( ).

    lo_navigation_property = lo_entity_type->create_navigation_property( 'TO_PRODN_ORDER_CONF_BATCH' ).
    lo_navigation_property->set_edm_name( 'to_ProdnOrderConfBatchCharc' ) ##NO_TEXT.
    lo_navigation_property->set_target_entity_type_name( 'PRODN_ORDER_CONF_BATCH_C_2' ).
    lo_navigation_property->set_target_multiplicity( /iwbep/if_v4_pm_types=>gcs_nav_multiplicity-to_many_optional ).

  ENDMETHOD.
ENDCLASS.
