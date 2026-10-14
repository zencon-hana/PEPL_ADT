@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Consumption view for PR HEAD'
@Metadata: {
    allowExtensions: true,
    ignorePropagatedAnnotations: true
}
@ObjectModel.supportedCapabilities: [ #OUTPUT_FORM_DATA_PROVIDER ]
define root view entity ZC_PR_HEAD
  as projection on ZI_PR_HEAD
  association [0..*] to ZC_PR_ITEM as _item on  $projection.PurchaseRequisition     = _item.PurchaseRequisition
                                      //      and $projection.PurchaseRequisitionItem = _item.PurchaseRequisitionItem
{
  key ZI_PR_HEAD.PurchaseRequisition,
  key ZI_PR_HEAD.PurchaseReqnCreationDate,
  key ZI_PR_HEAD.PurchaseRequisitionItem,
      ZI_PR_HEAD.Plant,
      ZI_PR_HEAD.Supplier,
      ZI_PR_HEAD.CreatedByUser,
      ZI_PR_HEAD.ReleaseCode,
      ZI_PR_HEAD.PurReqnSSPRequestor,
      ZI_PR_HEAD.requestype,
      reqtext,
      createdby,
      headertext,
      ZI_PR_HEAD.SupplierName,
      ZI_PR_HEAD.priview,
      ZI_PR_HEAD.ZIP,
      ZI_PR_HEAD.pdf_url,
      ZI_PR_HEAD.status,
      ZI_PR_HEAD.message,
      /*Association*/
      _item


}
