@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface View for purchase req head'
@Metadata.ignorePropagatedAnnotations: true
@ObjectModel.supportedCapabilities: [ #OUTPUT_FORM_DATA_PROVIDER ]
define root view entity ZI_PR_HEAD
  as select from    I_PurchaseRequisitionItemAPI01 as _head

    left outer join I_PurchaseRequisitionItemAPI01 as _item2  on  _item2.PurchaseRequisition     = _head.PurchaseRequisition
                                                              and _item2.PurchaseRequisitionItem < _head.PurchaseRequisitionItem
    left outer join I_BusinessUser                 as _usenme on _head.CreatedByUser = _usenme.UserID
  association [0..1] to I_Supplier                   as _isupp on  $projection.Supplier = _isupp.Supplier
  association [0..*] to I_PurchasingDocumentTypeText as _Text  on  $projection.requestype           = _Text.PurchasingDocumentType
                                                               and _Text.PurchasingDocumentCategory = 'B'
{
  key _head.PurchaseRequisition,
  key _head.PurchaseReqnCreationDate,
  key _head.PurchaseRequisitionItem,
      _head.Plant,
      _head.Supplier,
      _head.CreatedByUser,
      _head.ReleaseCode,
      _head.PurReqnSSPRequestor,
      _head.PurchaseRequisitionType as requestype,
      _Text.PurchasingDocumentTypeName as reqtext,
      _head.YY1_HeaderText3_PRI     as headertext,
      _usenme.PersonFullName        as createdby,
      _isupp.SupplierName,
      cast( '' as abap.char(3) )    as priview,
      cast( '' as abap.char(3) )    as ZIP,
      abap.string' '                as pdf_url,
      abap.string' '                as status,
      abap.string' '                as message
}
where
  _item2.PurchaseRequisition is null
