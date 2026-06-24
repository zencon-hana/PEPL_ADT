@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Value help for purchase Requsition'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZVH_PR  as select from    I_PurchaseRequisitionItemAPI01 as _head
{
    @EndUserText.label: 'PR No.'
    key PurchaseRequisition,
    @EndUserText.label: 'Pr Date'
    key PurchaseReqnCreationDate
}
