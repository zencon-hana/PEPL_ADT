@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view for PR Item'
@Metadata: {
    allowExtensions: true,
    ignorePropagatedAnnotations: true
}
@ObjectModel.supportedCapabilities: [ #OUTPUT_FORM_DATA_PROVIDER ]
define root view entity ZC_PR_ITEM provider contract transactional_query 
as projection on  ZI_PR_ITEM
{
    key PurchaseRequisition,
    key PurchaseRequisitionItem,
    MaterialCode,
    Description,
    ITEMTEXT,
    RequirementDate,
    UOM,
    @Semantics.quantity.unitOfMeasure: 'UOM'
    RequirementQuantity,
    RequisitionNumber,
    RequisitionType
}
