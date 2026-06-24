CLASS zcl_mat_cret DEFINITION
  PUBLIC
  INHERITING FROM zcl_excel_process
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
  PROTECTED SECTION.
    METHODS perform REDEFINITION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_MAT_CRET IMPLEMENTATION.


  METHOD perform.

    DATA: lt_mat TYPE TABLE OF zst_mat_mast,
          lv_cid TYPE string.

    lt_mat = CORRESPONDING #( ct_excel_data ).

    DELETE lt_mat WHERE material_code IS INITIAL.

    LOOP AT lt_mat INTO DATA(ls_mat).

      lv_cid = |MAT_{ sy-tabix }|.

TRY.
      MODIFY ENTITIES OF i_producttp_2

*--------------------------------------------------------------------*
* PRODUCT
*--------------------------------------------------------------------*
        ENTITY Product
        CREATE
        SET FIELDS WITH VALUE #(

          (

            %cid                 = lv_cid

* Basic Data
            Product              = ls_mat-material_code
            ProductType          = ls_mat-material_type
            IndustrySector       = ls_mat-industry_sector
            BaseUnit             = ls_mat-base_unit_of_measure

            ProductGroup         = ls_mat-material_group
            ProductOldID         = ls_mat-old_material_number
            ExternalProductGroup = ls_mat-ex_product_group

            GrossWeight          = ls_mat-gross_weight
            NetWeight            = ls_mat-net_weight
            WeightUnit           = ls_mat-weight_unit

            Division             = ls_mat-division

          )

        )

*--------------------------------------------------------------------*
* PRODUCT DESCRIPTION
*--------------------------------------------------------------------*
        CREATE BY \_ProductDescription
        AUTO FILL CID
        SET FIELDS WITH VALUE #(

          (

            %cid_ref = lv_cid
            Product  = ls_mat-material_code

            %target = VALUE #(

              (

                Language           = 'E'
                ProductDescription = ls_mat-material_description

              )

            )

          )

        )

*--------------------------------------------------------------------*
* PRODUCT UOM
*--------------------------------------------------------------------*
        CREATE BY \_ProductUnitOfMeasure
        AUTO FILL CID
        SET FIELDS WITH VALUE #(

          (

            %cid_ref = lv_cid
            Product  = ls_mat-material_code

            %target = VALUE #(

              (

                Product             = ls_mat-material_code
                AlternativeUnit     = ls_mat-alternative_uom
                QuantityNumerator   = ls_mat-numerator
                QuantityDenominator = ls_mat-denominator

              )

            )

          )

        )

*--------------------------------------------------------------------*
* PRODUCT STORAGE
*--------------------------------------------------------------------*
        CREATE BY \_ProductStorage
        SET FIELDS WITH VALUE #(

          (

            %cid_ref = lv_cid
            Product  = ls_mat-material_code

            %target = VALUE #(

              (

                Product                        = ls_mat-material_code
                NmbrOfGROrGISlipsToPrintQty    = 5
                TotalShelfLife                 = 10
                MinRemainingShelfLife          = 4

              )

            )

          )

        )

*--------------------------------------------------------------------*
* PRODUCT PLANT
*--------------------------------------------------------------------*
        CREATE BY \_ProductPlant
        AUTO FILL CID
        SET FIELDS WITH VALUE #(

          (

            %cid_ref = lv_cid
            Product  = ls_mat-material_code

            %target = VALUE #(

              (

                Product = ls_mat-material_code
                Plant   = ls_mat-plant

              )

            )

          )

        )

*--------------------------------------------------------------------*
* PRODUCT SALES DELIVERY
*--------------------------------------------------------------------*
        CREATE BY \_ProductSalesDelivery
        AUTO FILL CID
        SET FIELDS WITH VALUE #(

          (

            %cid_ref = lv_cid
            Product  = ls_mat-material_code

            %target = VALUE #(

              (

                Product                       = ls_mat-material_code
                ProductSalesOrg               = ls_mat-sales_org
                ProductDistributionChnl       = ls_mat-distribution_channel
                ItemCategoryGroup             = ls_mat-item_category_group
*TransportationGroup           = ls_mat-transportation_group
                SalesMeasureUnit              = ls_mat-sales_unit
                CashDiscountIsDeductible      = ls_mat-cash_discount_indicator
                LogisticsStatisticsGroup      = ls_mat-material_statistics_group

              )

            )

          )

        )

*--------------------------------------------------------------------*
* PRODUCT VALUATION
*--------------------------------------------------------------------*
        CREATE BY \_ProductValuation
        AUTO FILL CID
        SET FIELDS WITH VALUE #(

          (

            %cid_ref = lv_cid
            Product  = ls_mat-material_code

            %target = VALUE #(

              (

                Product                     = ls_mat-material_code
                ValuationArea               = ls_mat-plant
                ValuationClass              = ls_mat-valuation_class
                InventoryValuationProcedure = ls_mat-price_control
                StandardPrice               = ls_mat-standard_price
                Currency                    = ls_mat-currency
                ProductPriceUnitQuantity    = 1

              )

            )

          )

        )

*--------------------------------------------------------------------*
* PRODUCT PLANT MRP
*--------------------------------------------------------------------*
        ENTITY ProductPlant
        CREATE BY \_ProductPlantMRP
        FROM VALUE #(

          (

            Product = ls_mat-material_code
            Plant   = ls_mat-plant

            %target = VALUE #(

              (

                Product                  = ls_mat-material_code
                Plant                    = ls_mat-plant
                MRPArea                  = ls_mat-plant
                MRPType                  = ls_mat-mrp_type
                LotSizingProcedure       = ls_mat-lot_size
                MaximumLotSizeQuantity   = ls_mat-maximum_lot_size
                MaximumStockQuantity     = ls_mat-maximum_stock_level
                MinimumLotSizeQuantity   = ls_mat-minimum_lot_size
                PlanningTimeFence        = ls_mat-planning_time_fence
                SafetyStockQuantity      = ls_mat-safety_stock

              )

            )

          )

        )

*--------------------------------------------------------------------*
* PRODUCT PLANT SUPPLY PLANNING
*--------------------------------------------------------------------*
        CREATE BY \_ProductPlantSupplyPlanning
        FROM VALUE #(

          (

            Product = ls_mat-material_code
            Plant   = ls_mat-plant

            %target = VALUE #(

              (

                Product                             = ls_mat-material_code
                Plant                               = ls_mat-plant
                ProcurementType                     = ls_mat-procurement_type
                PlannedDeliveryDurationInDays       = ls_mat-planned_delivery_time
                ProdInhProdnDurationInWorkDays      = ls_mat-inhouse_production_time
                SchedulingFloatProfile              = ls_mat-schedule_margin_key
                ProductComponentBackflushCode       = ls_mat-backflush
                AvailabilityCheckType               = ls_mat-availability_check
                TotalReplenishmentLeadTime          = ls_mat-total_replenishment_lead_time
                MinimumSafetyStockQuantity          = ls_mat-minimum_safety_stock

              )

            )

          )

        )

*--------------------------------------------------------------------*
* PRODUCT PLANT SALES
*--------------------------------------------------------------------*
        CREATE BY \_ProductPlantSales
        FROM VALUE #(

          (

            Product = ls_mat-material_code
            Plant   = ls_mat-plant

            %target = VALUE #(

              (

                Product               = ls_mat-material_code
                Plant                 = ls_mat-plant
                LoadingGroup          = ls_mat-loading_group
                AvailabilityCheckType = '02'

              )

            )

          )

        )

*--------------------------------------------------------------------*
* SALES TAX
*--------------------------------------------------------------------*
        ENTITY ProductSalesDelivery
        CREATE BY \_ProdSalesDeliverySalesTax
        FROM VALUE #(

          (

            Product                  = ls_mat-material_code
            ProductSalesOrg          = ls_mat-sales_org
            ProductDistributionChnl  = ls_mat-distribution_channel

            %target = VALUE #(

              (

                Product                  = ls_mat-material_code
                ProductSalesOrg          = ls_mat-sales_org
                ProductDistributionChnl  = ls_mat-distribution_channel
                Country                  = 'IN'
                ProductSalesTaxCategory  = ls_mat-tax_cat1
                ProductTaxClassification = ls_mat-tax_classification1

              )

            )

          )

        )


*--------------------------------------------------------------------*
* RESPONSE
*--------------------------------------------------------------------*
        MAPPED   DATA(ls_mapped)
        FAILED   DATA(ls_failed)
        REPORTED DATA(ls_reported).
  IF ls_failed IS INITIAL.

     LOOP AT ls_reported-product INTO DATA(ls_rep).

            add_message(
              iv_type    = 'E'
              iv_rows    = CONV #( ls_mat-material_code )
              iv_message = ls_rep-%msg->if_message~get_text( )
            ).

          ENDLOOP.

        ENDIF.

      CATCH cx_root INTO DATA(lx_root).

        add_message(
          iv_type    = 'E'
          iv_rows    = CONV #( ls_mat-material_code )
          iv_message = lx_root->get_text( )
        ).

    ENDTRY.
    ENDLOOP.

* Optional Error Handling
* IF ls_failed IS NOT INITIAL OR ls_save_failed IS NOT INITIAL.

*ENDIF.
           COMMIT ENTITIES BEGIN
        RESPONSE OF i_producttp_2
        FAILED   DATA(ls_save_failed)
        REPORTED DATA(ls_save_reported).
 COMMIT ENTITIES END.

  LOOP AT ls_save_reported-product INTO DATA(ls_success).

         add_message(
      iv_type    = 'S'
      iv_rows    = CONV #( ls_mat-material_code )
      iv_message = ls_success-%msg->if_message~get_text( )
    ).



    ENDLOOP.

  ENDMETHOD.
ENDCLASS.
