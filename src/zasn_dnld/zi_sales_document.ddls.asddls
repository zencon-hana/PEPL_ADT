@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view for sales document'
//@Metadata.ignorePropagatedAnnotations: true
//@ObjectModel.usageType:{
//    serviceQuality: #X,
//    sizeCategory: #S,
//    dataClass: #MIXED
//}
define view entity ZI_SALES_DOCUMENT
  as select from I_SalesDocumentItem as I_SalesDocumentItem
  association [0..1] to I_SalesDocument     as _I_SalesDocument     on _I_SalesDocument.SalesDocument = I_SalesDocumentItem.SalesDocument
  
  association [0..1] to I_Product           as _I_Product           on I_SalesDocumentItem.Material = _I_Product.Product
  
  association [0..1] to I_SalesDocumentPartner as _I_SalesDocPartnerItem  on _I_SalesDocPartnerItem.SalesDocument = I_SalesDocumentItem.SalesDocument
                                                                      and _I_SalesDocPartnerItem.PartnerFunction = 'WE'
//                                                                    and _I_SalesDocPartnerItem.SalesDocumentItem = I_SalesDocumentItem.SalesDocumentItem
  association [0..1] to I_ProductPlantBasic as _I_ProductPlantBasic on  I_SalesDocumentItem.Material = _I_ProductPlantBasic.Product
                                                                    and I_SalesDocumentItem.Plant   = _I_ProductPlantBasic.Plant
                                                                    
  association [0..1] to I_SalesOrderItem    as _I_SalesOrderItem    on _I_SalesOrderItem.SalesOrder = I_SalesDocumentItem.SalesDocument
                                                                    and _I_SalesOrderItem.SalesOrderItem = I_SalesDocumentItem.SalesDocumentItem
// association [0..1] to I_SalesDocumentItem    as _I_SalesDocumentItem    on _I_SalesDocumentItem.SalesDocument = I_SalesDocumentItem.SalesDocument
//                                                                        and _I_SalesDocumentItem.SalesDocumentItem = I_SalesDocumentItem.SalesDocumentItem
{
      @EndUserText.label: 'Sales Document'
      @ObjectModel.foreignKey.association: '_SalesDocument'
      @ObjectModel.text.association: null
      @ObjectModel.text.element: null
      //      @Consumption.groupWithElement: null
      //      @Consumption.valueHelp: null
      @Consumption.hidden: false
      @Analytics.excludeFromRuntimeExtensibility: false
      @Consumption.filter.mandatory: false
      @Consumption.filter.multipleSelections: false
      @Consumption.filter.selectionType: null
      @Aggregation.default: null
  key I_SalesDocumentItem.SalesDocument             as SalesDocument,

      @EndUserText.label: 'Sales Document Item'
      @ObjectModel.foreignKey.association: null
      @ObjectModel.text.association: null
      @ObjectModel.text.element: [ 'SalesDocumentItemText' ]
      //      @Consumption.groupWithElement: null
      //      @Consumption.valueHelp: null
      @Consumption.hidden: false
      @Analytics.excludeFromRuntimeExtensibility: false
      @Consumption.filter.mandatory: false
      @Consumption.filter.multipleSelections: false
      @Consumption.filter.selectionType: null
      @Aggregation.default: null
  key I_SalesDocumentItem.SalesDocumentItem         as SalesDocumentItem,

      @EndUserText.label: 'Item Description'
      @Semantics.text: true
      @ObjectModel.foreignKey.association: null
      @ObjectModel.text.association: null
      @ObjectModel.text.element: null
      //      @Consumption.groupWithElement: null
      //      @Consumption.valueHelp: null
      @Consumption.hidden: false
      @Analytics.excludeFromRuntimeExtensibility: false
      @Consumption.filter.mandatory: false
      @Consumption.filter.multipleSelections: false
      @Consumption.filter.selectionType: null
      @Aggregation.default: null
      I_SalesDocumentItem.SalesDocumentItemText     as SalesDocumentItemText,

      @EndUserText.label: 'Purchase Order Item'
      @ObjectModel.foreignKey.association: null
      @ObjectModel.text.association: null
      @ObjectModel.text.element: null
      //      @Consumption.groupWithElement: null
      //      @Consumption.valueHelp: null
      @Consumption.hidden: false
      @Analytics.excludeFromRuntimeExtensibility: false
      @Consumption.filter.mandatory: false
      @Consumption.filter.multipleSelections: false
      @Consumption.filter.selectionType: null
      @Aggregation.default: null
      I_SalesDocumentItem.UnderlyingPurchaseOrderItem as UnderlyingPurchaseOrderItem,

      @EndUserText.label: 'Customer Reference'
      @ObjectModel.foreignKey.association: null
      @ObjectModel.text.association: null
      @ObjectModel.text.element: null
      //      @Consumption.groupWithElement: null
      //      @Consumption.valueHelp: null
      @Consumption.hidden: false
      @Analytics.excludeFromRuntimeExtensibility: false
      @Consumption.filter.mandatory: false
      @Consumption.filter.multipleSelections: false
      @Consumption.filter.selectionType: null
      @Aggregation.default: null
      I_SalesDocumentItem.PurchaseOrderByCustomer     as PurchaseOrderByCustomer,
      
      @EndUserText.label: 'Product Type'
      @ObjectModel.foreignKey.association: null
      @ObjectModel.text.association: null
      @ObjectModel.text.element: null
      //      @Consumption.groupWithElement: null
      //      @Consumption.valueHelp: null
      @Consumption.hidden: false
      @Analytics.excludeFromRuntimeExtensibility: false
      @Consumption.filter.mandatory: false
      @Consumption.filter.multipleSelections: false
      @Consumption.filter.selectionType: null
      @Aggregation.default: null
      _I_Product.ProductType   as ProductType,

      @EndUserText.label: 'Control Code'
      @ObjectModel.foreignKey.association: null
      @ObjectModel.text.association: null
      @ObjectModel.text.element: null
      //      @Consumption.groupWithElement: null
      //      @Consumption.valueHelp: null
      @Consumption.hidden: false
      @Analytics.excludeFromRuntimeExtensibility: false
      @Consumption.filter.mandatory: false
      @Consumption.filter.multipleSelections: false
      @Consumption.filter.selectionType: null
      @Aggregation.default: null
      _I_ProductPlantBasic.ConsumptionTaxCtrlCode   as ConsumptionTaxCtrlCode,

      @EndUserText.label: 'Customer Material'
      @ObjectModel.foreignKey.association: null
      @ObjectModel.text.association: null
      @ObjectModel.text.element: null
      //      @Consumption.groupWithElement: null
      //      @Consumption.valueHelp: null
      @Consumption.hidden: false
      @Analytics.excludeFromRuntimeExtensibility: false
      @Consumption.filter.mandatory: false
      @Consumption.filter.multipleSelections: false
      @Consumption.filter.selectionType: null
      @Aggregation.default: null
     I_SalesDocumentItem.MaterialByCustomer          as MaterialByCustomer,

      @EndUserText.label: 'Sales Document'
      @ObjectModel.foreignKey.association: null
      @ObjectModel.text.association: null
      @ObjectModel.text.element: null
      //      @Consumption.groupWithElement: null
      //      @Consumption.valueHelp: null
      @Consumption.hidden: false
      @Analytics.excludeFromRuntimeExtensibility: false
      @Consumption.filter.mandatory: false
      @Consumption.filter.multipleSelections: false
      @Consumption.filter.selectionType: null
      @Aggregation.default: null
      _I_SalesDocument.SalesDocument                as SalesDocument_1,

      @EndUserText.label: '_SalesDocument'
      //      @ObjectModel.association.type: null
      @ObjectModel.foreignKey.association: null
      @ObjectModel.text.association: null
      @ObjectModel.text.element: null
      //      @Consumption.groupWithElement: null
      //      @Consumption.valueHelp: null
      @Consumption.filter.selectionType: null
      @Aggregation.default: null
      I_SalesDocumentItem._SalesDocument            as _SalesDocument,
      
      @EndUserText.label: 'Sales Document Item'
      @ObjectModel.foreignKey.association: null
      @ObjectModel.text.association: null
      @ObjectModel.text.element: [ 'SalesDocumentItemText' ]
      //      @Consumption.groupWithElement: null
      //      @Consumption.valueHelp: null
      @Consumption.hidden: false
      @Analytics.excludeFromRuntimeExtensibility: false
      @Consumption.filter.mandatory: false
      @Consumption.filter.multipleSelections: false
      @Consumption.filter.selectionType: null
      @Aggregation.default: null
      I_SalesDocumentItem.Plant         as Plant,
      
      @EndUserText.label: 'Unloading Point'
      @Semantics.text: true
      @ObjectModel.foreignKey.association: null
      @ObjectModel.text.association: null
      @ObjectModel.text.element: null
      //@Consumption.groupWithElement: null
      //@Consumption.valueHelp: null
      @Consumption.hidden: false
      @Analytics.excludeFromRuntimeExtensibility: false
      @Consumption.filter.mandatory: false
      @Consumption.filter.multipleSelections: false
      @Consumption.filter.selectionType: null
      @Aggregation.default: null
      _I_SalesDocPartnerItem.UnloadingPointName as UnloadingPointName,

      @Analytics.hidden: true
      @ObjectModel.foreignKey.association: null
      @ObjectModel.text.association: null
      @ObjectModel.text.element: null
      //      @Consumption.groupWithElement: null
      //      @Consumption.valueHelp: null
      @Consumption.hidden: true
      @Analytics.excludeFromRuntimeExtensibility: false
      @Consumption.filter.mandatory: false
      @Consumption.filter.multipleSelections: false
      @Consumption.filter.selectionType: null
      @Aggregation.default: null
      I_SalesDocumentItem.DistributionChannel       as /SAP/1_DISTRIBUTIONCHANNEL,

      @Analytics.hidden: true
      @ObjectModel.foreignKey.association: null
      @ObjectModel.text.association: null
      @ObjectModel.text.element: null
      //      @Consumption.groupWithElement: null
      //      @Consumption.valueHelp: null
      @Consumption.hidden: true
      @Analytics.excludeFromRuntimeExtensibility: false
      @Consumption.filter.mandatory: false
      @Consumption.filter.multipleSelections: false
      @Consumption.filter.selectionType: null
      @Aggregation.default: null
      I_SalesDocumentItem.OrganizationDivision      as /SAP/1_ORGANIZATIONDIVISION,

      @Analytics.hidden: true
      @ObjectModel.foreignKey.association: null
      @ObjectModel.text.association: null
      @ObjectModel.text.element: null
      //      @Consumption.groupWithElement: null
      //      @Consumption.valueHelp: null
      @Consumption.hidden: true
      @Analytics.excludeFromRuntimeExtensibility: false
      @Consumption.filter.mandatory: false
      @Consumption.filter.multipleSelections: false
      @Consumption.filter.selectionType: null
      @Aggregation.default: null
      I_SalesDocumentItem.SalesDocumentType         as /SAP/1_SALESDOCUMENTTYPE,

      @Analytics.hidden: true
      @ObjectModel.foreignKey.association: null
      @ObjectModel.text.association: null
      @ObjectModel.text.element: null
      //      @Consumption.groupWithElement: null
      //      @Consumption.valueHelp: null
      @Consumption.hidden: true
      @Analytics.excludeFromRuntimeExtensibility: false
      @Consumption.filter.mandatory: false
      @Consumption.filter.multipleSelections: false
      @Consumption.filter.selectionType: null
      @Aggregation.default: null
      I_SalesDocumentItem.SalesOrganization         as /SAP/1_SALESORGANIZATION
}
