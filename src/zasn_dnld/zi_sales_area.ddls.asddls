@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface view for sales area'
//@Metadata.ignorePropagatedAnnotations: true
//@ObjectModel.usageType:{
//    serviceQuality: #X,
//    sizeCategory: #S,
//    dataClass: #MIXED
//}
define view entity ZI_Sales_Area
  as select from I_SalesDocument as I_SalesDocument
  association [0..1] to I_SalesDocumentPartner as _I_SalesDocumentPartner on _I_SalesDocumentPartner.SalesDocument = I_SalesDocument.SalesDocument
                                                                          and _I_SalesDocumentPartner.PartnerFunction = 'AG' // Ashish // 03.03.2024
  //association [0..1] to I_SalesDocumentItemPartner as _I_SalesDocPartnerItem  on _I_SalesDocPartnerItem.SalesDocument = I_SalesDocument.SalesDocument                                                                       
  association [0..1] to I_CustomerSalesArea    as _I_CustomerSalesArea    on _I_CustomerSalesArea.Customer = I_SalesDocument.SoldToParty
                                                                          and _I_CustomerSalesArea.SalesOrganization = I_SalesDocument.SalesOrganization // Ashish // 03.03.2024
                                                                          and _I_CustomerSalesArea.DistributionChannel = I_SalesDocument.DistributionChannel // Ashish // 03.03.2024
                                                                          and _I_CustomerSalesArea.Division = I_SalesDocument.OrganizationDivision // Ashish // 03.03.2024
  association [0..1] to I_Customer             as _I_Customer             on _I_Customer.Customer = I_SalesDocument.SoldToParty
 association [0..1] to I_CustomerCompany             as _I_Customercompany             on _I_Customercompany.Customer = I_SalesDocument.SoldToParty
{
      @EndUserText.label: 'Sales Document'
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
  key I_SalesDocument.SalesDocument              as SalesDocument,

      @EndUserText.label: 'Sales Document'
      @ObjectModel.foreignKey.association: '_SalesDocument'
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
      _I_SalesDocumentPartner.SalesDocument      as SalesDocument_1,

//      @EndUserText.label: 'Unloading Point'
//      @Semantics.text: true
//      @ObjectModel.foreignKey.association: null
//      @ObjectModel.text.association: null
//      @ObjectModel.text.element: null
//      //@Consumption.groupWithElement: null
//      //@Consumption.valueHelp: null
//      @Consumption.hidden: false
//      @Analytics.excludeFromRuntimeExtensibility: false
//      @Consumption.filter.mandatory: false
//      @Consumption.filter.multipleSelections: false
//      @Consumption.filter.selectionType: null
//      @Aggregation.default: null
//      _I_SalesDocPartnerItem.UnloadingPointName as UnloadingPointName,

      @EndUserText.label: 'Account at customer'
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
      _I_CustomerSalesArea.AccountByCustomer     as AccountByCustomer,

      @EndUserText.label: 'Tax Number 1'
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
      _I_Customer.TaxNumber3                     as TaxNumber1,

      @EndUserText.label: 'Purchase Order By Customer'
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
      I_SalesDocument.PurchaseOrderByCustomer    as PurchaseOrderByCustomer,

      @EndUserText.label: '_SalesDocument'
      //@ObjectModel.association.type: null
      @ObjectModel.foreignKey.association: null
      @ObjectModel.text.association: null
      @ObjectModel.text.element: null
      //@Consumption.groupWithElement: null
      //@Consumption.valueHelp: null
      @Consumption.filter.selectionType: null
      @Aggregation.default: null
      _I_SalesDocumentPartner._SalesDocument     as _SalesDocument,

      @Analytics.hidden: true
      @ObjectModel.foreignKey.association: null
      @ObjectModel.text.association: null
      @ObjectModel.text.element: null
      //@Consumption.groupWithElement: null
      //@Consumption.valueHelp: null
      @Consumption.hidden: true
      @Analytics.excludeFromRuntimeExtensibility: false
      @Consumption.filter.mandatory: false
      @Consumption.filter.multipleSelections: false
      @Consumption.filter.selectionType: null
      @Aggregation.default: null
      I_SalesDocument.DistributionChannel        as /SAP/1_DISTRIBUTIONCHANNEL,

      @Analytics.hidden: true
      @ObjectModel.foreignKey.association: null
      @ObjectModel.text.association: null
      @ObjectModel.text.element: null
      //@Consumption.groupWithElement: null
      //@Consumption.valueHelp: null
      @Consumption.hidden: true
      @Analytics.excludeFromRuntimeExtensibility: false
      @Consumption.filter.mandatory: false
      @Consumption.filter.multipleSelections: false
      @Consumption.filter.selectionType: null
      @Aggregation.default: null
      I_SalesDocument.OrganizationDivision       as /SAP/1_ORGANIZATIONDIVISION,

      @Analytics.hidden: true
      @ObjectModel.foreignKey.association: null
      @ObjectModel.text.association: null
      @ObjectModel.text.element: null
      //@Consumption.groupWithElement: null
      //@Consumption.valueHelp: null
      @Consumption.hidden: true
      @Analytics.excludeFromRuntimeExtensibility: false
      @Consumption.filter.mandatory: false
      @Consumption.filter.multipleSelections: false
      @Consumption.filter.selectionType: null
      @Aggregation.default: null
      I_SalesDocument.SalesDocumentType          as /SAP/1_SALESDOCUMENTTYPE,

      @Analytics.hidden: true
      @ObjectModel.foreignKey.association: null
      @ObjectModel.text.association: null
      @ObjectModel.text.element: null
      //@Consumption.groupWithElement: null
      //@Consumption.valueHelp: null
      @Consumption.hidden: true
      @Analytics.excludeFromRuntimeExtensibility: false
      @Consumption.filter.mandatory: false
      @Consumption.filter.multipleSelections: false
      @Consumption.filter.selectionType: null
      @Aggregation.default: null
      I_SalesDocument.SalesOrganization          as /SAP/1_SALESORGANIZATION
}
