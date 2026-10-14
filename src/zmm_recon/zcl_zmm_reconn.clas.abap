CLASS zcl_zmm_reconn DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_rap_query_provider .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS ZCL_ZMM_RECONN IMPLEMENTATION.


  METHOD if_rap_query_provider~select.
   DATA: so_lifnr TYPE RANGE OF lifnr,
          so_mblnr TYPE RANGE OF mblnr,
          so_werks TYPE RANGE OF zCE_MM_reconn-werks,
          so_budat TYPE RANGE OF budat.

    DATA lt_final TYPE TABLE OF zCE_MM_reconn.
    DATA wa_final TYPE zCE_MM_reconn.
    DATA wa_prev TYPE zCE_MM_reconn.

    DATA(top) = io_request->get_paging( )->get_page_size( ).

    IF top = -1.
      top = 10.
    ENDIF.

    DATA(skip)    = io_request->get_paging( )->get_offset( ).
    DATA(requested_fields)  = io_request->get_requested_elements( ).
    DATA(sort_order)    = io_request->get_sort_elements( ).

    TYPES : BEGIN OF ty_mseg,
              Subcontractor              TYPE I_SchedgAgrmtItmTP_2-Subcontractor,
              SchedulingAgreement        TYPE I_SchedgAgrmtItmTP_2-SchedulingAgreement,
              SchedulingAgreementItem    TYPE I_SchedgAgrmtItmTP_2-SchedulingAgreementItem,
              Material                   TYPE i_materialdocumentitem_2-Material,
              Plant                      TYPE i_materialdocumentitem_2-Plant,
              Supplier                   TYPE i_materialdocumentitem_2-Supplier,
              MaterialDocument           TYPE i_materialdocumentitem_2-MaterialDocument,
              MaterialDocumentItem       TYPE i_materialdocumentitem_2-MaterialDocumentItem,
              PostingDate                TYPE i_materialdocumentitem_2-PostingDate,
              StorageLocation            TYPE i_materialdocumentitem_2-StorageLocation,
              QuantityInBaseUnit         TYPE i_materialdocumentitem_2-QuantityInBaseUnit,
              GoodsMovementType          TYPE i_materialdocumentitem_2-GoodsMovementType,
              InventorySpecialStockType  TYPE i_materialdocumentitem_2-InventorySpecialStockType,
              PurchaseOrder              TYPE i_materialdocumentitem_2-PurchaseOrder,
              DebitCreditCode            TYPE i_materialdocumentitem_2-DebitCreditCode,
              MaterialBaseUnit           TYPE i_materialdocumentitem_2-MaterialBaseUnit,
              documentdate               TYPE I_MaterialDocumentHeader_2-documentdate,
              ReferenceDocument          TYPE I_MaterialDocumentHeader_2-ReferenceDocument,
              MaterialDocumentHeaderText TYPE I_MaterialDocumentHeader_2-MaterialDocumentHeaderText,
              productdescription         TYPE I_ProductDescription-productdescription,
              BillingDocument            TYPE I_BillingDocumentItem-BillingDocument,
              ReferenceSDDocument        TYPE I_BillingDocumentItem-ReferenceSDDocument,
              SupplierName               TYPE I_Supplier-SupplierName,
              DocumentReferenceID        TYPE I_BillingDocument-DocumentReferenceID,
              BillingDocumentDate        TYPE i_billingdocument-BillingDocumentDate,
              BillingQuantityinBaseUnit  TYPE I_BillingDocumentItem-BillingQuantityInBaseUnit,
              OpenStock                  TYPE i_materialstocktimeseries-MatlWrhsStkQtyInMatlBaseUnit,
              Closestock                 TYPE i_materialstocktimeseries-MatlWrhsStkQtyInMatlBaseUnit,
            END OF ty_mseg.

    TYPES : BEGIN OF ty_mseg2,
              Subcontractor              TYPE I_PurchaseOrderItemAPI01-Subcontractor,
              SchedulingAgreement        TYPE I_PurchaseOrderItemAPI01-PurchaseOrder,
              SchedulingAgreementItem    TYPE I_PurchaseOrderItemAPI01-PurchaseOrderItem,
              Material                   TYPE i_materialdocumentitem_2-Material,
              Plant                      TYPE i_materialdocumentitem_2-Plant,
              Supplier                   TYPE i_materialdocumentitem_2-Supplier,
              MaterialDocument           TYPE i_materialdocumentitem_2-MaterialDocument,
              MaterialDocumentItem       TYPE i_materialdocumentitem_2-MaterialDocumentItem,
              PostingDate                TYPE i_materialdocumentitem_2-PostingDate,
              StorageLocation            TYPE i_materialdocumentitem_2-StorageLocation,
              QuantityInBaseUnit         TYPE i_materialdocumentitem_2-QuantityInBaseUnit,
              GoodsMovementType          TYPE i_materialdocumentitem_2-GoodsMovementType,
              InventorySpecialStockType  TYPE i_materialdocumentitem_2-InventorySpecialStockType,
              PurchaseOrder              TYPE i_materialdocumentitem_2-PurchaseOrder,
              DebitCreditCode            TYPE i_materialdocumentitem_2-DebitCreditCode,
              MaterialBaseUnit           TYPE i_materialdocumentitem_2-MaterialBaseUnit,
              documentdate               TYPE I_MaterialDocumentHeader_2-documentdate,
              ReferenceDocument          TYPE I_MaterialDocumentHeader_2-ReferenceDocument,
              MaterialDocumentHeaderText TYPE I_MaterialDocumentHeader_2-MaterialDocumentHeaderText,
              productdescription         TYPE I_ProductDescription-productdescription,
              BillingDocument            TYPE I_BillingDocumentItem-BillingDocument,
              ReferenceSDDocument        TYPE I_BillingDocumentItem-ReferenceSDDocument,
              SupplierName               TYPE I_Supplier-SupplierName,
              DocumentReferenceID        TYPE I_BillingDocument-DocumentReferenceID,
              BillingDocumentDate        TYPE i_billingdocument-BillingDocumentDate,
              BillingQuantityinBaseUnit  TYPE I_BillingDocumentItem-BillingQuantityInBaseUnit,
              OpenStock                  TYPE i_materialstocktimeseries-MatlWrhsStkQtyInMatlBaseUnit,
              Closestock                 TYPE i_materialstocktimeseries-MatlWrhsStkQtyInMatlBaseUnit,
            END OF ty_mseg2.

    TYPES : BEGIN OF ty_mseg1,
              Material                   TYPE i_materialdocumentitem_2-Material,
              MaterialDocument           TYPE i_materialdocumentitem_2-MaterialDocument,
              PostingDate                TYPE i_materialdocumentitem_2-PostingDate,
              Plant                      TYPE i_materialdocumentitem_2-Plant,
              Supplier                   TYPE i_materialdocumentitem_2-Supplier,
              GoodsMovementtype          TYPE i_materialdocumentitem_2-GoodsMovementType,
              MaterialBaseUnit           TYPE i_materialdocumentitem_2-MaterialBaseUnit,
              QuantityInBaseUnit         TYPE i_materialdocumentitem_2-QuantityInBaseUnit,
              PurchaseOrder              TYPE i_materialdocumentitem_2-PurchaseOrder,
              PurchaseOrderItem          TYPE i_materialdocumentitem_2-PurchaseOrderItem,
              documentdate               TYPE I_MaterialDocumentHeader_2-documentdate,
              ReferenceDocument          TYPE I_MaterialDocumentHeader_2-ReferenceDocument,
              MaterialDocumentHeaderText TYPE I_MaterialDocumentHeader_2-MaterialDocumentHeaderText,
              productdescription         TYPE I_ProductDescription-productdescription,
              BillingDocument            TYPE I_BillingDocumentItem-BillingDocument,
              ReferenceSDDocument        TYPE I_BillingDocumentItem-ReferenceSDDocument,
              SupplierName               TYPE I_Supplier-SupplierName,
              ManufacturerMaterial       TYPE i_schedgagrmtitmapi01-ManufacturerMaterial,
              PurchasingDocumentItemText TYPE i_schedgagrmtitmapi01-PurchasingDocumentItemText,
              SchedulingAgreement        TYPE i_schedgagrmtitmapi01-SchedulingAgreement,
              SchedulingAgreementItem    TYPE i_schedgagrmtitmapi01-SchedulingAgreementItem,
              DocumentReferenceID        TYPE I_BillingDocument-DocumentReferenceID,
              QuantityInBaseUnit1        TYPE i_materialdocumentitem_2-QuantityInBaseUnit,
              MaterialBaseUnit1          TYPE i_materialdocumentitem_2-MaterialBaseUnit,
              BillingDocumentDate        TYPE I_BillingDocument-BillingDocumentDate,
              BillingQuantityinBaseUnit  TYPE I_BillingDocumentItem-BillingQuantityInBaseUnit,
              OpenStock                  TYPE i_materialstocktimeseries-MatlWrhsStkQtyInMatlBaseUnit,
              Closestock                 TYPE i_materialstocktimeseries-MatlWrhsStkQtyInMatlBaseUnit,
            END OF ty_mseg1.

    DATA : it_mseg  TYPE STANDARD TABLE OF ty_mseg WITH NON-UNIQUE KEY MaterialDocument,
           wa_mseg  TYPE ty_mseg,
           it_mseg2 TYPE STANDARD TABLE OF ty_mseg2 WITH NON-UNIQUE KEY MaterialDocument,
           wa_mseg2 TYPE ty_mseg2,
           it_mseg1 TYPE STANDARD TABLE OF ty_mseg1 WITH NON-UNIQUE KEY MaterialDocument,
           wa_mseg1 TYPE ty_mseg1.

    DATA: lv_startdate  TYPE dats,
          lv_enddate    TYPE dats,
          lv_periodtype TYPE c LENGTH 1.

    lv_startdate  = sy-datum.
    lv_enddate    = sy-datum.
    lv_periodtype = 'D'.   " D = Daily, M = Monthly (depending on CDS definition)

    DATA: lv_budat_low  TYPE budat,
          lv_budat_high TYPE budat.

    TRY.
        DATA(lt_filter)  = io_request->get_filter(  )->get_as_ranges(  ).
      CATCH cx_rap_query_filter_no_range.
        "handle exception
    ENDTRY.

    LOOP AT lt_filter INTO DATA(ls_filter).
      CASE ls_filter-name.
        WHEN 'LIFNR'.
          so_lifnr = CORRESPONDING #( ls_filter-range ).
        WHEN 'MBLNR'.
          so_mblnr = CORRESPONDING #( ls_filter-range ).
        WHEN 'WERKS'.
          so_werks = CORRESPONDING #( ls_filter-range ).
        WHEN 'BUDAT'.
          so_budat = CORRESPONDING #( ls_filter-range ).
      ENDCASE.
    ENDLOOP.

    READ TABLE so_budat INTO DATA(ls_budat) INDEX 1.
    IF sy-subrc = 0.
      lv_budat_low  = ls_budat-low.
      lv_budat_high = ls_budat-high.
    ENDIF.

    TRY.

************************************* Start Code Implement **********************************
        SELECT a~Subcontractor,
               a~SchedulingAgreement,
               a~SchedulingAgreementItem,
               b~Material,
               b~Plant,
               b~Supplier,
               b~MaterialDocument,
               b~MaterialDocumentItem,
               b~PostingDate,
               b~StorageLocation,
               b~QuantityInBaseUnit,
               b~GoodsMovementType,
               b~InventorySpecialStockType,
               b~PurchaseOrder,
               b~DebitCreditCode,
               b~MaterialBaseUnit,
               c~documentdate,
               c~ReferenceDocument,
               c~MaterialDocumentHeaderText,
               d~productdescription,
               e~BillingDocument,
               e~ReferenceSDDocument,
               f~SupplierName,
               g~DocumentReferenceID,
               g~BillingDocumentDate,
               e~BillingQuantityinBaseUnit,
               h~MatlWrhsStkQtyInMatlBaseUnit AS OpenStock,
               i~MatlWrhsStkQtyInMatlBaseUnit AS Closestock
           FROM I_SchedgAgrmtItmTP_2 AS a
           LEFT OUTER JOIN i_materialdocumentitem_2 AS b
           ON a~SchedulingAgreement = b~PurchaseOrder
           LEFT OUTER JOIN I_MaterialDocumentHeader_2 AS c
           ON c~MaterialDocument = b~MaterialDocument
           LEFT OUTER JOIN I_ProductDescription AS d
           ON d~Product = b~Material
           LEFT OUTER JOIN I_BillingDocumentItem AS e
           ON e~ReferenceSDDocument = b~MaterialDocument
           AND e~Product = b~Material
           LEFT OUTER JOIN I_Supplier AS f
           ON b~Supplier = f~Supplier
           LEFT OUTER JOIN I_BillingDocument AS g
           ON g~BillingDocument = e~BillingDocument
           LEFT OUTER JOIN i_materialstocktimeseries(
           p_startdate  = @lv_budat_low,
           p_enddate    = @lv_budat_low,
           p_periodtype = @lv_periodtype ) AS h
           ON h~Material = b~Material
           AND h~Plant    = b~Plant
           AND h~Supplier = b~Supplier
           LEFT OUTER JOIN i_materialstocktimeseries(
           p_startdate  = @lv_budat_high,
           p_enddate    = @lv_budat_high,
           p_periodtype = @lv_periodtype ) AS i
           ON i~Material = b~Material
           AND i~Plant    = b~Plant
           AND i~Supplier = b~Supplier
           WHERE a~Plant IN @so_werks
           AND a~Subcontractor IN @so_lifnr
           AND b~MaterialDocument IN @so_mblnr
           AND b~PostingDate IN @so_budat
           AND b~GoodsMovementType IN ( '101', '102', '122', '123' )
           AND b~InventorySpecialStockType = 'O'
           INTO TABLE @it_mseg.

        SORT it_mseg BY materialdocument material postingdate goodsmovementtype.
        DELETE ADJACENT DUPLICATES FROM it_mseg COMPARING materialdocument material postingdate goodsmovementtype.

        SELECT a~Subcontractor,
               a~PurchaseOrder,
               a~PurchaseOrderItem,
               b~Material,
               b~Plant,
               b~Supplier,
               b~MaterialDocument,
               b~MaterialDocumentItem,
               b~PostingDate,
               b~StorageLocation,
               b~QuantityInBaseUnit,
               b~GoodsMovementType,
               b~InventorySpecialStockType,
               b~PurchaseOrder,
               b~DebitCreditCode,
               b~MaterialBaseUnit,
               c~documentdate,
               c~ReferenceDocument,
               c~MaterialDocumentHeaderText,
               d~productdescription,
               e~BillingDocument,
               e~ReferenceSDDocument,
               f~SupplierName,
               g~DocumentReferenceID,
               g~BillingDocumentDate,
               e~BillingQuantityinBaseUnit,
               h~MatlWrhsStkQtyInMatlBaseUnit AS OpenStock,
               i~MatlWrhsStkQtyInMatlBaseUnit AS Closestock
           FROM I_PurchaseOrderItemAPI01 AS a
           LEFT OUTER JOIN i_materialdocumentitem_2 AS b
           ON a~PurchaseOrder = b~PurchaseOrder
           LEFT OUTER JOIN I_MaterialDocumentHeader_2 AS c
           ON c~MaterialDocument = b~MaterialDocument
           LEFT OUTER JOIN I_ProductDescription AS d
           ON d~Product = b~Material
           LEFT OUTER JOIN I_BillingDocumentItem AS e
           ON e~ReferenceSDDocument = b~MaterialDocument
           AND e~Product = b~Material
           LEFT OUTER JOIN I_Supplier AS f
           ON b~Supplier = f~Supplier
           LEFT OUTER JOIN I_BillingDocument AS g
           ON g~BillingDocument = e~BillingDocument
           LEFT OUTER JOIN i_materialstocktimeseries(
           p_startdate  = @lv_budat_low,
           p_enddate    = @lv_budat_low,
           p_periodtype = @lv_periodtype ) AS h
           ON h~Material = b~Material
           AND h~Plant    = b~Plant
           AND h~Supplier = b~Supplier
           LEFT OUTER JOIN i_materialstocktimeseries(
           p_startdate  = @lv_budat_high,
           p_enddate    = @lv_budat_high,
           p_periodtype = @lv_periodtype ) AS i
           ON i~Material = b~Material
           AND i~Plant    = b~Plant
           AND i~Supplier = b~Supplier
           WHERE a~Plant IN @so_werks
           AND a~Subcontractor IN @so_lifnr
           AND b~MaterialDocument IN @so_mblnr
           AND b~PostingDate IN @so_budat
           AND b~GoodsMovementType IN ( '101', '102', '122', '123' )
           AND b~InventorySpecialStockType = 'O'
           INTO TABLE @it_mseg2.

        SORT it_mseg2 BY materialdocument material postingdate goodsmovementtype.
        DELETE ADJACENT DUPLICATES FROM it_mseg2 COMPARING materialdocument material postingdate goodsmovementtype.

        SELECT a~Material,
               a~MaterialDocument,
               a~PostingDate,
               a~Plant,
               a~Supplier,
               a~GoodsMovementtype,
               a~MaterialBaseUnit,
               a~QuantityInBaseUnit,
               a~PurchaseOrder,
               a~PurchaseOrderItem,
               b~documentdate,
               b~ReferenceDocument,
               b~MaterialDocumentHeaderText,
               c~productdescription,
               d~BillingDocument,
               d~ReferenceSDDocument,
               e~SupplierName,
               f~ManufacturerMaterial,
               f~PurchasingDocumentItemText,
               f~SchedulingAgreement,
               f~SchedulingAgreementItem,
               g~DocumentReferenceID,
               h~QuantityInBaseUnit AS QuantityInBaseUnit1,
               h~MaterialBaseUnit AS MaterialBaseUnit1,
               g~BillingDocumentDate,
               d~BillingQuantityinBaseUnit,
               j~MatlWrhsStkQtyInMatlBaseUnit AS OpenStock,
               i~MatlWrhsStkQtyInMatlBaseUnit AS Closestock
           FROM I_MaterialDocumentItem_2 AS a
           LEFT OUTER JOIN I_MaterialDocumentHeader_2 AS b
           ON b~MaterialDocument = a~MaterialDocument
           LEFT OUTER JOIN I_ProductDescription AS c
           ON c~Product = a~Material
           LEFT OUTER JOIN I_BillingDocumentItem AS d
           ON d~ReferenceSDDocument = a~MaterialDocument
           AND d~Product = a~Material
           LEFT OUTER JOIN I_Supplier AS e
           ON e~Supplier = a~Supplier
           LEFT OUTER JOIN i_schedgagrmtitmapi01 AS f
           ON f~SchedulingAgreement = a~PurchaseOrder
           AND f~SchedulingAgreementItem = a~PurchaseOrderItem
           LEFT OUTER JOIN I_BillingDocument AS g
           ON g~BillingDocument = d~BillingDocument
           LEFT OUTER JOIN I_MaterialDocumentItem_2 AS h
           ON h~MaterialDocument = a~MaterialDocument
           AND h~MaterialDocumentItem = '0001'
           LEFT OUTER JOIN i_materialstocktimeseries(
           p_startdate  = @lv_budat_low,
           p_enddate    = @lv_budat_low,
           p_periodtype = @lv_periodtype ) AS j
           ON j~Material = a~Material
           AND j~Plant    = a~Plant
           AND j~Supplier = a~Supplier
           LEFT OUTER JOIN i_materialstocktimeseries(
           p_startdate  = @lv_budat_high,
           p_enddate    = @lv_budat_high,
           p_periodtype = @lv_periodtype ) AS i
           ON i~Material = a~Material
           AND i~Plant    = a~Plant
           AND i~Supplier = a~Supplier
           WHERE a~Supplier IN @so_lifnr
           AND a~MaterialDocument IN @so_mblnr
           AND a~Plant IN @so_werks
           AND a~PostingDate IN @so_budat
           AND a~GoodsMovementType IN ( '541', '542', '543', '544', '701', '702', '941', '942' )
           AND a~InventorySpecialStockType = 'O'
           INTO TABLE @it_mseg1.

        SORT it_mseg1 BY materialdocument material postingdate goodsmovementtype.
        DELETE ADJACENT DUPLICATES FROM it_mseg1 COMPARING materialdocument material postingdate goodsmovementtype.

        IF it_mseg IS NOT INITIAL.
          SORT it_mseg BY Material.
          LOOP AT it_mseg INTO wa_mseg.
*            READ TABLE it_stock INTO DATA(wa_stock) WITH KEY Material = wa_mseg-material
*            Supplier = wa_mseg-subcontractor.
            wa_final-matnr = wa_mseg-Material.
            wa_final-mblnr = wa_mseg-MaterialDocument.
            wa_final-budat = wa_mseg-PostingDate.
            wa_final-bwart = wa_mseg-GoodsMovementType.
            wa_final-lifnr1 = wa_mseg-Supplier.
            wa_final-werks = wa_mseg-Plant.
            wa_final-meins = wa_mseg-QuantityInBaseUnit.
            wa_final-xblnr = wa_mseg-ReferenceDocument.
            wa_final-bldat = wa_mseg-DocumentDate.
            wa_final-bktxt = wa_mseg-MaterialDocumentHeaderText.
            wa_final-maktx = wa_mseg-ProductDescription.
            wa_final-Name1 = wa_mseg-SupplierName.
            wa_final-vbeln = wa_mseg-BillingDocument.
            wa_final-vbeln1 = wa_mseg-DocumentReferenceID.
            wa_final-lifnr = wa_mseg-Subcontractor.
            wa_final-billdate = wa_mseg-billingdocumentdate.
            wa_final-value = wa_mseg-billingquantityinbaseunit.
            wa_final-Openstock = wa_mseg-openstock.
            wa_final-Closestock = wa_mseg-closestock.

            wa_final-gstin = '07AAOFV4789K1Z6'.

            CASE wa_final-bwart.
              WHEN '101'.
                wa_final-meins1 = wa_mseg-QuantityInBaseUnit.
                wa_final-unit1 =  wa_mseg-MaterialBaseUnit.
              WHEN '102'.
                wa_final-meins2 = - wa_mseg-QuantityInBaseUnit.
                wa_final-unit2 =  wa_mseg-MaterialBaseUnit.
              WHEN '122'.
                wa_final-meins3 =  wa_mseg-QuantityInBaseUnit.
                wa_final-unit3 =  wa_mseg-MaterialBaseUnit.
            ENDCASE.

            APPEND: wa_final TO lt_final.
            CLEAR: wa_final, wa_mseg.

          ENDLOOP.
        ENDIF.

        SORT lt_final BY mblnr matnr budat bwart.
        DELETE ADJACENT DUPLICATES FROM lt_final COMPARING mblnr matnr budat bwart.

        IF it_mseg2 IS NOT INITIAL.
          SORT it_mseg2 BY Material.
          LOOP AT it_mseg2 INTO wa_mseg2.

            wa_final-matnr = wa_mseg2-Material.
            wa_final-mblnr = wa_mseg2-MaterialDocument.
            wa_final-budat = wa_mseg2-PostingDate.
            wa_final-bwart = wa_mseg2-GoodsMovementType.
            wa_final-lifnr1 = wa_mseg2-Supplier.
            wa_final-werks = wa_mseg2-Plant.
            wa_final-meins = wa_mseg2-QuantityInBaseUnit.
            wa_final-xblnr = wa_mseg2-ReferenceDocument.
            wa_final-bldat = wa_mseg2-DocumentDate.
            wa_final-bktxt = wa_mseg2-MaterialDocumentHeaderText.
            wa_final-maktx = wa_mseg2-ProductDescription.
            wa_final-Name1 = wa_mseg2-SupplierName.
            wa_final-vbeln = wa_mseg2-BillingDocument.
            wa_final-vbeln1 = wa_mseg2-DocumentReferenceID.
            wa_final-lifnr = wa_mseg2-Subcontractor.
            wa_final-billdate = wa_mseg2-billingdocumentdate.
            wa_final-value = wa_mseg2-billingquantityinbaseunit.
            wa_final-Openstock = wa_mseg2-openstock.
            wa_final-Closestock = wa_mseg2-closestock.

            wa_final-gstin = '07AAOFV4789K1Z6'.

            CASE wa_final-bwart.
              WHEN '101'.
                wa_final-meins1 = wa_mseg2-QuantityInBaseUnit.
                wa_final-unit1 =  wa_mseg2-MaterialBaseUnit.
              WHEN '102'.
                wa_final-meins2 = - wa_mseg2-QuantityInBaseUnit.
                wa_final-unit2 =  wa_mseg2-MaterialBaseUnit.
              WHEN '122'.
                wa_final-meins3 =  wa_mseg2-QuantityInBaseUnit.
                wa_final-unit3 =  wa_mseg2-MaterialBaseUnit.
            ENDCASE.

            APPEND: wa_final TO lt_final.
            CLEAR: wa_final, wa_mseg2.

          ENDLOOP.
        ENDIF.

        SORT lt_final BY mblnr matnr budat bwart.
        DELETE ADJACENT DUPLICATES FROM lt_final COMPARING mblnr matnr budat bwart.

        IF it_mseg1 IS NOT INITIAL.
          LOOP AT it_mseg1 INTO wa_mseg1.
            wa_final-matnr = wa_mseg1-Material.
            wa_final-mblnr = wa_mseg1-MaterialDocument.
            wa_final-budat = wa_mseg1-PostingDate.
            wa_final-bwart = wa_mseg1-GoodsMovementType.
            wa_final-lifnr1 = wa_mseg1-Supplier.
            wa_final-werks = wa_mseg1-Plant.
            wa_final-meins = wa_mseg1-QuantityInBaseUnit.
            wa_final-xblnr = wa_mseg1-ReferenceDocument.
            wa_final-bldat = wa_mseg1-DocumentDate.
            wa_final-bktxt = wa_mseg1-MaterialDocumentHeaderText.
            wa_final-maktx = wa_mseg1-ProductDescription.
            wa_final-Name1 = wa_mseg1-SupplierName.
            wa_final-vbeln = wa_mseg1-BillingDocument.
            wa_final-vbeln1 = wa_mseg1-DocumentReferenceID.
            wa_final-lifnr = wa_mseg1-Supplier.
*            wa_final-meins11 =  wa_mseg1-QuantityInBaseUnit1.
            wa_final-Unit11 = wa_mseg1-materialbaseunit1.
            wa_final-billdate = wa_mseg1-billingdocumentdate.
            wa_final-value = wa_mseg1-billingquantityinbaseunit.
            wa_final-Openstock = wa_mseg1-openstock.
            wa_final-Closestock = wa_mseg1-closestock.

            wa_final-gstin = '07AAOFV4789K1Z6'.

            IF wa_final-bwart = '544'.
              wa_final-meins11 =  - wa_mseg1-QuantityInBaseUnit1.
            ELSEIF wa_final-bwart = '941' OR wa_final-bwart = '942'.
              wa_final-meins11 = ' '.
            ELSE.
              wa_final-meins11 =  wa_mseg1-QuantityInBaseUnit1.
            ENDIF.

            CASE wa_final-bwart.
              WHEN '543'.
                wa_final-matnr1 =  wa_mseg1-ManufacturerMaterial.
                wa_final-maktx1 =  wa_mseg1-PurchasingDocumentItemText.
              WHEN '544'.
                wa_final-matnr1 =  wa_mseg1-ManufacturerMaterial.
                wa_final-maktx1 =  wa_mseg1-PurchasingDocumentItemText.
            ENDCASE.

            CASE wa_final-bwart.
              WHEN '123'.
                wa_final-meins4 =  wa_mseg1-QuantityInBaseUnit.
                wa_final-unit4 =  wa_mseg1-MaterialBaseUnit.
              WHEN '541'.
                wa_final-meins5 =  wa_mseg1-QuantityInBaseUnit.
                wa_final-unit5 =  wa_mseg1-MaterialBaseUnit.
              WHEN '542'.
                wa_final-meins6 =  wa_mseg1-QuantityInBaseUnit.
                wa_final-unit6 =  wa_mseg1-MaterialBaseUnit.
              WHEN '543'.
                wa_final-meins7 =  wa_mseg1-QuantityInBaseUnit.
                wa_final-unit7 =  wa_mseg1-MaterialBaseUnit.
              WHEN '544'.
                wa_final-meins8 = wa_mseg1-QuantityInBaseUnit.
                wa_final-unit8 =  wa_mseg1-MaterialBaseUnit.
              WHEN '701'.
                wa_final-meins9 =  wa_mseg1-QuantityInBaseUnit.
                wa_final-unit9 =  wa_mseg1-MaterialBaseUnit.
              WHEN '702'.
                wa_final-meins10 =  wa_mseg1-QuantityInBaseUnit.
                wa_final-unit10 =  wa_mseg1-MaterialBaseUnit.
              WHEN '941'.
                wa_final-meins12 =  wa_mseg1-QuantityInBaseUnit.
                wa_final-unit12 =  wa_mseg1-MaterialBaseUnit.
              WHEN '942'.
                wa_final-meins13 =  wa_mseg1-QuantityInBaseUnit.
                wa_final-unit13 =  wa_mseg1-MaterialBaseUnit.
            ENDCASE.

            APPEND wa_final TO lt_final.
            CLEAR: wa_final, wa_mseg1.

          ENDLOOP.
        ENDIF.

        SORT lt_final BY mblnr matnr budat bwart.
        DELETE ADJACENT DUPLICATES FROM lt_final COMPARING mblnr matnr budat bwart.

        DATA(lv_order) = |MATNR|.

        SELECT *
        FROM @lt_final AS _final
        ORDER BY (lv_order)
        INTO TABLE @DATA(it_final_resp)
        UP TO @top ROWS
        OFFSET @skip.

        io_response->set_total_number_of_records( lines( lt_final ) ).
        io_response->set_data( it_final_resp[] ).

      CATCH cx_root INTO DATA(exception).
        DATA(exception_message) = cl_message_helper=>get_latest_t100_exception( exception )->if_message~get_longtext( ).
    ENDTRY.
  ENDMETHOD.
ENDCLASS.
